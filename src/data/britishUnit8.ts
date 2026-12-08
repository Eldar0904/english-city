import type { LocalText, Unit } from "./elementaryA2Units.ts";
import type { QuizQuestion } from "../lib/types.ts";

// Course content is shown in English in every interface language, so this unit is written in English only.
const en = (text: string): LocalText => ({ en: text, kk: text, ru: text });
const q = (question: string, options: [string, string, string], correct: 0 | 1 | 2): QuizQuestion => ({ question, options, correct });

const warmUp = [
  "Answer the questions with a partner or think about them.\n",
  "- What do you usually have for breakfast?",
  "- Do you eat a lot of bread?",
  "- How many cups of tea do you drink a day?",
].join("\n");

// An original text for lesson 8.2.
const breakfastArticle = [
  "Read the article. Find two things people eat or drink in each country.",
  "> **Japan.** A lot of people eat rice, fish and miso soup for breakfast. They don't eat much bread, and they don't drink much coffee in the morning. Green tea is more popular.",
  "> **Mexico.** Breakfast is often big. Many families eat eggs with beans, tortillas and a lot of spicy sauce.",
  "> **Turkey.** A typical breakfast has many small plates: cheese, olives, tomatoes, cucumbers, honey and a jar of jam. People drink a lot of black tea from small glasses.",
  "> **Kazakhstan.** Many people start the day with tea with milk, bread, butter and sometimes baursaks. How many cups of tea do you drink in the morning?",
].join("\n\n");

/** Unit 8 of the British edition syllabus: food and drink. Original English City lessons. */
export const britishUnit8: Unit = {
  title: en("Food and drink"),
  outcome: en("Talk about the food you eat, say how much and how many, give a recipe, and order food in a restaurant."),
  writing: en("Write an online review of a real or imaginary restaurant or café. Say where it is and what you ordered. Say one thing that was good and one thing that wasn't. Use some, any, much or many at least twice, and give the restaurant a score out of five."),
  writingModel: "Green Garden Café, Almaty ★★★★☆ We went to Green Garden on Saturday. I had the vegetable soup and some fresh bread, and my friend had the chicken salad. The soup was hot and delicious, but there wasn't any salt on the table. There are a lot of desserts on the menu, so we shared a piece of honey cake. The waiters were friendly. Good food and good prices!",
  checklist: ["Say where the restaurant is and what you ordered.", "Use some/any and much/many at least twice.", "Give one good point, one bad point and a score."],
  lessons: [
    {
      title: en("I'm hungry!"),
      goal: en("Talk about the food you eat with countable and uncountable nouns, some and any."),
      rule: en("Countable nouns have a singular and a plural: an egg, two eggs, a tomato, some tomatoes. Uncountable nouns have no plural and no a/an: rice, cheese, butter, pasta, tea. Use some in positive sentences: There are some eggs. There's some cheese. Use any in negatives and most questions: We haven't got any rice. Are there any mushrooms? To offer or ask for something, use some: Would you like some tea? Can I have some water?"),
      tryIt: en("Open your fridge or imagine it. Say three things that are there and two things that aren't. Use some and any."),
      model: [
        "Ali: I'm hungry! Is there any food in the fridge?",
        "Mira: There are some eggs and there's some cheese, but there isn't any bread.",
        "Ali: Are there any tomatoes? — Mira: Yes, there are. Let's make an omelette!",
      ],
      words: [
        ["cheese", "ірімшік", "сыр", "There's some cheese in the fridge."],
        ["butter", "сары май", "сливочное масло", "I have bread and butter for breakfast."],
        ["egg", "жұмыртқа", "яйцо", "We need six eggs for the cake."],
        ["rice", "күріш", "рис", "Is there any rice for dinner?"],
        ["pasta", "макарон", "паста, макароны", "My children love pasta with cheese."],
        ["mushroom", "саңырауқұлақ", "гриб", "I don't like mushrooms on pizza."],
        ["lettuce", "салат жапырағы", "салат-латук", "Wash the lettuce for the salad."],
        ["prawn", "асшаян", "креветка", "Are there any prawns in this soup?"],
        ["crisps", "чипсы", "чипсы", "We haven't got any crisps."],
      ],
      speak: ["Is there any food in the fridge?", "There are some eggs, but there isn't any bread.", "Would you like some tea?"],
      quiz: [
        q("There ___ some cheese in the fridge.", ["is", "are", "be"], 0),
        q("We haven't got ___ rice.", ["some", "any", "a"], 1),
        q("Which noun is uncountable?", ["egg", "tomato", "butter"], 2),
        q("Would you like ___ tea?", ["any", "some", "a"], 1),
        q("Are there ___ mushrooms on the pizza?", ["any", "a", "much"], 0),
      ],
    },
    {
      title: en("What we eat"),
      goal: en("Talk about the food your family eats with much, many and a lot of."),
      intro: [
        { heading: en("Warm-up"), text: en(warmUp) },
        { heading: en("Breakfast around the world"), text: en(breakfastArticle) },
      ],
      rule: en("Use many with plural countable nouns: How many eggs? We don't eat many sweets. Use much with uncountable nouns: How much rice? I don't drink much coffee. Use a lot of with both: a lot of eggs, a lot of rice. In positive sentences, a lot of is more natural than much: I drink a lot of tea, not I drink much tea. To count uncountable food, use a container: a bottle of water, a carton of milk, a jar of honey, a packet of rice, a tin of tomatoes, a box of chocolates."),
      tryIt: en("Ask a partner three questions about food and drink with How much …? and How many …? Answer with a lot, not much, not many or a number."),
      model: [
        "How many eggs do you eat a week? — Not many. About two.",
        "How much water do you drink? — A lot! Two bottles a day.",
        "We need a carton of milk, a jar of honey and two tins of tomatoes.",
      ],
      words: [
        ["bottle", "бөтелке", "бутылка", "I drink a bottle of water every day."],
        ["carton", "қорап (сүт, шырын)", "пакет (молока, сока)", "Can you buy a carton of milk?"],
        ["jar", "шыны банка", "банка (стеклянная)", "There's a jar of honey on the table."],
        ["packet", "пакет, пачка", "пачка, пакет", "We need a packet of rice."],
        ["tin", "консерві банкасы", "консервная банка", "Open a tin of tomatoes."],
        ["box", "қорап", "коробка", "She bought a box of chocolates."],
        ["bag", "пакет, қап", "пакет, мешок", "Put the apples in a bag."],
      ],
      reading: [
        q("What do many people in Japan drink in the morning?", ["Coffee", "Green tea", "Orange juice"], 1),
        q("Which breakfast has a lot of small plates?", ["Turkish", "Mexican", "Japanese"], 0),
        q("What do many Mexican families eat for breakfast?", ["Rice and fish", "Eggs, beans and tortillas", "Cheese and olives"], 1),
        q("Which sentence about Japan is true?", ["People eat a lot of bread.", "People don't eat much bread.", "People drink a lot of coffee."], 1),
      ],
      speak: ["How many eggs do you eat a week?", "I don't drink much coffee.", "Can you buy a carton of milk?"],
      quiz: [
        q("How ___ eggs do you need?", ["much", "many", "a lot"], 1),
        q("I don't drink ___ coffee.", ["many", "much", "a lot"], 1),
        q("She eats ___ fruit every day.", ["a lot of", "many", "much of"], 0),
        q("Can you buy a ___ of milk?", ["carton", "tin", "box"], 0),
        q("Choose the correct sentence.", ["How much bananas do you want?", "How many bananas do you want?", "How many banana do you want?"], 1),
      ],
      writing: {
        prompt: en("Ask a partner or someone in your family about what they eat, or write about yourself. Write 5–6 sentences. Use much, many and a lot of, and at least one container, such as a bottle of water."),
        checklist: ["Use many with plural nouns and much with uncountable nouns.", "Use a lot of in a positive sentence.", "Include one container, such as a bottle of water."],
      },
    },
    {
      title: en("Yes, chef!"),
      goal: en("Talk about ingredients and give a recipe with a/an, the and no article."),
      rule: en("Use a/an the first time you mention one thing: I've got an onion and a carrot. Use the when the listener knows which one, often because you mentioned it before: Peel the onion. Use the for things there is only one of in a place: Put it in the oven. Use no article for things in general: I love pasta. Vegetables are good for you."),
      tryIt: en("Choose a simple dish you can make. Give four steps with the verbs from this lesson. Use a/an, the and no article."),
      model: [
        "Take an onion and a carrot. Peel the onion and chop the carrot.",
        "Fry the vegetables in a pan for five minutes. Beat two eggs and add them.",
        "Grate some cheese on top and serve. — I love omelettes! Eggs are cheap and healthy.",
      ],
      words: [
        ["peel", "аршу", "чистить (от кожуры)", "Peel the potatoes."],
        ["chop", "турау", "нарезать", "Chop the onion into small pieces."],
        ["fry", "қуыру", "жарить", "Fry the vegetables in a little oil."],
        ["beat", "көпірту", "взбивать", "Beat the eggs with a fork."],
        ["grate", "үгу", "натирать (на тёрке)", "Grate some cheese on top."],
        ["mix", "араластыру", "смешивать", "Mix the flour and the milk."],
        ["add", "қосу", "добавлять", "Add some salt."],
        ["serve", "дастарқанға беру", "подавать (к столу)", "Serve the soup hot."],
      ],
      speak: ["Peel the onion and chop the carrot.", "Beat two eggs and add them.", "Grate some cheese on top and serve."],
      quiz: [
        q("I've got ___ onion and a carrot.", ["a", "an", "the"], 1),
        q("I've got an onion. Peel ___ onion first.", ["a", "an", "the"], 2),
        q("___ vegetables are good for you.", ["The", "A", "(no article)"], 2),
        q("Cut the carrot into small pieces. Which verb means this?", ["chop", "fry", "serve"], 0),
        q("Put the cake in ___ oven for forty minutes.", ["a", "the", "an"], 1),
      ],
    },
    {
      title: en("Ordering in a restaurant"),
      goal: en("Order food and drink in a restaurant and ask about the menu."),
      rule: en("To order, say: I'd like the soup, please. I'll have the chicken. Could I have a glass of water? The waiter asks: Are you ready to order? What would you like to drink? Anything else? To ask about food: What's in the salad? Is it spicy? At the end: Could we have the bill, please?"),
      tryIt: en("Act out ordering a meal for two people. Order a main course and a drink, ask one question about the food, and ask for the bill."),
      model: [
        "Waiter: Are you ready to order? — Guest: Yes. I'd like the vegetable soup, please.",
        "Guest: What's in the chicken salad? — Waiter: Chicken, lettuce, tomatoes and a little cheese.",
        "Guest: I'll have that, and a bottle of water. … Could we have the bill, please?",
      ],
      words: [
        ["menu", "мәзір", "меню", "Can I see the menu, please?"],
        ["waiter", "даяшы", "официант", "The waiter was very friendly."],
        ["starter", "тіскебасар", "закуска", "I'd like the soup as a starter."],
        ["main course", "негізгі тағам", "основное блюдо", "For the main course, I'll have the fish."],
        ["dessert", "десерт", "десерт", "Would you like a dessert?"],
        ["spicy", "ащы", "острый", "Is the chicken spicy?"],
        ["bill", "есеп-шот", "счёт", "Could we have the bill, please?"],
      ],
      speak: ["I'd like the vegetable soup, please.", "What's in the chicken salad?", "Could we have the bill, please?"],
      quiz: [
        q("Which sentence does the waiter say?", ["Are you ready to order?", "I'd like the soup.", "Could we have the bill?"], 0),
        q("You want to pay. What do you say?", ["Could we have the menu?", "Could we have the bill, please?", "Is it spicy?"], 1),
        q("___ like the fish, please.", ["I'd", "I'm", "I have"], 0),
      ],
    },
  ],
  checkpoint: [
    q("There isn't ___ milk in the fridge.", ["some", "any", "many"], 1),
    q("How ___ bottles of water do we need?", ["much", "many", "a lot"], 1),
    q("I've got ___ apple and a banana.", ["a", "an", "the"], 1),
    q("Can you buy a ___ of tomatoes?", ["tin", "carton", "bottle"], 0),
    q("Fry ___ onions for five minutes.", ["the", "a", "an"], 0),
    q("You want to order. What do you say?", ["I'd like the chicken, please.", "Could we have the bill?", "Anything else?"], 0),
  ],
};
