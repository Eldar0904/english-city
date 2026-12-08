import type { LocalText, Unit } from "./elementaryA2Units.ts";
import type { QuizQuestion } from "../lib/types.ts";

// Course content is shown in English in every interface language, so this unit is written in English only.
const en = (text: string): LocalText => ({ en: text, kk: text, ru: text });
const q = (question: string, options: [string, string, string], correct: 0 | 1 | 2): QuizQuestion => ({ question, options, correct });

const warmUp = [
  "Answer the questions with a partner or think about them.\n",
  "- What do you like doing in the evening and at the weekend?",
  "- When did you last go to the cinema, a concert or a festival? Was it good?",
].join("\n");

// An original text for lesson 6.3. Madina is not a real person.
const aLifeInMusic = [
  "Read about Madina, a singer from Taraz. What was the big change in her life?",
  "> **The early years.** Madina was born in 1985 in Taraz. Her parents were teachers, and there was always music in their small house. She went to school near the river, and she sang in the school choir every week.",
  "> **A safe job.** After school, Madina went to university in Almaty and studied economics. Her parents were happy, but Madina wasn't. She started work in a bank in 2007. The job was boring, so in the evenings she sang in small cafés.",
  "> **The big change.** One evening in 2010, a TV producer heard her in a café and invited her to a talent show. She didn't win, but people loved her voice. A month later she left the bank and became a professional singer.",
  "> **Today.** Madina got married in 2014, and she has two children. Last year she moved to a different city, Astana, and opened a music school for children.",
].join("\n\n");

/** Unit 6 of the British edition syllabus: that's entertainment. Original English City lessons. */
export const britishUnit6: Unit = {
  title: en("That's entertainment"),
  outcome: en("Talk about entertainment and what you like doing, talk about the past with was and were, tell a life story, and suggest a night out."),
  writing: en("Write a message to a friend about a night out last weekend. Say where you went, who you were with and what it was like. Say what you love or don't like doing at the weekend, and suggest a plan for next time with How about …? or Why don't we …?"),
  writingModel: "Hi Dana! Last Saturday I went to a comedy show at the city theatre with my brother. It was really funny, and the tickets weren't expensive. I don't usually like going out on Saturdays because I'm tired after work, but I loved it! There's a jazz festival in the park next month. Why don't we go together? Write soon, Aigerim",
  checklist: ["Use the past simple and was or were.", "Use a past time expression, such as last Saturday.", "Use love, like or hate + -ing.", "Make a suggestion with How about …? or Why don't we …?"],
  // The unit had three lessons when it was first published; the fourth takes a new id so later ids stay the same.
  extraKeys: [54],
  lessons: [
    {
      title: en("A night out"),
      goal: en("Talk about places of entertainment and say what you like doing with like, love and hate + -ing."),
      intro: [{ heading: en("Warm-up"), text: en(warmUp) }],
      rule: en("To talk about likes and dislikes, use love, like, enjoy, don't mind, don't like or hate + verb-ing: I love going to concerts. She doesn't like watching horror films. We enjoy dancing. I don't mind waiting. He hates queuing. You can also use a noun: I love jazz. Questions: Do you like going to the theatre? — Yes, I do. / No, I don't. Spelling: dance → dancing, swim → swimming, watch → watching."),
      tryIt: en("Ask a classmate about six places: a cinema, a theatre, a concert, a comedy show, an exhibition and a festival. Do they like going there? Then tell the class one thing you both love doing and one thing you both hate doing."),
      model: [
        "Do you like going to the cinema? — Yes, I love watching films on a big screen.",
        "My brother enjoys going to rock concerts, but I hate standing for three hours.",
        "I don't mind going to exhibitions, but I don't like looking at old paintings.",
      ],
      words: [
        ["cinema", "кинотеатр", "кинотеатр", "We went to the cinema on Friday."],
        ["theatre", "театр", "театр", "There's a new play at the theatre."],
        ["concert", "концерт", "концерт", "The concert starts at eight."],
        ["comedy show", "комедиялық шоу", "комедийное шоу", "The comedy show was very funny."],
        ["exhibition", "көрме", "выставка", "There's an exhibition of photos at the museum."],
        ["festival", "фестиваль", "фестиваль", "Thousands of people go to the music festival every summer."],
        ["art gallery", "сурет галереясы", "художественная галерея", "The art gallery is free on Sundays."],
        ["enjoy", "ұнату, рахаттану", "получать удовольствие, любить", "I really enjoy dancing."],
        ["don't mind", "қарсы емеспін, маған бәрібір", "не против", "I don't mind sitting at the back."],
      ],
      speak: ["Do you like going to the cinema?", "I love watching films on a big screen.", "He hates standing for three hours."],
      quiz: [
        q("I love ___ to concerts.", ["go", "going", "goes"], 1),
        q("She ___ like comedy shows. She thinks they're silly.", ["doesn't", "don't", "isn't"], 0),
        q("Do you enjoy ___ films at home?", ["watch", "watches", "watching"], 2),
        q("You can see paintings and photos at an ___.", ["concert", "exhibition", "festival"], 1),
        q("Choose the correct sentence.", ["He hate dancing.", "He hates dance.", "He hates dancing."], 2),
      ],
    },
    {
      title: en("Where were you last night?"),
      goal: en("Ask and answer about the past with was and were and past time expressions."),
      rule: en("The past of be is was (I, he, she, it) and were (you, we, they): The film was great. We were at a concert. Negative: wasn't / weren't: The tickets weren't expensive. Question: Were you at home? — Yes, I was. / No, I wasn't. Where was the festival? Past time expressions: yesterday, last night, last week, last year, three days ago, two years ago, on Saturday, in 2019, in July. Ago comes after the time: ten minutes ago. For a birthday, say: I was born in 2001. I was born on 5 May."),
      tryIt: en("Ask a classmate where they were at four different times: last night, yesterday afternoon, last Saturday and two years ago. Then tell the class about one of their answers. Finish with: Where were you born? — I was born in …"),
      model: [
        "Where were you last night? — I was at the theatre with my sister.",
        "Was the play good? — No, it wasn't. The actors were great, but the story was boring.",
        "My parents weren't at home yesterday. They were at a festival in the mountains.",
      ],
      words: [
        ["yesterday", "кеше", "вчера", "I was at work yesterday."],
        ["last night", "кеше кешке", "вчера вечером", "Where were you last night?"],
        ["last week", "өткен аптада", "на прошлой неделе", "The exhibition was last week."],
        ["ago", "бұрын (уақыттан кейін)", "назад", "I saw her two days ago."],
        ["in 2019", "2019 жылы", "в 2019 году", "We were in London in 2019."],
        ["on Saturday", "сенбіде", "в субботу", "The concert was on Saturday."],
        ["the day before yesterday", "алдыңғы күні", "позавчера", "I was ill the day before yesterday."],
        ["be born", "дүниеге келу, туылу", "родиться", "I was born in Shymkent."],
      ],
      speak: ["Where were you last night?", "I was at the theatre with my sister.", "Was the play good? — No, it wasn't."],
      quiz: [
        q("I ___ at the cinema last night.", ["were", "was", "did"], 1),
        q("___ you at home yesterday? — No, I wasn't.", ["Was", "Did", "Were"], 2),
        q("The concert ___ very good, so we left early.", ["wasn't", "weren't", "didn't"], 0),
        q("My grandfather was born ___ 1952.", ["on", "in", "at"], 1),
        q("I saw that film three weeks ___.", ["ago", "last", "in"], 0),
      ],
    },
    {
      title: en("Life stories"),
      goal: en("Talk about life events with the past simple, including common irregular verbs."),
      intro: [{ heading: en("A life in music"), text: en(aLifeInMusic) }],
      rule: en("Use the past simple for finished events in the past. Regular verbs add -ed: start → started, study → studied, move → moved. Many common verbs are irregular: go → went, get → got, have → had, become → became, leave → left, meet → met. Negative: didn't + base verb: She didn't win. Question: did + base verb: When did you start work? Where did they get married? Remember: be born uses was or were, not did: Where were you born?"),
      tryIt: en("Tell a classmate the life story of someone in your family. Use at least five life events and a time for each one: in 1990, ten years ago, when he was 25. Your classmate asks two questions with When did …? or Where did …?"),
      model: [
        "My mother was born in Kostanay in 1970. She went to university in Almaty and studied medicine.",
        "She started work in a hospital in 1993. She met my father there, and they got married two years later.",
        "When did they move to Astana? — They moved to a different city in 2005, when I was three.",
      ],
      words: [
        ["go to school", "мектепке бару", "ходить в школу", "I went to school in a small village."],
        ["go to university", "университетте оқу", "учиться в университете", "She went to university in Almaty."],
        ["study", "оқу, үйрену", "изучать, учиться", "He studied economics."],
        ["start work", "жұмысқа кірісу", "начать работать", "I started work when I was 22."],
        ["move house", "үй ауыстырып көшу", "переехать (в другой дом)", "We moved house last year."],
        ["move to a different city", "басқа қалаға көшу", "переехать в другой город", "They moved to a different city for work."],
        ["get married", "үйлену, тұрмысқа шығу", "пожениться, выйти замуж", "My parents got married in 1995."],
        ["have children", "балалы болу", "иметь детей, родить детей", "They had two children."],
        ["become", "болу (біреу болып шығу)", "стать", "She became a professional singer."],
      ],
      reading: [
        q("Where was Madina born?", ["In Almaty", "In Taraz", "In Astana"], 1),
        q("What did she study at university?", ["Economics", "Music", "Teaching"], 0),
        q("Why did she sing in cafés in the evenings?", ["Her parents asked her to.", "She needed money for university.", "Her job in the bank was boring."], 2),
        q("What happened in 2010?", ["A TV producer heard her sing.", "She won a talent show.", "She got married."], 0),
        q("What did she do last year?", ["She left the bank.", "She opened a music school in Astana.", "She went back to Taraz."], 1),
      ],
      speak: ["She went to university and studied medicine.", "They got married two years later.", "When did they move to Astana?"],
      quiz: [
        q("She ___ to university in Almaty.", ["goed", "went", "go"], 1),
        q("They ___ married in 2010.", ["got", "get", "getted"], 0),
        q("When ___ you start work?", ["was", "do", "did"], 2),
        q("He didn't ___ in a big city when he was a child.", ["lived", "lives", "live"], 2),
        q("Where were you ___? — In Taraz, in 1985.", ["bear", "born", "birth"], 1),
      ],
      writing: {
        prompt: en("Write 4–5 sentences about the life of someone in your family or a person you admire. Use at least four life events and a time for each one."),
        checklist: ["Use the past simple.", "Use at least four life events, such as get married or start work.", "Give a time for each event: in 1998, two years ago."],
      },
    },
    {
      title: en("What's on tonight?"),
      goal: en("Make suggestions for a night out, and accept or refuse them politely."),
      rule: en("To make a suggestion, say: Why don't we + base verb …? Why don't we go to the cinema? / How about + verb-ing or a noun …? How about going to the festival? How about a film? / Let's + base verb: Let's see the comedy show. / Do you want to + base verb …? To accept: Good idea! That sounds great. Why not? To refuse politely, give a reason: I'm not sure. I don't really like jazz. Sorry, I'm busy on Friday. To ask about films and shows: What's on at the cinema? What time does it start?"),
      tryIt: en("Plan a night out with a classmate. Make three suggestions with Why don't we …?, How about …? and Let's …. Refuse one of them politely with a reason, then agree on a place and a time."),
      model: [
        "Why don't we go out tonight? — Good idea! What's on at the cinema?",
        "How about the new action film? — I'm not sure. I don't really like action films. How about the comedy show?",
        "That sounds great. What time does it start? — At eight. Let's meet outside at half past seven.",
      ],
      words: [
        ["What's on?", "Не көрсетіліп жатыр?", "Что идёт?", "What's on at the theatre this week?"],
        ["ticket", "билет", "билет", "How much is a ticket?"],
        ["book", "алдын ала тапсырыс беру, брондау", "бронировать", "Let's book the tickets online."],
        ["sold out", "(билет) сатылып бітті", "распроданы", "Sorry, the concert is sold out."],
        ["Why don't we …?", "Неге … жасамасқа?", "Почему бы нам не …?", "Why don't we go to the exhibition?"],
        ["How about …?", "… қалай қарайсың?", "Как насчёт …?", "How about going to a concert?"],
        ["Good idea!", "Жақсы ой!", "Хорошая идея!", "A festival? Good idea!"],
        ["I'm not sure.", "Білмеймін, күмәнім бар.", "Не уверен(а).", "I'm not sure. I'm tired tonight."],
      ],
      speak: ["Why don't we go out tonight?", "How about going to the comedy show?", "That sounds great. What time does it start?"],
      quiz: [
        q("___ don't we go to the theatre tonight?", ["What", "Why", "How"], 1),
        q("How about ___ to the festival?", ["go", "to go", "going"], 2),
        q("Let's ___ the new comedy show.", ["see", "seeing", "to see"], 0),
        q("There are no tickets left. The concert is ___.", ["booked", "on", "sold out"], 2),
      ],
    },
  ],
  checkpoint: [
    q("My sister loves ___ to the theatre.", ["going", "go", "goes"], 0),
    q("Where ___ you last Saturday?", ["was", "were", "did"], 1),
    q("I started work two years ___.", ["last", "in", "ago"], 2),
    q("She ___ a doctor in 2018.", ["became", "become", "becomed"], 0),
    q("You can see a lot of bands at a music ___.", ["exhibition", "festival", "gallery"], 1),
    q("Your friend says: \"How about going to the cinema?\" You agree. What do you say?", ["Good idea! What's on?", "I was at home.", "Yes, I went."], 0),
  ],
};
