import type { SeedCourse, SeedLesson } from "./seed.ts";
import type { Locale, QuizQuestion, Task, VocabWord } from "../lib/types.ts";
import { elementaryA2Units, type LocalText, type Unit } from "./elementaryA2Units.ts";
import { clothesAndShoppingUnit, outdoorsUnit } from "./elementaryA2Units7to8.ts";

const id = (number: number) => `00000000-0000-4000-8000-${String(number).padStart(12, "0")}`;
export const ELEMENTARY_A2_SLUG = "elementary-a2";
const localized = (en: string, kk: string, ru: string): LocalText => ({ en, kk, ru });

const labels = {
  model: localized("Read the example", "Үлгіні оқыңыз", "Прочитайте пример"),
  language: localized("Language to use", "Қолданатын тілдік үлгі", "Языковая подсказка"),
  practice: localized("Try it yourself", "Өзіңіз қолданып көріңіз", "Попробуйте сами"),
  vocabulary: localized("Key words", "Негізгі сөздер", "Ключевые слова"),
  vocabularyPrompt: localized("Listen to the words and check their meanings.", "Сөздерді тыңдап, мағынасын тексеріңіз.", "Послушайте слова и проверьте их значения."),
  reading: localized("Reading check", "Мәтінді түсіну", "Проверка понимания"),
  readingPrompt: localized("Answer the questions about the article.", "Мақала бойынша сұрақтарға жауап беріңіз.", "Ответьте на вопросы по статье."),
  quiz: localized("Quick check", "Қысқа тексеру", "Быстрая проверка"),
  checkpoint: localized("Unit check", "Бөлім бойынша тест", "Тест по разделу"),
  quizPrompt: localized("Choose the answer that fits the situation.", "Жағдайға сай жауапты таңдаңыз.", "Выберите ответ, подходящий к ситуации."),
  speaking: localized("Listen and speak", "Тыңдаңыз және айтыңыз", "Послушайте и произнесите"),
  speakingPrompt: localized("Listen, repeat each phrase, and record yourself.", "Тыңдаңыз, әр сөйлемді қайталаңыз да, даусыңызды жазыңыз.", "Послушайте, повторите каждую фразу и запишите свой голос."),
  writing: localized("Put it into writing", "Жазып көріңіз", "Письменное задание"),
  review: localized("Review and use it", "Қайталау және қолдану", "Повторение и практика"),
};

type TaskDraft = Omit<Task, "id" | "lesson_id" | "sort">;

function task(kind: Task["kind"], title: LocalText, prompt: LocalText, data: Task["data"]): TaskDraft {
  return { kind, title: title.ru, title_kk: title.kk, title_en: title.en, prompt: prompt.ru, prompt_kk: prompt.kk, prompt_en: prompt.en, data };
}

/** Where a course's ids start: lessons get lessonBase + sort, tasks taskBase + sort * 10 + position. */
type IdPlan = { course: number; lessonBase: number; taskBase: number };

function numberedTitle(number: string, title: LocalText): LocalText {
  return localized(`${number} ${title.en}`, `${number} ${title.kk}`, `${number} ${title.ru}`);
}

const cases = (lines: string[]) => lines.map((line) => `- ${line}`).join("\n");

function questions(rows: readonly QuizQuestion[]) {
  return { questions: rows.map((row) => ({ ...row, options: [...row.options] })) };
}

function words(rows: readonly [term: string, kk: string, ru: string, example: string][]): VocabWord[] {
  return rows.map(([term, kk, ru, example]) => ({ term, kk, ru, example }));
}

/** Builds the lessons of a unit-based course: three lessons and one review per unit. */
function buildUnitLessons(units: Unit[], ids: IdPlan, firstUnitNumber = 1): SeedLesson[] {
  const courseId = id(ids.course);
  const makeLesson = (sort: number, title: LocalText, goal: LocalText, minutes: number, body: (locale: Locale) => string, activities: TaskDraft[]): SeedLesson => {
    const lessonId = id(ids.lessonBase + sort);
    return {
      id: lessonId, course_id: courseId, sort, minutes,
      title: title.ru, title_kk: title.kk, title_en: title.en,
      summary: goal.ru, summary_kk: goal.kk, summary_en: goal.en,
      is_free: sort === 1, is_published: true,
      materials: { lesson_id: lessonId, video_url: "", body: body("ru"), body_kk: body("kk"), body_en: body("en") },
      tasks: activities.map((activity, index) => ({
        ...activity, id: id(ids.taskBase + sort * 10 + index + 1), lesson_id: lessonId, sort: index + 1,
      })),
    };
  };

  let next = 1;
  return units.flatMap((unit, unitIndex) => {
    const number = firstUnitNumber + unitIndex;
    const first = next;
    const review = unit.lessons.length + 1;
    next += review;
    return [
      ...unit.lessons.map((item, index) => {
        const vocabulary = task("vocabulary", labels.vocabulary, labels.vocabularyPrompt, { words: words(item.words) });
        const speaking = task("pronunciation", labels.speaking, labels.speakingPrompt, { phrases: item.speak.map((text) => ({ text })) });
        const quiz = task("quiz", labels.quiz, labels.quizPrompt, questions(item.quiz));
        // A lesson with a reading or a writing task follows the order of a full lesson; the others keep their original order and ids.
        const activities = item.reading || item.writing
          ? [
              vocabulary,
              ...(item.reading ? [task("quiz", labels.reading, labels.readingPrompt, questions(item.reading))] : []),
              quiz,
              speaking,
              ...(item.writing ? [task("writing", labels.writing, item.writing.prompt, { min_words: 30, max_words: 90, checklist: item.writing.checklist })] : []),
            ]
          : [vocabulary, speaking, quiz];
        return makeLesson(first + index, numberedTitle(`${number}.${index + 1}`, item.title), item.goal, item.intro ? 45 : 25,
          (locale) => [
            ...(item.intro ?? []).flatMap((section) => [`## ${section.heading[locale]}`, section.text[locale]]),
            `## ${labels.model[locale]}`, cases(item.model),
            `## ${labels.language[locale]}`, item.rule[locale],
            `## ${labels.practice[locale]}`, item.tryIt[locale],
          ].join("\n\n"),
          activities,
        );
      }),
      makeLesson(first + review - 1, numberedTitle(`${number}.${review}`, labels.review), unit.outcome, 30,
        (locale) => [
          `## ${labels.language[locale]}`,
          cases(unit.lessons.map((item) => item.rule[locale])),
          `## ${labels.model[locale]}`, unit.writingModel,
          `## ${labels.practice[locale]}`, unit.writing[locale],
        ].join("\n\n"),
        [
          task("quiz", labels.checkpoint, labels.quizPrompt, questions(unit.checkpoint)),
          task("writing", labels.writing, unit.writing, { min_words: 20, max_words: 60, checklist: unit.checklist }),
        ],
      ),
    ];
  });
}

function unitSections(units: Unit[], lessons: SeedLesson[], firstUnitNumber = 1) {
  let start = 0;
  return units.map((unit, index) => {
    const number = firstUnitNumber + index;
    const count = unit.lessons.length + 1;
    const lessonIds = new Set(lessons.slice(start, start + count).map((lesson) => lesson.id));
    start += count;
    return {
      title: localized(`Unit ${number} · ${unit.title.en}`, `${number}-бөлім · ${unit.title.kk}`, `Раздел ${number} · ${unit.title.ru}`),
      lessonIds,
    };
  });
}

const lessons = buildUnitLessons(elementaryA2Units, { course: 500, lessonBase: 3000, taskBase: 300000 });

export const elementaryA2Course: SeedCourse = {
  id: id(500),
  slug: ELEMENTARY_A2_SLUG,
  title: "Elementary English",
  title_kk: "Elementary English",
  title_en: "Elementary English",
  subtitle: "Английский для повседневных ситуаций · Разделы 1–10",
  subtitle_kk: "Күнделікті өмірге арналған ағылшын тілі · 1–10-бөлім",
  subtitle_en: "English for everyday situations · Units 1–10",
  description: "Научитесь знакомиться, рассказывать о привычках, общаться на работе и учёбе, спрашивать дорогу, рассказывать о поездках и заказывать еду. В каждом разделе есть разговорная практика и итоговое задание.",
  description_kk: "Танысуды, күн тәртібі туралы айтуды, жұмыс пен оқу жайлы сөйлесуді, жол сұрауды, сапарды әңгімелеуді және тағамға тапсырыс беруді үйренесіз. Әр бөлімде айтылым жаттығуы мен қорытынды тапсырма бар.",
  description_en: "Introduce yourself, describe your routines, talk about work and study, ask for directions, tell travel stories, order food, shop for clothes, and plan a day outdoors. Each unit includes speaking practice and a checkpoint.",
  level: "A2", category: "general", glyph: "general",
  cover_url: "/images/english-city/elementary-a2.webp", is_published: true, sort: 25, lessons,
};

export const elementaryA2Sections = unitSections(elementaryA2Units, lessons);

// The American edition's Units 7 and 8, moved out of Elementary English when it switched to the British Units 7 and 8.
export const AMERICAN_SLUG = "american-english-a2";
const americanUnits = [clothesAndShoppingUnit, outdoorsUnit];
const americanLessons = buildUnitLessons(americanUnits, { course: 600, lessonBase: 3600, taskBase: 360000 }, 7);

export const americanCourse: SeedCourse = {
  id: id(600),
  slug: AMERICAN_SLUG,
  title: "American English",
  title_kk: "American English",
  title_en: "American English",
  subtitle: "Американский вариант · Разделы 7–8",
  subtitle_kk: "Американдық нұсқа · 7–8-бөлім",
  subtitle_en: "American edition · Units 7–8: Clothes and shopping, Outdoor places and plans",
  description: "Уроки по американскому варианту программы Elementary: опишите, во что одеты люди и что они делают сейчас, сравните привычки с сегодняшним днём и купите одежду в магазине.",
  description_kk: "Elementary бағдарламасының американдық нұсқасы бойынша сабақтар: адамдардың не киіп жүргенін және қазір не істеп жатқанын сипаттаңыз, әдеттерді бүгінгі күнмен салыстырыңыз және дүкеннен киім сатып алыңыз.",
  description_en: "Lessons from the American edition of the Elementary syllabus: describe what people are wearing and doing now, buy clothes in a store, compare outdoor places, and invite a friend for a day outside.",
  level: "A2", category: "general", glyph: "general",
  cover_url: "/images/english-city/elementary-a2.webp", is_published: true, sort: 26, lessons: americanLessons,
};

/** Unit headings for courses whose lessons are grouped by unit. */
export const courseUnitSections: Record<string, ReturnType<typeof unitSections>> = {
  [ELEMENTARY_A2_SLUG]: elementaryA2Sections,
  [AMERICAN_SLUG]: unitSections(americanUnits, americanLessons, 7),
};
