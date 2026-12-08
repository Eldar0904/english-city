// Tests for Elementary English: a progress test after every unit, a skills test after every three units,
// and a mid-course test after Unit 6. The tests follow the timing and the sections of the Language Hub
// Elementary tests (grammar, vocabulary, reading, listening, writing), but every text, recording script and
// question here is original: the published tests may only be photocopied for class use.
import type { QuizQuestion } from "../lib/types.ts";

export type TestAudio = {
  /** File name under public/audio/tests, without .mp3. */
  file: string;
  /** One line per turn: "Name: words". scripts/build-audio.ts records it with a voice per speaker. */
  script: string;
  /** The voice for each speaker: f (female) or m (male). */
  voices: Record<string, "f" | "m">;
};
export type TestPart = { title: string; prompt: string; questions: QuizQuestion[]; passage?: string; audio?: TestAudio };
export type CourseTest = {
  /** Fixed id key: lesson id = lessonBase + key. Never change it once published. */
  key: number;
  title: string;
  goal: string;
  intro: string;
  minutes: number;
  parts: TestPart[];
  writing?: { prompt: string; checklist: string[]; min: number; max: number };
};

/** Puts the right answer in a fixed but varied place (A, B or C), so answers are not always in the same position. */
function q(question: string, answer: string, wrong: [string, string]): QuizQuestion {
  let hash = 7;
  for (const char of question + answer) hash = (hash * 31 + char.charCodeAt(0)) % 9973;
  const correct = hash % 3;
  const options = [...wrong];
  options.splice(correct, 0, answer);
  return { question, options, correct };
}

const lines = (...rows: string[]) => rows.join("\n");

function progress(unit: number, topic: string, grammar: QuizQuestion[], vocabulary: QuizQuestion[]): CourseTest {
  return {
    key: 300 + unit,
    title: `Progress test ${unit}`,
    goal: `Check the grammar and vocabulary of Unit ${unit}: ${topic}.`,
    intro: lines(
      `This test checks the grammar and vocabulary of Unit ${unit} (${topic}). There are two parts with 10 questions each.`,
      "",
      "- Do the test without looking at the lessons.",
      "- Answer every question, then press Check.",
      "- Send your score to your teacher after each part.",
    ),
    minutes: 20,
    parts: [
      { title: "Grammar", prompt: "Choose the correct answer.", questions: grammar },
      { title: "Vocabulary and useful phrases", prompt: "Choose the correct answer.", questions: vocabulary },
    ],
  };
}

const skillsIntro = lines(
  "This test has three parts: reading, listening and writing.",
  "",
  "- **Reading:** read the text and answer the questions.",
  "- **Listening:** play the recording and answer the questions. You can listen more than once. The transcript appears after you check your answers.",
  "- **Writing:** write your text and send it to your teacher.",
  "",
  "Send your reading and listening scores to your teacher too.",
);

const progressTests: CourseTest[] = [
  progress(1, "Meeting people", [
    q("My parents ___ from Shymkent.", "are", ["is", "am"]),
    q("___ your teacher from Canada?", "Is", ["Are", "Am"]),
    q("I’m not from Almaty. I ___ from Oral.", "’m", ["is", "are"]),
    q("This is my brother. ___ name is Arman.", "His", ["Her", "Their"]),
    q("Aigerim and Nurlan are married. ___ children are at school.", "Their", ["His", "Our"]),
    q("Daniyar is ___ cousin.", "Saule’s", ["Saules", "Saule is"]),
    q("My sister ___ long dark hair.", "has", ["have", "is"]),
    q("My grandparents ___ blue eyes.", "have", ["has", "are"]),
    q("My uncle ___ very tall.", "is", ["has", "have"]),
    q("___ have a cup of tea, please?", "Can I", ["I can", "Can have I"]),
  ], [
    q("Your mother’s sister is your ___.", "aunt", ["cousin", "niece"]),
    q("Your aunt’s son is your ___.", "cousin", ["uncle", "grandson"]),
    q("Your father’s parents are your ___.", "grandparents", ["parents", "cousins"]),
    q("He’s from Canada. He’s ___.", "Canadian", ["Canada", "Canadish"]),
    q("Astana is a ___ in Kazakhstan.", "city", ["country", "nationality"]),
    q("Her hair isn’t straight. It’s ___.", "curly", ["tall", "glasses"]),
    q("He can’t see very well, so he wears ___.", "glasses", ["a scarf", "curly"]),
    q("We’re in the same English class. She’s my ___.", "classmate", ["coworker", "aunt"]),
    q("You meet someone for the first time. What do you say?", "Nice to meet you.", ["See you tomorrow.", "Good night."]),
    q("Someone asks: “Where are you from?” Choose the best answer.", "I’m from Taraz.", ["I’m a teacher.", "I’m fine, thanks."]),
  ]),
  progress(2, "A day in your life", [
    q("She ___ to work by bus.", "goes", ["go", "going"]),
    q("My brother ___ watch TV in the morning.", "doesn’t", ["don’t", "isn’t"]),
    q("We ___ live near the school.", "don’t", ["doesn’t", "aren’t"]),
    q("He ___ his homework after dinner.", "does", ["do", "dos"]),
    q("Choose the correct sentence.", "I am always late.", ["I always am late.", "Always I am late."]),
    q("Choose the sentence with the correct word order.", "She never drinks coffee.", ["She drinks never coffee.", "Never she drinks coffee."]),
    q("The film starts ___ eight o’clock.", "at", ["in", "on"]),
    q("I go swimming ___ Saturdays.", "on", ["at", "in"]),
    q("My dad likes ___ in the garden.", "working", ["work", "works"]),
    q("How about ___ a pizza tonight?", "making", ["make", "makes"]),
  ], [
    q("I ___ up at seven every day.", "wake", ["have", "take"]),
    q("She goes to work ___ bus.", "by", ["on", "with"]),
    q("I ___ work at nine and finish at six.", "start", ["wake", "have"]),
    q("Which word means “not ever”?", "never", ["usually", "sometimes"]),
    q("Which word means “most of the time”?", "usually", ["never", "sometimes"]),
    q("We have dinner ___ the evening.", "in", ["on", "at"]),
    q("Your friend says: “Let’s go to the cinema.” You agree. What do you say?", "Good idea!", ["No, I’m not.", "I’m from Almaty."]),
    q("Which sentence is a suggestion?", "Let’s meet at six.", ["I meet friends at six.", "We met at six."]),
    q("First, I have a shower. ___, I have breakfast. Finally, I go to work.", "Next", ["Never", "Instead"]),
    q("I can’t come on Friday. How about Saturday ___?", "instead", ["never", "usually"]),
  ]),
  progress(3, "Work and study", [
    q("___ you work at the weekend?", "Do", ["Does", "Are"]),
    q("___ your sister work in a bank?", "Does", ["Do", "Is"]),
    q("Does he use a computer at work? — Yes, he ___.", "does", ["is", "do"]),
    q("Do they have lunch at work? — No, they ___.", "don’t", ["doesn’t", "aren’t"]),
    q("Which question is correct?", "Where does she work?", ["Where does she works?", "Where she works?"]),
    q("Nurses sometimes ___ work at night.", "have to", ["has to", "having to"]),
    q("My boss ___ start work at eight.", "has to", ["have to", "have"]),
    q("It’s a free class. You ___ pay.", "don’t have to", ["have to", "has to"]),
    q("___ is your teacher? — Mr Bekov.", "Who", ["Where", "When"]),
    q("___ does the course cost? — 20,000 tenge.", "How much", ["How many", "What time"]),
  ], [
    q("A ___ takes photos for a job.", "photographer", ["receptionist", "doctor"]),
    q("A ___ answers the phone and helps visitors at a hotel.", "receptionist", ["photographer", "farmer"]),
    q("The people you work with are your ___.", "coworkers", ["classmates", "cousins"]),
    q("I want to ___ a course in design.", "take", ["give", "put"]),
    q("To join the course, you have to ___ online.", "enroll", ["return", "cross"]),
    q("I’m busy now. Please ___ me back after six.", "call", ["take", "leave"]),
    q("She isn’t here right now. Can I take a ___?", "message", ["course", "class"]),
    q("Be at the office ___ nine. Don’t be late!", "by", ["in", "on"]),
    q("On the phone, which question is polite?", "Could I speak to the teacher, please?", ["I speak teacher?", "Teacher me, please?"]),
    q("You don’t have to wear a ___ at our school. Wear your own clothes.", "uniform", ["office", "training"]),
  ]),
  progress(4, "Homes and neighborhoods", [
    q("There ___ a sofa in the living room.", "is", ["are", "be"]),
    q("There ___ three bedrooms upstairs.", "are", ["is", "has"]),
    q("___ any shops near your flat?", "Are there", ["Is there", "There are"]),
    q("Is there a lift in the building? — No, there ___.", "isn’t", ["aren’t", "not"]),
    q("The lamp is ___ the bed and the window.", "between", ["next", "opposite to"]),
    q("You ___ swim in this lake. It’s dangerous.", "can’t", ["can", "don’t"]),
    q("___ I park my car here?", "Can", ["Do", "Am"]),
    q("___ right at the traffic lights.", "Turn", ["Turning", "Turns"]),
    q("___ cross the road here. Use the bridge.", "Don’t", ["Not", "No"]),
    q("Choose the correct phrase.", "a modern flat", ["a flat modern", "modern a flat"]),
  ], [
    q("You can buy fresh bread at the ___.", "bakery", ["pharmacy", "library"]),
    q("You can buy medicine at the ___.", "pharmacy", ["bakery", "bus stop"]),
    q("You can borrow books from the ___.", "library", ["market", "bank"]),
    q("I keep my books on the ___ above my desk.", "shelf", ["floor", "sofa"]),
    q("The bank is ___ the park, on the other side of the road.", "opposite", ["between", "under"]),
    q("Go ___ for 200 metres, then turn left.", "straight", ["opposite", "between"]),
    q("You want to find the station. What do you say?", "Excuse me, how do I get to the station?", ["Where I go station?", "Station is where you?"]),
    q("Is there a café ___ here?", "around", ["between", "under"]),
    q("You can ___ a bike by the river and ride in the park.", "rent", ["cross", "turn"]),
    q("Wait for the green light before you ___ the road.", "cross", ["rent", "turn left"]),
  ]),
  progress(5, "Trips and travel stories", [
    q("I ___ at home last night.", "was", ["were", "did"]),
    q("Where ___ you yesterday afternoon?", "were", ["was", "did"]),
    q("The museum ___ open on Monday, so we went on Tuesday.", "wasn’t", ["weren’t", "didn’t"]),
    q("We ___ the bus to the airport.", "took", ["take", "taked"]),
    q("She ___ her grandmother last weekend.", "visited", ["visit", "visits"]),
    q("They ___ a famous mausoleum in Turkistan.", "saw", ["seed", "see"]),
    q("___ you enjoy the trip?", "Did", ["Were", "Was"]),
    q("I didn’t ___ any photos.", "take", ["took", "taken"]),
    q("We stayed at home ___ it was very cold.", "because", ["so", "but"]),
    q("It was raining, ___ we took a taxi.", "so", ["because", "or"]),
  ], [
    q("The bus was ___. There were no free seats.", "crowded", ["empty", "on time"]),
    q("The train left at exactly 9:00. It was ___.", "on time", ["late", "crowded"]),
    q("We ___ home late in the evening.", "returned", ["visited", "crossed"]),
    q("The ___ from Almaty to Astana takes about 12 hours by train.", "journey", ["ticket", "station"]),
    q("I have a ___ for two nights under the name Sadykov.", "reservation", ["journey", "receipt"]),
    q("You get your room key at the ___.", "front desk", ["bus stop", "platform"]),
    q("Can I ___ now, or is it too early for my room?", "check in", ["check on", "check up"]),
    q("We ___ in a small hotel near the beach for a week.", "stayed", ["returned", "crossed"]),
    q("The receptionist asks: “How was your journey?” Choose the best answer.", "It was fine, thanks.", ["Yes, I do.", "I’m a teacher."]),
    q("Last summer we ___ to the mountains.", "went", ["gone", "go"]),
  ]),
  progress(6, "Food and meals", [
    q("I’d like ___ apple, please.", "an", ["a", "some"]),
    q("There’s ___ milk in the fridge.", "some", ["a", "many"]),
    q("We haven’t got ___ eggs.", "any", ["some", "a"]),
    q("How ___ sugar do you take in your tea?", "much", ["many", "a lot"]),
    q("How ___ people are coming to dinner?", "many", ["much", "any"]),
    q("Is there ___ bread left?", "any", ["a", "many"]),
    q("I bought a cake and a pie. ___ cake was delicious.", "The", ["A", "Some"]),
    q("Choose the correct sentence.", "I love fruit.", ["I love a fruit.", "I love the fruits in general."]),
    q("We need ___ water for the trip.", "a lot of", ["many", "a"]),
    q("Could I have ___ glass of water?", "a", ["an", "any"]),
  ], [
    q("At the shop, please buy a ___ of water.", "bottle", ["bowl", "slice"]),
    q("I’d like a ___ of soup, please.", "bowl", ["bottle", "bag"]),
    q("___ the onion into small pieces.", "Chop", ["Mix", "Order"]),
    q("___ the eggs and the milk together in a bowl.", "Mix", ["Chop", "Order"]),
    q("What does a waiter say?", "Are you ready to order?", ["Do you ready order?", "Are you order?"]),
    q("Could I see the ___, please? I want to choose a dish.", "menu", ["bill", "chef"]),
    q("Which order is polite?", "I’d like the chicken, please.", ["Give chicken.", "Chicken now."]),
    q("Which word is uncountable?", "rice", ["tomato", "egg"]),
    q("We have ten sandwiches. Is that ___ for everyone?", "enough", ["a lot", "much"]),
    q("Which sentence recommends a dish?", "Try the fish soup — it’s great!", ["The menu is big.", "I sat by the window."]),
  ]),
  progress(7, "Travel and transport", [
    q("I ___ swim when I was five.", "couldn’t", ["can’t not", "didn’t could"]),
    q("We ___ find our hotel, so we asked a police officer.", "couldn’t", ["could", "can"]),
    q("She couldn’t ___ because the room was noisy.", "sleep", ["slept", "sleeping"]),
    q("We didn’t ___ the museum. It was closed.", "visit", ["visited", "visiting"]),
    q("The trains ___ on time yesterday.", "weren’t", ["wasn’t", "didn’t"]),
    q("The hotel room ___ very clean.", "wasn’t", ["weren’t", "didn’t"]),
    q("There ___ any free tables in the restaurant.", "weren’t", ["wasn’t", "didn’t"]),
    q("___ you enjoy your stay? — Yes, I did.", "Did", ["Were", "Could"]),
    q("___ you call a taxi for me, please?", "Could", ["Did", "Was"]),
    q("I ___ go to work yesterday. I was ill.", "didn’t", ["wasn’t", "weren’t"]),
  ], [
    q("We went to the island by ___.", "ferry", ["foot", "walk"]),
    q("We walked to the station. We went ___.", "on foot", ["by foot", "with foot"]),
    q("We ___ the last bus, so we took a taxi.", "missed", ["lost", "got"]),
    q("We didn’t have a map and we got ___.", "lost", ["missed", "crowded"]),
    q("The beach was ___. There were people everywhere.", "crowded", ["quiet", "empty"]),
    q("I’d like to ___, please. Here’s my room key.", "check out", ["check in", "get lost"]),
    q("I have a ___ under the name Omarova.", "booking", ["ferry", "passport control"]),
    q("Could I have the Wi-Fi ___, please?", "password", ["key", "booking"]),
    q("Our trip was a real ___! We got lost, missed a bus and met amazing people.", "adventure", ["booking", "ferry"]),
    q("The receptionist asks: “Did you enjoy your stay?” Choose the best answer.", "Yes, I did. Thank you!", ["Yes, I enjoy.", "Yes, I was."]),
  ]),
  progress(8, "Food and drink", [
    q("We haven’t got ___ cheese.", "any", ["some", "a"]),
    q("Would you like ___ tea?", "some", ["any", "a"]),
    q("There are ___ mushrooms in the fridge.", "some", ["any", "a"]),
    q("How ___ eggs do we need?", "many", ["much", "a lot"]),
    q("I don’t drink ___ coffee.", "much", ["many", "a few"]),
    q("She eats ___ vegetables every day.", "a lot of", ["much", "a"]),
    q("I’ve got an onion and a carrot. Peel ___ onion first.", "the", ["an", "a"]),
    q("Put the dish in ___ oven for 20 minutes.", "the", ["an", "a"]),
    q("Choose the correct sentence.", "I love pasta.", ["I love a pasta.", "I love pastas."]),
    q("Can I have ___ glass of water, please?", "a", ["any", "some"]),
  ], [
    q("I need a ___ of milk for the recipe.", "carton", ["slice", "piece"]),
    q("Can I have a ___ of bread?", "slice", ["carton", "bottle"]),
    q("You need a ___ to cut the vegetables.", "knife", ["pan", "oven"]),
    q("___ the potatoes in water for 20 minutes.", "Boil", ["Chop", "Fry"]),
    q("I’m ___! I didn’t have lunch.", "hungry", ["thirsty", "full"]),
    q("The waiter asks: “What would you like to drink?” Choose the best answer.", "A glass of orange juice, please.", ["Yes, I’d like.", "I’m ready to order the bill."]),
    q("What do you say at the end of the meal?", "Could we have the bill, please?", ["Could we have the menu finish?", "Are you ready to order?"]),
    q("Is the soup ___? — Yes, it has a lot of chilli in it.", "spicy", ["sweet", "fresh"]),
    q("I’ll ___ the chicken, please.", "have", ["eat to", "make"]),
    q("What’s ___ the salad? — Tomatoes, cucumber and cheese.", "in", ["on", "at"]),
  ]),
  progress(9, "Shopping", [
    q("Look! She ___ a red coat.", "is wearing", ["wears", "wear"]),
    q("They ___ for the bus right now.", "are waiting", ["wait", "waits"]),
    q("He ___ a tie today.", "isn’t wearing", ["doesn’t wearing", "not wearing"]),
    q("___ you wearing trainers? — Yes, I am.", "Are", ["Do", "Is"]),
    q("I usually ___ to work, but this week I’m taking the bus.", "walk", ["am walking", "walking"]),
    q("Right now, Mum ___ dinner.", "is cooking", ["cooks", "cook"]),
    q("She ___ in a bank. It’s her job.", "works", ["is working now", "work"]),
    q("I love these jeans. I’m buying ___.", "them", ["it", "they"]),
    q("Where’s Daniyar? I need to talk to ___.", "him", ["he", "his"]),
    q("Can you help ___, please? I can’t find my size.", "me", ["I", "my"]),
  ], [
    q("Can I ___ this jacket on, please?", "try", ["fit", "take"]),
    q("Where are the ___ rooms?", "changing", ["trying", "fitting on"]),
    q("It’s too small. Do you have it in a ___?", "large", ["cheap", "sale"]),
    q("The shop assistant asks: “What ___ are you?”", "size", ["fit", "price"]),
    q("It ___ perfectly. I’ll take it.", "fits", ["wears", "tries"]),
    q("Can I pay by ___?", "card", ["cash money", "receipt"]),
    q("You wear ___ on your feet.", "trainers", ["a scarf", "a jumper"]),
    q("It’s cold outside. Put on a warm ___.", "jumper", ["sandals", "shorts"]),
    q("The shoes were in the ___, so they were 50% cheaper.", "sale", ["receipt", "changing room"]),
    q("How much ___ these boots?", "are", ["is", "does"]),
  ]),
  progress(10, "The great outdoors", [
    q("Astana is ___ than Almaty in winter.", "colder", ["more cold", "coldest"]),
    q("This path is ___ than the other one.", "more dangerous", ["dangerouser", "most dangerous"]),
    q("The weather today is ___ than yesterday.", "better", ["gooder", "more good"]),
    q("Is the lake ___ from here than the waterfall?", "further", ["farer", "more far"]),
    q("Mawsynram is one of the ___ places on Earth.", "wettest", ["wetest", "most wet"]),
    q("This is the ___ beautiful beach in the country.", "most", ["more", "much"]),
    q("That was the ___ day of my holiday. It rained all day.", "worst", ["baddest", "worse"]),
    q("We need ___ water before we start the walk.", "to find", ["finding", "find"]),
    q("She decided ___ off early in the morning.", "to set", ["setting", "set"]),
    q("Try ___ get lost in the forest!", "not to", ["to not", "don’t"]),
  ], [
    q("The ___ is very dry. It almost never rains there.", "desert", ["rainforest", "lake"]),
    q("We ___ off at six in the morning to climb the mountain.", "set", ["went", "put"]),
    q("Would you like to come to my party? — I’d ___ to!", "love", ["enjoy", "want"]),
    q("Which answer says no politely?", "I’m sorry, I can’t. I’m busy on Saturday.", ["No. I don’t come.", "I not free."]),
    q("Are you ___ on Friday evening? Let’s have dinner.", "free", ["empty", "busy to"]),
    q("What time does the party ___?", "start", ["begin to", "open up"]),
    q("Take a ___ so you don’t get lost.", "map", ["tent", "sleeping bag"]),
    q("He drives very ___. He never goes too fast.", "carefully", ["careful", "care"]),
    q("The mountain is 4,000 metres ___.", "high", ["tall up", "height"]),
    q("Thanks for ___ me to your barbecue!", "inviting", ["invite", "to invite"]),
  ]),
  progress(11, "The body", [
    q("You look pale. You ___ see a doctor.", "should", ["shouldn’t", "should to"]),
    q("You ___ carry heavy bags with a bad back.", "shouldn’t", ["should", "don’t should"]),
    q("___ I stay at home today? — Yes, you should.", "Should", ["Do", "Am"]),
    q("Have you ever ___ to Turkistan?", "been", ["went", "go"]),
    q("My dad has never ___ a camel.", "ridden", ["rode", "ride"]),
    q("Our team ___ the cup last Saturday.", "won", ["has won", "have won"]),
    q("___ your sister ever tried judo?", "Has", ["Have", "Did"]),
    q("I broke my arm two years ___.", "ago", ["before", "last"]),
    q("When ___ you start doing yoga?", "did", ["have", "are"]),
    q("I’ve ___ been skiing. Is it difficult?", "never", ["ever", "yet"]),
  ], [
    q("You see with your ___.", "eyes", ["ears", "hands"]),
    q("You wear a scarf around your ___.", "neck", ["stomach", "leg"]),
    q("You wear gloves on your ___.", "hands", ["feet", "ears"]),
    q("Your ___ sends blood around your body.", "heart", ["brain", "stomach"]),
    q("We ___ tennis every Sunday.", "play", ["go", "do"]),
    q("She ___ karate at a club near her house.", "does", ["plays", "goes"]),
    q("Let’s go ___ at the ice rink.", "skating", ["surfing", "golf"]),
    q("I feel hot. I’ve got a ___ of 38.", "temperature", ["headache", "cough"]),
    q("The doctor asks: “What’s the ___?”", "matter", ["mattering", "trouble you"]),
    q("I’d like to make an ___ with the doctor, please.", "appointment", ["medicine", "temperature"]),
  ]),
];

const skills1to3: CourseTest = {
  key: 321,
  title: "Skills test · Units 1–3",
  goal: "Reading, listening and writing practice for Units 1–3.",
  intro: skillsIntro,
  minutes: 45,
  parts: [
    {
      title: "Reading",
      prompt: "Read Madina’s blog post and choose the correct answers.",
      passage: lines(
        "## A day in my life",
        "Hi! I’m Madina and I’m 26. I’m from Pavlodar, but I live in Astana now with my sister, Gulnara. She’s a student. She’s tall and has long straight hair. People often think we’re twins, but I’m two years older!",
        "",
        "I’m a receptionist at a big hotel in the city centre. I start work at seven, so I get up at half past five. I don’t have breakfast at home. I have coffee and a sandwich at the hotel. I answer the phone, help guests and give them information about the city. I have to wear a uniform, but I don’t have to work at weekends.",
        "",
        "I finish work at four. On Mondays and Wednesdays I go to an English class. My teacher, Mr Collins, is from Ireland. He’s very funny! At the weekend I usually meet friends or visit my parents in Pavlodar. I never stay at home on Saturday!",
      ),
      questions: [
        q("Where does Madina live now?", "In Astana", ["In Pavlodar", "In Ireland"]),
        q("Who is older?", "Madina", ["Gulnara", "They are the same age."]),
        q("What time does Madina get up?", "At 5:30", ["At 7:00", "At 4:00"]),
        q("Where does she have breakfast?", "At the hotel", ["At home", "At her English class"]),
        q("Which sentence is true?", "She has to wear a uniform.", ["She has to work at weekends.", "She doesn’t have to wear a uniform."]),
        q("What does she usually do at the weekend?", "She meets friends or visits her parents.", ["She stays at home.", "She goes to an English class."]),
      ],
    },
    {
      title: "Listening",
      prompt: "Listen to Timur calling a language school and choose the correct answers.",
      audio: {
        file: "skills-1-3",
        voices: { Receptionist: "f", Timur: "m" },
        script: lines(
          "Receptionist: Good morning, City Language School. Can I help you?",
          "Timur: Hello. I’d like some information about your evening classes, please.",
          "Receptionist: Of course. We have English classes on Tuesdays and Thursdays.",
          "Timur: What time do they start?",
          "Receptionist: At half past six, and they finish at eight.",
          "Timur: And how much does the course cost?",
          "Receptionist: It’s thirty thousand tenge a month.",
          "Timur: Do I have to buy a book?",
          "Receptionist: No, you don’t. The book is free. But you have to do a short test before the first class.",
          "Timur: OK. Where is the school?",
          "Receptionist: We’re on Abai Street, next to the big bookshop.",
          "Timur: Great. Can I leave my name? It’s Timur Akhmetov.",
          "Receptionist: Thank you, Timur. Our teacher, Ms Davis, can call you back this afternoon.",
          "Timur: Perfect. Thanks very much. Goodbye.",
        ),
      },
      questions: [
        q("Which days are the classes?", "Tuesdays and Thursdays", ["Mondays and Wednesdays", "Saturdays and Sundays"]),
        q("What time do the classes finish?", "At 8:00", ["At 6:30", "At 7:30"]),
        q("How much is the course?", "30,000 tenge a month", ["13,000 tenge a month", "30,000 tenge a week"]),
        q("What does Timur have to do before the first class?", "Do a short test", ["Buy a book", "Call the teacher"]),
        q("Where is the school?", "Next to a bookshop", ["Opposite a bank", "Next to a hotel"]),
        q("Who is going to call Timur?", "Ms Davis", ["The receptionist", "Mr Collins"]),
      ],
    },
  ],
  writing: {
    prompt: "Write an email to a new classmate. Say where you are from, describe someone in your family, and say what you do (your job or your studies) and what you do on a typical day. Ask two questions. Write 60–100 words.",
    checklist: ["Say where you are from.", "Describe a person with is and has.", "Describe your day in the present simple.", "Ask two questions."],
    min: 60,
    max: 100,
  },
};

const skills4to6: CourseTest = {
  key: 322,
  title: "Skills test · Units 4–6",
  goal: "Reading, listening and writing practice for Units 4–6.",
  intro: skillsIntro,
  minutes: 45,
  parts: [
    {
      title: "Reading",
      prompt: "Read the travel story and choose the correct answers.",
      passage: lines(
        "## A weekend in Turkistan",
        "Last month my friend Aliya and I went to Turkistan for the weekend. We took the night train from Almaty. It was crowded, but we had beds, so we slept a little.",
        "",
        "We arrived at seven in the morning. Our hotel was in the old part of the city, opposite a small park. There was a café next to the hotel, so we had breakfast there: hot bread, cheese and some very sweet tea.",
        "",
        "After breakfast we visited the famous mausoleum of Khoja Ahmed Yasawi. It was beautiful, but there were a lot of tourists. In the afternoon it was very hot, so we went back to the hotel and slept for two hours!",
        "",
        "In the evening we found a small restaurant near the market. I ordered plov and Aliya had lagman. The food was delicious and it wasn’t expensive. We didn’t want to leave on Sunday!",
      ),
      questions: [
        q("How did they travel to Turkistan?", "By night train", ["By plane", "By bus"]),
        q("Where was the hotel?", "Opposite a park", ["Next to the market", "Near the station"]),
        q("What did they have for breakfast?", "Bread, cheese and tea", ["Plov and lagman", "Eggs and coffee"]),
        q("Why did they go back to the hotel in the afternoon?", "It was very hot.", ["It was raining.", "The mausoleum was closed."]),
        q("What did the writer order in the restaurant?", "Plov", ["Lagman", "Soup"]),
        q("How did they feel on Sunday?", "They didn’t want to leave.", ["They wanted to go home.", "They didn’t like the food."]),
      ],
    },
    {
      title: "Listening",
      prompt: "Listen to a customer ordering in a café and choose the correct answers.",
      audio: {
        file: "skills-4-6",
        voices: { Waiter: "m", Customer: "f" },
        script: lines(
          "Waiter: Good afternoon. Are you ready to order?",
          "Customer: Almost. What’s the soup of the day?",
          "Waiter: It’s tomato soup. It comes with some bread.",
          "Customer: Is it spicy?",
          "Waiter: No, not at all.",
          "Customer: OK, I’d like the tomato soup, please. And could I have a cheese sandwich, too?",
          "Waiter: I’m sorry, we haven’t got any cheese today. We have chicken sandwiches.",
          "Customer: That’s fine. A chicken sandwich, then.",
          "Waiter: Anything to drink?",
          "Customer: A bottle of water, please. Oh, and how much is the apple cake?",
          "Waiter: It’s nine hundred tenge.",
          "Customer: Lovely. One piece, please.",
          "Waiter: So, one tomato soup, one chicken sandwich, a bottle of water and a piece of apple cake.",
          "Customer: That’s right. Thank you.",
        ),
      },
      questions: [
        q("What is the soup of the day?", "Tomato soup", ["Chicken soup", "Vegetable soup"]),
        q("Is the soup spicy?", "No, it isn’t.", ["Yes, a little.", "Yes, very."]),
        q("Why can’t she have a cheese sandwich?", "There isn’t any cheese.", ["It’s too expensive.", "There isn’t any bread."]),
        q("What does she drink?", "Water", ["Tea", "Orange juice"]),
        q("How much is the apple cake?", "900 tenge", ["1,900 tenge", "90 tenge"]),
        q("How many things does she order?", "Four", ["Three", "Five"]),
      ],
    },
  ],
  writing: {
    prompt: "Write a short story about a trip you took. Say where you went and how you travelled, describe the place where you stayed, and say what you ate. Use because or so at least once. Write 60–100 words.",
    checklist: ["Say where and how you travelled.", "Use there was or there were.", "Use the past simple.", "Use because or so."],
    min: 60,
    max: 100,
  },
};

const skills7to9: CourseTest = {
  key: 323,
  title: "Skills test · Units 7–9",
  goal: "Reading, listening and writing practice for Units 7–9.",
  intro: skillsIntro,
  minutes: 45,
  parts: [
    {
      title: "Reading",
      prompt: "Read Sam’s post and choose the correct answers.",
      passage: lines(
        "## My last day in Almaty",
        "Right now I’m sitting in a small café near the Green Bazaar and I’m drinking a cup of black tea with milk. It’s my last day in Kazakhstan, so I’m writing about my week.",
        "",
        "On Monday I took the train from Astana. The journey was long — almost thirteen hours — and I couldn’t sleep because the man next to me was very noisy. In Almaty I wanted to go to the mountains, but on Tuesday and Wednesday it rained, so I couldn’t go.",
        "",
        "This morning I went shopping at the bazaar. It wasn’t quiet! There were hundreds of people. I bought dried apricots and nuts for my mum and a warm hat for me. The hat was too big at first, but the seller found a smaller one. I don’t usually like shopping, but today I loved it.",
        "",
        "Now the people around me are eating lagman and laughing. I’m going to miss this place!",
      ),
      questions: [
        q("Where is Sam now?", "In a café", ["On a train", "In the mountains"]),
        q("Why couldn’t Sam sleep on the train?", "The man next to Sam was noisy.", ["The train was cold.", "The journey was short."]),
        q("Why didn’t Sam go to the mountains?", "It rained.", ["Sam was ill.", "The bus was full."]),
        q("What did Sam buy as a present?", "Dried apricots and nuts", ["A warm hat", "Black tea"]),
        q("What was the problem with the hat?", "It was too big.", ["It was too expensive.", "It was the wrong colour."]),
        q("Which sentence is true?", "Sam doesn’t usually like shopping.", ["Sam usually loves shopping.", "Sam went shopping every day."]),
      ],
    },
    {
      title: "Listening",
      prompt: "Listen to Daniyar in a clothes shop and choose the correct answers.",
      audio: {
        file: "skills-7-9",
        voices: { Assistant: "f", Daniyar: "m" },
        script: lines(
          "Assistant: Hello! Can I help you?",
          "Daniyar: Yes, please. Do you have this jacket in blue?",
          "Assistant: Let me look. Yes, we do. What size are you?",
          "Daniyar: Medium, I think.",
          "Assistant: Here you are. The changing rooms are over there, next to the shoes.",
          "Assistant: How is it?",
          "Daniyar: Hmm, it’s a bit small. Have you got a large?",
          "Assistant: Sorry, not in blue. We’ve got a large in black.",
          "Daniyar: OK. Can I try the black one?",
          "Assistant: Of course.",
          "Daniyar: Yes, this one fits. I’ll take it. How much is it?",
          "Assistant: It’s twenty-four thousand tenge, but today everything is twenty per cent cheaper.",
          "Daniyar: Great! Can I pay by card?",
          "Assistant: Yes, of course.",
        ),
      },
      questions: [
        q("What colour jacket does Daniyar ask for first?", "Blue", ["Black", "Brown"]),
        q("Where are the changing rooms?", "Next to the shoes", ["Next to the door", "Upstairs"]),
        q("What’s the problem with the medium jacket?", "It’s a bit small.", ["It’s too big.", "It’s the wrong colour."]),
        q("Which jacket does he buy?", "A large black jacket", ["A large blue jacket", "A medium black jacket"]),
        q("What’s special about today?", "Everything is 20% cheaper.", ["The jackets are free.", "The shop closes early."]),
        q("How does he pay?", "By card", ["In cash", "He doesn’t buy anything."]),
      ],
    },
  ],
  writing: {
    prompt: "You’re on a day out in a town or city. Write a Telegram message to a friend. Say where you are and what you’re doing right now, what you did this morning, and something you bought or ate. Write 60–100 words.",
    checklist: ["Use the present continuous for now.", "Use the past simple for this morning.", "Name something you bought or ate.", "End with a question for your friend."],
    min: 60,
    max: 100,
  },
};

const midCourse: CourseTest = {
  key: 340,
  title: "Mid-course test · Units 1–6",
  goal: "Grammar, vocabulary, reading, listening and writing from Units 1–6.",
  intro: lines(
    "This test covers Units 1–6. It has six parts: grammar, vocabulary, reading, two listening parts and writing.",
    "",
    "- Do the test without looking at the lessons.",
    "- You can play each recording more than once.",
    "- Send your score to your teacher after each part, and send your writing at the end.",
  ),
  minutes: 60,
  parts: [
    {
      title: "Grammar",
      prompt: "Choose the correct answer.",
      questions: [
        q("My brother and I ___ students.", "are", ["is", "am"]),
        q("She ___ coffee in the morning.", "doesn’t drink", ["don’t drink", "not drinks"]),
        q("___ your parents live in Almaty?", "Do", ["Does", "Are"]),
        q("Choose the correct sentence.", "He is often tired after work.", ["He often is tired after work.", "Often he tired after work."]),
        q("We ___ wear a uniform at work. It’s the rule.", "have to", ["has to", "don’t have to"]),
        q("___ there a supermarket near your house?", "Is", ["Are", "Does"]),
        q("You ___ use your phone here. It’s a hospital.", "can’t", ["can", "don’t have to"]),
        q("We ___ in Shymkent last summer.", "were", ["was", "did"]),
        q("Did you ___ the new film?", "see", ["saw", "seen"]),
        q("How ___ water do you drink every day?", "much", ["many", "any"]),
      ],
    },
    {
      title: "Vocabulary",
      prompt: "Choose the correct answer.",
      questions: [
        q("Your father’s brother is your ___.", "uncle", ["aunt", "cousin"]),
        q("She has long ___ hair.", "curly", ["tall", "glasses"]),
        q("I ___ up at 6:30 on weekdays.", "wake", ["start", "have"]),
        q("A person who works at a hotel desk is a ___.", "receptionist", ["photographer", "chef"]),
        q("Where can I ___ for the evening course?", "enroll", ["return", "cross"]),
        q("You can buy medicine at the ___.", "pharmacy", ["bakery", "library"]),
        q("The museum is ___ the bank. Just cross the road.", "opposite", ["between", "under"]),
        q("The train was ___. We had to stand all the way.", "crowded", ["on time", "empty"]),
        q("I have a ___ for two nights. My name’s Ivanova.", "reservation", ["journey", "menu"]),
        q("Can I have a ___ of soup, please?", "bowl", ["bag", "bottle"]),
      ],
    },
    {
      title: "Reading",
      prompt: "Read Dina’s email and choose the correct answers.",
      passage: lines(
        "## Our new flat",
        "Hi Asel,",
        "",
        "How are you? We moved to our new flat last Saturday! It’s on the fourth floor of a modern building in the city centre. There are two bedrooms, a big kitchen and a small balcony. From the balcony we can see the mountains.",
        "",
        "The neighbourhood is great. There’s a bakery opposite our building, and the bread is delicious. There’s also a park five minutes away, so I go running there in the morning. The only problem: there isn’t a lift, so we have to carry everything up the stairs!",
        "",
        "My husband, Ruslan, works near here now, so he doesn’t have to take the bus. He walks to work. I still take the metro. It takes about twenty minutes.",
        "",
        "Come and visit us next weekend! We can cook dinner together.",
        "",
        "Love,",
        "Dina",
      ),
      questions: [
        q("When did Dina move?", "Last Saturday", ["Last month", "Next weekend"]),
        q("What can they see from the balcony?", "The mountains", ["The park", "The bakery"]),
        q("What is the problem with the building?", "There isn’t a lift.", ["It’s old.", "It’s far from the centre."]),
        q("How does Ruslan get to work?", "He walks.", ["By bus", "By metro"]),
        q("What does Dina want Asel to do?", "Visit them next weekend", ["Help them move", "Cook dinner for them"]),
      ],
    },
    {
      title: "Listening 1",
      prompt: "Listen to two new classmates and choose the correct answers.",
      audio: {
        file: "mid-course-1",
        voices: { Ben: "m", Aisha: "f" },
        script: lines(
          "Ben: Hi! Are you new here too?",
          "Aisha: Yes, I am. I’m Aisha. I’m from Kostanay.",
          "Ben: Nice to meet you. I’m Ben. I’m from Manchester, in England, but my mum lives in Almaty, so I’m here for a year.",
          "Aisha: Wow. Is it very cold here in winter?",
          "Ben: Yes, it is! What do you do, Aisha?",
          "Aisha: I’m a student. I’m doing a design course at the university. And you?",
          "Ben: I teach English at a school near here. I start at eight, so I get up very early.",
          "Aisha: Do you like it?",
          "Ben: Yes, I love it. Oh, are you going to the welcome party tonight?",
          "Aisha: What time does it start?",
          "Ben: At seven, in the café next to the library.",
          "Aisha: Great. See you there!",
        ),
      },
      questions: [
        q("Where is Aisha from?", "Kostanay", ["Manchester", "Almaty"]),
        q("Why is Ben in Almaty?", "His mum lives there.", ["He studies design.", "He works at the university."]),
        q("What does Aisha study?", "Design", ["English", "Music"]),
        q("What time does Ben start work?", "At eight", ["At seven", "At nine"]),
        q("Where is the welcome party?", "In the café next to the library", ["In the library", "At Ben’s school"]),
      ],
    },
    {
      title: "Listening 2",
      prompt: "Listen to an agent showing a flat to a customer and choose the correct answers.",
      audio: {
        file: "mid-course-2",
        voices: { Agent: "m", Customer: "f" },
        script: lines(
          "Agent: So, this is the living room. It’s quite big, and there are two large windows.",
          "Customer: It’s lovely and light. Is there a washing machine?",
          "Agent: Yes, there is. It’s in the kitchen, under the window. And the fridge is new.",
          "Customer: How many bedrooms are there?",
          "Agent: There are two bedrooms and a small office.",
          "Customer: Is there a garage?",
          "Agent: No, there isn’t, sorry. But you can park in the street.",
          "Customer: And how do I get to the city centre?",
          "Agent: There’s a bus stop opposite the building. It takes about fifteen minutes by bus.",
          "Customer: How much is the rent?",
          "Agent: It’s two hundred thousand tenge a month.",
          "Customer: Can I see the bedrooms?",
          "Agent: Of course. Come this way.",
        ),
      },
      questions: [
        q("Where is the washing machine?", "In the kitchen", ["In the bathroom", "In the living room"]),
        q("How many bedrooms are there?", "Two", ["One", "Three"]),
        q("Where can you park a car?", "In the street", ["In the garage", "Behind the building"]),
        q("How long does it take to get to the city centre by bus?", "About 15 minutes", ["About 5 minutes", "About 50 minutes"]),
        q("How much is the rent?", "200,000 tenge a month", ["120,000 tenge a month", "200,000 tenge a week"]),
      ],
    },
  ],
  writing: {
    prompt: "Write about your normal week. Say what you do on different days and at what times. Include at least five activities and use first, next, then and finally. Write 80–150 words.",
    checklist: ["Include five activities.", "Give days and times (on Monday, at seven).", "Use first, next, then and finally.", "Use usually, often or never."],
    min: 80,
    max: 150,
  },
};

/** The tests that follow each unit, keyed by unit number. */
export const elementaryTests: Record<number, CourseTest[]> = Object.fromEntries(
  progressTests.map((test, index) => {
    const unit = index + 1;
    const extras: Record<number, CourseTest[]> = { 3: [skills1to3], 6: [skills4to6, midCourse], 9: [skills7to9] };
    const extra = extras[unit] ?? [];
    return [unit, [test, ...extra]];
  }),
);

/** Every recording used by the tests (for scripts/build-audio.ts). */
export const testRecordings: TestAudio[] = Object.values(elementaryTests)
  .flat()
  .flatMap((test) => test.parts.flatMap((part) => (part.audio ? [part.audio] : [])));
