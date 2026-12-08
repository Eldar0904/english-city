import type { LocalText, Unit } from "./elementaryA2Units.ts";
import type { QuizQuestion } from "../lib/types.ts";

// Course content is shown in English in every interface language, so this unit is written in English only.
const en = (text: string): LocalText => ({ en: text, kk: text, ru: text });
const q = (question: string, options: [string, string, string], correct: 0 | 1 | 2): QuizQuestion => ({ question, options, correct });

const warmUp = [
  "Answer the questions with a partner or think about them.\n",
  "- What do people in your family do?",
  "- What is your dream job? Why?",
].join("\n");

// An original text for lesson 4.3: three people talk about their studies. They are not real people.
const backToSchool = [
  "Read about three adults who study. Who studies for fun? Who studies for a new job?",
  "> **Aigerim, 34, Shymkent.** I'm a nurse, and I love my job, but I want to become a doctor. I do a degree course in medicine at the weekends. It's a very long course — six years! I study every evening after work, and I take a lot of exams. I'm always tired, but I'm happy.",
  "> **Ruslan, 52, Pavlodar.** I'm an engineer. I don't have to study for my job, but I love languages, so I do a Japanese course on Tuesday and Thursday evenings. We don't take any exams. Our teacher is from Osaka and the lessons are really fun.",
  "> **Zhanna, 27, Almaty.** I'm a shop assistant, but I don't want to work in a shop all my life. I want to be a hairdresser. I go to a college near my flat and train to be a hairdresser. The course takes ten months, and at the end I get a qualification. Then I want to open my own salon!",
].join("\n\n");

/** Unit 4 of the British edition syllabus: work and study. Original English City lessons. */
export const britishUnit4: Unit = {
  title: en("Work and study"),
  outcome: en("Talk about jobs and what people do at work, say what you have to and don't have to do, ask questions about work and study, and meet new colleagues."),
  writing: en("Write a short profile of a person you know with an interesting job. Say what they do and where they work, what time they start and finish, two things they have to do and one thing they don't have to do, and what they like about their job."),
  writingModel: "My aunt Saule is a pilot. She works for an airline in Astana. She doesn't have a nine-to-five job. Sometimes she starts work early in the morning and sometimes she finishes at midnight. She has to wear a uniform and she has to travel a lot. She doesn't have to work every weekend. She loves her job because she meets new people every day.",
  checklist: ["Use the present simple with he or she (works, doesn't work).", "Use has to and doesn't have to.", "Use two job phrases, such as wear a uniform or travel a lot.", "Use a time expression, such as early in the morning."],
  // The unit had three lessons when it was first published; the fourth takes a new id so later ids stay the same.
  extraKeys: [56],
  lessons: [
    {
      title: en("What do you do?"),
      goal: en("Name jobs and talk about what people do at work with the present simple."),
      intro: [{ heading: en("Warm-up"), text: en(warmUp) }],
      rule: en("Use the present simple for jobs and work routines. With he, she and it, add -s to the verb: She works in a hospital. He flies all over the world (fly → flies). Negative: don't / doesn't + base verb: I don't work at the weekend. My brother doesn't wear a uniform. Questions: Do you work in an office? — Yes, I do. Does she travel a lot? — No, she doesn't. To ask about a job, say: What do you do? — I'm a journalist. What does your mother do? — She's an engineer. Use a or an before a job: a designer, an engineer."),
      tryIt: en("Think of three people you know. Your classmate asks yes/no questions to guess each person's job: Does she work in an office? Does he wear a uniform? Does she work with children? Answer only Yes, she does or No, he doesn't."),
      model: [
        "What does your sister do? — She's a journalist. She writes for a news website.",
        "Does your father work in an office? — No, he doesn't. He's a mechanic. He works with cars.",
        "I don't wear a uniform at work, but my husband does. He's a police officer.",
      ],
      words: [
        ["doctor", "дәрігер", "врач", "The doctor works at the city hospital."],
        ["nurse", "мейіргер", "медсестра, медбрат", "My mother is a nurse."],
        ["engineer", "инженер", "инженер", "He's an engineer at a big factory."],
        ["journalist", "журналист", "журналист", "The journalist writes for a newspaper."],
        ["mechanic", "механик, автослесарь", "механик, автослесарь", "The mechanic checks my car every year."],
        ["pilot", "ұшқыш", "пилот, лётчик", "A pilot flies planes."],
        ["hairdresser", "шаштараз", "парикмахер", "My hairdresser is very good."],
        ["designer", "дизайнер", "дизайнер", "She's a designer. She makes websites."],
        ["shop assistant", "сатушы", "продавец", "The shop assistant helps customers."],
        ["police officer", "полицей", "полицейский", "A police officer helps keep people safe."],
      ],
      speak: ["What does your sister do?", "She's a journalist.", "Does your father work in an office? — No, he doesn't."],
      quiz: [
        q("My brother ___ in a bank.", ["work", "works", "working"], 1),
        q("___ your mother wear a uniform?", ["Does", "Do", "Is"], 0),
        q("They ___ work at the weekend.", ["doesn't", "aren't", "don't"], 2),
        q("A ___ works with cars.", ["mechanic", "journalist", "nurse"], 0),
        q("What does she do? — ___", ["She's work in a hospital.", "She's an engineer.", "She does an engineer."], 1),
      ],
    },
    {
      title: en("A day at work"),
      goal: en("Talk about work routines and what you have to and don't have to do."),
      rule: en("Use have to + base verb when something is necessary: I have to start work at eight. With he, she and it, use has to: She has to wear a uniform. Use don't have to / doesn't have to when something isn't necessary — it's your choice: We don't have to work on Saturdays. He doesn't have to go to meetings. Questions: Do you have to travel a lot? — Yes, I do. / No, I don't. Does she have to work long hours? Time expressions: early in the morning, late in the afternoon, at midday (12 pm), at midnight (12 am), a nine-to-five job (from 9 am to 5 pm)."),
      tryIt: en("Choose a job, but don't say what it is. Tell a classmate four things you have to do and two things you don't have to do. Your classmate guesses the job."),
      model: [
        "Do you have to work long hours? — Yes, I do. I start early in the morning and finish late in the afternoon.",
        "My sister has a nine-to-five job. She doesn't have to work at the weekend.",
        "He's a pilot, so he has to travel a lot, but he doesn't have to go to meetings.",
      ],
      words: [
        ["wear a uniform", "форма кию", "носить форму", "Nurses have to wear a uniform."],
        ["work long hours", "ұзақ уақыт жұмыс істеу", "работать допоздна, много часов", "Doctors often work long hours."],
        ["travel a lot", "көп сапарлау", "много путешествовать, ездить", "I travel a lot for my job."],
        ["go to meetings", "жиналыстарға қатысу", "ходить на совещания", "My boss goes to meetings every day."],
        ["work from home", "үйден жұмыс істеу", "работать из дома", "I work from home on Fridays."],
        ["meet new people", "жаңа адамдармен танысу", "знакомиться с новыми людьми", "I meet new people every day in my job."],
        ["nine to five", "тоғыздан беске дейін", "с девяти до пяти", "He has a nine-to-five job in a bank."],
        ["midday", "түс мезгілі (12:00)", "полдень", "We have lunch at midday."],
        ["midnight", "түн ортасы (00:00)", "полночь", "The restaurant closes at midnight."],
        ["early in the morning", "таңертең ерте", "рано утром", "Bakers start work early in the morning."],
      ],
      speak: ["Do you have to work long hours?", "She doesn't have to work at the weekend.", "He has to travel a lot."],
      quiz: [
        q("She ___ wear a uniform at work.", ["have to", "has to", "haves to"], 1),
        q("We ___ work on Sundays. The office is closed.", ["don't have to", "doesn't have to", "not have to"], 0),
        q("___ he have to go to a lot of meetings?", ["Do", "Is", "Does"], 2),
        q("The restaurant closes at ___. That's 12 am.", ["midday", "midnight", "nine to five"], 1),
        q("Choose the correct sentence.", ["You haven't to come tomorrow.", "You don't have to come tomorrow.", "You don't has to come tomorrow."], 1),
      ],
    },
    {
      title: en("Back to school"),
      goal: en("Talk about studying and ask questions with question words."),
      intro: [{ heading: en("Back to school"), text: en(backToSchool) }],
      rule: en("Put the question word first, then do or does, then the person and the base verb: What do you study? Where does she work? When do you have lessons? Why do you want to be a doctor? Who do you study with? How long does the course take? How much does the course cost? What time do you finish? With be, don't use do: Where is the college? Who is your teacher? Education collocations: do a course, take an exam, get a degree, get a qualification, go to university, study a subject, train to be a nurse."),
      tryIt: en("Interview a classmate about something they study or want to study. Ask at least five questions with different question words: what, where, when, why, who, how long and how much. Then tell the class one interesting answer."),
      model: [
        "What do you study? — I study English and economics. — Why do you study English? — Because I want to work abroad.",
        "How long does the course take? — Ten months. At the end I get a qualification.",
        "Where does your brother go to university? — In Almaty. He wants to get a degree in engineering.",
      ],
      words: [
        ["do a course", "курста оқу", "проходить курс", "I do a cooking course on Saturdays."],
        ["take an exam", "емтихан тапсыру", "сдавать экзамен", "We take an exam at the end of the year."],
        ["get a degree", "диплом алу (жоғары білім)", "получить высшее образование, диплом", "She wants to get a degree in law."],
        ["get a qualification", "біліктілік алу", "получить квалификацию", "You need a qualification to do this job."],
        ["go to university", "университетте оқу", "учиться в университете", "My cousin goes to university in Astana."],
        ["study a subject", "пән оқу", "изучать предмет", "What subjects do you study?"],
        ["train to be", "… болуға оқу, дайындалу", "учиться на (профессию)", "He wants to train to be a pilot."],
        ["how long", "қанша уақыт", "сколько времени, как долго", "How long does the course take?"],
      ],
      reading: [
        q("Why does Aigerim study medicine?", ["She wants to become a doctor.", "She doesn't like her job.", "Her parents are doctors."], 0),
        q("How long is Aigerim's course?", ["Ten months", "Six years", "Two years"], 1),
        q("Why does Ruslan do a Japanese course?", ["He has to for his job.", "He wants a new job.", "He loves languages."], 2),
        q("Which sentence about Ruslan's course is true?", ["The teacher is from Osaka.", "They take a lot of exams.", "The lessons are on Mondays."], 0),
        q("What does Zhanna get at the end of her course?", ["A degree", "A qualification", "A new salon"], 1),
      ],
      speak: ["What do you study?", "How long does the course take?", "Why do you want to be a doctor?"],
      quiz: [
        q("___ does the course cost? — 50,000 tenge a month.", ["How long", "How much", "What time"], 1),
        q("Where ___ your sister go to university?", ["do", "is", "does"], 2),
        q("___ do you study with? — With my friend Asel.", ["Who", "Where", "What"], 0),
        q("I want to ___ a degree in economics.", ["make", "get", "go"], 1),
        q("We ___ an exam at the end of the course.", ["take", "make", "go"], 0),
      ],
      writing: {
        prompt: en("Write 4–5 sentences about something you study now or want to study. Say what it is, where and when you study it, how long the course takes, and why you study it."),
        checklist: ["Use two education collocations, such as do a course or take an exam.", "Say how long the course takes.", "Give a reason with because."],
      },
    },
    {
      title: en("First day at work"),
      goal: en("Introduce yourself and other people at work, and start a conversation with a new colleague."),
      rule: en("To introduce another person, say: This is Asel. She's our new designer. To introduce yourself, say: Hi, I'm Nurlan. I work in the sales department. To answer, say: Nice to meet you. — Nice to meet you, too. To start a conversation, ask easy questions in the present simple: Where are you from? What do you do? Which team are you in? How do you get to work? To offer help, say: Let me know if you need anything. To end the conversation, say: See you later. Have a good day!"),
      tryIt: en("Work in groups of three. It's your first day at a new company. One person introduces the new colleague to another. Then ask the new colleague three questions about their job and life, and end the conversation politely."),
      model: [
        "Manager: Dana, this is Timur. He's our new engineer. — Dana: Hi, Timur. Nice to meet you. — Timur: Nice to meet you, too.",
        "Dana: Which team are you in? — Timur: The design team. I work with Aliya. — Dana: Oh, Aliya is great!",
        "Dana: Well, my desk is next to the kitchen. Let me know if you need anything. — Timur: Thanks a lot. See you later!",
      ],
      words: [
        ["This is …", "Бұл — … (таныстыру)", "Это … (представление)", "This is Asel, our new designer."],
        ["Nice to meet you.", "Танысқаныма қуаныштымын.", "Приятно познакомиться.", "Hi, I'm Timur. — Nice to meet you."],
        ["colleague", "әріптес", "коллега", "My colleagues are very friendly."],
        ["manager", "менеджер, басшы", "менеджер, руководитель", "My manager is from Turkey."],
        ["employee", "қызметкер", "сотрудник, работник", "The company has 200 employees."],
        ["team", "команда, топ", "команда", "Which team are you in?"],
        ["department", "бөлім", "отдел", "She works in the sales department."],
        ["Let me know.", "Маған хабарла.", "Дай(те) мне знать.", "Let me know if you need anything."],
      ],
      speak: ["This is Timur. He's our new engineer.", "Nice to meet you, too.", "Let me know if you need anything."],
      quiz: [
        q("Your manager introduces a new colleague. What does she say?", ["This is Asel.", "Here Asel is.", "She is this Asel."], 0),
        q("Hi, I'm Timur. — ___", ["Thanks a lot.", "Nice to meet you.", "See you later."], 1),
        q("Which ___ are you in? — The design team.", ["team", "employee", "colleague"], 0),
        q("Let me ___ if you need anything.", ["know", "knowing", "to know"], 0),
      ],
    },
  ],
  checkpoint: [
    q("My father ___ in a hospital. He's a doctor.", ["work", "works", "working"], 1),
    q("___ your sister have to wear a uniform?", ["Does", "Do", "Has"], 0),
    q("I'm lucky. I ___ work at the weekend.", ["haven't to", "doesn't have to", "don't have to"], 2),
    q("How ___ does the course take? — Two years.", ["long", "much", "time"], 0),
    q("She wants to ___ to be a hairdresser.", ["study", "train", "take"], 1),
    q("Your manager says: \"This is Dana.\" What do you say to Dana?", ["Nice to meet you.", "See you later.", "Let me know."], 0),
  ],
};
