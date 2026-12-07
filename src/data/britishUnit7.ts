import type { LocalText, Unit } from "./elementaryA2Units.ts";
import type { QuizQuestion } from "../lib/types.ts";

const t = (en: string, kk: string, ru: string): LocalText => ({ en, kk, ru });
const q = (question: string, options: [string, string, string], correct: 0 | 1 | 2): QuizQuestion => ({ question, options, correct });

const ARTICLE_LEVEL_1 = "https://www.newsinlevels.com/products/too-many-tourists-in-norway-level-1/";
const ARTICLE_LEVEL_2 = "https://www.newsinlevels.com/products/too-many-tourists-in-norway-level-2/";
const articleLinks = `- [Level 1](${ARTICLE_LEVEL_1})\n- [Level 2](${ARTICLE_LEVEL_2})`;

const warmUpQuestions = "- Did you visit a crowded place last year? Where?\n- What is worse on holiday: bad weather or too many people?";

// An original story for lesson 7.2. It uses the problems in the News in Levels article but none of its text.
const danaStory = [
  "> Last summer Dana and her brother went to Norway. The first day **wasn't** easy. They visited a famous mountain, but it **wasn't** quiet. There were hundreds of people, and they waited forty minutes for one photo. Dana's shoes **weren't** right for the steep path, and she **didn't enjoy** the walk.",
  "> In Bergen, a giant cruise ship arrived, and the streets were very crowded. They **didn't find** a free table in a café. So on day three they changed their plan. They **didn't go** to the famous places. They took a back road to a small village. There **weren't** any crowds, and they **didn't hear** any noise, only the water. \"That was the best day,\" said Dana.",
].join("\n\n");

/** Unit 7 of the British edition syllabus: travel and transport. Original English City lessons. */
export const britishUnit7: Unit = {
  title: t("Travel and transport", "Саяхат және көлік", "Путешествия и транспорт"),
  outcome: t(
    "Talk about journeys, say what you could and couldn't do, describe what didn't go to plan, and check in to and out of a hotel.",
    "Сапарлар туралы айтыңыз, не істей алғаныңызды және не істей алмағаныңызды, жоспар бойынша болмаған нәрселерді сипаттаңыз, қонақүйге тіркеліп, одан шығуды үйреніңіз.",
    "Рассказывайте о поездках, о том, что вы смогли и не смогли сделать, и о том, что пошло не по плану; научитесь заселяться в отель и выезжать из него.",
  ),
  writing: t(
    "Write a message to a friend about a real or imaginary trip. Say how you travelled, one thing you could do and one thing you couldn't do, two things that didn't go to plan, and something about your hotel. Finish with a good moment.",
    "Нақты немесе ойдан шығарылған сапар туралы досыңызға хабарлама жазыңыз. Қалай барғаныңызды, не істей алғаныңызды және не істей алмағаныңызды, жоспар бойынша болмаған екі нәрсені және қонақүй туралы жазыңыз. Соңында бір жақсы сәтті айтыңыз.",
    "Напишите другу сообщение о настоящей или вымышленной поездке. Расскажите, как вы добирались, что смогли и что не смогли сделать, о двух вещах, которые пошли не по плану, и об отеле. Закончите хорошим моментом.",
  ),
  writingModel: "Hi Aliya! We went to Shymkent by train last week. We couldn't get tickets for the morning train, so we took the night train. The hotel was nice, but our room wasn't ready, and we didn't have breakfast on the first day. We could walk to the old market from the hotel. On the last evening we watched the sunset from the roof. It was perfect! Dana",
  checklist: ["Say how you travelled.", "Use could and couldn't once each.", "Use two past simple negatives: didn't, wasn't or weren't."],
  lessons: [
    {
      title: t("Getting there", "Қалай жеттік?", "Как мы добрались"),
      goal: t(
        "Talk about transport and say what you could or couldn't do on a journey.",
        "Көлік туралы айтып, сапарда не істей алғаныңызды немесе не істей алмағаныңызды айтыңыз.",
        "Говорите о транспорте и о том, что вы смогли или не смогли сделать в поездке.",
      ),
      rule: t(
        "Use could + verb for something that was possible in the past, and couldn't + verb when it was not possible: We could see the mountains. I couldn't find a taxi. Could and couldn't are the same for all people, and the next verb has no -ed: she couldn't sleep, not she couldn't slept. With transport, use by: by bus, by train, by plane. But walking is on foot.",
        "Өткен шақта мүмкін болған әрекет үшін could + етістік, мүмкін болмаған әрекет үшін couldn't + етістік қолданыңыз: We could see the mountains. I couldn't find a taxi. Could пен couldn't барлық жақта өзгермейді, ал келесі етістікке -ed жалғанбайды: she couldn't sleep (she couldn't slept емес). Көлікпен by қолданылады: by bus, by train, by plane. Ал жаяу жүру — on foot.",
        "Для того, что было возможно в прошлом, используйте could + глагол, а если это было невозможно — couldn't + глагол: We could see the mountains. I couldn't find a taxi. Could и couldn't одинаковы для всех лиц, а следующий глагол без -ed: she couldn't sleep, а не she couldn't slept. С транспортом используйте by: by bus, by train, by plane. А пешком — on foot.",
      ),
      tryIt: t(
        "Think of a journey you remember. Say how you travelled, one thing you could do and one thing you couldn't do.",
        "Есіңізде қалған бір сапарды ойлаңыз. Қалай барғаныңызды, не істей алғаныңызды және не істей алмағаныңызды айтыңыз.",
        "Вспомните одну поездку. Расскажите, как вы добирались, что смогли сделать и чего не смогли.",
      ),
      model: [
        "We went to Burabay by train. From the window we could see the lakes.",
        "The last bus left at nine, and we missed it. We couldn't find a taxi, so we walked back on foot.",
        "It was a real adventure! — Could you sleep on the night train? — No, I couldn't. It was too noisy.",
      ],
      words: [
        ["ferry", "паром", "паром", "We took a ferry to the island."],
        ["miss (a bus)", "(көлікке) үлгермеу", "опоздать (на автобус)", "We missed the last bus."],
        ["get lost", "адасып кету", "заблудиться", "We got lost in the old town."],
        ["on foot", "жаяу", "пешком", "We walked back on foot."],
        ["adventure", "шытырман оқиға", "приключение", "The trip was a real adventure."],
      ],
      speak: ["We went to Burabay by train.", "We couldn't find a taxi.", "Could you sleep on the night train?"],
      quiz: [
        q("We missed the bus, so we ___ get to the museum.", ["couldn't", "can't", "didn't could"], 0),
        q("She ___ see the sea from her window.", ["could", "coulds", "could to"], 0),
        q("Choose the correct phrase.", ["by foot", "on foot", "with foot"], 1),
      ],
    },
    {
      title: t("It wasn't a quiet holiday", "Тыныш демалыс болмады", "Спокойного отдыха не получилось"),
      goal: t(
        "Say what didn't happen on a trip and what wasn't good.",
        "Сапарда не болмағанын және не жақсы болмағанын айтыңыз.",
        "Расскажите, чего не случилось в поездке и что было не так.",
      ),
      intro: [
        {
          heading: t("Warm-up", "Сабаққа кіріспе", "Разминка"),
          text: t(
            `Answer the questions with a partner or think about them.\n\n${warmUpQuestions}`,
            `Сұрақтарға серігіңізбен бірге жауап беріңіз немесе өзіңіз ойланыңыз.\n\n${warmUpQuestions}`,
            `Ответьте на вопросы с партнёром или подумайте над ними сами.\n\n${warmUpQuestions}`,
          ),
        },
        {
          heading: t("Read the news", "Жаңалықты оқыңыз", "Прочитайте новость"),
          text: t(
            `Read the article “Too many tourists in Norway” on News in Levels (April 2026). Start with Level 1, then read Level 2. You can listen to it there, too. Find three problems for Norway.\n\n${articleLinks}`,
            `News in Levels сайтындағы «Too many tourists in Norway» мақаласын оқыңыз (2026 жылғы сәуір). Алдымен 1-деңгейді, содан кейін 2-деңгейді оқыңыз. Мақаланы сол жерде тыңдауға да болады. Норвегиядағы үш мәселені табыңыз.\n\n${articleLinks}`,
            `Прочитайте статью «Too many tourists in Norway» на сайте News in Levels (апрель 2026). Сначала уровень 1, затем уровень 2. Там же статью можно послушать. Найдите три проблемы Норвегии.\n\n${articleLinks}`,
          ),
        },
        {
          heading: t("Dana's trip to Norway", "Дананың Норвегияға сапары", "Поездка Даны в Норвегию"),
          text: t(
            `Read the story. The negative sentences are in bold. What went wrong? What was the best day?\n\n${danaStory}`,
            `Әңгімені оқыңыз. Болымсыз сөйлемдер қалың әріппен берілген. Не дұрыс болмады? Ең жақсы күн қандай болды?\n\n${danaStory}`,
            `Прочитайте рассказ. Отрицательные предложения выделены жирным. Что пошло не так? Какой день был лучшим?\n\n${danaStory}`,
          ),
        },
      ],
      rule: t(
        "To make the past simple negative, use didn't + the base verb for all people: I didn't enjoy it. They didn't find a table. Do not add -ed after didn't: didn't go, not didn't went. With be, use wasn't (I, he, she, it) and weren't (you, we, they): It wasn't quiet. The streets weren't empty. To say something was not there, use there wasn't / there weren't any: There weren't any crowds.",
        "Past Simple-дің болымсыз түрі барлық жақта didn't + етістіктің бастапқы түрі арқылы жасалады: I didn't enjoy it. They didn't find a table. Didn't-тен кейін -ed жалғанбайды: didn't go (didn't went емес). Be етістігімен wasn't (I, he, she, it) және weren't (you, we, they) қолданылады: It wasn't quiet. The streets weren't empty. Бір нәрсенің болмағанын айту үшін there wasn't / there weren't any қолданыңыз: There weren't any crowds.",
        "Отрицание в Past Simple строится так: didn't + начальная форма глагола, для всех лиц: I didn't enjoy it. They didn't find a table. После didn't не добавляйте -ed: didn't go, а не didn't went. С глаголом be используйте wasn't (I, he, she, it) и weren't (you, we, they): It wasn't quiet. The streets weren't empty. Чтобы сказать, что чего-то не было, используйте there wasn't / there weren't any: There weren't any crowds.",
      ),
      tryIt: t(
        "Say one thing that didn't happen to you this week and one thing that wasn't good. For example: I didn't take the bus. The weather wasn't warm.",
        "Осы аптада сізбен болмаған бір нәрсені және жақсы болмаған бір нәрсені айтыңыз. Мысалы: I didn't take the bus. The weather wasn't warm.",
        "Назовите одно, чего с вами не случилось на этой неделе, и одно, что было не очень хорошо. Например: I didn't take the bus. The weather wasn't warm.",
      ),
      model: [
        "The first day wasn't easy. It wasn't quiet at the famous mountain.",
        "Dana's shoes weren't right for the steep path, and she didn't enjoy the walk.",
        "On day three they didn't go to the famous places. There weren't any crowds in the village.",
      ],
      words: [
        ["crowded", "адамға толы", "переполненный (людьми)", "The famous places were very crowded."],
        ["queue", "кезек", "очередь", "We waited in a long queue for a photo."],
        ["path", "соқпақ", "тропа", "Some tourists get hurt on the paths."],
        ["steep", "тік, құлама", "крутой", "The path was steep, so we walked slowly."],
        ["prepared", "дайын", "подготовленный", "Some tourists aren't prepared for the climb."],
        ["fjord", "фьорд", "фьорд", "We took a boat on the fjord."],
        ["giant", "алып", "огромный", "A giant ship arrived in Bergen."],
        ["cruise ship", "круиздік кеме", "круизный лайнер", "The cruise ship brought thousands of people."],
        ["noisy", "шулы", "шумный", "The streets were noisy."],
        ["pollution", "ластану", "загрязнение", "Big ships bring noise and pollution."],
        ["record", "рекорд", "рекорд", "Norway had a record number of visitors."],
        ["back road", "шеткері жол", "просёлочная дорога", "We took a back road to a quiet village."],
      ],
      reading: [
        q("Why do some tourists get hurt in Norway?", ["They wear bad shoes on the paths.", "The weather is very hot.", "The trains are too fast."], 0),
        q("What brings thousands of people to Bergen and Stavanger?", ["Night trains", "Giant cruise ships", "Small planes"], 1),
        q("What is Norway thinking about?", ["Building more hotels", "Closing the mountains", "Limiting the number of visitors"], 2),
        q("Where do many tourists now go for peace and quiet?", ["Back roads", "Famous places", "Big cities"], 0),
      ],
      speak: ["It wasn't quiet.", "We didn't find a table.", "My shoes weren't right.", "There weren't any crowds."],
      quiz: [
        q("She ___ the walk.", ["didn't enjoy", "didn't enjoyed", "wasn't enjoy"], 0),
        q("The streets ___ quiet.", ["wasn't", "weren't", "didn't"], 1),
        q("We ___ a free table in the café.", ["didn't find", "not found", "didn't found"], 0),
        q("There ___ any crowds in the village.", ["wasn't", "weren't", "didn't"], 1),
        q("Choose the correct sentence.", ["They didn't went to Bergen.", "They didn't go to Bergen.", "They wasn't go to Bergen."], 1),
      ],
      writing: {
        prompt: t(
          "A trip that didn't go to plan. Write 5–6 sentences about a real or imaginary trip. Use at least three negatives (didn't, wasn't, weren't) and finish with a good moment, like Dana.",
          "Жоспар бойынша болмаған сапар. Нақты немесе ойдан шығарылған сапар туралы 5–6 сөйлем жазыңыз. Кемінде үш болымсыз түр қолданыңыз (didn't, wasn't, weren't) және Дана сияқты жақсы сәтпен аяқтаңыз.",
          "Поездка, которая пошла не по плану. Напишите 5–6 предложений о настоящей или вымышленной поездке. Используйте не меньше трёх отрицаний (didn't, wasn't, weren't) и закончите хорошим моментом, как Дана.",
        ),
        checklist: ["Use at least three negatives: didn't, wasn't or weren't.", "Use the base verb after didn't: didn't go, not didn't went.", "Finish with a good moment."],
      },
    },
    {
      title: t("Checking in and out", "Қонақүйге тіркелу және шығу", "Заселение и выезд"),
      goal: t(
        "Check in to a hotel, ask about your room, and check out politely.",
        "Қонақүйге тіркеліп, бөлме туралы сұраңыз және сыпайы түрде шығыңыз.",
        "Заселитесь в отель, задайте вопросы о номере и вежливо выезжайте.",
      ),
      rule: t(
        "At reception, say: I have a booking under the name … To ask politely, use Could I …? or Could you …?: Could I have the Wi-Fi password? Could you call a taxi, please? When you leave, say: I'd like to check out, please. Hotels often ask past simple questions: Did you enjoy your stay? Answer: Yes, I did or No, I didn't.",
        "Ресепшнде былай айтыңыз: I have a booking under the name … Сыпайы сұрау үшін Could I …? немесе Could you …? қолданыңыз: Could I have the Wi-Fi password? Could you call a taxi, please? Кетерде: I'd like to check out, please. Қонақүйде жиі Past Simple-де сұрақ қояды: Did you enjoy your stay? Жауабы: Yes, I did немесе No, I didn't.",
        "На ресепшене скажите: I have a booking under the name … Чтобы вежливо попросить, используйте Could I …? или Could you …?: Could I have the Wi-Fi password? Could you call a taxi, please? При выезде скажите: I'd like to check out, please. В отеле часто задают вопросы в Past Simple: Did you enjoy your stay? Ответ: Yes, I did или No, I didn't.",
      ),
      tryIt: t(
        "Act out arriving at a hotel and leaving the next day. Give your name, ask two polite questions, and answer one question about your stay.",
        "Қонақүйге келу және келесі күні кету жағдайын рөлмен ойнаңыз. Атыңызды айтып, екі сыпайы сұрақ қойыңыз және сапарыңыз туралы бір сұраққа жауап беріңіз.",
        "Разыграйте приезд в отель и выезд на следующий день. Назовите своё имя, задайте два вежливых вопроса и ответьте на один вопрос о вашем пребывании.",
      ),
      model: [
        "Guest: Hello, I have a booking under the name Seitkali. — Receptionist: Welcome. You're in room 204.",
        "Guest: Could I have the Wi-Fi password, please? What time is breakfast? — Receptionist: From seven to ten.",
        "Guest: I'd like to check out, please. — Receptionist: Did you enjoy your stay? — Guest: Yes, I did. Could you call a taxi?",
      ],
      words: [
        ["reception", "ресепшн, қабылдау орны", "ресепшен, стойка регистрации", "Please ask at reception."],
        ["booking", "брондау", "бронирование", "I have a booking for two nights."],
        ["check in", "қонақүйге тіркелу", "заселиться", "We checked in at three o'clock."],
        ["check out", "қонақүйден шығу", "выехать из отеля", "I'd like to check out, please."],
        ["key card", "кілт-карта", "ключ-карта", "Here is your key card."],
      ],
      speak: ["I have a booking under the name Seitkali.", "Could I have the Wi-Fi password, please?", "I'd like to check out, please."],
      quiz: [
        q("You arrive at the hotel. What do you say?", ["I have a booking under the name Ali.", "I'd like to check out, please.", "Did you enjoy your stay?"], 0),
        q("___ you call a taxi, please?", ["Could", "Did", "Were"], 0),
        q("Did you enjoy your stay? — Yes, I ___.", ["did", "was", "enjoyed"], 0),
      ],
    },
  ],
  checkpoint: [
    q("I ___ sleep on the plane. It was too noisy.", ["couldn't", "didn't could", "wasn't"], 0),
    q("We ___ to the museum. It was closed.", ["didn't go", "didn't went", "weren't go"], 0),
    q("The hotel room ___ ready at two o'clock.", ["weren't", "wasn't", "didn't"], 1),
    q("We went to the island ___ ferry.", ["on", "by", "with"], 1),
    q("You want to leave the hotel. What do you say?", ["I have a booking, please.", "I'd like to check out, please.", "Could I check in?"], 1),
  ],
};
