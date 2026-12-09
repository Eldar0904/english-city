import { describe, expect, it } from "vitest";
import { clipUrl } from "../lib/audio";
import { clipKey } from "../lib/clipKey";
import { seedCourses, seedPlans } from "../data/seed";
import { signupPasswordIsValid } from "../lib/password";
import { createDemoBackend } from "../lib/demoBackend";
import { renderToStaticMarkup } from "react-dom/server";
import { AMERICAN_SLUG, americanCourse, courseUnitSections, elementaryA2Course, elementaryA2Sections } from "../data/elementaryA2";
import { RichText } from "../lib/richtext";

/** An Elementary lesson's id key: unit lessons 1, 2, 3 …, tests 300 and up. */
const lessonKey = (lesson: { id: string }) => Number(lesson.id.slice(-12)) - 3000;
/** The lessons of one Elementary unit, without the tests that follow it. */
const unitLessons = (unit: number) => elementaryA2Course.lessons.filter((lesson) =>
  elementaryA2Sections[unit - 1].lessonIds.has(lesson.id) && lessonKey(lesson) < 300);

describe("pre-intermediate content", () => {
  it("publishes 18 ordered lessons with valid task relationships", () => {
    const course = seedCourses.find(c => c.slug === "everyday-english-b1")!;
    expect(course.title).toBe("Pre-Intermediate Course");
    const lessons = course.lessons.filter(l => l.is_published);
    expect(lessons).toHaveLength(18);
    expect(lessons.map(l => l.sort)).toEqual(Array.from({length:18},(_,i)=>i+1));
    const ids = lessons.flatMap(l => [l.id,...l.tasks.map(t=>t.id)]);
    expect(new Set(ids).size).toBe(ids.length);
    for (const lesson of lessons) {
      expect(lesson.materials.lesson_id).toBe(lesson.id);
      expect(lesson.tasks.length).toBeGreaterThan(0);
      for (const task of lesson.tasks) {
        expect(task.lesson_id).toBe(lesson.id);
        if (task.kind === "vocabulary") expect(task.data.words).toHaveLength(12);
        for (const q of task.data.questions ?? []) expect(q.correct).toBeLessThan(q.options.length);
      }
    }
    expect(lessons.filter(l=>l.tasks.some(t=>t.kind==='quiz'))).toHaveLength(3);
    expect(seedPlans[0].price).toBe(7700);
  });
  it.each([['123',false],['1234',true],['abcdefgh',true],['abcdefghi',false],['!!!!',true]])("validates length without complexity: %s",(password,valid)=>{
    expect(signupPasswordIsValid(password)).toBe(valid);
  });
  it("registers with email/password and preserves the account through the demo upgrade", async () => {
    localStorage.clear();
    const api = createDemoBackend();
    await api.signUp({email:'learner@example.com',password:'1234',full_name:'',phone:''});
    const user = await api.currentUserId();
    const stored = JSON.parse(localStorage.getItem('ec-demo-db')!);
    stored.version = 5;
    const newIds = new Set<string>();
    // Simulate the previous store with the new course lessons absent.
    const courseId = seedCourses.find(c=>c.slug==='everyday-english-b1')!.id;
    for (const lesson of seedCourses.find(c=>c.id===courseId)!.lessons.filter(l=>l.is_published)) newIds.add(lesson.id);
    stored.lessons = stored.lessons.filter((l: {id:string})=>!newIds.has(l.id));
    stored.materials = stored.materials.filter((m: {lesson_id:string})=>!newIds.has(m.lesson_id));
    stored.tasks = stored.tasks.filter((t: {lesson_id:string})=>!newIds.has(t.lesson_id));
    localStorage.setItem('ec-demo-db',JSON.stringify(stored));
    const upgraded = createDemoBackend();
    expect(await upgraded.currentUserId()).toBe(user);
    expect((await upgraded.getCourse('everyday-english-b1'))!.lessons).toHaveLength(18);
    await upgraded.signOut();
    await upgraded.signIn('learner@example.com','1234');
    expect(await upgraded.currentUserId()).toBe(user);
    const updated = JSON.parse(localStorage.getItem('ec-demo-db')!);
    expect(updated.payments).toEqual(stored.payments);
    expect(updated.submissions).toEqual(stored.submissions);
    expect(updated.version).toBe(19);
  });
});

describe("Elementary A2", () => {
  it("extends v7 stores without changing existing lessons, submissions, or progress", async () => {
    localStorage.clear();
    const api = createDemoBackend();
    await api.signUp({ email: "units7@example.com", password: "abcd12", full_name: "Learner", phone: "" });
    const user = (await api.currentUserId())!;
    await api.completeLesson(user, elementaryA2Course.lessons[0].id);
    const stored = JSON.parse(localStorage.getItem("ec-demo-db")!);
    const newIds = new Set(elementaryA2Course.lessons.filter((lesson) => lessonKey(lesson) >= 25).map((lesson) => lesson.id));
    stored.version = 7;
    stored.lessons = stored.lessons.filter((lesson: { id: string }) => !newIds.has(lesson.id));
    stored.materials = stored.materials.filter((material: { lesson_id: string }) => !newIds.has(material.lesson_id));
    stored.tasks = stored.tasks.filter((task: { lesson_id: string }) => !newIds.has(task.lesson_id));
    const oldLesson = stored.lessons.find((lesson: { id: string }) => lesson.id === elementaryA2Course.lessons[0].id);
    oldLesson.title = "Teacher-edited title";
    localStorage.setItem("ec-demo-db", JSON.stringify(stored));
    const upgraded = createDemoBackend();
    const lessons = (await upgraded.getCourse("elementary-a2"))!.lessons;
    expect(lessons).toHaveLength(74);
    expect(lessons[0].title).toBe("Teacher-edited title");
    expect(await upgraded.currentUserId()).toBe(user);
    expect((await upgraded.getProgress(user)).completed).toContain(lessons[0].id);
    const result = JSON.parse(localStorage.getItem("ec-demo-db")!);
    expect(result.submissions).toEqual(stored.submissions);
    expect(result.payments).toEqual(stored.payments);
    expect(result.results).toEqual(stored.results);
    expect(result.version).toBe(19);
    createDemoBackend();
    expect((await upgraded.getCourse("elementary-a2"))!.lessons).toHaveLength(74);
  });
  it("adds eight units and keeps a single free lesson with all activities", async () => {
    localStorage.clear();
    const api = createDemoBackend();
    const { lessons } = (await api.getCourse(elementaryA2Course.slug))!;
    expect(lessons).toHaveLength(74);
    expect(elementaryA2Sections.map((unit) => unit.lessonIds.size)).toEqual([5, 5, 6, 6, 6, 8, 5, 6, 7, 6, 6, 8]);
    expect(lessons.filter((lesson) => lesson.is_free).map((lesson) => lesson.sort)).toEqual([1]);
    const trial = (await api.getLesson(lessons[0].id))!;
    expect(trial.materials?.body_kk).toContain("Үлгіні оқыңыз");
    expect(trial.tasks.map((task) => task.kind)).toEqual(["vocabulary", "pronunciation", "quiz"]);
    expect((await api.getLesson(lessons[1].id))?.materials).toBeNull();
    expect(elementaryA2Course.lessons.filter((lesson) =>
      lesson.tasks.some((task) => task.kind === "writing"),
    )).toHaveLength(27);
    const allIds = seedCourses.flatMap((course) => [course.id, ...course.lessons.flatMap((lesson) => [lesson.id, ...lesson.tasks.map((task) => task.id)])]);
    expect(new Set(allIds).size).toBe(allIds.length);
  });

  it("upgrades a v6 demo account without resetting its previously saved work", async () => {
    localStorage.clear();
    const existing = createDemoBackend();
    await existing.signUp({ email: "existing@example.com", password: "p6xr", full_name: "", phone: "" });
    const user = (await existing.currentUserId())!;
    const course = (await existing.getCourse("first-steps-a1"))!;
    await existing.completeLesson(user, course.lessons[0].id);

    const stored = JSON.parse(localStorage.getItem("ec-demo-db")!);
    const newIds = new Set(elementaryA2Course.lessons.map((lesson) => lesson.id));
    stored.version = 6;
    stored.courses = stored.courses.filter((course: { id: string }) => course.id !== elementaryA2Course.id);
    stored.lessons = stored.lessons.filter((lesson: { id: string }) => !newIds.has(lesson.id));
    stored.materials = stored.materials.filter((material: { lesson_id: string }) => !newIds.has(material.lesson_id));
    stored.tasks = stored.tasks.filter((task: { lesson_id: string }) => !newIds.has(task.lesson_id));
    localStorage.setItem("ec-demo-db", JSON.stringify(stored));

    const upgraded = createDemoBackend();
    expect(await upgraded.currentUserId()).toBe(user);
    expect((await upgraded.getProgress(user)).completed).toContain(course.lessons[0].id);
    expect((await upgraded.getCourse(elementaryA2Course.slug))?.lessons).toHaveLength(74);
  });
});

describe("British Unit 7 and the American course", () => {
  const unit7 = unitLessons(7);

  it("teaches Travel and transport in Elementary Unit 7, with lesson 7.2 on the past simple negative", () => {
    expect(courseUnitSections[elementaryA2Course.slug][6].title.en).toBe("Unit 7 · Travel and transport");
    expect(unit7.map((lesson) => lesson.title_en)).toEqual([
      "7.1 Getting there", "7.2 It wasn't a quiet holiday", "7.3 Checking in and out", "7.4 Review and use it",
    ]);
    const lesson = unit7[1];
    expect(lesson.tasks.map((task) => [task.kind, task.title_en])).toEqual([
      ["vocabulary", "Key words"], ["quiz", "Reading check"], ["quiz", "Quick check"], ["pronunciation", "Listen and speak"], ["writing", "Put it into writing"],
    ]);
    for (const body of [lesson.materials.body, lesson.materials.body_kk, lesson.materials.body_en]) {
      expect(body).toContain("https://www.newsinlevels.com/products/too-many-tourists-in-norway-level-1/");
      expect(body).toContain("**didn't enjoy**");
    }
  });

  it("moves Clothes and shopping to a separate American English course", () => {
    expect(americanCourse.slug).toBe(AMERICAN_SLUG);
    expect(americanCourse.lessons.map((lesson) => lesson.title_en)).toEqual([
      "7.1 What are they wearing?", "7.2 Usually and today", "7.3 Finding the right size", "7.4 Review and use it",
      "8.1 Which place is quieter?", "8.2 The best day to go", "8.3 Shall we go outdoors?", "8.4 Review and use it",
    ]);
    expect(courseUnitSections[AMERICAN_SLUG].map((unit) => unit.title.en)).toEqual(["Unit 7 · Clothes and shopping", "Unit 8 · Outdoor places and plans"]);
    expect(elementaryA2Course.lessons.some((lesson) => lesson.title_en.includes("What are they wearing?"))).toBe(false);
  });

  it("upgrades a v8 store: replaces Unit 7, adds the American course, and keeps saved work", async () => {
    localStorage.clear();
    const api = createDemoBackend({ classMode: true });
    const user = (await api.currentUserId())!;
    await api.completeLesson(user, unit7[0].id);
    const stored = JSON.parse(localStorage.getItem("ec-demo-db")!);
    const old = (title: string) => ({ ...stored.lessons.find((lesson: { id: string }) => lesson.id === unit7[0].id), title, title_en: "7.1 What are they wearing?" });
    stored.version = 8;
    stored.courses = stored.courses.filter((course: { id: string }) => course.id !== americanCourse.id);
    const americanIds = new Set(americanCourse.lessons.map((lesson) => lesson.id));
    stored.lessons = stored.lessons.filter((lesson: { id: string }) => !americanIds.has(lesson.id))
      .map((lesson: { id: string }) => lesson.id === unit7[0].id ? old("7.1 Во что они одеты?") : lesson);
    stored.tasks = stored.tasks.filter((task: { lesson_id: string }) => !americanIds.has(task.lesson_id));
    stored.materials = stored.materials.filter((material: { lesson_id: string }) => !americanIds.has(material.lesson_id));
    localStorage.setItem("ec-demo-db", JSON.stringify(stored));

    const upgraded = createDemoBackend({ classMode: true });
    const elementary = (await upgraded.getCourse(elementaryA2Course.slug))!;
    expect(elementary.lessons).toHaveLength(74);
    expect(elementary.lessons[unit7[0].sort - 1].title_en).toBe("7.1 Getting there");
    expect((await upgraded.getLesson(unit7[1].id))!.tasks).toHaveLength(5);
    expect((await upgraded.getCourse(AMERICAN_SLUG))!.lessons).toHaveLength(8);
    expect((await upgraded.getProgress(user)).completed).toContain(unit7[0].id);
    expect(JSON.parse(localStorage.getItem("ec-demo-db")!).version).toBe(19);
  });

  it("renders https links in lesson text and leaves other links as text", () => {
    const html = renderToStaticMarkup(RichText({ text: "Read [Level 1](https://example.com/a) or [this](javascript:alert(1))." }));
    expect(html).toContain('<a href="https://example.com/a" target="_blank" rel="noopener noreferrer">Level 1</a>');
    expect(html).not.toContain("javascript:alert(1)\"");
    expect(html).toContain("[this](javascript:alert(1))");
  });
});

describe("British Unit 8", () => {
  const unit8 = unitLessons(8);

  it("teaches Food and drink in four lessons and a review, all in English", () => {
    expect(courseUnitSections[elementaryA2Course.slug][7].title.en).toBe("Unit 8 · Food and drink");
    expect(unit8.map((lesson) => lesson.title_en)).toEqual([
      "8.1 I'm hungry!", "8.2 What we eat", "8.3 Yes, chef!", "8.4 Ordering in a restaurant", "8.5 Review and use it",
    ]);
    expect(unit8[1].tasks.map((task) => task.title_en)).toEqual(["Key words", "Reading check", "Quick check", "Listen and speak", "Put it into writing"]);
    expect(unit8[1].materials.body_en).toContain("Breakfast around the world");
    expect(unit8[4].tasks.map((task) => task.kind)).toEqual(["quiz", "writing"]);
    expect(elementaryA2Course.lessons.some((lesson) => lesson.title_en.includes("Which place is quieter?"))).toBe(false);
  });

  it("upgrades a v9 store: replaces Unit 8, moves the outdoors unit, and keeps saved work", async () => {
    localStorage.clear();
    const api = createDemoBackend({ classMode: true });
    const user = (await api.currentUserId())!;
    await api.completeLesson(user, unit8[0].id);
    const stored = JSON.parse(localStorage.getItem("ec-demo-db")!);
    stored.version = 9;
    const added = new Set([unit8[4].id, ...elementaryA2Course.lessons.filter((lesson) => lessonKey(lesson) >= 34).map((lesson) => lesson.id), ...americanCourse.lessons.filter((lesson) => lesson.sort > 4).map((lesson) => lesson.id)]);
    stored.lessons = stored.lessons.filter((lesson: { id: string }) => !added.has(lesson.id))
      .map((lesson: { id: string }) => lesson.id === unit8[0].id ? { ...lesson, title_en: "8.1 Which place is quieter?" } : lesson);
    stored.materials = stored.materials.filter((material: { lesson_id: string }) => !added.has(material.lesson_id));
    stored.tasks = stored.tasks.filter((task: { lesson_id: string }) => !added.has(task.lesson_id));
    localStorage.setItem("ec-demo-db", JSON.stringify(stored));

    const upgraded = createDemoBackend({ classMode: true });
    const lessons = (await upgraded.getCourse(elementaryA2Course.slug))!.lessons;
    expect(lessons).toHaveLength(74);
    expect(lessons[unit8[0].sort - 1].title_en).toBe("8.1 I'm hungry!");
    expect((await upgraded.getCourse(AMERICAN_SLUG))!.lessons).toHaveLength(8);
    expect((await upgraded.getProgress(user)).completed).toContain(unit8[0].id);
    expect(JSON.parse(localStorage.getItem("ec-demo-db")!).version).toBe(19);
  });
});

describe("British Unit 9", () => {
  const unit9 = unitLessons(9);

  it("teaches Shopping in four lessons and a review, all in English", () => {
    expect(courseUnitSections[elementaryA2Course.slug][8].title.en).toBe("Unit 9 · Shopping");
    expect(unit9.map((lesson) => lesson.title_en)).toEqual([
      "9.1 People watching", "9.2 Job swap", "9.3 Shop till you drop", "9.4 Shopping for clothes", "9.5 Review and use it",
    ]);
    expect(unit9[1].tasks.map((task) => task.title_en)).toEqual(["Key words", "Reading check", "Quick check", "Listen and speak", "Put it into writing"]);
    expect(unit9[1].materials.body_en).toContain("Job Swap Week");
    expect(elementaryA2Course.subtitle_en).toBe("English for everyday situations · Units 1–12");
  });

  it("upgrades a v10 store by adding Unit 9 and keeping saved work", async () => {
    localStorage.clear();
    const api = createDemoBackend({ classMode: true });
    const user = (await api.currentUserId())!;
    await api.completeLesson(user, elementaryA2Course.lessons[0].id);
    const stored = JSON.parse(localStorage.getItem("ec-demo-db")!);
    const added = new Set(elementaryA2Course.lessons.filter((lesson) => lessonKey(lesson) >= 34).map((lesson) => lesson.id));
    stored.version = 10;
    stored.lessons = stored.lessons.filter((lesson: { id: string }) => !added.has(lesson.id));
    stored.materials = stored.materials.filter((material: { lesson_id: string }) => !added.has(material.lesson_id));
    stored.tasks = stored.tasks.filter((task: { lesson_id: string }) => !added.has(task.lesson_id));
    localStorage.setItem("ec-demo-db", JSON.stringify(stored));

    const upgraded = createDemoBackend({ classMode: true });
    const course = (await upgraded.getCourse(elementaryA2Course.slug))!;
    expect(course.lessons).toHaveLength(74);
    expect(course.course.subtitle_en).toContain("Units 1–12");
    expect((await upgraded.getProgress(user)).completed).toContain(elementaryA2Course.lessons[0].id);
    expect(JSON.parse(localStorage.getItem("ec-demo-db")!).version).toBe(19);
  });
});

describe("British Unit 10", () => {
  const unit10 = unitLessons(10);

  it("teaches The great outdoors in four lessons and a review, all in English", () => {
    expect(courseUnitSections[elementaryA2Course.slug][9].title.en).toBe("Unit 10 · The great outdoors");
    expect(unit10.map((lesson) => lesson.title_en)).toEqual([
      "10.1 The right location", "10.2 Where on Earth?", "10.3 Survival", "10.4 Invitations", "10.5 Review and use it",
    ]);
    expect(unit10[1].tasks.map((task) => task.title_en)).toEqual(["Key words", "Reading check", "Quick check", "Listen and speak", "Put it into writing"]);
    expect(unit10[1].materials.body_en).toContain("Three extreme places");
  });

  it("upgrades a v11 store by adding Unit 10 and keeping saved work", async () => {
    localStorage.clear();
    const api = createDemoBackend({ classMode: true });
    const user = (await api.currentUserId())!;
    await api.completeLesson(user, elementaryA2Course.lessons[33].id);
    const stored = JSON.parse(localStorage.getItem("ec-demo-db")!);
    const added = new Set(unit10.map((lesson) => lesson.id));
    stored.version = 11;
    stored.lessons = stored.lessons.filter((lesson: { id: string }) => !added.has(lesson.id));
    stored.materials = stored.materials.filter((material: { lesson_id: string }) => !added.has(material.lesson_id));
    stored.tasks = stored.tasks.filter((task: { lesson_id: string }) => !added.has(task.lesson_id));
    localStorage.setItem("ec-demo-db", JSON.stringify(stored));

    const upgraded = createDemoBackend({ classMode: true });
    const course = (await upgraded.getCourse(elementaryA2Course.slug))!;
    expect(course.lessons).toHaveLength(74);
    expect(course.lessons[unit10[0].sort - 1].title_en).toBe("10.1 The right location");
    expect((await upgraded.getProgress(user)).completed).toContain(elementaryA2Course.lessons[33].id);
    expect(JSON.parse(localStorage.getItem("ec-demo-db")!).version).toBe(19);
  });
});

// The recorded audio files in public/audio, as the paths the site requests.
const audioFiles = new Set(Object.keys(import.meta.glob("/public/audio/**/*.mp3")).map((path) => path.replace("/public", "")));
const existsSync = (path: string) => audioFiles.has(path.replace(/^public/, ""));

describe("Elementary tests", () => {
  const tests = elementaryA2Course.lessons.filter((lesson) => lessonKey(lesson) >= 300);

  it("places a progress test after every unit, skills tests after Units 3, 6 and 9, and the mid-course test after Unit 6", () => {
    expect(tests.map((lesson) => lesson.title_en)).toEqual([
      "Progress test 1", "Progress test 2", "Progress test 3", "Skills test · Units 1–3",
      "Progress test 4", "Progress test 5", "Progress test 6", "Skills test · Units 4–6", "Mid-course test · Units 1–6",
      "Progress test 7", "Progress test 8", "Progress test 9", "Skills test · Units 7–9", "Progress test 10", "Progress test 11", "Progress test 12", "Skills test · Units 10–12", "End-of-course test · Units 1–12",
    ]);
    expect(elementaryA2Course.lessons.map((lesson) => lesson.sort)).toEqual(Array.from({ length: 74 }, (_, i) => i + 1));
    const order = elementaryA2Course.lessons.map((lesson) => lesson.title_en);
    expect(order.indexOf("Progress test 3")).toBe(order.indexOf("3.4 Review and use it") + 1);
    expect(order.indexOf("Mid-course test · Units 1–6")).toBe(order.indexOf("7.1 Getting there") - 1);
    for (const unit of [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12]) {
      const ids = elementaryA2Sections[unit - 1].lessonIds;
      expect(tests.some((lesson) => ids.has(lesson.id) && lesson.title_en === `Progress test ${unit}`)).toBe(true);
    }
  });

  it("keeps the ids of the unit lessons, so saved progress stays attached", () => {
    const units = elementaryA2Course.lessons.filter((lesson) => lessonKey(lesson) < 300);
    // Units 4, 5 and 6 got a fourth lesson after Units 7–12 were published, so they take keys 56, 55 and 54 and later keys stay the same.
    expect(units.map(lessonKey)).toEqual([...Array.from({ length: 15 }, (_, i) => i + 1), 56, 16, 17, 18, 19, 55, 20, 21, 22, 23, 54, ...Array.from({ length: 30 }, (_, i) => i + 24)]);
    expect(units[0].tasks[0].id).toBe("00000000-0000-4000-8000-000000300011");
  });

  it("marks every test question automatically and lets students send the score", () => {
    for (const lesson of tests) {
      for (const task of lesson.tasks.filter((item) => item.kind === "quiz")) {
        expect(task.data.report).toBe(true);
        for (const question of task.data.questions ?? []) {
          expect(question.options).toHaveLength(3);
          expect(new Set(question.options).size).toBe(3);
          expect(question.correct).toBeLessThan(3);
        }
      }
    }
    const progress = tests.filter((lesson) => lesson.title_en.startsWith("Progress"));
    for (const lesson of progress) expect(lesson.tasks.map((task) => task.data.questions?.length)).toEqual([10, 10]);
    const answers = progress.flatMap((lesson) => lesson.tasks.flatMap((task) => task.data.questions!.map((question) => question.correct)));
    for (const position of [0, 1, 2]) expect(answers.filter((answer) => answer === position).length).toBeGreaterThan(40);
  });

  it("gives each skills test a reading text, a recording with a transcript, and writing for the teacher", () => {
    for (const lesson of tests.filter((item) => item.title_en.startsWith("Skills"))) {
      const [reading, listening, writing] = lesson.tasks;
      expect(reading.data.passage).toBeTruthy();
      expect(listening.data.audio).toMatch(/^\/audio\/tests\/[a-z0-9-]+\.mp3$/);
      expect(listening.data.script).toContain(":");
      expect(writing.kind).toBe("writing");
    }
  });

  it("has a recorded file for every test recording and every word and phrase", () => {
    const audio = elementaryA2Course.lessons.flatMap((lesson) => lesson.tasks.flatMap((task) => task.data.audio ? [task.data.audio] : []));
    expect(audio).toHaveLength(11);
    for (const path of audio) expect(existsSync(`public${path}`)).toBe(true);
    const texts = seedCourses.flatMap((course) => course.lessons.flatMap((lesson) => lesson.tasks.flatMap((task) => [
      ...(task.data.words ?? []).map((word) => word.term), ...(task.data.phrases ?? []).map((phrase) => phrase.text),
    ])));
    for (const text of texts) {
      const url = clipUrl(text);
      expect(url, text).not.toBeNull();
      expect(existsSync(`public${url}`), text).toBe(true);
    }
    expect(clipKey("  Hello   there ")).toBe(clipKey("Hello there"));
  });

  it("upgrades a v12 store: moves lessons into their new places, adds the tests, and keeps saved work", async () => {
    localStorage.clear();
    const api = createDemoBackend({ classMode: true });
    const user = (await api.currentUserId())!;
    const unit5 = unitLessons(5);
    await api.completeLesson(user, unit5[0].id);
    const stored = JSON.parse(localStorage.getItem("ec-demo-db")!);
    const testIds = new Set(tests.map((lesson) => lesson.id));
    stored.version = 12;
    stored.lessons = stored.lessons.filter((lesson: { id: string }) => !testIds.has(lesson.id))
      .map((lesson: { id: string; course_id: string; sort: number }) => lesson.course_id === elementaryA2Course.id ? { ...lesson, sort: lessonKey(lesson) } : lesson);
    stored.materials = stored.materials.filter((material: { lesson_id: string }) => !testIds.has(material.lesson_id));
    stored.tasks = stored.tasks.filter((task: { lesson_id: string }) => !testIds.has(task.lesson_id));
    localStorage.setItem("ec-demo-db", JSON.stringify(stored));

    const upgraded = createDemoBackend({ classMode: true });
    const course = (await upgraded.getCourse(elementaryA2Course.slug))!;
    expect(course.lessons.map((lesson) => lesson.title_en)).toEqual(elementaryA2Course.lessons.map((lesson) => lesson.title_en));
    expect((await upgraded.getProgress(user)).completed).toContain(unit5[0].id);
    const midCourse = (await upgraded.getLesson(tests.find((lesson) => lesson.title_en.startsWith("Mid-course"))!.id))!;
    expect(midCourse.tasks.map((task) => task.title_en)).toEqual(["Grammar", "Vocabulary", "Reading", "Listening 1", "Listening 2", "Writing"]);
    expect(JSON.parse(localStorage.getItem("ec-demo-db")!).version).toBe(19);
  });
});

describe("British Unit 11", () => {
  const unit11 = unitLessons(11);

  it("teaches The body in four lessons and a review, followed by Progress test 11", () => {
    expect(courseUnitSections[elementaryA2Course.slug][10].title.en).toBe("Unit 11 · The body");
    expect(unit11.map((lesson) => lesson.title_en)).toEqual([
      "11.1 Healthy body, healthy mind", "11.2 Have you ever …?", "11.3 Sporting life", "11.4 At the doctor's", "11.5 Review and use it",
    ]);
    expect(unit11[1].tasks.map((task) => task.title_en)).toEqual(["Key words", "Reading check", "Quick check", "Listen and speak", "Put it into writing"]);
    expect(unit11[1].materials.body_en).toContain("Never too late");
    const order = elementaryA2Course.lessons.map((lesson) => lesson.title_en);
    expect(order.indexOf("Progress test 11")).toBe(order.indexOf("11.5 Review and use it") + 1);
  });

  it("upgrades a v13 store by adding Unit 11 and its test and keeping saved work", async () => {
    localStorage.clear();
    const api = createDemoBackend({ classMode: true });
    const user = (await api.currentUserId())!;
    await api.completeLesson(user, unitLessons(10)[0].id);
    const stored = JSON.parse(localStorage.getItem("ec-demo-db")!);
    const added = new Set([...unit11.map((lesson) => lesson.id), elementaryA2Course.lessons.at(-1)!.id]);
    stored.version = 13;
    stored.lessons = stored.lessons.filter((lesson: { id: string }) => !added.has(lesson.id));
    stored.materials = stored.materials.filter((material: { lesson_id: string }) => !added.has(material.lesson_id));
    stored.tasks = stored.tasks.filter((task: { lesson_id: string }) => !added.has(task.lesson_id));
    stored.courses = stored.courses.map((course: { id: string }) => course.id === elementaryA2Course.id ? { ...course, subtitle_en: "English for everyday situations · Units 1–10" } : course);
    localStorage.setItem("ec-demo-db", JSON.stringify(stored));

    const upgraded = createDemoBackend({ classMode: true });
    const course = (await upgraded.getCourse(elementaryA2Course.slug))!;
    expect(course.lessons.map((lesson) => lesson.title_en)).toEqual(elementaryA2Course.lessons.map((lesson) => lesson.title_en));
    expect(course.course.subtitle_en).toContain("Units 1–12");
    expect((await upgraded.getProgress(user)).completed).toContain(unitLessons(10)[0].id);
    expect(JSON.parse(localStorage.getItem("ec-demo-db")!).version).toBe(19);
  });
});

describe("British Unit 12", () => {
  const unit12 = unitLessons(12);

  it("teaches Modern lives in four lessons and a review, then the last tests of the course", () => {
    expect(courseUnitSections[elementaryA2Course.slug][11].title.en).toBe("Unit 12 · Modern lives");
    expect(unit12.map((lesson) => lesson.title_en)).toEqual([
      "12.1 Plans for the future", "12.2 The world in 2050", "12.3 Life online", "12.4 Let's meet up", "12.5 Review and use it",
    ]);
    expect(unit12[1].tasks.map((task) => task.title_en)).toEqual(["Key words", "Reading check", "Quick check", "Listen and speak", "Put it into writing"]);
    expect(unit12[1].materials.body_en).toContain("Life in 2050");
    expect(elementaryA2Course.lessons.slice(-3).map((lesson) => lesson.title_en)).toEqual([
      "Progress test 12", "Skills test · Units 10–12", "End-of-course test · Units 1–12",
    ]);
    const end = elementaryA2Course.lessons.at(-1)!;
    expect(end.tasks.map((task) => task.title_en)).toEqual(["Grammar", "Vocabulary", "Reading", "Listening 1", "Listening 2", "Writing"]);
  });

  it("upgrades a v14 store by adding Unit 12 and its tests and keeping saved work", async () => {
    localStorage.clear();
    const api = createDemoBackend({ classMode: true });
    const user = (await api.currentUserId())!;
    await api.completeLesson(user, unitLessons(11)[0].id);
    const stored = JSON.parse(localStorage.getItem("ec-demo-db")!);
    const added = new Set([...unit12.map((lesson) => lesson.id), ...elementaryA2Course.lessons.slice(-3).map((lesson) => lesson.id)]);
    stored.version = 14;
    stored.lessons = stored.lessons.filter((lesson: { id: string }) => !added.has(lesson.id));
    stored.materials = stored.materials.filter((material: { lesson_id: string }) => !added.has(material.lesson_id));
    stored.tasks = stored.tasks.filter((task: { lesson_id: string }) => !added.has(task.lesson_id));
    localStorage.setItem("ec-demo-db", JSON.stringify(stored));

    const upgraded = createDemoBackend({ classMode: true });
    const course = (await upgraded.getCourse(elementaryA2Course.slug))!;
    expect(course.lessons.map((lesson) => lesson.title_en)).toEqual(elementaryA2Course.lessons.map((lesson) => lesson.title_en));
    expect(course.course.subtitle_en).toContain("Units 1–12");
    expect((await upgraded.getProgress(user)).completed).toContain(unitLessons(11)[0].id);
    expect(JSON.parse(localStorage.getItem("ec-demo-db")!).version).toBe(19);
  });
});

describe("British Unit 6", () => {
  const unit6 = unitLessons(6);

  it("teaches That's entertainment in four lessons and a review, and keeps the ids of the old Unit 6", () => {
    expect(courseUnitSections[elementaryA2Course.slug][5].title.en).toBe("Unit 6 · That's entertainment");
    expect(unit6.map((lesson) => lesson.title_en)).toEqual([
      "6.1 A night out", "6.2 Where were you last night?", "6.3 Life stories", "6.4 What's on tonight?", "6.5 Review and use it",
    ]);
    expect(unit6.map(lessonKey)).toEqual([21, 22, 23, 54, 24]);
    expect(unit6[2].tasks.map((task) => task.title_en)).toEqual(["Key words", "Reading check", "Quick check", "Listen and speak", "Put it into writing"]);
    expect(unit6[2].materials.body_en).toContain("A life in music");
    const all = JSON.stringify(elementaryA2Course.lessons.filter((lesson) => [21, 22, 23, 24, 54, 306, 322, 340].includes(lessonKey(lesson))));
    expect(all).not.toMatch(/recipe|tomato soup|bowl of soup/i);
  });

  it("upgrades a v15 store: replaces the old Unit 6 content, adds lesson 6.4, and keeps saved work", async () => {
    localStorage.clear();
    const api = createDemoBackend({ classMode: true });
    const user = (await api.currentUserId())!;
    await api.completeLesson(user, unit6[0].id);
    const stored = JSON.parse(localStorage.getItem("ec-demo-db")!);
    stored.version = 15;
    stored.lessons = stored.lessons.filter((lesson: { id: string }) => lesson.id !== unit6[3].id)
      .map((lesson: { id: string; title_en: string }) => lesson.id === unit6[0].id ? { ...lesson, title_en: "6.1 What’s in the kitchen?" } : lesson);
    stored.materials = stored.materials.filter((material: { lesson_id: string }) => material.lesson_id !== unit6[3].id);
    stored.tasks = stored.tasks.filter((task: { lesson_id: string }) => task.lesson_id !== unit6[3].id && task.lesson_id !== unit6[2].id);
    localStorage.setItem("ec-demo-db", JSON.stringify(stored));

    const upgraded = createDemoBackend({ classMode: true });
    const course = (await upgraded.getCourse(elementaryA2Course.slug))!;
    expect(course.lessons.map((lesson) => lesson.title_en)).toEqual(elementaryA2Course.lessons.map((lesson) => lesson.title_en));
    expect((await upgraded.getLesson(unit6[2].id))?.tasks).toHaveLength(5);
    expect((await upgraded.getProgress(user)).completed).toContain(unit6[0].id);
    expect(JSON.parse(localStorage.getItem("ec-demo-db")!).version).toBe(19);
  });
});

describe("British Unit 5", () => {
  const unit5 = unitLessons(5);

  it("teaches Places in four lessons and a review, keeps the old ids, and uses no past tense", () => {
    expect(courseUnitSections[elementaryA2Course.slug][4].title.en).toBe("Unit 5 · Places");
    expect(unit5.map((lesson) => lesson.title_en)).toEqual([
      "5.1 Home sweet home", "5.2 Around town", "5.3 Make yourself at home", "5.4 Can I use your Wi-Fi?", "5.5 Review and use it",
    ]);
    expect(unit5.map(lessonKey)).toEqual([17, 18, 19, 55, 20]);
    expect(unit5[2].tasks.map((task) => task.title_en)).toEqual(["Key words", "Reading check", "Quick check", "Listen and speak", "Put it into writing"]);
    expect(unit5[2].materials.body_en).toContain("Welcome to our flat");
    // The past simple starts in Unit 6.
    expect(JSON.stringify(unit5)).not.toMatch(/\b(was|were|went|did|didn’t|didn't)\b/);
  });

  it("upgrades a v16 store: replaces the old Unit 5 content, adds lesson 5.4, and keeps saved work", async () => {
    localStorage.clear();
    const api = createDemoBackend({ classMode: true });
    const user = (await api.currentUserId())!;
    await api.completeLesson(user, unit5[0].id);
    const stored = JSON.parse(localStorage.getItem("ec-demo-db")!);
    stored.version = 16;
    stored.lessons = stored.lessons.filter((lesson: { id: string }) => lesson.id !== unit5[3].id)
      .map((lesson: { id: string; title_en: string }) => lesson.id === unit5[0].id ? { ...lesson, title_en: "5.1 At the station yesterday" } : lesson);
    stored.materials = stored.materials.filter((material: { lesson_id: string }) => material.lesson_id !== unit5[3].id);
    stored.tasks = stored.tasks.filter((task: { lesson_id: string }) => task.lesson_id !== unit5[3].id && task.lesson_id !== unit5[2].id);
    localStorage.setItem("ec-demo-db", JSON.stringify(stored));

    const upgraded = createDemoBackend({ classMode: true });
    const course = (await upgraded.getCourse(elementaryA2Course.slug))!;
    expect(course.lessons.map((lesson) => lesson.title_en)).toEqual(elementaryA2Course.lessons.map((lesson) => lesson.title_en));
    expect((await upgraded.getLesson(unit5[2].id))?.tasks).toHaveLength(5);
    expect((await upgraded.getProgress(user)).completed).toContain(unit5[0].id);
    expect(JSON.parse(localStorage.getItem("ec-demo-db")!).version).toBe(19);
  });
});

describe("British Unit 4", () => {
  const unit4 = unitLessons(4);

  it("teaches Work and study in four lessons and a review, keeps the old ids, and uses only grammar taught so far", () => {
    expect(courseUnitSections[elementaryA2Course.slug][3].title.en).toBe("Unit 4 · Work and study");
    expect(unit4.map((lesson) => lesson.title_en)).toEqual([
      "4.1 What do you do?", "4.2 A day at work", "4.3 Back to school", "4.4 First day at work", "4.5 Review and use it",
    ]);
    expect(unit4.map(lessonKey)).toEqual([13, 14, 15, 56, 16]);
    expect(unit4[2].tasks.map((task) => task.title_en)).toEqual(["Key words", "Reading check", "Quick check", "Listen and speak", "Put it into writing"]);
    expect(unit4[2].materials.body_en).toContain("Aigerim");
    // can and there is/are come in Unit 5, the past simple in Unit 6.
    expect(JSON.stringify(unit4)).not.toMatch(/\b(can|can't|was|were|went|did|there is|there are)\b/i);
  });

  it("upgrades a v17 store: replaces the old Unit 4 content, adds lesson 4.4, and keeps saved work", async () => {
    localStorage.clear();
    const api = createDemoBackend({ classMode: true });
    const user = (await api.currentUserId())!;
    await api.completeLesson(user, unit4[0].id);
    const stored = JSON.parse(localStorage.getItem("ec-demo-db")!);
    stored.version = 17;
    stored.lessons = stored.lessons.filter((lesson: { id: string }) => lesson.id !== unit4[3].id)
      .map((lesson: { id: string; title_en: string }) => lesson.id === unit4[0].id ? { ...lesson, title_en: "4.1 A room to stay in" } : lesson);
    stored.materials = stored.materials.filter((material: { lesson_id: string }) => material.lesson_id !== unit4[3].id);
    stored.tasks = stored.tasks.filter((task: { lesson_id: string }) => task.lesson_id !== unit4[3].id && task.lesson_id !== unit4[2].id);
    localStorage.setItem("ec-demo-db", JSON.stringify(stored));

    const upgraded = createDemoBackend({ classMode: true });
    const course = (await upgraded.getCourse(elementaryA2Course.slug))!;
    expect(course.lessons.map((lesson) => lesson.title_en)).toEqual(elementaryA2Course.lessons.map((lesson) => lesson.title_en));
    expect((await upgraded.getLesson(unit4[2].id))?.tasks).toHaveLength(5);
    expect((await upgraded.getProgress(user)).completed).toContain(unit4[0].id);
    expect(JSON.parse(localStorage.getItem("ec-demo-db")!).version).toBe(19);
  });
});

describe("Unit 8 listening", () => {
  const unit8 = unitLessons(8);

  it("adds a recorded conversation with a transcript as the last task of 8.1, 8.3 and 8.4, keeping the other task ids", () => {
    for (const [index, file] of [[0, "lesson-8-1"], [2, "lesson-8-3"], [3, "lesson-8-4"]] as const) {
      const tasks = unit8[index].tasks;
      const listening = tasks.at(-1)!;
      expect(listening.title_en).toBe("Listen and answer");
      expect(listening.data.audio).toBe(`/audio/tests/${file}.mp3`);
      expect(listening.data.script).toContain(":");
      expect(tasks.slice(0, 3).map((task) => task.kind)).toEqual(["vocabulary", "pronunciation", "quiz"]);
      expect(listening.id.endsWith(String(3000 * 100 + lessonKey(unit8[index]) * 10 + tasks.length))).toBe(true);
    }
  });

  it("upgrades a v18 store by adding the listening tasks and keeping saved work", async () => {
    localStorage.clear();
    const api = createDemoBackend({ classMode: true });
    const user = (await api.currentUserId())!;
    await api.completeLesson(user, unit8[0].id);
    const stored = JSON.parse(localStorage.getItem("ec-demo-db")!);
    stored.version = 18;
    const added = new Set([unit8[0], unit8[2], unit8[3]].map((lesson) => lesson.tasks.at(-1)!.id));
    stored.tasks = stored.tasks.filter((task: { id: string }) => !added.has(task.id));
    localStorage.setItem("ec-demo-db", JSON.stringify(stored));

    const upgraded = createDemoBackend({ classMode: true });
    expect((await upgraded.getLesson(unit8[3].id))?.tasks.at(-1)?.title_en).toBe("Listen and answer");
    expect((await upgraded.getProgress(user)).completed).toContain(unit8[0].id);
    expect(JSON.parse(localStorage.getItem("ec-demo-db")!).version).toBe(19);
  });
});

describe("pre-intermediate support notes", () => {
  it("gives each language its own support notes", () => {
    const lessons = seedCourses.find(c => c.slug === "everyday-english-b1")!.lessons.filter(l => l.is_published);
    for (const { materials: m, tasks } of lessons) {
      expect(m.body_en).not.toMatch(/\p{Script=Cyrillic}/u);
      expect(m.body_kk).not.toContain("Russian support:");
      expect(m.body).not.toContain("Kazakh support:");
      for (const word of tasks.flatMap(t => t.data.words ?? [])) {
        expect(word.ru).not.toBe("");
        expect(word.kk).not.toBe("");
      }
    }
    const first = lessons[0].materials;
    expect(first.body).toContain("ходить на прогулку");
    expect(first.body_kk).toContain("серуенге шығу");
    expect(first.body_kk).not.toContain("ходить на прогулку");
  });
});
