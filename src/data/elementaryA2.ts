import type { SeedCourse, SeedLesson } from "./seed.ts";
import type { Locale, QuizQuestion, Task, VocabWord } from "../lib/types.ts";
import { elementaryA2Units, type LocalText, type Unit } from "./elementaryA2Units.ts";
import { clothesAndShoppingUnit, outdoorsUnit } from "./elementaryA2Units7to8.ts";
import { elementaryTests, type CourseTest } from "./elementaryTests.ts";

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
  listening: localized("Listen and answer", "Тыңдап, жауап беріңіз", "Послушайте и ответьте"),
  listeningPrompt: localized("Listen to the conversation and choose the correct answers. You can play it more than once.", "Әңгімені тыңдап, дұрыс жауапты таңдаңыз. Бірнеше рет тыңдауға болады.", "Послушайте разговор и выберите правильные ответы. Можно слушать несколько раз."),
  review: localized("Review and use it", "Қайталау және қолдану", "Повторение и практика"),
};

type TaskDraft = Omit<Task, "id" | "lesson_id" | "sort">;

function task(kind: Task["kind"], title: LocalText, prompt: LocalText, data: Task["data"]): TaskDraft {
  return { kind, title: title.ru, title_kk: title.kk, title_en: title.en, prompt: prompt.ru, prompt_kk: prompt.kk, prompt_en: prompt.en, data };
}

/**
 * Where a course's ids start: lessons get lessonBase + key, tasks taskBase + key * 10 + position.
 * A unit lesson's key is its place among the unit lessons (1, 2, 3 …), so its id stays the same when
 * tests are placed between units; a test's key is fixed in elementaryTests.ts.
 */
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

const english = (text: string): LocalText => ({ en: text, kk: text, ru: text });

const testLabels = {
  intro: localized("About this test", "Тест туралы", "О тесте"),
  writing: localized("Writing", "Жазылым", "Письмо"),
};

/** A unit's lessons, then the tests that follow the unit. */
type UnitBlock = { lessons: SeedLesson[] };

/** Builds the lessons of a unit-based course: each unit's lessons, a review, then any tests after the unit. */
function buildUnitLessons(units: Unit[], ids: IdPlan, firstUnitNumber = 1, tests: Record<number, CourseTest[]> = {}) {
  const courseId = id(ids.course);
  const makeLesson = (key: number, title: LocalText, goal: LocalText, minutes: number, body: (locale: Locale) => string, activities: TaskDraft[]): SeedLesson => {
    const lessonId = id(ids.lessonBase + key);
    return {
      id: lessonId, course_id: courseId, sort: 0, minutes,
      title: title.ru, title_kk: title.kk, title_en: title.en,
      summary: goal.ru, summary_kk: goal.kk, summary_en: goal.en,
      is_free: false, is_published: true,
      materials: { lesson_id: lessonId, video_url: "", body: body("ru"), body_kk: body("kk"), body_en: body("en") },
      tasks: activities.map((activity, index) => ({
        ...activity, id: id(ids.taskBase + key * 10 + index + 1), lesson_id: lessonId, sort: index + 1,
      })),
    };
  };

  const makeTest = (test: CourseTest): SeedLesson =>
    makeLesson(test.key, english(test.title), english(test.goal), test.minutes,
      (locale) => [`## ${testLabels.intro[locale]}`, test.intro].join("\n\n"),
      [
        ...test.parts.map((part) => task("quiz", english(part.title), english(part.prompt), {
          ...questions(part.questions),
          ...(part.passage ? { passage: part.passage } : {}),
          ...(part.audio ? { audio: `/audio/tests/${part.audio.file}.mp3`, script: part.audio.script } : {}),
          report: true,
        })),
        ...(test.writing ? [task("writing", testLabels.writing, english(test.writing.prompt), {
          min_words: test.writing.min, max_words: test.writing.max, checklist: test.writing.checklist,
        })] : []),
      ],
    );

  let next = 1;
  const blocks: UnitBlock[] = units.map((unit, unitIndex) => {
    const number = firstUnitNumber + unitIndex;
    const first = next;
    const review = unit.lessons.length + 1;
    const extra = unit.extraKeys ?? [];
    const sequential = unit.lessons.length - extra.length;
    // Lessons take the next free keys; lessons added later take their extra keys; the review takes the key after the sequential ones.
    const keyOf = (index: number) => index < sequential ? first + index : extra[index - sequential];
    next += sequential + 1;
    const unitLessons = [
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
        if (item.listening) activities.push(task("quiz", labels.listening, labels.listeningPrompt, {
          ...questions(item.listening.questions), audio: `/audio/tests/${item.listening.audio.file}.mp3`, script: item.listening.audio.script,
        }));
        return makeLesson(keyOf(index), numberedTitle(`${number}.${index + 1}`, item.title), item.goal, item.intro ? 45 : 25,
          (locale) => [
            ...(item.intro ?? []).flatMap((section) => [`## ${section.heading[locale]}`, section.text[locale]]),
            `## ${labels.model[locale]}`, cases(item.model),
            `## ${labels.language[locale]}`, item.rule[locale],
            `## ${labels.practice[locale]}`, item.tryIt[locale],
          ].join("\n\n"),
          activities,
        );
      }),
      makeLesson(first + sequential, numberedTitle(`${number}.${review}`, labels.review), unit.outcome, 30,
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
    return { lessons: [...unitLessons, ...(tests[number] ?? []).map(makeTest)] };
  });

  // Lessons are numbered in the order students meet them; the first one is free.
  const lessons = blocks.flatMap((block) => block.lessons);
  lessons.forEach((lesson, index) => {
    lesson.sort = index + 1;
    lesson.is_free = index === 0;
  });
  const sections = blocks.map((block, index) => {
    const number = firstUnitNumber + index;
    const unit = units[index];
    return {
      title: localized(`Unit ${number} · ${unit.title.en}`, `${number}-бөлім · ${unit.title.kk}`, `Раздел ${number} · ${unit.title.ru}`),
      lessonIds: new Set(block.lessons.map((lesson) => lesson.id)),
    };
  });
  return { lessons, sections };
}

const elementary = buildUnitLessons(elementaryA2Units, { course: 500, lessonBase: 3000, taskBase: 300000 }, 1, elementaryTests);
const lessons = elementary.lessons;

export const elementaryA2Course: SeedCourse = {
  id: id(500),
  slug: ELEMENTARY_A2_SLUG,
  title: "Elementary English",
  title_kk: "Elementary English",
  title_en: "Elementary English",
  subtitle: "Английский для повседневных ситуаций · Разделы 1–12",
  subtitle_kk: "Күнделікті өмірге арналған ағылшын тілі · 1–12-бөлім",
  subtitle_en: "English for everyday situations · Units 1–12",
  description: "Научитесь знакомиться, рассказывать о привычках, общаться на работе и учёбе, описывать дом и город, рассказывать о поездках, досуге и событиях жизни и заказывать еду. В каждом разделе есть разговорная практика и итоговое задание.",
  description_kk: "Танысуды, күн тәртібі туралы айтуды, жұмыс пен оқу жайлы сөйлесуді, үй мен қаланы сипаттауды, сапарды, бос уақыт пен өмір оқиғаларын әңгімелеуді және тағамға тапсырыс беруді үйренесіз. Әр бөлімде айтылым жаттығуы мен қорытынды тапсырма бар.",
  description_en: "Introduce yourself, describe your routines, talk about work and study, describe your home and town, tell travel stories, talk about entertainment and life stories, order food, shop for clothes, plan a day outdoors, talk about health and sport, and make plans and predictions. Each unit includes speaking practice and a checkpoint, with progress, skills, mid-course and end-of-course tests.",
  level: "A2", category: "general", glyph: "general",
  cover_url: "/images/english-city/elementary-a2.webp", is_published: true, sort: 25, lessons,
};

export const elementaryA2Sections = elementary.sections;

// The American edition's Units 7 and 8, moved out of Elementary English when it switched to the British Units 7 and 8.
export const AMERICAN_SLUG = "american-english-a2";
const americanUnits = [clothesAndShoppingUnit, outdoorsUnit];
const american = buildUnitLessons(americanUnits, { course: 600, lessonBase: 3600, taskBase: 360000 }, 7);
const americanLessons = american.lessons;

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
export const courseUnitSections: Record<string, typeof elementaryA2Sections> = {
  [ELEMENTARY_A2_SLUG]: elementaryA2Sections,
  [AMERICAN_SLUG]: american.sections,
};
