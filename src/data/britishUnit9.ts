import type { LocalText, Unit } from "./elementaryA2Units.ts";
import type { QuizQuestion } from "../lib/types.ts";

// Course content is shown in English in every interface language, so this unit is written in English only.
const en = (text: string): LocalText => ({ en: text, kk: text, ru: text });
const q = (question: string, options: [string, string, string], correct: 0 | 1 | 2): QuizQuestion => ({ question, options, correct });

const warmUp = [
  "Answer the questions with a partner or think about them.\n",
  "- What do you usually wear to work or school?",
  "- Is your life different these days? What are you doing that is new?",
].join("\n");

// An original text for lesson 9.2.
const jobSwapPosts = [
  "Read the posts from Job Swap Week. Who is doing whose job?",
  "> **Dana, bank worker:** Normally I work in an office and I wear a suit every day. But this week I'm working at my friend Timur's bakery! I'm getting up at four and I'm making bread. Right now I'm wearing a white hat, and I'm covered in flour.",
  "> **Timur, baker:** I usually start work very early, but this week I'm sitting at Dana's desk in the bank. I'm wearing a shirt and tie, and I'm answering emails. These days I'm sleeping until seven. It's strange!",
  "> **Dana:** The bakery is hard work, but I love it. At the moment, I'm thinking about a new job!",
].join("\n\n");

/** Unit 9 of the British edition syllabus: shopping. Original English City lessons. */
export const britishUnit9: Unit = {
  title: en("Shopping"),
  outcome: en("Describe clothes and what people are doing now, compare habits with now, talk about shops and services, and shop for clothes."),
  writing: en("Write a social media post about a real or imaginary shopping trip. Say where you are and what you and your friends or family are doing right now. Describe what someone is wearing, add one thing you usually do, and use at least two object pronouns (me, him, her, it, us, them). Then check your work for spelling and verb forms."),
  writingModel: "Saturday at the shopping centre! I'm here with my sister Aruzhan. She's trying on a long black coat right now, and I'm waiting for her with two coffees. I usually shop online, but today we're looking at real clothes. I love these red trainers. Should I buy them? Aruzhan says they're perfect for me.",
  checklist: ["Use the present continuous for what is happening now.", "Use the present simple for one habit.", "Use two object pronouns, then check your spelling."],
  lessons: [
    {
      title: en("People watching"),
      goal: en("Describe what people are wearing and what they are doing now."),
      rule: en("Use the present continuous for actions happening now: am/is/are + verb-ing. She's wearing a red coat. They're waiting for the bus. Negative: He isn't wearing a tie. Question: Are you wearing trainers? — Yes, I am. / No, I'm not. Spelling: make → making, sit → sitting, shop → shopping."),
      tryIt: en("Look around you or at a photo of a busy street. Describe two people: what they are wearing and what they are doing. Say one thing they aren't doing."),
      model: [
        "Look at that man near the café. He's wearing jeans, a white T-shirt and sunglasses.",
        "He's talking on the phone. He isn't drinking his coffee!",
        "Are those girls wearing the same jumper? — Yes, they are. They're taking a selfie.",
      ],
      words: [
        ["jumper", "жемпір", "свитер", "It's cold, so I'm wearing a warm jumper."],
        ["trousers", "шалбар", "брюки", "He's wearing grey trousers today."],
        ["trainers", "кроссовка", "кроссовки", "Her trainers are white and blue."],
        ["coat", "пальто", "пальто", "Take your coat. It's snowing."],
        ["scarf", "мойынорағыш", "шарф", "My grandmother is knitting me a scarf."],
        ["gloves", "қолғап", "перчатки", "I can't find my gloves."],
        ["dress", "көйлек", "платье", "She's wearing a green dress to the party."],
        ["skirt", "юбка", "юбка", "This skirt is too long."],
        ["cap", "кепка", "кепка", "The boy is wearing a red cap."],
        ["sunglasses", "күннен қорғайтын көзілдірік", "солнцезащитные очки", "Don't forget your sunglasses."],
      ],
      speak: ["He's wearing jeans and sunglasses.", "They're taking a selfie.", "Are you wearing trainers today?"],
      quiz: [
        q("Look! She ___ a red coat.", ["is wearing", "wears", "wearing"], 0),
        q("They ___ waiting for the bus.", ["is", "are", "am"], 1),
        q("He ___ wearing a tie today.", ["isn't", "doesn't", "not"], 0),
        q("___ you wearing gloves? — Yes, I am.", ["Do", "Are", "Is"], 1),
        q("Choose the correct spelling.", ["siting", "sitting", "sitteing"], 1),
      ],
    },
    {
      title: en("Job swap"),
      goal: en("Talk about what people usually do and what they are doing now with the present simple and present continuous."),
      intro: [
        { heading: en("Warm-up"), text: en(warmUp) },
        { heading: en("Job Swap Week"), text: en(jobSwapPosts) },
      ],
      rule: en("Use the present simple for habits and things that are always true: I usually start work at eight. She works in a bank. Use the present continuous for actions now, or for a short time around now: Right now I'm making bread. This week he's working in a bank. Time expressions help. With usually, normally and every day, use the present simple. With now, right now, at the moment, today, this week, these days and currently, use the present continuous. Some verbs are not usually continuous, such as like, love, want, know and need: I love it, not I'm loving it."),
      tryIt: en("Tell a partner what you usually do on a weekday and what you are doing these days that is different."),
      model: [
        "Timur usually works in a bakery, but this week he's working in a bank.",
        "I normally wear jeans to work. Today I'm wearing a suit for a meeting.",
        "What do you do? — I'm a teacher. What are you doing? — I'm checking homework.",
      ],
      words: [
        ["at the moment", "қазір", "в данный момент", "I'm busy at the moment."],
        ["right now", "дәл қазір", "прямо сейчас", "She's cooking dinner right now."],
        ["these days", "қазіргі кезде", "в последнее время, сейчас", "These days I'm walking to work."],
        ["currently", "қазіргі уақытта", "в настоящее время", "He's currently living with his parents."],
        ["today", "бүгін", "сегодня", "Today we're working from home."],
        ["normally", "әдетте", "обычно", "Normally I get up at seven."],
        ["job swap", "жұмыс алмасу", "обмен работой", "They're doing a job swap for a week."],
      ],
      reading: [
        q("What does Dana usually wear to work?", ["A suit", "A white hat", "Jeans"], 0),
        q("Where is Timur working this week?", ["At the bakery", "At the bank", "At home"], 1),
        q("What time is Dana getting up this week?", ["At four", "At seven", "At nine"], 0),
        q("Which sentence about Timur is true?", ["He usually starts work late.", "He is answering emails this week.", "He is making bread this week."], 1),
      ],
      speak: ["She usually works in a bank, but this week she's working in a bakery.", "What are you doing right now?", "These days I'm sleeping until seven."],
      quiz: [
        q("I usually ___ to work by bus.", ["go", "am going", "going"], 0),
        q("Right now she ___ a uniform.", ["wears", "is wearing", "wear"], 1),
        q("What ___ you do? — I'm a nurse.", ["are", "do", "does"], 1),
        q("This week they ___ in a hotel.", ["are staying", "stay", "stays"], 0),
        q("Choose the correct sentence.", ["I'm loving this bakery.", "I love this bakery.", "I am love this bakery."], 1),
      ],
      writing: {
        prompt: en("Write 4–5 sentences about your life. Say what you usually do, and what you are doing these days or this week that is different."),
        checklist: ["Use the present simple for what you usually do.", "Use the present continuous for these days or this week.", "Use two time expressions, such as usually and at the moment."],
      },
    },
    {
      title: en("Shop till you drop"),
      goal: en("Talk about shops, services and shopping habits with object pronouns."),
      rule: en("Object pronouns come after a verb or a preposition: me, you, him, her, it, us, them. I love this jumper. I'm buying it. These trainers are great. Do you like them? Can you help me? I'm going shopping with her. Use it for one thing and them for two or more things or people."),
      tryIt: en("Talk about three shops in your town. Say what you buy there and who you go with. Use object pronouns: I go there with my mum. I buy them every week."),
      model: [
        "My brother loves books, so I often buy him a present at the bookshop.",
        "This bread is still warm. We buy it at the bakery every morning.",
        "I need some medicine. The pharmacy is closed, so I'm calling my sister. She can help me.",
      ],
      words: [
        ["bakery", "наубайхана", "пекарня", "The bakery opens at seven."],
        ["butcher's", "ет дүкені", "мясная лавка", "We buy chicken at the butcher's."],
        ["pharmacy", "дәріхана", "аптека", "Is there a pharmacy near here?"],
        ["bookshop", "кітап дүкені", "книжный магазин", "I love the new bookshop in town."],
        ["department store", "әмбебап дүкен", "универмаг", "You can buy clothes and toys in a department store."],
        ["hairdresser's", "шаштараз", "парикмахерская", "She's at the hairdresser's right now."],
        ["newsagent's", "газет дүңгіршегі", "газетный киоск", "My grandfather buys a newspaper at the newsagent's."],
        ["market", "базар", "рынок", "The fruit at the market is cheap."],
        ["library", "кітапхана", "библиотека", "I'm studying at the library today."],
      ],
      speak: ["I love this jumper. I'm buying it.", "Can you help me, please?", "We buy our bread at the bakery."],
      quiz: [
        q("These trainers are great. I'm buying ___.", ["it", "them", "they"], 1),
        q("Aigerim is my friend. I'm meeting ___ at six.", ["she", "her", "him"], 1),
        q("Can you help ___? I can't find my size.", ["I", "me", "my"], 1),
        q("Where do you buy medicine?", ["At the pharmacy", "At the butcher's", "At the bookshop"], 0),
        q("Where do people sell fruit and vegetables on tables outside?", ["At a market", "At a bank", "At a library"], 0),
      ],
    },
    {
      title: en("Shopping for clothes"),
      goal: en("Ask for help in a clothes shop, try things on and pay."),
      rule: en("To ask for help, say: Excuse me, do you have this in a medium / in blue? Can I try it on? Where are the changing rooms? The shop assistant asks: Can I help you? What size are you? How is it? To decide, say: It's too big / too small. It fits. I'll take it. How much is it? Can I pay by card?"),
      tryIt: en("Act out a conversation in a clothes shop. Ask for a different size, try something on, and decide to buy it or not."),
      model: [
        "Assistant: Can I help you? — Customer: Yes. Do you have this jumper in a medium?",
        "Customer: Can I try it on? — Assistant: Of course. The changing rooms are over there.",
        "Customer: It fits! How much is it? — Assistant: Twelve thousand tenge. — Customer: Great, I'll take it. Can I pay by card?",
      ],
      words: [
        ["size", "өлшем", "размер", "What size are these jeans?"],
        ["changing room", "киім өлшейтін бөлме", "примерочная", "The changing rooms are next to the stairs."],
        ["try on", "киіп көру", "примерять", "Can I try on this coat?"],
        ["fit", "шақ келу", "подходить по размеру", "These shoes don't fit me."],
        ["shop assistant", "сатушы", "продавец-консультант", "The shop assistant was very helpful."],
        ["pay by card", "картамен төлеу", "платить картой", "Can I pay by card?"],
        ["too big", "тым үлкен", "слишком большой", "This T-shirt is too big."],
      ],
      speak: ["Do you have this jumper in a medium?", "Can I try it on?", "It fits. I'll take it."],
      quiz: [
        q("You want to wear the jeans in the shop first. What do you say?", ["Can I try them on?", "Can I pay by card?", "I'll take them."], 0),
        q("The shoes are too small. Do you have them in a bigger ___?", ["size", "price", "card"], 0),
        q("It fits and you want to buy it. What do you say?", ["It's too big.", "I'll take it.", "Where are the changing rooms?"], 1),
      ],
    },
  ],
  checkpoint: [
    q("Right now my sister ___ a new dress.", ["is trying on", "tries on", "try on"], 0),
    q("He ___ a suit to work every day.", ["wears", "is wearing", "wear"], 0),
    q("I like these gloves. I'm buying ___.", ["it", "them", "they"], 1),
    q("We usually shop at the market, but today we ___ at the supermarket.", ["are shopping", "shop", "shops"], 0),
    q("Where can you buy bread and cakes?", ["At the bakery", "At the pharmacy", "At the bank"], 0),
    q("You want a different size. What do you ask?", ["Do you have this in a large?", "Can I pay by card?", "Can I help you?"], 0),
  ],
};
