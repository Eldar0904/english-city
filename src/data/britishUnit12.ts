import type { LocalText, Unit } from "./elementaryA2Units.ts";
import type { QuizQuestion } from "../lib/types.ts";

// Course content is shown in English in every interface language, so this unit is written in English only.
const en = (text: string): LocalText => ({ en: text, kk: text, ru: text });
const q = (question: string, options: [string, string, string], correct: 0 | 1 | 2): QuizQuestion => ({ question, options, correct });

const warmUp = [
  "Answer the questions with a partner or think about them.\n",
  "- How was life different 30 years ago?",
  "- What will be different 30 years from now?",
].join("\n");

// An original text for lesson 12.2.
const lifeIn2050 = [
  "Read four predictions about life in 2050. Do you agree with them? Which one do you think is the most likely?",
  "> **Cars.** There won't be any petrol cars in big cities. Most cars will be electric, and many of them will drive themselves. Some people think we will have flying taxis, but they will be very expensive.",
  "> **Work.** Robots will do a lot of boring jobs, like cleaning and checking tickets. People will work from home more often, and some people will only work four days a week.",
  "> **School.** Students will still go to school, but they won't carry heavy books. They will learn with computers, and teachers will help each student in a different way.",
  "> **Food.** We will eat less meat. Some meat will come from laboratories, not farms. In big cities, people will grow vegetables on the roofs of buildings.",
].join("\n\n");

/** Unit 12 of the British edition syllabus: modern lives. Original English City lessons. */
export const britishUnit12: Unit = {
  title: en("Modern lives"),
  outcome: en("Talk about plans and arrangements, make predictions about the future, talk about life online, and arrange to meet a friend."),
  writing: en("Write a message to a friend about your plans for next summer. Say what you are going to do and when, make one prediction about it with will or won't, and say one thing you might do if you have time. Ask your friend about their plans."),
  writingModel: "Hi Aidos! Guess what? I'm going to visit my cousins in Aktau next July. We're going to swim in the Caspian Sea every day, and I'm going to learn to surf! I think it will be really hot, so I won't do much in the afternoons. If I have time, I might go to Mangystau to see the desert. What are you going to do in the summer? Write soon, Nurlan",
  checklist: ["Use be going to for two plans.", "Make one prediction with will or won't.", "Use might for one possibility.", "Use a future time expression, such as next July or one day."],
  lessons: [
    {
      title: en("Plans for the future"),
      goal: en("Talk about your plans with be going to and future time expressions."),
      rule: en("Use be going to + base verb for plans and intentions: I'm going to start a new job next month. She's going to visit her grandparents at the weekend. Negative: We aren't going to buy a car. Question: Are you going to watch the match tonight? — Yes, I am. / No, I'm not. What are you going to do tomorrow? Future time expressions usually go at the end of the sentence: this afternoon, tonight, tomorrow, at the weekend, next month, soon, one day."),
      tryIt: en("Tell a classmate about your plans: one plan for tonight, one for the weekend, one for next year, and one big dream for one day. Then ask about their plans."),
      model: [
        "What are you going to do at the weekend? — I'm going to help my parents in the garden.",
        "My sister is going to start university next month. She's going to study medicine.",
        "I'm not going to stay in this job for long. One day I'm going to open my own café.",
      ],
      words: [
        ["this afternoon", "бүгін түстен кейін", "сегодня днём", "I'm going to call the bank this afternoon."],
        ["tonight", "бүгін кешке", "сегодня вечером", "What are you doing tonight?"],
        ["tomorrow", "ертең", "завтра", "I'm going to get up early tomorrow."],
        ["at the weekend", "демалыс күндері", "на выходных", "Let's go to the mountains at the weekend."],
        ["next month", "келесі айда", "в следующем месяце", "They're going to move house next month."],
        ["soon", "жақында", "скоро", "We're going to leave soon. Get your coat."],
        ["one day", "бір күні", "однажды, когда-нибудь", "One day I'm going to travel around the world."],
        ["plan", "жоспар", "план", "Have you got any plans for the summer?"],
      ],
      speak: ["What are you going to do at the weekend?", "I'm going to help my parents.", "One day I'm going to open my own café."],
      quiz: [
        q("I ___ going to visit my aunt tomorrow.", ["is", "am", "are"], 1),
        q("What ___ you going to do tonight?", ["is", "are", "do"], 1),
        q("They ___ going to buy a new car. They don't have the money.", ["aren't", "isn't", "don't"], 0),
        q("Choose the correct sentence.", ["She going to study medicine.", "She's going study medicine.", "She's going to study medicine."], 2),
        q("It's Monday today. I'm going to see her on Saturday — ___.", ["at the weekend", "last week", "tonight"], 0),
      ],
    },
    {
      title: en("The world in 2050"),
      goal: en("Make predictions about the future with will and won't."),
      intro: [
        { heading: en("Warm-up"), text: en(warmUp) },
        { heading: en("Life in 2050"), text: en(lifeIn2050) },
      ],
      rule: en("Use will + base verb to make predictions about the future: Robots will do a lot of jobs. Will is the same for all people, and the next verb has no to: She will be famous, not She will to be famous. Negative: won't (will not): We won't use cash. Question: Will people live on Mars? — Yes, they will. / No, they won't. We often say I think … will … or I don't think … will …: I don't think cars will fly."),
      tryIt: en("Make four predictions about your city in 2050: transport, work, homes and food. Use will twice, won't once and I don't think … will once."),
      model: [
        "I think most people will work from home. Offices will be smaller.",
        "There won't be any petrol cars in Almaty. All the buses will be electric.",
        "Will people live on the Moon? — I don't think they will. It's too expensive!",
      ],
      words: [
        ["future", "болашақ", "будущее", "Nobody knows the future."],
        ["predict", "болжау", "предсказывать", "It's difficult to predict the weather."],
        ["robot", "робот", "робот", "A robot cleans the floors in our office."],
        ["electric car", "электромобиль", "электромобиль", "My uncle has bought an electric car."],
        ["technology", "технология", "технология", "Technology changes very fast."],
        ["planet", "ғаламшар", "планета", "Mars is the fourth planet from the Sun."],
        ["cash", "қолма-қол ақша", "наличные", "I never pay in cash. I use my phone."],
        ["work from home", "үйден жұмыс істеу", "работать из дома", "I work from home on Fridays."],
      ],
      reading: [
        q("What will most cars be like in 2050?", ["Electric", "Very old", "Flying"], 0),
        q("Which jobs will robots do?", ["Interesting jobs", "Boring jobs, like cleaning", "Teaching"], 1),
        q("What won't students carry?", ["Computers", "Heavy books", "Lunch"], 1),
        q("Where will some meat come from?", ["Laboratories", "The sea", "Roofs"], 0),
        q("Where will people in big cities grow vegetables?", ["In laboratories", "On farms outside the city", "On the roofs of buildings"], 2),
      ],
      speak: ["I think most people will work from home.", "There won't be any petrol cars.", "Will people live on the Moon?"],
      quiz: [
        q("In 2050, robots ___ a lot of jobs.", ["will do", "will to do", "do will"], 0),
        q("I don't think we ___ cash in the future.", ["will use", "won't use", "use will"], 0),
        q("___ people live on Mars one day?", ["Will", "Are", "Do"], 0),
        q("Will cars fly? — No, they ___.", ["willn't", "won't", "don't"], 1),
        q("Choose the correct sentence.", ["Everyone will has a robot.", "Everyone will have a robot.", "Everyone will to have a robot."], 1),
      ],
      writing: {
        prompt: en("Write 4–5 sentences about life in 2050. Make predictions about two of these: transport, work, school, homes or food. Use will, won't and I don't think … will."),
        checklist: ["Use will and won't.", "Use I think or I don't think.", "Write about two different topics."],
      },
    },
    {
      title: en("Life online"),
      goal: en("Talk about the internet and social media, and say what is possible with might and might not."),
      rule: en("Use might + base verb when something is possible but not certain: I might post the photos tonight. It might rain later. Might is the same for all people, and the next verb has no to: She might come, not She might to come. Negative: might not: We might not have Wi-Fi in the mountains. Compare: I'm going to upload the video (a plan) and I might upload the video (maybe)."),
      tryIt: en("Talk about your online life. Which apps do you use? Who do you follow? Then say two things you might do online this week and one thing you might not do."),
      model: [
        "I follow a lot of cooking blogs, and I sometimes share recipes with my friends.",
        "I might upload the photos from the party tonight, but I might not tag everyone.",
        "Look, our video is trending! — Really? It might get a million likes!",
      ],
      words: [
        ["post", "жариялау", "публиковать, выкладывать", "She posts a new photo every day."],
        ["share", "бөлісу", "делиться", "Can you share the link with me?"],
        ["like", "лайк басу", "ставить лайк", "Twenty people liked my photo."],
        ["follow", "жазылу (біреудің парақшасына)", "подписываться", "I follow my favourite singer online."],
        ["tag", "белгілеу (фотода)", "отмечать (на фото)", "Please don't tag me in that photo!"],
        ["upload", "жүктеп салу", "загружать", "I'm uploading the video now."],
        ["chat", "чатта сөйлесу", "переписываться в чате", "I chat with my cousin in Canada every evening."],
        ["blog", "блог жазу", "вести блог", "She blogs about travel and food."],
        ["connect", "байланысу", "связываться, общаться", "The internet helps us connect with people around the world."],
        ["trend", "трендке шығу", "быть в трендах", "That song is trending everywhere."],
      ],
      speak: ["I might upload the photos tonight.", "We might not have Wi-Fi in the mountains.", "Look, our video is trending!"],
      quiz: [
        q("Take an umbrella. It ___ rain later.", ["might", "might to", "mights"], 0),
        q("I'm not sure. I ___ come to the party.", ["might not", "not might", "don't might"], 0),
        q("Choose the correct sentence.", ["She might to call you later.", "She might call you later.", "She mights call you later."], 1),
        q("Please don't ___ me in that photo. I look terrible!", ["tag", "follow", "blog"], 0),
        q("I'm going to ___ the video to my channel tonight.", ["upload", "chat", "trend"], 0),
      ],
    },
    {
      title: en("Let's meet up"),
      goal: en("Arrange to meet a friend and use common collocations with get."),
      rule: en("To arrange to meet, say: Are you free on Friday? Shall we get some coffee? What time shall we meet? Where shall we meet? To agree, say: Sounds good! See you there. If you are late, say: Sorry, I'm running late. I'll get there in ten minutes. Get has many meanings: get there / get home (arrive), get lunch / get some coffee / get money (buy or take), get tired / get hungry (become)."),
      tryIt: en("Send a classmate a message to arrange to meet after class. Agree on a time and a place. Then send a second message to say you're running late and when you'll get there."),
      model: [
        "Dana: Are you free after work? Shall we get some coffee? — Asel: Sounds good! Where shall we meet?",
        "Dana: How about the café opposite the park, at six? — Asel: Perfect. See you there!",
        "Asel: Sorry, I'm running late. The bus is very slow. I'll get there at quarter past six.",
      ],
      words: [
        ["get there", "жету, келу", "добраться", "How long does it take to get there?"],
        ["get home", "үйге жету", "добраться домой", "I usually get home at seven."],
        ["get lunch", "түскі ас алу", "взять обед", "Let's get lunch in the canteen."],
        ["get some coffee", "кофе алу", "взять кофе", "Shall we get some coffee before class?"],
        ["get money", "ақша алу", "снять деньги", "I need to get money from the cash machine."],
        ["get tired", "шаршау", "уставать", "I get tired if I work late."],
        ["get hungry", "қарын ашу", "проголодаться", "I'm getting hungry. Is there any bread?"],
        ["running late", "кешігіп жатырмын", "опаздываю", "Sorry, I'm running late!"],
        ["meet up", "кездесу", "встречаться", "Let's meet up next week."],
      ],
      speak: ["Are you free after work?", "Shall we get some coffee?", "Sorry, I'm running late. I'll get there in ten minutes."],
      quiz: [
        q("___ we get some coffee after class?", ["Shall", "Do", "Are"], 0),
        q("Sorry, I'm running late. I'll ___ there at six thirty.", ["get", "go", "make"], 0),
        q("It's two o'clock and I haven't eaten. I'm getting ___.", ["tired", "hungry", "home"], 1),
        q("Your friend asks: \"Shall we meet at six?\" You agree. What do you say?", ["Sounds good! See you there.", "I'm running late.", "Where shall we meet?"], 0),
      ],
    },
  ],
  checkpoint: [
    q("We ___ going to visit Turkistan next month.", ["is", "am", "are"], 2),
    q("I think people ___ on Mars one day.", ["will live", "will to live", "live will"], 0),
    q("I'm not sure. We ___ go to the beach tomorrow.", ["might", "might to", "are might"], 0),
    q("I'm going to ___ the photos from the trip tonight.", ["follow", "upload", "trend"], 1),
    q("Sorry, I'm running late. I'll ___ there in ten minutes.", ["make", "do", "get"], 2),
    q("Which time expression is in the future?", ["yesterday", "next month", "last week"], 1),
  ],
};
