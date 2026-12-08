import type { LocalText, Unit } from "./elementaryA2Units.ts";
import type { QuizQuestion } from "../lib/types.ts";

// Course content is shown in English in every interface language, so this unit is written in English only.
const en = (text: string): LocalText => ({ en: text, kk: text, ru: text });
const q = (question: string, options: [string, string, string], correct: 0 | 1 | 2): QuizQuestion => ({ question, options, correct });

const warmUp = [
  "Answer the questions with a partner or think about them.\n",
  "- Which room in your home do you like most? Why?",
  "- What is your favourite place in your town or city?",
].join("\n");

// An original text for lesson 5.3: a host's message to guests in a holiday flat.
const welcomeNote = [
  "Read Gulnar's message to the guests in her holiday flat in Almaty. Find two things the guests can't do.",
  "> **Welcome to our flat!** We hope you love it. The flat is small, but it's modern and very comfortable, and the view of the mountains from the living room is amazing.",
  "> **In the flat.** The keys for the balcony are in the cupboard next to the fridge. There are clean towels in the bathroom, under the sink. The washing machine is in the kitchen. Please use it in the day, not after 10 pm. It's very noisy!",
  "> **House rules.** Please take off your shoes at the door. Don't smoke in the flat or on the balcony. Please don't move the big armchair. It's very old and it's my grandmother's favourite!",
  "> **Around here.** There's a great market opposite the building, and the underground station is five minutes away. Don't eat at the café on the corner. It's expensive and the food is terrible. Try the little restaurant behind the museum. It's popular with local people.",
  "> Enjoy your stay! Call me if there's a problem. Gulnar",
].join("\n\n");

/** Unit 5 of the British edition syllabus: places. Original English City lessons. */
export const britishUnit5: Unit = {
  title: en("Places"),
  outcome: en("Describe a home and where things are, talk about places in a town and what you can do, give instructions and house rules, and ask for permission."),
  writing: en("Write a message to a friend who wants to stay in your home for a weekend. Describe your home and one room in it, say where two things are, give two house rules, and recommend a place near your home."),
  writingModel: "Hi Timur! Of course you can stay with us. Our flat isn't big, but it's comfortable. There are two bedrooms, and your room has a bed, a lamp and a big cupboard. The towels are in the bathroom, under the sink. Please take off your shoes at the door, and don't play loud music after ten. There's an amazing market near our building. You can buy fresh bread there in the morning! See you on Friday, Dana",
  checklist: ["Use there is and there are.", "Use two prepositions of place, such as under or next to.", "Give two instructions, one with Please … and one with Don't ….", "Describe a place with an adjective, such as amazing or modern."],
  // The unit had three lessons when it was first published; the fourth takes a new id so later ids stay the same.
  extraKeys: [55],
  lessons: [
    {
      title: en("Home sweet home"),
      goal: en("Name rooms and furniture, and say what there is in a home and where things are."),
      intro: [{ heading: en("Warm-up"), text: en(warmUp) }],
      rule: en("Use there is (there's) with one thing and there are with two or more: There's a sofa in the living room. There are two cupboards in the kitchen. Negative: There isn't a dishwasher. There aren't any plants. Questions: Is there a shower? — Yes, there is. / No, there isn't. Are there any chairs? — Yes, there are. / No, there aren't. Use some in positive sentences and any in negatives and questions with plural nouns. Prepositions of place: in, on, under, behind, next to, near, opposite, between: The lamp is next to the bed. The cat is under the table."),
      tryIt: en("Describe your kitchen or your living room to a classmate. Say five things that there are, two things that there aren't, and where three things are. Your classmate draws the room, then you check the picture."),
      model: [
        "Is there a dining room in your flat? — No, there isn't. We eat in the kitchen.",
        "There's a big sofa in the living room, and there are two armchairs next to the window.",
        "The washing machine is in the bathroom, between the sink and the shower.",
      ],
      words: [
        ["sofa", "диван", "диван", "We watch TV on the sofa."],
        ["armchair", "кресло", "кресло", "My grandfather sits in his armchair every evening."],
        ["cupboard", "шкаф (сөре шкаф)", "шкаф", "The cups are in the cupboard."],
        ["cooker", "плита", "плита", "There's a new cooker in the kitchen."],
        ["fridge", "тоңазытқыш", "холодильник", "Put the milk in the fridge."],
        ["sink", "раковина", "раковина", "The dirty plates are in the sink."],
        ["washing machine", "кір жуғыш машина", "стиральная машина", "The washing machine is very noisy."],
        ["shower", "душ", "душ", "I have a shower every morning."],
        ["behind", "артында", "за, позади", "The bag is behind the door."],
        ["opposite", "қарсы бетінде", "напротив", "The bathroom is opposite the bedroom."],
      ],
      speak: ["Is there a dining room in your flat?", "There are two armchairs next to the window.", "The washing machine is between the sink and the shower."],
      quiz: [
        q("___ a lamp next to the bed.", ["There are", "There's", "It's"], 1),
        q("Are there ___ chairs in the kitchen?", ["any", "some", "a"], 0),
        q("There ___ any plants in my flat.", ["isn't", "aren't", "not"], 1),
        q("You keep milk and cheese cold in the ___.", ["cooker", "sink", "fridge"], 2),
        q("Is there a shower in the bathroom? — Yes, ___.", ["there is", "it is", "there are"], 0),
      ],
    },
    {
      title: en("Around town"),
      goal: en("Talk about places in a town, and say what people can and can't do with can for ability."),
      rule: en("Use can + base verb for ability: I can swim. She can speak three languages. Negative: can't (cannot): He can't drive. Can is the same for all people, and the next verb has no to: She can cook, not She can to cook or She cans cook. Question: Can you play the guitar? — Yes, I can. / No, I can't. You can add well or very well: My brother can dance very well. Can also tells us what is possible in a place: You can borrow books at the library."),
      tryIt: en("Find three things a classmate can do and two things they can't do: swim, drive, cook, play an instrument, speak another language. Then match each skill to a place in your town: Ali can swim, so he can go to the swimming pool."),
      model: [
        "Can you swim? — Yes, I can. I go to the swimming pool near the gym on Saturdays.",
        "My sister can't cook, so she eats at a restaurant near her office.",
        "You can borrow books at the library and you can see old photos of the city at the museum.",
      ],
      words: [
        ["gym", "спортзал", "спортзал", "I go to the gym three times a week."],
        ["library", "кітапхана", "библиотека", "You can borrow books at the library."],
        ["market", "базар", "рынок", "We buy fruit at the market."],
        ["museum", "мұражай", "музей", "The museum is closed on Mondays."],
        ["hospital", "аурухана", "больница", "My aunt is a nurse at the hospital."],
        ["supermarket", "супермаркет", "супермаркет", "The supermarket is open until midnight."],
        ["underground", "метро", "метро", "You can take the underground to the city centre."],
        ["swim", "жүзу", "плавать", "Can you swim?"],
        ["drive", "көлік жүргізу", "водить машину", "My mother can drive, but my father can't."],
      ],
      speak: ["Can you swim? — Yes, I can.", "My sister can't cook.", "You can borrow books at the library."],
      quiz: [
        q("She ___ speak English and Turkish.", ["can", "cans", "can to"], 0),
        q("___ you play the piano? — No, I can't.", ["Do", "Are", "Can"], 2),
        q("My grandfather ___ use a smartphone. He doesn't understand it.", ["can", "can't", "isn't"], 1),
        q("You can borrow books at the ___.", ["gym", "library", "hospital"], 1),
        q("Choose the correct sentence.", ["He can to drive.", "He cans drive.", "He can drive."], 2),
      ],
    },
    {
      title: en("Make yourself at home"),
      goal: en("Give instructions and house rules with imperatives, and describe places with adjectives."),
      intro: [{ heading: en("Welcome to our flat"), text: en(welcomeNote) }],
      rule: en("Use the imperative (the base verb, with no subject) to give instructions and rules: Take off your shoes. Close the window. Add please to be polite: Please sit down. Negative: Don't + base verb: Don't smoke. Please don't move the armchair. Adjectives describe places. They go before a noun or after be, and they don't change for plurals: a modern kitchen, two modern kitchens, The view is amazing. Positive: amazing, beautiful, interesting, modern, popular. Negative: boring, terrible, ugly. Others: big, small, old, tall, strange."),
      tryIt: en("Write four house rules for your home or your classroom: two with Please … and two with Don't …. Then describe your favourite building in your town with three adjectives."),
      model: [
        "Please take off your shoes at the door. Don't use the washing machine after ten.",
        "The view from the living room is amazing, but the building is old and a bit ugly.",
        "Don't eat at that café. The food is terrible. Try the restaurant behind the museum. It's very popular.",
      ],
      words: [
        ["amazing", "керемет", "потрясающий", "The view of the mountains is amazing."],
        ["beautiful", "әдемі", "красивый", "It's a beautiful old building."],
        ["modern", "заманауи", "современный", "They live in a modern flat."],
        ["popular", "танымал", "популярный", "This café is popular with students."],
        ["boring", "іш пыстырарлық", "скучный", "The museum is a bit boring."],
        ["terrible", "өте нашар", "ужасный", "The coffee here is terrible."],
        ["ugly", "ұсқынсыз", "некрасивый, уродливый", "I think that tower is ugly."],
        ["strange", "оғаш, біртүрлі", "странный", "It's a strange building with no windows."],
        ["take off", "шешу", "снимать (обувь, одежду)", "Please take off your shoes."],
      ],
      reading: [
        q("What can the guests see from the living room?", ["The market", "The mountains", "The museum"], 1),
        q("Where are the balcony keys?", ["In the cupboard next to the fridge", "Under the sink", "On the balcony"], 0),
        q("When can't the guests use the washing machine?", ["In the morning", "In the afternoon", "After 10 pm"], 2),
        q("Why can't the guests move the big armchair?", ["It's very heavy.", "It's old and it's Gulnar's grandmother's favourite.", "It's new."], 1),
        q("What does Gulnar say about the café on the corner?", ["It's expensive and the food is terrible.", "It's popular with local people.", "It's behind the museum."], 0),
      ],
      speak: ["Please take off your shoes at the door.", "Don't use the washing machine after ten.", "The view from the living room is amazing."],
      quiz: [
        q("___ your shoes at the door, please.", ["Taking off", "Take off", "To take off"], 1),
        q("___ smoke in the flat.", ["Don't", "Not", "No"], 0),
        q("Please ___ quiet in the library.", ["are", "is", "be"], 2),
        q("The food at that café is ___. Don't eat there!", ["amazing", "popular", "terrible"], 2),
        q("Choose the correct sentence.", ["They live in two moderns flats.", "They live in two modern flats.", "They live in two flats moderns."], 1),
      ],
      writing: {
        prompt: en("Write 4–5 sentences about your favourite place in your town: a café, a park, a museum or a market. Say where it is, describe it with two or three adjectives, and say what you can do there. End with one instruction for a visitor."),
        checklist: ["Use two or three adjectives.", "Use can to say what you can do there.", "Give one instruction, such as Try … or Don't …."],
      },
    },
    {
      title: en("Can I use your Wi-Fi?"),
      goal: en("Ask for permission and make requests politely when you visit someone's home."),
      rule: en("Ask for permission with Can I + base verb …?: Can I use your Wi-Fi? Can I open the window? Make a request with Can you + base verb …?: Can you show me the bathroom? Can you help me with my bag? To say yes: Of course. Sure, go ahead. Yes, no problem. To say no politely, say sorry and give a reason: Sorry, the Wi-Fi isn't working today. I'm afraid you can't. My brother is asleep. Add please at the end to be polite: Can I have a glass of water, please?"),
      tryIt: en("You're staying at a classmate's home for the first time. Ask for permission three times and make two requests. Your classmate says yes to three and no to two, with a reason."),
      model: [
        "Can I use your Wi-Fi, please? — Of course. The password is on the fridge.",
        "Can you show me how the shower works? — Sure. Turn it to the left for hot water.",
        "Can I put my bag here? — Sorry, not there. Please put it in the cupboard next to the door.",
      ],
      words: [
        ["Can I …?", "… бола ма? (рұқсат сұрау)", "Можно мне …?", "Can I sit here?"],
        ["Can you …?", "… бере аласыз ба? (өтініш)", "Не могли бы вы …?", "Can you close the door, please?"],
        ["Of course.", "Әрине.", "Конечно.", "Can I come in? — Of course."],
        ["Go ahead.", "Мархабат, жасай беріңіз.", "Пожалуйста, давайте.", "Can I use your phone? — Sure, go ahead."],
        ["I'm afraid …", "Өкінішке қарай …", "Боюсь, что … (к сожалению)", "I'm afraid the lift isn't working."],
        ["password", "құпия сөз", "пароль", "What's the Wi-Fi password?"],
        ["towel", "сүлгі", "полотенце", "Can I have a towel, please?"],
        ["guest", "қонақ", "гость", "Our guests arrive on Friday."],
      ],
      speak: ["Can I use your Wi-Fi, please?", "Can you show me how the shower works?", "Sorry, I'm afraid you can't."],
      quiz: [
        q("___ I open the window? It's very hot.", ["Do", "Can", "Am"], 1),
        q("Can you ___ me with my bag, please?", ["help", "to help", "helping"], 0),
        q("Can I use your phone? — Sure, ___.", ["go ahead", "I can't", "I'm afraid"], 0),
        q("Which answer says no politely?", ["No. Don't.", "Of course.", "Sorry, I'm afraid the Wi-Fi isn't working."], 2),
      ],
    },
  ],
  checkpoint: [
    q("___ two bedrooms in our flat.", ["There's", "There are", "It's"], 1),
    q("The towels are ___ the sink.", ["under", "between", "opposite of"], 0),
    q("My brother can ___ very well.", ["to swim", "swims", "swim"], 2),
    q("___ eat in the library, please.", ["Don't", "Not", "No"], 0),
    q("I love this café. It's ___ with students.", ["ugly", "popular", "boring"], 1),
    q("You want to use your friend's Wi-Fi. What do you say?", ["Use your Wi-Fi.", "Can you use the Wi-Fi?", "Can I use your Wi-Fi, please?"], 2),
  ],
};
