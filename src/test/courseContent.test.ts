import { describe, expect, it } from "vitest";
import { seedCourses, seedPlans } from "../data/seed";
import { signupPasswordIsValid } from "../lib/password";
import { createDemoBackend } from "../lib/demoBackend";
import { renderToStaticMarkup } from "react-dom/server";
import { AMERICAN_SLUG, americanCourse, courseUnitSections, elementaryA2Course, elementaryA2Sections } from "../data/elementaryA2";
import { RichText } from "../lib/richtext";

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
    expect(updated.version).toBe(12);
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
    const newIds = new Set(elementaryA2Course.lessons.filter((lesson) => lesson.sort >= 25).map((lesson) => lesson.id));
    stored.version = 7;
    stored.lessons = stored.lessons.filter((lesson: { id: string }) => !newIds.has(lesson.id));
    stored.materials = stored.materials.filter((material: { lesson_id: string }) => !newIds.has(material.lesson_id));
    stored.tasks = stored.tasks.filter((task: { lesson_id: string }) => !newIds.has(task.lesson_id));
    const oldLesson = stored.lessons.find((lesson: { id: string }) => lesson.id === elementaryA2Course.lessons[0].id);
    oldLesson.title = "Teacher-edited title";
    localStorage.setItem("ec-demo-db", JSON.stringify(stored));
    const upgraded = createDemoBackend();
    const lessons = (await upgraded.getCourse("elementary-a2"))!.lessons;
    expect(lessons).toHaveLength(43);
    expect(lessons[0].title).toBe("Teacher-edited title");
    expect(await upgraded.currentUserId()).toBe(user);
    expect((await upgraded.getProgress(user)).completed).toContain(lessons[0].id);
    const result = JSON.parse(localStorage.getItem("ec-demo-db")!);
    expect(result.submissions).toEqual(stored.submissions);
    expect(result.payments).toEqual(stored.payments);
    expect(result.results).toEqual(stored.results);
    expect(result.version).toBe(12);
    createDemoBackend();
    expect((await upgraded.getCourse("elementary-a2"))!.lessons).toHaveLength(43);
  });
  it("adds eight units and keeps a single free lesson with all activities", async () => {
    localStorage.clear();
    const api = createDemoBackend();
    const { lessons } = (await api.getCourse(elementaryA2Course.slug))!;
    expect(lessons).toHaveLength(43);
    expect(elementaryA2Sections.map((unit) => unit.lessonIds.size)).toEqual([4, 4, 4, 4, 4, 4, 4, 5, 5, 5]);
    expect(lessons.filter((lesson) => lesson.is_free).map((lesson) => lesson.sort)).toEqual([1]);
    const trial = (await api.getLesson(lessons[0].id))!;
    expect(trial.materials?.body_kk).toContain("Үлгіні оқыңыз");
    expect(trial.tasks.map((task) => task.kind)).toEqual(["vocabulary", "pronunciation", "quiz"]);
    expect((await api.getLesson(lessons[1].id))?.materials).toBeNull();
    expect(elementaryA2Course.lessons.filter((lesson) =>
      lesson.tasks.some((task) => task.kind === "writing"),
    )).toHaveLength(14);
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
    expect((await upgraded.getCourse(elementaryA2Course.slug))?.lessons).toHaveLength(43);
  });
});

describe("British Unit 7 and the American course", () => {
  const unit7 = elementaryA2Course.lessons.filter((lesson) => lesson.sort >= 25 && lesson.sort <= 28);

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
    expect(elementary.lessons).toHaveLength(43);
    expect(elementary.lessons[24].title_en).toBe("7.1 Getting there");
    expect((await upgraded.getLesson(unit7[1].id))!.tasks).toHaveLength(5);
    expect((await upgraded.getCourse(AMERICAN_SLUG))!.lessons).toHaveLength(8);
    expect((await upgraded.getProgress(user)).completed).toContain(unit7[0].id);
    expect(JSON.parse(localStorage.getItem("ec-demo-db")!).version).toBe(12);
  });

  it("renders https links in lesson text and leaves other links as text", () => {
    const html = renderToStaticMarkup(RichText({ text: "Read [Level 1](https://example.com/a) or [this](javascript:alert(1))." }));
    expect(html).toContain('<a href="https://example.com/a" target="_blank" rel="noopener noreferrer">Level 1</a>');
    expect(html).not.toContain("javascript:alert(1)\"");
    expect(html).toContain("[this](javascript:alert(1))");
  });
});

describe("British Unit 8", () => {
  const unit8 = elementaryA2Course.lessons.filter((lesson) => lesson.sort >= 29 && lesson.sort <= 33);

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
    const added = new Set([unit8[4].id, ...elementaryA2Course.lessons.filter((lesson) => lesson.sort >= 34).map((lesson) => lesson.id), ...americanCourse.lessons.filter((lesson) => lesson.sort > 4).map((lesson) => lesson.id)]);
    stored.lessons = stored.lessons.filter((lesson: { id: string }) => !added.has(lesson.id))
      .map((lesson: { id: string }) => lesson.id === unit8[0].id ? { ...lesson, title_en: "8.1 Which place is quieter?" } : lesson);
    stored.materials = stored.materials.filter((material: { lesson_id: string }) => !added.has(material.lesson_id));
    stored.tasks = stored.tasks.filter((task: { lesson_id: string }) => !added.has(task.lesson_id));
    localStorage.setItem("ec-demo-db", JSON.stringify(stored));

    const upgraded = createDemoBackend({ classMode: true });
    const lessons = (await upgraded.getCourse(elementaryA2Course.slug))!.lessons;
    expect(lessons).toHaveLength(43);
    expect(lessons[28].title_en).toBe("8.1 I'm hungry!");
    expect((await upgraded.getCourse(AMERICAN_SLUG))!.lessons).toHaveLength(8);
    expect((await upgraded.getProgress(user)).completed).toContain(unit8[0].id);
    expect(JSON.parse(localStorage.getItem("ec-demo-db")!).version).toBe(12);
  });
});

describe("British Unit 9", () => {
  const unit9 = elementaryA2Course.lessons.filter((lesson) => lesson.sort >= 34 && lesson.sort <= 38);

  it("teaches Shopping in four lessons and a review, all in English", () => {
    expect(courseUnitSections[elementaryA2Course.slug][8].title.en).toBe("Unit 9 · Shopping");
    expect(unit9.map((lesson) => lesson.title_en)).toEqual([
      "9.1 People watching", "9.2 Job swap", "9.3 Shop till you drop", "9.4 Shopping for clothes", "9.5 Review and use it",
    ]);
    expect(unit9[1].tasks.map((task) => task.title_en)).toEqual(["Key words", "Reading check", "Quick check", "Listen and speak", "Put it into writing"]);
    expect(unit9[1].materials.body_en).toContain("Job Swap Week");
    expect(elementaryA2Course.subtitle_en).toBe("English for everyday situations · Units 1–10");
  });

  it("upgrades a v10 store by adding Unit 9 and keeping saved work", async () => {
    localStorage.clear();
    const api = createDemoBackend({ classMode: true });
    const user = (await api.currentUserId())!;
    await api.completeLesson(user, elementaryA2Course.lessons[0].id);
    const stored = JSON.parse(localStorage.getItem("ec-demo-db")!);
    const added = new Set(elementaryA2Course.lessons.filter((lesson) => lesson.sort >= 34).map((lesson) => lesson.id));
    stored.version = 10;
    stored.lessons = stored.lessons.filter((lesson: { id: string }) => !added.has(lesson.id));
    stored.materials = stored.materials.filter((material: { lesson_id: string }) => !added.has(material.lesson_id));
    stored.tasks = stored.tasks.filter((task: { lesson_id: string }) => !added.has(task.lesson_id));
    localStorage.setItem("ec-demo-db", JSON.stringify(stored));

    const upgraded = createDemoBackend({ classMode: true });
    const course = (await upgraded.getCourse(elementaryA2Course.slug))!;
    expect(course.lessons).toHaveLength(43);
    expect(course.course.subtitle_en).toContain("Units 1–10");
    expect((await upgraded.getProgress(user)).completed).toContain(elementaryA2Course.lessons[0].id);
    expect(JSON.parse(localStorage.getItem("ec-demo-db")!).version).toBe(12);
  });
});

describe("British Unit 10", () => {
  const unit10 = elementaryA2Course.lessons.filter((lesson) => lesson.sort >= 39);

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
    expect(course.lessons).toHaveLength(43);
    expect(course.lessons[38].title_en).toBe("10.1 The right location");
    expect((await upgraded.getProgress(user)).completed).toContain(elementaryA2Course.lessons[33].id);
    expect(JSON.parse(localStorage.getItem("ec-demo-db")!).version).toBe(12);
  });
});
