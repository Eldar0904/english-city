import type { LocalText, Unit } from "./elementaryA2Units.ts";
import type { QuizQuestion } from "../lib/types.ts";

// Course content is shown in English in every interface language, so this unit is written in English only.
const en = (text: string): LocalText => ({ en: text, kk: text, ru: text });
const q = (question: string, options: [string, string, string], correct: 0 | 1 | 2): QuizQuestion => ({ question, options, correct });

const warmUp = [
  "Answer the questions with a partner or think about them.\n",
  "- What is the hottest month where you live?",
  "- What is your favourite season? Why?",
].join("\n");

// An original text for lesson 10.2.
const extremePlaces = [
  "Read about three extreme places. Which place would you like to visit? Which one wouldn't you like to visit?",
  "> **The Atacama Desert, Chile.** This is one of the driest places on Earth. Some parts of it get almost no rain at all. Scientists test machines for Mars here, because the land looks like another planet.",
  "> **Oymyakon, Russia.** This village is one of the coldest places in the world where people live all year. In winter it is often colder than minus 50°C, and it is dark for most of the day. A few hundred people live there.",
  "> **Mawsynram, India.** This is one of the wettest places on Earth. From June to September, it rains almost every day. Some people here use umbrellas made from leaves and bamboo.",
].join("\n\n");

/** Unit 10 of the British edition syllabus: the great outdoors. Original English City lessons. */
export const britishUnit10: Unit = {
  title: en("The great outdoors"),
  outcome: en("Compare places and landscapes, talk about the weather and extreme places, plan a day outdoors, and make and answer invitations."),
  writing: en("Write a short online review of something you use outdoors, such as a tent, a jacket, a bike or boots. Say what it is and where you used it, say what is good and bad about it, compare it with another product, and use two adverbs of manner, such as easily, quickly, slowly or well."),
  writingModel: "Mountain Pro hiking boots ★★★★☆ I bought these boots for a weekend in the mountains near Almaty. They're lighter than my old boots and much more comfortable. I walked easily on the steep paths, and my feet stayed dry in the rain. The only problem: they dry slowly after you wash them. For this price, they're the best boots in the shop!",
  checklist: ["Say what the product is and where you used it.", "Use one comparative and one superlative.", "Use two adverbs of manner, such as easily or slowly."],
  lessons: [
    {
      title: en("The right location"),
      goal: en("Talk about and compare outdoor places with comparatives."),
      rule: en("To compare two things, use a comparative + than. For most short adjectives, add -er: cold → colder, high → higher. Double the last letter after one vowel: big → bigger, hot → hotter. Change y to i: dry → drier, noisy → noisier. For longer adjectives, use more: more beautiful, more expensive. Learn good → better, bad → worse, far → further. Don't use more with -er: bigger, not more bigger."),
      tryIt: en("Choose two places in your country for a weekend trip. Compare them in three ways: the weather, the landscape and the price. Which one do you choose?"),
      model: [
        "Burabay is greener than Charyn Canyon. It has lakes, forests and hills.",
        "In summer, Charyn Canyon is hotter and drier than Burabay, so take a lot of water.",
        "Burabay is more popular, but for me Charyn is more beautiful. And the road is quieter!",
      ],
      words: [
        ["mountain", "тау", "гора", "We can see the mountains from our window."],
        ["hill", "төбе", "холм", "A hill is lower than a mountain."],
        ["forest", "орман", "лес", "We walked through the forest for two hours."],
        ["lake", "көл", "озеро", "The water in the lake is very clean."],
        ["river", "өзен", "река", "The river is wider near the town."],
        ["island", "арал", "остров", "You can only get to the island by boat."],
        ["beach", "жағажай", "пляж", "The beach is sandy and quiet."],
        ["desert", "шөл", "пустыня", "It hardly ever rains in the desert."],
        ["sea", "теңіз", "море", "Kazakhstan has a coast on the Caspian Sea."],
        ["jungle", "джунгли", "джунгли", "Many animals live in the jungle."],
      ],
      speak: ["Burabay is greener than Charyn Canyon.", "In summer, it's hotter and drier.", "For me, Charyn is more beautiful."],
      quiz: [
        q("A mountain is ___ than a hill.", ["higher", "more high", "highest"], 0),
        q("Charyn Canyon is ___ than Burabay in summer.", ["hoter", "hotter", "more hot"], 1),
        q("This beach is ___ than the beach near our hotel.", ["more beautiful", "beautifuller", "most beautiful"], 0),
        q("The weather today is ___ than yesterday. It's raining again!", ["worse", "badder", "more bad"], 0),
        q("Choose the correct sentence.", ["The river is more longer than the road.", "The river is longer than the road.", "The river is long than the road."], 1),
      ],
    },
    {
      title: en("Where on Earth?"),
      goal: en("Talk about places around the world, seasons and the weather with superlatives."),
      intro: [
        { heading: en("Warm-up"), text: en(warmUp) },
        { heading: en("Three extreme places"), text: en(extremePlaces) },
      ],
      rule: en("To compare one thing with all the others in a group, use the + superlative. Short adjectives take -est: cold → the coldest, big → the biggest, dry → the driest. Longer adjectives take the most: the most beautiful. Learn good → the best, bad → the worst, far → the furthest. We often add in or on: the coldest town in the world, the wettest place on Earth. One of the takes a plural noun: one of the driest places."),
      tryIt: en("Talk about your country. Which is the hottest month, the coldest month and the best season to visit? Give a reason for each."),
      model: [
        "Winter is the coldest season in Astana. It's often snowing, and it's very windy.",
        "Which is the best season to visit Almaty? — I think autumn is the best. It's sunny but not too hot.",
        "Mawsynram in India is one of the wettest places on Earth.",
      ],
      words: [
        ["spring", "көктем", "весна", "The trees are green again in spring."],
        ["summer", "жаз", "лето", "We go to the lake every summer."],
        ["autumn", "күз", "осень", "Autumn is the best time for apples."],
        ["winter", "қыс", "зима", "Winter in Astana is long and cold."],
        ["sunny", "шуақты", "солнечный", "It's a sunny day. Let's go outside."],
        ["cloudy", "бұлтты", "облачный", "It's cloudy, but it isn't raining."],
        ["windy", "желді", "ветреный", "It's too windy for a picnic."],
        ["foggy", "тұманды", "туманный", "It was foggy, so the plane was late."],
        ["It's raining.", "Жаңбыр жауып тұр.", "Идёт дождь.", "It's raining. Take an umbrella."],
        ["It's snowing.", "Қар жауып тұр.", "Идёт снег.", "Look, it's snowing!"],
      ],
      reading: [
        q("Which place gets almost no rain?", ["The Atacama Desert", "Mawsynram", "Oymyakon"], 0),
        q("Where is Oymyakon?", ["In Chile", "In India", "In Russia"], 2),
        q("What happens in Mawsynram from June to September?", ["It snows a lot.", "It rains almost every day.", "It is very dry."], 1),
        q("Why do scientists go to the Atacama Desert?", ["To test machines for Mars", "To study rain", "To visit the village"], 0),
      ],
      speak: ["Winter is the coldest season in Astana.", "I think autumn is the best season.", "It's one of the wettest places on Earth."],
      quiz: [
        q("Everest is the ___ mountain in the world.", ["higher", "highest", "most high"], 1),
        q("For me, spring is the ___ season of the year.", ["best", "goodest", "better"], 0),
        q("It's ___ today. Take an umbrella.", ["raining", "sunny", "snow"], 0),
        q("Which is the ___ month in your city?", ["coldest", "most cold", "colder"], 0),
        q("Choose the correct sentence.", ["It's the most dry place in the country.", "It's the driest place in the country.", "It's the dryest place in the country."], 1),
      ],
      writing: {
        prompt: en("Write 4–5 sentences about the weather and the seasons where you live. Say which season is the best and which is the worst, and why. Use at least two superlatives."),
        checklist: ["Use at least two superlatives, such as the coldest or the best.", "Use two weather words, such as windy or snowing.", "Give a reason with because."],
      },
    },
    {
      title: en("Survival"),
      goal: en("Talk about living outdoors with verb + to + infinitive and phrasal verbs."),
      rule: en("Some verbs are followed by to + infinitive: want, need, decide, plan, try, learn, hope, forget, remember, would like. We need to find water. She decided to set off early. Don't forget to take a map. For a negative, use not to: Try not to get lost. Don't use -ing or a verb without to after these verbs: I want to go, not I want going or I want go."),
      tryIt: en("You are lost in a forest for one night. Choose five things you want to have with you and explain why: I want to take a knife to … We need to …"),
      model: [
        "We decided to set off at six, before the hottest part of the day.",
        "It started to rain, so we put on our jackets. We needed to find a dry place.",
        "We got lost, but we didn't give up. We tried to find the river on the map.",
      ],
      words: [
        ["set off", "жолға шығу", "отправляться в путь", "We set off before sunrise."],
        ["put on", "кию", "надевать", "Put on your hat. It's cold."],
        ["take off", "шешу", "снимать (одежду)", "Take off your wet socks."],
        ["look for", "іздеу", "искать", "We're looking for a place to sleep."],
        ["find out", "білу, анықтау", "узнавать, выяснять", "Let's find out where the nearest village is."],
        ["give up", "берілу, тастау", "сдаваться, бросать", "Don't give up. We're nearly there!"],
      ],
      speak: ["We decided to set off at six.", "We needed to find a dry place.", "Don't give up. We're nearly there!"],
      quiz: [
        q("We need ___ some water.", ["to find", "finding", "find"], 0),
        q("Don't forget ___ a torch.", ["take", "to take", "taking"], 1),
        q("It's cold. ___ your hat.", ["Put on", "Take off", "Give up"], 0),
        q("I'm ___ my phone. Have you seen it?", ["looking for", "finding out", "setting off"], 0),
        q("She decided ___ her walk early because of the storm.", ["finish", "finishing", "to finish"], 2),
      ],
    },
    {
      title: en("Invitations"),
      goal: en("Make, accept and say no to invitations."),
      rule: en("To invite, say: Would you like to come to my party on Saturday? Do you want to join us? Are you free on Friday evening? To accept: I'd love to! That sounds great. Thanks for inviting me. To say no politely: I'm sorry, I can't. I'm busy on Saturday. I'd love to, but I'm working. To ask for details: What time does it start? Where is it? Can I bring anything?"),
      tryIt: en("Invite two classmates to a day outdoors. One person accepts and asks for details. The other person says no politely and gives a reason."),
      model: [
        "Aliya: I'm having a barbecue by the lake on Saturday. Would you like to come? — Ben: I'd love to! What time does it start?",
        "Aliya: At four. Do you want to come too, Marat? — Marat: I'm sorry, I can't. I'm working on Saturday.",
        "Ben: Can I bring anything? — Aliya: Maybe some fruit. Thanks!",
      ],
      words: [
        ["invite", "шақыру", "приглашать", "I want to invite you to my party."],
        ["invitation", "шақыру", "приглашение", "Thanks for the invitation!"],
        ["barbecue", "барбекю, шашлық", "барбекю, шашлыки", "We're having a barbecue in the garden."],
        ["free", "бос", "свободный", "Are you free on Friday evening?"],
        ["busy", "бос емес", "занятый", "Sorry, I'm busy this weekend."],
        ["bring", "әкелу", "приносить", "Can I bring anything?"],
        ["join", "қосылу", "присоединяться", "Do you want to join us?"],
      ],
      speak: ["Would you like to come to my party?", "I'd love to! What time does it start?", "I'm sorry, I can't. I'm busy on Saturday."],
      quiz: [
        q("Your friend invites you and you want to go. What do you say?", ["I'd love to!", "I'm sorry, I can't.", "Are you free?"], 0),
        q("___ you like to come to the lake with us?", ["Would", "Do", "Are"], 0),
        q("You can't go. What do you say politely?", ["No.", "I'd love to, but I'm busy.", "That sounds great."], 1),
      ],
    },
  ],
  checkpoint: [
    q("The city is ___ than the village.", ["noisier", "more noisy", "noisyer"], 0),
    q("Winter is the ___ season here.", ["coldest", "colder", "most cold"], 0),
    q("We decided ___ early in the morning.", ["to set off", "setting off", "set off"], 0),
    q("It's hot. You can ___ your jacket.", ["take off", "put on", "look for"], 0),
    q("Which word describes weather with a lot of wind?", ["windy", "foggy", "cloudy"], 0),
    q("Someone invites you, but you can't go. What do you say?", ["I'm sorry, I can't. I'm busy.", "I'd love to!", "What time does it start?"], 0),
  ],
};
