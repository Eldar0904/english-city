import type { LocalText, Unit } from "./elementaryA2Units.ts";
import type { QuizQuestion } from "../lib/types.ts";

// Course content is shown in English in every interface language, so this unit is written in English only.
const en = (text: string): LocalText => ({ en: text, kk: text, ru: text });
const q = (question: string, options: [string, string, string], correct: 0 | 1 | 2): QuizQuestion => ({ question, options, correct });

const warmUp = [
  "Answer the questions with a partner or think about them.\n",
  "- What is the most exciting thing you have ever done?",
  "- Is there something you have never done but would like to try?",
].join("\n");

// An original text for lesson 11.2.
const neverTooLate = [
  "Read about three people who tried something new. Who do you think is the bravest?",
  "> **Gulnar, 68, Taraz.** Gulnar started running when she was sixty. \"My doctor said I should do more exercise, so I bought some trainers.\" Now she has run three marathons. \"I've never felt better. My heart is stronger and I sleep well.\"",
  "> **Arman, 24, Aktau.** Arman started surfing on the Caspian Sea when he was a teenager. He has broken his arm once and his leg twice, but he hasn't given up. \"I've been to Bali and Portugal for surfing, but the Caspian is still my favourite place.\"",
  "> **Zhanna, 35, Astana.** Zhanna didn't learn to swim as a child. \"I was always afraid of the water.\" Last spring she went to her first swimming lesson. \"I've only done ten lessons, but now I can swim to the end of the pool. Next summer I want to swim in the sea!\"",
].join("\n\n");

/** Unit 11 of the British edition syllabus: the body. Original English City lessons. */
export const britishUnit11: Unit = {
  title: en("The body"),
  outcome: en("Talk about the body and health, give advice, talk about your experiences and sports, and explain a health problem to a doctor."),
  writing: en("A friend wants to get fit and asks for your advice. Write a reply. Say which sports or activities you have tried and when you did them, say which one you liked best, and give two pieces of advice with should and shouldn't."),
  writingModel: "Hi Dana! Great idea! I've tried a lot of sports. I went skiing in Shymbulak two years ago, and last summer I did yoga in the park every morning. I liked yoga best because it's relaxing and you don't need much money. You should start slowly, maybe two or three times a week. And you shouldn't do exercise after a big meal! Good luck, Madina",
  checklist: ["Use the present perfect for an experience (I've tried …).", "Use the past simple with a time (two years ago, last summer).", "Give advice with should and shouldn't."],
  lessons: [
    {
      title: en("Healthy body, healthy mind"),
      goal: en("Name parts of the body and give advice with should and shouldn't."),
      rule: en("Use should + base verb to give advice, and shouldn't + base verb to say something is a bad idea: You should drink more water. You shouldn't sit for hours. Should is the same for all people, and the next verb has no to and no -s: He should rest, not He should to rest or He shoulds rest. For a question, put should first: Should I see a doctor? — Yes, you should. / No, you shouldn't."),
      tryIt: en("A friend works at a computer all day and often feels tired. Give three pieces of advice with should and two with shouldn't."),
      model: [
        "My eyes hurt after work. — You should take a break from your computer every hour.",
        "My back and my neck hurt. — You shouldn't sit for so long. You should go for a walk at lunchtime.",
        "Should I drink coffee in the evening? — No, you shouldn't. It's bad for your sleep.",
      ],
      words: [
        ["head", "бас", "голова", "Put a hat on your head. It's cold."],
        ["eye", "көз", "глаз", "Close your eyes and relax."],
        ["ear", "құлақ", "ухо", "We hear with our ears."],
        ["nose", "мұрын", "нос", "I've got a cold and my nose is red."],
        ["neck", "мойын", "шея", "Wear a scarf around your neck."],
        ["arm", "қол (иықтан білекке дейін)", "рука (от плеча до кисти)", "He broke his arm playing football."],
        ["hand", "қол (саусақтары бар бөлігі)", "кисть, рука", "Wash your hands before you eat."],
        ["leg", "аяқ (санынан табанына дейін)", "нога", "My legs are tired after the walk."],
        ["foot", "табан, аяқ", "стопа, ступня", "This shoe is too small for my foot."],
        ["stomach", "асқазан, іш", "живот, желудок", "Don't swim with a full stomach."],
        ["heart", "жүрек", "сердце", "Running is good for your heart."],
        ["brain", "ми", "мозг", "Sleep is important for your brain."],
      ],
      speak: ["You should take a break every hour.", "You shouldn't sit for so long.", "Should I see a doctor?"],
      quiz: [
        q("You look tired. You ___ go to bed early.", ["should", "shouldn't", "should to"], 0),
        q("You ___ eat so many sweets. They're bad for your teeth.", ["should", "shouldn't", "don't should"], 1),
        q("Choose the correct sentence.", ["She shoulds drink more water.", "She should to drink more water.", "She should drink more water."], 2),
        q("___ I take this medicine before or after food?", ["Should", "Do should", "Shall to"], 0),
        q("We hear with our ___.", ["ears", "eyes", "noses"], 0),
      ],
    },
    {
      title: en("Have you ever …?"),
      goal: en("Talk about your experiences with the present perfect, ever and never."),
      intro: [
        { heading: en("Warm-up"), text: en(warmUp) },
        { heading: en("Never too late"), text: en(neverTooLate) },
      ],
      rule: en("Use the present perfect to talk about experiences in your life when you don't say when: have/has + past participle. I've eaten horse meat. She has run three marathons. Negative: He hasn't broken his leg. Use never for no time in your life: I've never ridden a camel. Question: Have you ever been to Turkey? — Yes, I have. / No, I haven't. Regular past participles end in -ed: visited, tried. Many common verbs are irregular: be → been, eat → eaten, see → seen, ride → ridden, win → won, break → broken. Been to means you went and came back."),
      tryIt: en("Write three Have you ever …? questions for a classmate, for example about food, travel and sport. Then answer them yourself with Yes, I have or No, I haven't, and add one more sentence."),
      model: [
        "Have you ever ridden a horse? — Yes, I have. I've ridden a horse in the mountains near Almaty.",
        "Have you ever been to another country? — No, I haven't. But I'd like to go to Georgia.",
        "My grandmother has never seen the sea, but she has run a marathon!",
      ],
      words: [
        ["be – was/were – been", "болу", "быть", "Have you ever been to Turkistan?"],
        ["eat – ate – eaten", "жеу", "есть, кушать", "I've never eaten sushi."],
        ["see – saw – seen", "көру", "видеть", "Have you seen this film?"],
        ["ride – rode – ridden", "міну (атқа, велосипедке)", "ездить верхом, кататься", "She has ridden a camel in the desert."],
        ["run – ran – run", "жүгіру", "бегать", "He has run two marathons."],
        ["win – won – won", "жеңу, ұту", "побеждать, выигрывать", "Our team has won the cup three times."],
        ["break – broke – broken", "сындыру", "ломать", "I've broken my arm twice."],
        ["take – took – taken", "алу; қабылдау", "брать; принимать", "Have you taken your medicine?"],
        ["forget – forgot – forgotten", "ұмыту", "забывать", "Oh no! I've forgotten my keys."],
        ["go – went – gone", "бару", "идти, ехать", "Ali isn't here. He's gone to the gym."],
      ],
      reading: [
        q("Why did Gulnar start running?", ["Her doctor said she should do more exercise.", "She wanted to win a prize.", "Her friends were runners."], 0),
        q("How many marathons has Gulnar run?", ["One", "Three", "Sixty"], 1),
        q("Which sentence about Arman is true?", ["He has never broken a bone.", "He has broken his leg twice.", "He has never surfed outside Kazakhstan."], 1),
        q("What is Arman's favourite place for surfing?", ["Bali", "Portugal", "The Caspian Sea"], 2),
        q("Why didn't Zhanna swim before?", ["She didn't have time.", "She was afraid of the water.", "There wasn't a pool in her city."], 1),
      ],
      speak: ["Have you ever ridden a horse?", "Yes, I have. / No, I haven't.", "I've never eaten sushi."],
      quiz: [
        q("Have you ever ___ to Georgia?", ["been", "went", "go"], 0),
        q("She has never ___ a horse.", ["rode", "ridden", "ride"], 1),
        q("Have you ever seen a camel? — Yes, I ___.", ["have", "did", "has"], 0),
        q("My brother ___ broken his arm twice.", ["have", "has", "is"], 1),
        q("Choose the correct sentence.", ["I have never eaten horse meat.", "I never have eaten horse meat.", "I have eaten never horse meat."], 0),
      ],
      writing: {
        prompt: en("Write 4–5 sentences about your experiences. Write about two things you have done and two things you have never done. Say which one you would like to try."),
        checklist: ["Use have/has + past participle.", "Use never at least once.", "Use two irregular past participles, such as been, eaten or seen."],
      },
    },
    {
      title: en("Sporting life"),
      goal: en("Talk about sports with play, go and do, and use the present perfect and the past simple."),
      rule: en("Use play with ball games and games with a racket: play football, play tennis. Use go with activities that end in -ing: go swimming, go skiing. Use do with other activities and martial arts: do yoga, do judo, do gymnastics. Use the present perfect for an experience when you don't say when: I've tried surfing. Use the past simple when you say when: I tried surfing last summer / two years ago / in 2019. Don't use the present perfect with a past time: I went skiing last year, not I've gone skiing last year."),
      tryIt: en("Ask a classmate: Have you ever tried …? If they say Yes, I have, ask When did you …? and Did you like it? Then tell the class about one of their answers."),
      model: [
        "Have you ever done judo? — Yes, I have. I did judo at school for three years.",
        "I've never played golf, but I played tennis with my brother last weekend.",
        "Have you ever been skiing? — Yes, I went skiing in Shymbulak two years ago. It was amazing!",
      ],
      words: [
        ["football", "футбол", "футбол", "We play football in the park on Sundays."],
        ["basketball", "баскетбол", "баскетбол", "He's tall, so he's good at basketball."],
        ["tennis", "теннис", "теннис", "Do you want to play tennis this afternoon?"],
        ["badminton", "бадминтон", "бадминтон", "We play badminton in the garden."],
        ["golf", "гольф", "гольф", "My uncle plays golf every Saturday."],
        ["swimming", "жүзу", "плавание", "I go swimming twice a week."],
        ["cycling", "велосипед тебу", "езда на велосипеде", "Let's go cycling by the river."],
        ["skiing", "шаңғы тебу", "катание на лыжах", "We go skiing in the mountains in January."],
        ["skating", "коньки тебу", "катание на коньках", "She went skating at Medeu."],
        ["surfing", "серфинг", "сёрфинг", "The waves are great for surfing."],
        ["yoga", "йога", "йога", "I do yoga every morning."],
        ["judo", "дзюдо", "дзюдо", "My son does judo after school."],
      ],
      speak: ["Have you ever done judo?", "I went skiing two years ago.", "I've never played golf."],
      quiz: [
        q("My sister ___ gymnastics three times a week.", ["does", "plays", "goes"], 0),
        q("Let's ___ cycling on Saturday.", ["play", "go", "do"], 1),
        q("Do you ___ badminton?", ["do", "go", "play"], 2),
        q("I ___ to Shymbulak last winter.", ["went", "have gone", "have been"], 0),
        q("Have you ever tried surfing? — Yes. I ___ it in Turkey two years ago.", ["have tried", "tried", "try"], 1),
      ],
    },
    {
      title: en("At the doctor's"),
      goal: en("Explain a health problem, understand the doctor's advice and make an appointment."),
      rule: en("The doctor asks: What's the matter? What's wrong? When did it start? To explain the problem, use I've got + illness: I've got a headache / a sore throat / a cough / a cold / a temperature. Or use hurt: My back hurts. My feet hurt. To feel bad in general, say: I don't feel well. The doctor gives advice: You should stay in bed. Take this medicine three times a day. Drink lots of water. To make an appointment, say: Can I make an appointment with the doctor, please?"),
      tryIt: en("Act out a visit to the doctor. The patient explains two problems and says when they started. The doctor asks one question and gives two pieces of advice."),
      model: [
        "Doctor: Good morning. What's the matter? — Patient: I don't feel well. I've got a sore throat and a temperature.",
        "Doctor: When did it start? — Patient: Two days ago. And my head hurts too.",
        "Doctor: You've got a cold. You should stay at home and drink lots of water. Take this medicine three times a day.",
      ],
      words: [
        ["headache", "бас ауруы", "головная боль", "I've got a headache. Have you got any tablets?"],
        ["sore throat", "тамақ ауруы", "боль в горле", "I've got a sore throat, so I can't sing."],
        ["cough", "жөтел", "кашель", "He's got a bad cough."],
        ["cold", "суық тию", "простуда", "Stay at home if you've got a cold."],
        ["temperature", "қызу, температура", "температура", "She's got a temperature of 38."],
        ["stomach ache", "іш ауруы", "боль в животе", "I ate too much and now I've got stomach ache."],
        ["hurt", "ауыру", "болеть", "My back hurts."],
        ["medicine", "дәрі", "лекарство", "Take this medicine after meals."],
        ["appointment", "қабылдауға жазылу", "запись (к врачу)", "I've got an appointment at ten."],
      ],
      speak: ["What's the matter?", "I don't feel well. I've got a sore throat.", "Can I make an appointment with the doctor, please?"],
      quiz: [
        q("What does the doctor ask?", ["What do you matter?", "What's the matter?", "Are you matter?"], 1),
        q("My head hurts. I've got a ___.", ["sore throat", "cough", "headache"], 2),
        q("I can't walk far today. My feet ___.", ["hurt", "hurts", "are hurt"], 0),
        q("Take this ___ three times a day.", ["appointment", "medicine", "temperature"], 1),
      ],
    },
  ],
  checkpoint: [
    q("You've got a cough. You ___ smoke.", ["should", "shouldn't", "don't should"], 1),
    q("Have you ever ___ a horse?", ["rode", "ride", "ridden"], 2),
    q("We ___ to Turkey in 2022.", ["went", "have gone", "have been"], 0),
    q("Which is correct?", ["play yoga", "do yoga", "go yoga"], 1),
    q("My throat hurts. I've got a ___.", ["headache", "stomach ache", "sore throat"], 2),
    q("I've ___ seen the sea. I'd love to go one day!", ["never", "ever", "yet"], 0),
  ],
};
