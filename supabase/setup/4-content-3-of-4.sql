-- Step 4. Plans, payment details and courses, part 3 of 4.
begin;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Grammar', 'Grammar', 'Grammar', 'Choose the correct answer.', 'Choose the correct answer.', 'Choose the correct answer.', '{"questions":[{"question":"My brother and I ___ students.","options":["is","am","are"],"correct":2},{"question":"She ___ coffee in the morning.","options":["don’t drink","not drinks","doesn’t drink"],"correct":2},{"question":"___ your parents live in Almaty?","options":["Does","Do","Are"],"correct":1},{"question":"Choose the correct sentence.","options":["He often is tired after work.","He is often tired after work.","Often he tired after work."],"correct":1},{"question":"We ___ wear a uniform at work. It’s the rule.","options":["has to","don’t have to","have to"],"correct":2},{"question":"___ there a supermarket near your house?","options":["Are","Does","Is"],"correct":2},{"question":"You ___ use your phone here. It’s a hospital.","options":["can’t","can","don’t have to"],"correct":0},{"question":"We ___ in Shymkent last summer.","options":["was","were","did"],"correct":1},{"question":"Did you ___ the new film?","options":["see","saw","seen"],"correct":0},{"question":"I love ___ to music in the car.","options":["listen","listening","listens"],"correct":1}],"report":true}'::jsonb, '00000000-0000-4000-8000-000000303401', '00000000-0000-4000-8000-000000003340', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Vocabulary', 'Vocabulary', 'Vocabulary', 'Choose the correct answer.', 'Choose the correct answer.', 'Choose the correct answer.', '{"questions":[{"question":"Your father’s brother is your ___.","options":["aunt","cousin","uncle"],"correct":2},{"question":"She has long ___ hair.","options":["tall","glasses","curly"],"correct":2},{"question":"I ___ up at 6:30 on weekdays.","options":["start","wake","have"],"correct":1},{"question":"A person who works at a hotel desk is a ___.","options":["photographer","receptionist","chef"],"correct":1},{"question":"Where can I ___ for the evening course?","options":["return","cross","enroll"],"correct":2},{"question":"Doctors and nurses often work long ___.","options":["hours","times","days"],"correct":0},{"question":"The museum is ___ the bank. Just cross the road.","options":["opposite","between","under"],"correct":0},{"question":"Put the milk in the ___.","options":["cooker","fridge","cupboard"],"correct":1},{"question":"Can you ___? — Yes, I can. I go to the swimming pool every week.","options":["drive","cook","swim"],"correct":2},{"question":"We saw a lot of paintings at the art ___.","options":["concert","exhibition","festival"],"correct":1}],"report":true}'::jsonb, '00000000-0000-4000-8000-000000303402', '00000000-0000-4000-8000-000000003340', 2) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Reading', 'Reading', 'Reading', 'Read Dina’s email and choose the correct answers.', 'Read Dina’s email and choose the correct answers.', 'Read Dina’s email and choose the correct answers.', '{"questions":[{"question":"When did Dina move?","options":["Last month","Last Saturday","Next weekend"],"correct":1},{"question":"What can they see from the balcony?","options":["The park","The mountains","The bakery"],"correct":1},{"question":"What is the problem with the building?","options":["There isn’t a lift.","It’s old.","It’s far from the centre."],"correct":0},{"question":"How does Ruslan get to work?","options":["By bus","He walks.","By metro"],"correct":1},{"question":"What does Dina want Asel to do?","options":["Help them move","Cook dinner for them","Visit them next weekend"],"correct":2}],"passage":"## Our new flat\nHi Asel,\n\nHow are you? We moved to our new flat last Saturday! It’s on the fourth floor of a modern building in the city centre. There are two bedrooms, a big kitchen and a small balcony. From the balcony we can see the mountains.\n\nThe neighbourhood is great. There’s a bakery opposite our building, and the bread is delicious. There’s also a park five minutes away, so I go running there in the morning. The only problem: there isn’t a lift, so we have to carry everything up the stairs!\n\nMy husband, Ruslan, works near here now, so he doesn’t have to take the bus. He walks to work. I still take the metro. It takes about twenty minutes.\n\nCome and visit us next weekend! We can cook dinner together.\n\nLove,\nDina","report":true}'::jsonb, '00000000-0000-4000-8000-000000303403', '00000000-0000-4000-8000-000000003340', 3) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Listening 1', 'Listening 1', 'Listening 1', 'Listen to two new classmates and choose the correct answers.', 'Listen to two new classmates and choose the correct answers.', 'Listen to two new classmates and choose the correct answers.', '{"questions":[{"question":"Where is Aisha from?","options":["Manchester","Kostanay","Almaty"],"correct":1},{"question":"Why is Ben in Almaty?","options":["He studies design.","His mum lives there.","He works at the university."],"correct":1},{"question":"What does Aisha study?","options":["English","Design","Music"],"correct":1},{"question":"What time does Ben start work?","options":["At eight","At seven","At nine"],"correct":0},{"question":"Where is the welcome party?","options":["In the café next to the library","In the library","At Ben’s school"],"correct":0}],"audio":"/audio/tests/mid-course-1.mp3","script":"Ben: Hi! Are you new here too?\nAisha: Yes, I am. I’m Aisha. I’m from Kostanay.\nBen: Nice to meet you. I’m Ben. I’m from Manchester, in England, but my mum lives in Almaty, so I’m here for a year.\nAisha: Wow. Is it very cold here in winter?\nBen: Yes, it is! What do you do, Aisha?\nAisha: I’m a student. I’m doing a design course at the university. And you?\nBen: I teach English at a school near here. I start at eight, so I get up very early.\nAisha: Do you like it?\nBen: Yes, I love it. Oh, are you going to the welcome party tonight?\nAisha: What time does it start?\nBen: At seven, in the café next to the library.\nAisha: Great. See you there!","report":true}'::jsonb, '00000000-0000-4000-8000-000000303404', '00000000-0000-4000-8000-000000003340', 4) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Listening 2', 'Listening 2', 'Listening 2', 'Listen to an agent showing a flat to a customer and choose the correct answers.', 'Listen to an agent showing a flat to a customer and choose the correct answers.', 'Listen to an agent showing a flat to a customer and choose the correct answers.', '{"questions":[{"question":"Where is the washing machine?","options":["In the bathroom","In the living room","In the kitchen"],"correct":2},{"question":"How many bedrooms are there?","options":["One","Three","Two"],"correct":2},{"question":"Where can you park a car?","options":["In the garage","In the street","Behind the building"],"correct":1},{"question":"How long does it take to get to the city centre by bus?","options":["About 5 minutes","About 15 minutes","About 50 minutes"],"correct":1},{"question":"How much is the rent?","options":["120,000 tenge a month","200,000 tenge a month","200,000 tenge a week"],"correct":1}],"audio":"/audio/tests/mid-course-2.mp3","script":"Agent: So, this is the living room. It’s quite big, and there are two large windows.\nCustomer: It’s lovely and light. Is there a washing machine?\nAgent: Yes, there is. It’s in the kitchen, under the window. And the fridge is new.\nCustomer: How many bedrooms are there?\nAgent: There are two bedrooms and a small office.\nCustomer: Is there a garage?\nAgent: No, there isn’t, sorry. But you can park in the street.\nCustomer: And how do I get to the city centre?\nAgent: There’s a bus stop opposite the building. It takes about fifteen minutes by bus.\nCustomer: How much is the rent?\nAgent: It’s two hundred thousand tenge a month.\nCustomer: Can I see the bedrooms?\nAgent: Of course. Come this way.","report":true}'::jsonb, '00000000-0000-4000-8000-000000303405', '00000000-0000-4000-8000-000000003340', 5) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('writing', 'Письмо', 'Жазылым', 'Writing', 'Write about your normal week. Say what you do on different days and at what times. Include at least five activities and use first, next, then and finally. Write 80–150 words.', 'Write about your normal week. Say what you do on different days and at what times. Include at least five activities and use first, next, then and finally. Write 80–150 words.', 'Write about your normal week. Say what you do on different days and at what times. Include at least five activities and use first, next, then and finally. Write 80–150 words.', '{"min_words":80,"max_words":150,"checklist":["Include five activities.","Give days and times (on Monday, at seven).","Use first, next, then and finally.","Use usually, often or never."]}'::jsonb, '00000000-0000-4000-8000-000000303406', '00000000-0000-4000-8000-000000003340', 6) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003025', '00000000-0000-4000-8000-000000000500', 37, 25, '7.1 Как мы добрались', '7.1 Қалай жеттік?', '7.1 Getting there', 'Говорите о транспорте и о том, что вы смогли или не смогли сделать в поездке.', 'Көлік туралы айтып, сапарда не істей алғаныңызды немесе не істей алмағаныңызды айтыңыз.', 'Talk about transport and say what you could or couldn''t do on a journey.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003025', '', '## Прочитайте пример

- We went to Burabay by train. From the window we could see the lakes.
- The last bus left at nine, and we missed it. We couldn''t find a taxi, so we walked back on foot.
- It was a real adventure! — Could you sleep on the night train? — No, I couldn''t. It was too noisy.

## Языковая подсказка

Для того, что было возможно в прошлом, используйте could + глагол, а если это было невозможно — couldn''t + глагол: We could see the mountains. I couldn''t find a taxi. Could и couldn''t одинаковы для всех лиц, а следующий глагол без -ed: she couldn''t sleep, а не she couldn''t slept. С транспортом используйте by: by bus, by train, by plane. А пешком — on foot.

## Попробуйте сами

Вспомните одну поездку. Расскажите, как вы добирались, что смогли сделать и чего не смогли.', '## Үлгіні оқыңыз

- We went to Burabay by train. From the window we could see the lakes.
- The last bus left at nine, and we missed it. We couldn''t find a taxi, so we walked back on foot.
- It was a real adventure! — Could you sleep on the night train? — No, I couldn''t. It was too noisy.

## Қолданатын тілдік үлгі

Өткен шақта мүмкін болған әрекет үшін could + етістік, мүмкін болмаған әрекет үшін couldn''t + етістік қолданыңыз: We could see the mountains. I couldn''t find a taxi. Could пен couldn''t барлық жақта өзгермейді, ал келесі етістікке -ed жалғанбайды: she couldn''t sleep (she couldn''t slept емес). Көлікпен by қолданылады: by bus, by train, by plane. Ал жаяу жүру — on foot.

## Өзіңіз қолданып көріңіз

Есіңізде қалған бір сапарды ойлаңыз. Қалай барғаныңызды, не істей алғаныңызды және не істей алмағаныңызды айтыңыз.', '## Read the example

- We went to Burabay by train. From the window we could see the lakes.
- The last bus left at nine, and we missed it. We couldn''t find a taxi, so we walked back on foot.
- It was a real adventure! — Could you sleep on the night train? — No, I couldn''t. It was too noisy.

## Language to use

Use could + verb for something that was possible in the past, and couldn''t + verb when it was not possible: We could see the mountains. I couldn''t find a taxi. Could and couldn''t are the same for all people, and the next verb has no -ed: she couldn''t sleep, not she couldn''t slept. With transport, use by: by bus, by train, by plane. But walking is on foot.

## Try it yourself

Think of a journey you remember. Say how you travelled, one thing you could do and one thing you couldn''t do.') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('vocabulary', 'Ключевые слова', 'Негізгі сөздер', 'Key words', 'Послушайте слова и проверьте их значения.', 'Сөздерді тыңдап, мағынасын тексеріңіз.', 'Listen to the words and check their meanings.', '{"words":[{"term":"ferry","kk":"паром","ru":"паром","example":"We took a ferry to the island."},{"term":"miss (a bus)","kk":"(көлікке) үлгермеу","ru":"опоздать (на автобус)","example":"We missed the last bus."},{"term":"get lost","kk":"адасып кету","ru":"заблудиться","example":"We got lost in the old town."},{"term":"on foot","kk":"жаяу","ru":"пешком","example":"We walked back on foot."},{"term":"adventure","kk":"шытырман оқиға","ru":"приключение","example":"The trip was a real adventure."}]}'::jsonb, '00000000-0000-4000-8000-000000300251', '00000000-0000-4000-8000-000000003025', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('pronunciation', 'Послушайте и произнесите', 'Тыңдаңыз және айтыңыз', 'Listen and speak', 'Послушайте, повторите каждую фразу и запишите свой голос.', 'Тыңдаңыз, әр сөйлемді қайталаңыз да, даусыңызды жазыңыз.', 'Listen, repeat each phrase, and record yourself.', '{"phrases":[{"text":"We went to Burabay by train."},{"text":"We couldn''t find a taxi."},{"text":"Could you sleep on the night train?"}]}'::jsonb, '00000000-0000-4000-8000-000000300252', '00000000-0000-4000-8000-000000003025', 2) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Быстрая проверка', 'Қысқа тексеру', 'Quick check', 'Выберите ответ, подходящий к ситуации.', 'Жағдайға сай жауапты таңдаңыз.', 'Choose the answer that fits the situation.', '{"questions":[{"question":"We missed the bus, so we ___ get to the museum.","options":["couldn''t","can''t","didn''t could"],"correct":0},{"question":"She ___ see the sea from her window.","options":["could","coulds","could to"],"correct":0},{"question":"Choose the correct phrase.","options":["by foot","on foot","with foot"],"correct":1}]}'::jsonb, '00000000-0000-4000-8000-000000300253', '00000000-0000-4000-8000-000000003025', 3) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003026', '00000000-0000-4000-8000-000000000500', 38, 45, '7.2 Спокойного отдыха не получилось', '7.2 Тыныш демалыс болмады', '7.2 It wasn''t a quiet holiday', 'Расскажите, чего не случилось в поездке и что было не так.', 'Сапарда не болмағанын және не жақсы болмағанын айтыңыз.', 'Say what didn''t happen on a trip and what wasn''t good.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003026', '', '## Разминка

Ответьте на вопросы с партнёром или подумайте над ними сами.

- Did you visit a crowded place last year? Where?
- What is worse on holiday: bad weather or too many people?

## Прочитайте новость

Прочитайте статью «Too many tourists in Norway» на сайте News in Levels (апрель 2026). Сначала уровень 1, затем уровень 2. Там же статью можно послушать. Найдите три проблемы Норвегии.

- [Level 1](https://www.newsinlevels.com/products/too-many-tourists-in-norway-level-1/)
- [Level 2](https://www.newsinlevels.com/products/too-many-tourists-in-norway-level-2/)

## Поездка Даны в Норвегию

Прочитайте рассказ. Отрицательные предложения выделены жирным. Что пошло не так? Какой день был лучшим?

> Last summer Dana and her brother went to Norway. The first day **wasn''t** easy. They visited a famous mountain, but it **wasn''t** quiet. There were hundreds of people, and they waited forty minutes for one photo. Dana''s shoes **weren''t** right for the steep path, and she **didn''t enjoy** the walk.

> In Bergen, a giant cruise ship arrived, and the streets were very crowded. They **didn''t find** a free table in a café. So on day three they changed their plan. They **didn''t go** to the famous places. They took a back road to a small village. There **weren''t** any crowds, and they **didn''t hear** any noise, only the water. "That was the best day," said Dana.

## Прочитайте пример

- The first day wasn''t easy. It wasn''t quiet at the famous mountain.
- Dana''s shoes weren''t right for the steep path, and she didn''t enjoy the walk.
- On day three they didn''t go to the famous places. There weren''t any crowds in the village.

## Языковая подсказка

Отрицание в Past Simple строится так: didn''t + начальная форма глагола, для всех лиц: I didn''t enjoy it. They didn''t find a table. После didn''t не добавляйте -ed: didn''t go, а не didn''t went. С глаголом be используйте wasn''t (I, he, she, it) и weren''t (you, we, they): It wasn''t quiet. The streets weren''t empty. Чтобы сказать, что чего-то не было, используйте there wasn''t / there weren''t any: There weren''t any crowds.

## Попробуйте сами

Назовите одно, чего с вами не случилось на этой неделе, и одно, что было не очень хорошо. Например: I didn''t take the bus. The weather wasn''t warm.', '## Сабаққа кіріспе

Сұрақтарға серігіңізбен бірге жауап беріңіз немесе өзіңіз ойланыңыз.

- Did you visit a crowded place last year? Where?
- What is worse on holiday: bad weather or too many people?

## Жаңалықты оқыңыз

News in Levels сайтындағы «Too many tourists in Norway» мақаласын оқыңыз (2026 жылғы сәуір). Алдымен 1-деңгейді, содан кейін 2-деңгейді оқыңыз. Мақаланы сол жерде тыңдауға да болады. Норвегиядағы үш мәселені табыңыз.

- [Level 1](https://www.newsinlevels.com/products/too-many-tourists-in-norway-level-1/)
- [Level 2](https://www.newsinlevels.com/products/too-many-tourists-in-norway-level-2/)

## Дананың Норвегияға сапары

Әңгімені оқыңыз. Болымсыз сөйлемдер қалың әріппен берілген. Не дұрыс болмады? Ең жақсы күн қандай болды?

> Last summer Dana and her brother went to Norway. The first day **wasn''t** easy. They visited a famous mountain, but it **wasn''t** quiet. There were hundreds of people, and they waited forty minutes for one photo. Dana''s shoes **weren''t** right for the steep path, and she **didn''t enjoy** the walk.

> In Bergen, a giant cruise ship arrived, and the streets were very crowded. They **didn''t find** a free table in a café. So on day three they changed their plan. They **didn''t go** to the famous places. They took a back road to a small village. There **weren''t** any crowds, and they **didn''t hear** any noise, only the water. "That was the best day," said Dana.

## Үлгіні оқыңыз

- The first day wasn''t easy. It wasn''t quiet at the famous mountain.
- Dana''s shoes weren''t right for the steep path, and she didn''t enjoy the walk.
- On day three they didn''t go to the famous places. There weren''t any crowds in the village.

## Қолданатын тілдік үлгі

Past Simple-дің болымсыз түрі барлық жақта didn''t + етістіктің бастапқы түрі арқылы жасалады: I didn''t enjoy it. They didn''t find a table. Didn''t-тен кейін -ed жалғанбайды: didn''t go (didn''t went емес). Be етістігімен wasn''t (I, he, she, it) және weren''t (you, we, they) қолданылады: It wasn''t quiet. The streets weren''t empty. Бір нәрсенің болмағанын айту үшін there wasn''t / there weren''t any қолданыңыз: There weren''t any crowds.

## Өзіңіз қолданып көріңіз

Осы аптада сізбен болмаған бір нәрсені және жақсы болмаған бір нәрсені айтыңыз. Мысалы: I didn''t take the bus. The weather wasn''t warm.', '## Warm-up

Answer the questions with a partner or think about them.

- Did you visit a crowded place last year? Where?
- What is worse on holiday: bad weather or too many people?

## Read the news

Read the article “Too many tourists in Norway” on News in Levels (April 2026). Start with Level 1, then read Level 2. You can listen to it there, too. Find three problems for Norway.

- [Level 1](https://www.newsinlevels.com/products/too-many-tourists-in-norway-level-1/)
- [Level 2](https://www.newsinlevels.com/products/too-many-tourists-in-norway-level-2/)

## Dana''s trip to Norway

Read the story. The negative sentences are in bold. What went wrong? What was the best day?

> Last summer Dana and her brother went to Norway. The first day **wasn''t** easy. They visited a famous mountain, but it **wasn''t** quiet. There were hundreds of people, and they waited forty minutes for one photo. Dana''s shoes **weren''t** right for the steep path, and she **didn''t enjoy** the walk.

> In Bergen, a giant cruise ship arrived, and the streets were very crowded. They **didn''t find** a free table in a café. So on day three they changed their plan. They **didn''t go** to the famous places. They took a back road to a small village. There **weren''t** any crowds, and they **didn''t hear** any noise, only the water. "That was the best day," said Dana.

## Read the example

- The first day wasn''t easy. It wasn''t quiet at the famous mountain.
- Dana''s shoes weren''t right for the steep path, and she didn''t enjoy the walk.
- On day three they didn''t go to the famous places. There weren''t any crowds in the village.

## Language to use

To make the past simple negative, use didn''t + the base verb for all people: I didn''t enjoy it. They didn''t find a table. Do not add -ed after didn''t: didn''t go, not didn''t went. With be, use wasn''t (I, he, she, it) and weren''t (you, we, they): It wasn''t quiet. The streets weren''t empty. To say something was not there, use there wasn''t / there weren''t any: There weren''t any crowds.

## Try it yourself

Say one thing that didn''t happen to you this week and one thing that wasn''t good. For example: I didn''t take the bus. The weather wasn''t warm.') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('vocabulary', 'Ключевые слова', 'Негізгі сөздер', 'Key words', 'Послушайте слова и проверьте их значения.', 'Сөздерді тыңдап, мағынасын тексеріңіз.', 'Listen to the words and check their meanings.', '{"words":[{"term":"crowded","kk":"адамға толы","ru":"переполненный (людьми)","example":"The famous places were very crowded."},{"term":"queue","kk":"кезек","ru":"очередь","example":"We waited in a long queue for a photo."},{"term":"path","kk":"соқпақ","ru":"тропа","example":"Some tourists get hurt on the paths."},{"term":"steep","kk":"тік, құлама","ru":"крутой","example":"The path was steep, so we walked slowly."},{"term":"prepared","kk":"дайын","ru":"подготовленный","example":"Some tourists aren''t prepared for the climb."},{"term":"fjord","kk":"фьорд","ru":"фьорд","example":"We took a boat on the fjord."},{"term":"giant","kk":"алып","ru":"огромный","example":"A giant ship arrived in Bergen."},{"term":"cruise ship","kk":"круиздік кеме","ru":"круизный лайнер","example":"The cruise ship brought thousands of people."},{"term":"noisy","kk":"шулы","ru":"шумный","example":"The streets were noisy."},{"term":"pollution","kk":"ластану","ru":"загрязнение","example":"Big ships bring noise and pollution."},{"term":"record","kk":"рекорд","ru":"рекорд","example":"Norway had a record number of visitors."},{"term":"back road","kk":"шеткері жол","ru":"просёлочная дорога","example":"We took a back road to a quiet village."}]}'::jsonb, '00000000-0000-4000-8000-000000300261', '00000000-0000-4000-8000-000000003026', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Проверка понимания', 'Мәтінді түсіну', 'Reading check', 'Ответьте на вопросы по статье.', 'Мақала бойынша сұрақтарға жауап беріңіз.', 'Answer the questions about the article.', '{"questions":[{"question":"Why do some tourists get hurt in Norway?","options":["They wear bad shoes on the paths.","The weather is very hot.","The trains are too fast."],"correct":0},{"question":"What brings thousands of people to Bergen and Stavanger?","options":["Night trains","Giant cruise ships","Small planes"],"correct":1},{"question":"What is Norway thinking about?","options":["Building more hotels","Closing the mountains","Limiting the number of visitors"],"correct":2},{"question":"Where do many tourists now go for peace and quiet?","options":["Back roads","Famous places","Big cities"],"correct":0}]}'::jsonb, '00000000-0000-4000-8000-000000300262', '00000000-0000-4000-8000-000000003026', 2) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Быстрая проверка', 'Қысқа тексеру', 'Quick check', 'Выберите ответ, подходящий к ситуации.', 'Жағдайға сай жауапты таңдаңыз.', 'Choose the answer that fits the situation.', '{"questions":[{"question":"She ___ the walk.","options":["didn''t enjoy","didn''t enjoyed","wasn''t enjoy"],"correct":0},{"question":"The streets ___ quiet.","options":["wasn''t","weren''t","didn''t"],"correct":1},{"question":"We ___ a free table in the café.","options":["didn''t find","not found","didn''t found"],"correct":0},{"question":"There ___ any crowds in the village.","options":["wasn''t","weren''t","didn''t"],"correct":1},{"question":"Choose the correct sentence.","options":["They didn''t went to Bergen.","They didn''t go to Bergen.","They wasn''t go to Bergen."],"correct":1}]}'::jsonb, '00000000-0000-4000-8000-000000300263', '00000000-0000-4000-8000-000000003026', 3) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('pronunciation', 'Послушайте и произнесите', 'Тыңдаңыз және айтыңыз', 'Listen and speak', 'Послушайте, повторите каждую фразу и запишите свой голос.', 'Тыңдаңыз, әр сөйлемді қайталаңыз да, даусыңызды жазыңыз.', 'Listen, repeat each phrase, and record yourself.', '{"phrases":[{"text":"It wasn''t quiet."},{"text":"We didn''t find a table."},{"text":"My shoes weren''t right."},{"text":"There weren''t any crowds."}]}'::jsonb, '00000000-0000-4000-8000-000000300264', '00000000-0000-4000-8000-000000003026', 4) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('writing', 'Письменное задание', 'Жазып көріңіз', 'Put it into writing', 'Поездка, которая пошла не по плану. Напишите 5–6 предложений о настоящей или вымышленной поездке. Используйте не меньше трёх отрицаний (didn''t, wasn''t, weren''t) и закончите хорошим моментом, как Дана.', 'Жоспар бойынша болмаған сапар. Нақты немесе ойдан шығарылған сапар туралы 5–6 сөйлем жазыңыз. Кемінде үш болымсыз түр қолданыңыз (didn''t, wasn''t, weren''t) және Дана сияқты жақсы сәтпен аяқтаңыз.', 'A trip that didn''t go to plan. Write 5–6 sentences about a real or imaginary trip. Use at least three negatives (didn''t, wasn''t, weren''t) and finish with a good moment, like Dana.', '{"min_words":30,"max_words":90,"checklist":["Use at least three negatives: didn''t, wasn''t or weren''t.","Use the base verb after didn''t: didn''t go, not didn''t went.","Finish with a good moment."]}'::jsonb, '00000000-0000-4000-8000-000000300265', '00000000-0000-4000-8000-000000003026', 5) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003027', '00000000-0000-4000-8000-000000000500', 39, 25, '7.3 Заселение и выезд', '7.3 Қонақүйге тіркелу және шығу', '7.3 Checking in and out', 'Заселитесь в отель, задайте вопросы о номере и вежливо выезжайте.', 'Қонақүйге тіркеліп, бөлме туралы сұраңыз және сыпайы түрде шығыңыз.', 'Check in to a hotel, ask about your room, and check out politely.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003027', '', '## Прочитайте пример

- Guest: Hello, I have a booking under the name Seitkali. — Receptionist: Welcome. You''re in room 204.
- Guest: Could I have the Wi-Fi password, please? What time is breakfast? — Receptionist: From seven to ten.
- Guest: I''d like to check out, please. — Receptionist: Did you enjoy your stay? — Guest: Yes, I did. Could you call a taxi?

## Языковая подсказка

На ресепшене скажите: I have a booking under the name … Чтобы вежливо попросить, используйте Could I …? или Could you …?: Could I have the Wi-Fi password? Could you call a taxi, please? При выезде скажите: I''d like to check out, please. В отеле часто задают вопросы в Past Simple: Did you enjoy your stay? Ответ: Yes, I did или No, I didn''t.

## Попробуйте сами

Разыграйте приезд в отель и выезд на следующий день. Назовите своё имя, задайте два вежливых вопроса и ответьте на один вопрос о вашем пребывании.', '## Үлгіні оқыңыз

- Guest: Hello, I have a booking under the name Seitkali. — Receptionist: Welcome. You''re in room 204.
- Guest: Could I have the Wi-Fi password, please? What time is breakfast? — Receptionist: From seven to ten.
- Guest: I''d like to check out, please. — Receptionist: Did you enjoy your stay? — Guest: Yes, I did. Could you call a taxi?

## Қолданатын тілдік үлгі

Ресепшнде былай айтыңыз: I have a booking under the name … Сыпайы сұрау үшін Could I …? немесе Could you …? қолданыңыз: Could I have the Wi-Fi password? Could you call a taxi, please? Кетерде: I''d like to check out, please. Қонақүйде жиі Past Simple-де сұрақ қояды: Did you enjoy your stay? Жауабы: Yes, I did немесе No, I didn''t.

## Өзіңіз қолданып көріңіз

Қонақүйге келу және келесі күні кету жағдайын рөлмен ойнаңыз. Атыңызды айтып, екі сыпайы сұрақ қойыңыз және сапарыңыз туралы бір сұраққа жауап беріңіз.', '## Read the example

- Guest: Hello, I have a booking under the name Seitkali. — Receptionist: Welcome. You''re in room 204.
- Guest: Could I have the Wi-Fi password, please? What time is breakfast? — Receptionist: From seven to ten.
- Guest: I''d like to check out, please. — Receptionist: Did you enjoy your stay? — Guest: Yes, I did. Could you call a taxi?

## Language to use

At reception, say: I have a booking under the name … To ask politely, use Could I …? or Could you …?: Could I have the Wi-Fi password? Could you call a taxi, please? When you leave, say: I''d like to check out, please. Hotels often ask past simple questions: Did you enjoy your stay? Answer: Yes, I did or No, I didn''t.

## Try it yourself

Act out arriving at a hotel and leaving the next day. Give your name, ask two polite questions, and answer one question about your stay.') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('vocabulary', 'Ключевые слова', 'Негізгі сөздер', 'Key words', 'Послушайте слова и проверьте их значения.', 'Сөздерді тыңдап, мағынасын тексеріңіз.', 'Listen to the words and check their meanings.', '{"words":[{"term":"reception","kk":"ресепшн, қабылдау орны","ru":"ресепшен, стойка регистрации","example":"Please ask at reception."},{"term":"booking","kk":"брондау","ru":"бронирование","example":"I have a booking for two nights."},{"term":"check in","kk":"қонақүйге тіркелу","ru":"заселиться","example":"We checked in at three o''clock."},{"term":"check out","kk":"қонақүйден шығу","ru":"выехать из отеля","example":"I''d like to check out, please."},{"term":"key card","kk":"кілт-карта","ru":"ключ-карта","example":"Here is your key card."}]}'::jsonb, '00000000-0000-4000-8000-000000300271', '00000000-0000-4000-8000-000000003027', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('pronunciation', 'Послушайте и произнесите', 'Тыңдаңыз және айтыңыз', 'Listen and speak', 'Послушайте, повторите каждую фразу и запишите свой голос.', 'Тыңдаңыз, әр сөйлемді қайталаңыз да, даусыңызды жазыңыз.', 'Listen, repeat each phrase, and record yourself.', '{"phrases":[{"text":"I have a booking under the name Seitkali."},{"text":"Could I have the Wi-Fi password, please?"},{"text":"I''d like to check out, please."}]}'::jsonb, '00000000-0000-4000-8000-000000300272', '00000000-0000-4000-8000-000000003027', 2) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Быстрая проверка', 'Қысқа тексеру', 'Quick check', 'Выберите ответ, подходящий к ситуации.', 'Жағдайға сай жауапты таңдаңыз.', 'Choose the answer that fits the situation.', '{"questions":[{"question":"You arrive at the hotel. What do you say?","options":["I have a booking under the name Ali.","I''d like to check out, please.","Did you enjoy your stay?"],"correct":0},{"question":"___ you call a taxi, please?","options":["Could","Did","Were"],"correct":0},{"question":"Did you enjoy your stay? — Yes, I ___.","options":["did","was","enjoyed"],"correct":0}]}'::jsonb, '00000000-0000-4000-8000-000000300273', '00000000-0000-4000-8000-000000003027', 3) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003028', '00000000-0000-4000-8000-000000000500', 40, 30, '7.4 Повторение и практика', '7.4 Қайталау және қолдану', '7.4 Review and use it', 'Рассказывайте о поездках, о том, что вы смогли и не смогли сделать, и о том, что пошло не по плану; научитесь заселяться в отель и выезжать из него.', 'Сапарлар туралы айтыңыз, не істей алғаныңызды және не істей алмағаныңызды, жоспар бойынша болмаған нәрселерді сипаттаңыз, қонақүйге тіркеліп, одан шығуды үйреніңіз.', 'Talk about journeys, say what you could and couldn''t do, describe what didn''t go to plan, and check in to and out of a hotel.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003028', '', '## Языковая подсказка

- Для того, что было возможно в прошлом, используйте could + глагол, а если это было невозможно — couldn''t + глагол: We could see the mountains. I couldn''t find a taxi. Could и couldn''t одинаковы для всех лиц, а следующий глагол без -ed: she couldn''t sleep, а не she couldn''t slept. С транспортом используйте by: by bus, by train, by plane. А пешком — on foot.
- Отрицание в Past Simple строится так: didn''t + начальная форма глагола, для всех лиц: I didn''t enjoy it. They didn''t find a table. После didn''t не добавляйте -ed: didn''t go, а не didn''t went. С глаголом be используйте wasn''t (I, he, she, it) и weren''t (you, we, they): It wasn''t quiet. The streets weren''t empty. Чтобы сказать, что чего-то не было, используйте there wasn''t / there weren''t any: There weren''t any crowds.
- На ресепшене скажите: I have a booking under the name … Чтобы вежливо попросить, используйте Could I …? или Could you …?: Could I have the Wi-Fi password? Could you call a taxi, please? При выезде скажите: I''d like to check out, please. В отеле часто задают вопросы в Past Simple: Did you enjoy your stay? Ответ: Yes, I did или No, I didn''t.

## Прочитайте пример

Hi Aliya! We went to Shymkent by train last week. We couldn''t get tickets for the morning train, so we took the night train. The hotel was nice, but our room wasn''t ready, and we didn''t have breakfast on the first day. We could walk to the old market from the hotel. On the last evening we watched the sunset from the roof. It was perfect! Dana

## Попробуйте сами

Напишите другу сообщение о настоящей или вымышленной поездке. Расскажите, как вы добирались, что смогли и что не смогли сделать, о двух вещах, которые пошли не по плану, и об отеле. Закончите хорошим моментом.', '## Қолданатын тілдік үлгі

- Өткен шақта мүмкін болған әрекет үшін could + етістік, мүмкін болмаған әрекет үшін couldn''t + етістік қолданыңыз: We could see the mountains. I couldn''t find a taxi. Could пен couldn''t барлық жақта өзгермейді, ал келесі етістікке -ed жалғанбайды: she couldn''t sleep (she couldn''t slept емес). Көлікпен by қолданылады: by bus, by train, by plane. Ал жаяу жүру — on foot.
- Past Simple-дің болымсыз түрі барлық жақта didn''t + етістіктің бастапқы түрі арқылы жасалады: I didn''t enjoy it. They didn''t find a table. Didn''t-тен кейін -ed жалғанбайды: didn''t go (didn''t went емес). Be етістігімен wasn''t (I, he, she, it) және weren''t (you, we, they) қолданылады: It wasn''t quiet. The streets weren''t empty. Бір нәрсенің болмағанын айту үшін there wasn''t / there weren''t any қолданыңыз: There weren''t any crowds.
- Ресепшнде былай айтыңыз: I have a booking under the name … Сыпайы сұрау үшін Could I …? немесе Could you …? қолданыңыз: Could I have the Wi-Fi password? Could you call a taxi, please? Кетерде: I''d like to check out, please. Қонақүйде жиі Past Simple-де сұрақ қояды: Did you enjoy your stay? Жауабы: Yes, I did немесе No, I didn''t.

## Үлгіні оқыңыз

Hi Aliya! We went to Shymkent by train last week. We couldn''t get tickets for the morning train, so we took the night train. The hotel was nice, but our room wasn''t ready, and we didn''t have breakfast on the first day. We could walk to the old market from the hotel. On the last evening we watched the sunset from the roof. It was perfect! Dana

## Өзіңіз қолданып көріңіз

Нақты немесе ойдан шығарылған сапар туралы досыңызға хабарлама жазыңыз. Қалай барғаныңызды, не істей алғаныңызды және не істей алмағаныңызды, жоспар бойынша болмаған екі нәрсені және қонақүй туралы жазыңыз. Соңында бір жақсы сәтті айтыңыз.', '## Language to use

- Use could + verb for something that was possible in the past, and couldn''t + verb when it was not possible: We could see the mountains. I couldn''t find a taxi. Could and couldn''t are the same for all people, and the next verb has no -ed: she couldn''t sleep, not she couldn''t slept. With transport, use by: by bus, by train, by plane. But walking is on foot.
- To make the past simple negative, use didn''t + the base verb for all people: I didn''t enjoy it. They didn''t find a table. Do not add -ed after didn''t: didn''t go, not didn''t went. With be, use wasn''t (I, he, she, it) and weren''t (you, we, they): It wasn''t quiet. The streets weren''t empty. To say something was not there, use there wasn''t / there weren''t any: There weren''t any crowds.
- At reception, say: I have a booking under the name … To ask politely, use Could I …? or Could you …?: Could I have the Wi-Fi password? Could you call a taxi, please? When you leave, say: I''d like to check out, please. Hotels often ask past simple questions: Did you enjoy your stay? Answer: Yes, I did or No, I didn''t.

## Read the example

Hi Aliya! We went to Shymkent by train last week. We couldn''t get tickets for the morning train, so we took the night train. The hotel was nice, but our room wasn''t ready, and we didn''t have breakfast on the first day. We could walk to the old market from the hotel. On the last evening we watched the sunset from the roof. It was perfect! Dana

## Try it yourself

Write a message to a friend about a real or imaginary trip. Say how you travelled, one thing you could do and one thing you couldn''t do, two things that didn''t go to plan, and something about your hotel. Finish with a good moment.') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Тест по разделу', 'Бөлім бойынша тест', 'Unit check', 'Выберите ответ, подходящий к ситуации.', 'Жағдайға сай жауапты таңдаңыз.', 'Choose the answer that fits the situation.', '{"questions":[{"question":"I ___ sleep on the plane. It was too noisy.","options":["couldn''t","didn''t could","wasn''t"],"correct":0},{"question":"We ___ to the museum. It was closed.","options":["didn''t go","didn''t went","weren''t go"],"correct":0},{"question":"The hotel room ___ ready at two o''clock.","options":["weren''t","wasn''t","didn''t"],"correct":1},{"question":"We went to the island ___ ferry.","options":["on","by","with"],"correct":1},{"question":"You want to leave the hotel. What do you say?","options":["I have a booking, please.","I''d like to check out, please.","Could I check in?"],"correct":1}]}'::jsonb, '00000000-0000-4000-8000-000000300281', '00000000-0000-4000-8000-000000003028', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('writing', 'Письменное задание', 'Жазып көріңіз', 'Put it into writing', 'Напишите другу сообщение о настоящей или вымышленной поездке. Расскажите, как вы добирались, что смогли и что не смогли сделать, о двух вещах, которые пошли не по плану, и об отеле. Закончите хорошим моментом.', 'Нақты немесе ойдан шығарылған сапар туралы досыңызға хабарлама жазыңыз. Қалай барғаныңызды, не істей алғаныңызды және не істей алмағаныңызды, жоспар бойынша болмаған екі нәрсені және қонақүй туралы жазыңыз. Соңында бір жақсы сәтті айтыңыз.', 'Write a message to a friend about a real or imaginary trip. Say how you travelled, one thing you could do and one thing you couldn''t do, two things that didn''t go to plan, and something about your hotel. Finish with a good moment.', '{"min_words":20,"max_words":60,"checklist":["Say how you travelled.","Use could and couldn''t once each.","Use two past simple negatives: didn''t, wasn''t or weren''t."]}'::jsonb, '00000000-0000-4000-8000-000000300282', '00000000-0000-4000-8000-000000003028', 2) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003307', '00000000-0000-4000-8000-000000000500', 41, 20, 'Progress test 7', 'Progress test 7', 'Progress test 7', 'Check the grammar and vocabulary of Unit 7: Travel and transport.', 'Check the grammar and vocabulary of Unit 7: Travel and transport.', 'Check the grammar and vocabulary of Unit 7: Travel and transport.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003307', '', '## О тесте

This test checks the grammar and vocabulary of Unit 7 (Travel and transport). There are two parts with 10 questions each.

- Do the test without looking at the lessons.
- Answer every question, then press Check.
- Send your score to your teacher after each part.', '## Тест туралы

This test checks the grammar and vocabulary of Unit 7 (Travel and transport). There are two parts with 10 questions each.

- Do the test without looking at the lessons.
- Answer every question, then press Check.
- Send your score to your teacher after each part.', '## About this test

This test checks the grammar and vocabulary of Unit 7 (Travel and transport). There are two parts with 10 questions each.

- Do the test without looking at the lessons.
- Answer every question, then press Check.
- Send your score to your teacher after each part.') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Grammar', 'Grammar', 'Grammar', 'Choose the correct answer.', 'Choose the correct answer.', 'Choose the correct answer.', '{"questions":[{"question":"I ___ swim when I was five.","options":["couldn’t","can’t not","didn’t could"],"correct":0},{"question":"We ___ find our hotel, so we asked a police officer.","options":["could","can","couldn’t"],"correct":2},{"question":"She couldn’t ___ because the room was noisy.","options":["slept","sleeping","sleep"],"correct":2},{"question":"We didn’t ___ the museum. It was closed.","options":["visit","visited","visiting"],"correct":0},{"question":"The trains ___ on time yesterday.","options":["wasn’t","didn’t","weren’t"],"correct":2},{"question":"The hotel room ___ very clean.","options":["weren’t","didn’t","wasn’t"],"correct":2},{"question":"There ___ any free tables in the restaurant.","options":["wasn’t","didn’t","weren’t"],"correct":2},{"question":"___ you enjoy your stay? — Yes, I did.","options":["Were","Did","Could"],"correct":1},{"question":"___ you call a taxi for me, please?","options":["Could","Did","Was"],"correct":0},{"question":"I ___ go to work yesterday. I was ill.","options":["wasn’t","didn’t","weren’t"],"correct":1}],"report":true}'::jsonb, '00000000-0000-4000-8000-000000303071', '00000000-0000-4000-8000-000000003307', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Vocabulary and useful phrases', 'Vocabulary and useful phrases', 'Vocabulary and useful phrases', 'Choose the correct answer.', 'Choose the correct answer.', 'Choose the correct answer.', '{"questions":[{"question":"We went to the island by ___.","options":["foot","walk","ferry"],"correct":2},{"question":"We walked to the station. We went ___.","options":["on foot","by foot","with foot"],"correct":0},{"question":"We ___ the last bus, so we took a taxi.","options":["lost","got","missed"],"correct":2},{"question":"We didn’t have a map and we got ___.","options":["missed","lost","crowded"],"correct":1},{"question":"The beach was ___. There were people everywhere.","options":["crowded","quiet","empty"],"correct":0},{"question":"I’d like to ___, please. Here’s my room key.","options":["check out","check in","get lost"],"correct":0},{"question":"I have a ___ under the name Omarova.","options":["ferry","booking","passport control"],"correct":1},{"question":"Could I have the Wi-Fi ___, please?","options":["password","key","booking"],"correct":0},{"question":"Our trip was a real ___! We got lost, missed a bus and met amazing people.","options":["adventure","booking","ferry"],"correct":0},{"question":"The receptionist asks: “Did you enjoy your stay?” Choose the best answer.","options":["Yes, I enjoy.","Yes, I was.","Yes, I did. Thank you!"],"correct":2}],"report":true}'::jsonb, '00000000-0000-4000-8000-000000303072', '00000000-0000-4000-8000-000000003307', 2) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003029', '00000000-0000-4000-8000-000000000500', 42, 25, '8.1 I''m hungry!', '8.1 I''m hungry!', '8.1 I''m hungry!', 'Talk about the food you eat with countable and uncountable nouns, some and any.', 'Talk about the food you eat with countable and uncountable nouns, some and any.', 'Talk about the food you eat with countable and uncountable nouns, some and any.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003029', '', '## Прочитайте пример

- Ali: I''m hungry! Is there any food in the fridge?
- Mira: There are some eggs and there''s some cheese, but there isn''t any bread.
- Ali: Are there any tomatoes? — Mira: Yes, there are. Let''s make an omelette!

## Языковая подсказка

Countable nouns have a singular and a plural: an egg, two eggs, a tomato, some tomatoes. Uncountable nouns have no plural and no a/an: rice, cheese, butter, pasta, tea. Use some in positive sentences: There are some eggs. There''s some cheese. Use any in negatives and most questions: We haven''t got any rice. Are there any mushrooms? To offer or ask for something, use some: Would you like some tea? Can I have some water?

## Попробуйте сами

Open your fridge or imagine it. Say three things that are there and two things that aren''t. Use some and any.', '## Үлгіні оқыңыз

- Ali: I''m hungry! Is there any food in the fridge?
- Mira: There are some eggs and there''s some cheese, but there isn''t any bread.
- Ali: Are there any tomatoes? — Mira: Yes, there are. Let''s make an omelette!

## Қолданатын тілдік үлгі

Countable nouns have a singular and a plural: an egg, two eggs, a tomato, some tomatoes. Uncountable nouns have no plural and no a/an: rice, cheese, butter, pasta, tea. Use some in positive sentences: There are some eggs. There''s some cheese. Use any in negatives and most questions: We haven''t got any rice. Are there any mushrooms? To offer or ask for something, use some: Would you like some tea? Can I have some water?

## Өзіңіз қолданып көріңіз

Open your fridge or imagine it. Say three things that are there and two things that aren''t. Use some and any.', '## Read the example

- Ali: I''m hungry! Is there any food in the fridge?
- Mira: There are some eggs and there''s some cheese, but there isn''t any bread.
- Ali: Are there any tomatoes? — Mira: Yes, there are. Let''s make an omelette!

## Language to use

Countable nouns have a singular and a plural: an egg, two eggs, a tomato, some tomatoes. Uncountable nouns have no plural and no a/an: rice, cheese, butter, pasta, tea. Use some in positive sentences: There are some eggs. There''s some cheese. Use any in negatives and most questions: We haven''t got any rice. Are there any mushrooms? To offer or ask for something, use some: Would you like some tea? Can I have some water?

## Try it yourself

Open your fridge or imagine it. Say three things that are there and two things that aren''t. Use some and any.') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('vocabulary', 'Ключевые слова', 'Негізгі сөздер', 'Key words', 'Послушайте слова и проверьте их значения.', 'Сөздерді тыңдап, мағынасын тексеріңіз.', 'Listen to the words and check their meanings.', '{"words":[{"term":"cheese","kk":"ірімшік","ru":"сыр","example":"There''s some cheese in the fridge."},{"term":"butter","kk":"сары май","ru":"сливочное масло","example":"I have bread and butter for breakfast."},{"term":"egg","kk":"жұмыртқа","ru":"яйцо","example":"We need six eggs for the cake."},{"term":"rice","kk":"күріш","ru":"рис","example":"Is there any rice for dinner?"},{"term":"pasta","kk":"макарон","ru":"паста, макароны","example":"My children love pasta with cheese."},{"term":"mushroom","kk":"саңырауқұлақ","ru":"гриб","example":"I don''t like mushrooms on pizza."},{"term":"lettuce","kk":"салат жапырағы","ru":"салат-латук","example":"Wash the lettuce for the salad."},{"term":"prawn","kk":"асшаян","ru":"креветка","example":"Are there any prawns in this soup?"},{"term":"crisps","kk":"чипсы","ru":"чипсы","example":"We haven''t got any crisps."}]}'::jsonb, '00000000-0000-4000-8000-000000300291', '00000000-0000-4000-8000-000000003029', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('pronunciation', 'Послушайте и произнесите', 'Тыңдаңыз және айтыңыз', 'Listen and speak', 'Послушайте, повторите каждую фразу и запишите свой голос.', 'Тыңдаңыз, әр сөйлемді қайталаңыз да, даусыңызды жазыңыз.', 'Listen, repeat each phrase, and record yourself.', '{"phrases":[{"text":"Is there any food in the fridge?"},{"text":"There are some eggs, but there isn''t any bread."},{"text":"Would you like some tea?"}]}'::jsonb, '00000000-0000-4000-8000-000000300292', '00000000-0000-4000-8000-000000003029', 2) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Быстрая проверка', 'Қысқа тексеру', 'Quick check', 'Выберите ответ, подходящий к ситуации.', 'Жағдайға сай жауапты таңдаңыз.', 'Choose the answer that fits the situation.', '{"questions":[{"question":"There ___ some cheese in the fridge.","options":["is","are","be"],"correct":0},{"question":"We haven''t got ___ rice.","options":["some","any","a"],"correct":1},{"question":"Which noun is uncountable?","options":["egg","tomato","butter"],"correct":2},{"question":"Would you like ___ tea?","options":["any","some","a"],"correct":1},{"question":"Are there ___ mushrooms on the pizza?","options":["any","a","much"],"correct":0}]}'::jsonb, '00000000-0000-4000-8000-000000300293', '00000000-0000-4000-8000-000000003029', 3) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Послушайте и ответьте', 'Тыңдап, жауап беріңіз', 'Listen and answer', 'Послушайте разговор и выберите правильные ответы. Можно слушать несколько раз.', 'Әңгімені тыңдап, дұрыс жауапты таңдаңыз. Бірнеше рет тыңдауға болады.', 'Listen to the conversation and choose the correct answers. You can play it more than once.', '{"questions":[{"question":"What does Mira want to make for dinner?","options":["Pasta","An omelette","Soup"],"correct":0},{"question":"How many fresh tomatoes are there?","options":["None","Two","Six"],"correct":1},{"question":"Why isn''t there any cheese?","options":["Mira forgot to buy it.","It was bad.","Ali ate it yesterday."],"correct":2},{"question":"What does Ali have to buy on his way home?","options":["Eggs","Mushrooms","Crisps"],"correct":1},{"question":"What does Mira say about crisps?","options":["No crisps!","Buy two packets.","Buy a big bag."],"correct":0}],"audio":"/audio/tests/lesson-8-1.mp3","script":"Mira: Ali, I want to make pasta for dinner tonight. Is there any pasta in the cupboard?\nAli: Let me look. Yes, there''s a big packet.\nMira: Great. And are there any tomatoes?\nAli: There are some tomatoes, but only two. Oh, and there''s a tin of tomatoes, too.\nMira: Perfect. Is there any cheese in the fridge?\nAli: No, there isn''t any cheese. I ate it yesterday. Sorry!\nMira: Ali! OK, I can buy some cheese after work. What about mushrooms?\nAli: There aren''t any mushrooms, but there are some eggs.\nMira: We don''t need eggs for pasta. Can you buy some mushrooms on your way home?\nAli: Sure. And some crisps?\nMira: No crisps! We have dinner at seven."}'::jsonb, '00000000-0000-4000-8000-000000300294', '00000000-0000-4000-8000-000000003029', 4) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003030', '00000000-0000-4000-8000-000000000500', 43, 45, '8.2 What we eat', '8.2 What we eat', '8.2 What we eat', 'Talk about the food your family eats with much, many and a lot of.', 'Talk about the food your family eats with much, many and a lot of.', 'Talk about the food your family eats with much, many and a lot of.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003030', '', '## Warm-up

Answer the questions with a partner or think about them.

- What do you usually have for breakfast?
- Do you eat a lot of bread?
- How many cups of tea do you drink a day?

## Breakfast around the world

Read the article. Find two things people eat or drink in each country.

> **Japan.** A lot of people eat rice, fish and miso soup for breakfast. They don''t eat much bread, and they don''t drink much coffee in the morning. Green tea is more popular.

> **Mexico.** Breakfast is often big. Many families eat eggs with beans, tortillas and a lot of spicy sauce.

> **Turkey.** A typical breakfast has many small plates: cheese, olives, tomatoes, cucumbers, honey and a jar of jam. People drink a lot of black tea from small glasses.

> **Kazakhstan.** Many people start the day with tea with milk, bread, butter and sometimes baursaks. How many cups of tea do you drink in the morning?

## Прочитайте пример

- How many eggs do you eat a week? — Not many. About two.
- How much water do you drink? — A lot! Two bottles a day.
- We need a carton of milk, a jar of honey and two tins of tomatoes.

## Языковая подсказка

Use many with plural countable nouns: How many eggs? We don''t eat many sweets. Use much with uncountable nouns: How much rice? I don''t drink much coffee. Use a lot of with both: a lot of eggs, a lot of rice. In positive sentences, a lot of is more natural than much: I drink a lot of tea, not I drink much tea. To count uncountable food, use a container: a bottle of water, a carton of milk, a jar of honey, a packet of rice, a tin of tomatoes, a box of chocolates.

## Попробуйте сами

Ask a partner three questions about food and drink with How much …? and How many …? Answer with a lot, not much, not many or a number.', '## Warm-up

Answer the questions with a partner or think about them.

- What do you usually have for breakfast?
- Do you eat a lot of bread?
- How many cups of tea do you drink a day?

## Breakfast around the world

Read the article. Find two things people eat or drink in each country.

> **Japan.** A lot of people eat rice, fish and miso soup for breakfast. They don''t eat much bread, and they don''t drink much coffee in the morning. Green tea is more popular.

> **Mexico.** Breakfast is often big. Many families eat eggs with beans, tortillas and a lot of spicy sauce.

> **Turkey.** A typical breakfast has many small plates: cheese, olives, tomatoes, cucumbers, honey and a jar of jam. People drink a lot of black tea from small glasses.

> **Kazakhstan.** Many people start the day with tea with milk, bread, butter and sometimes baursaks. How many cups of tea do you drink in the morning?

## Үлгіні оқыңыз

- How many eggs do you eat a week? — Not many. About two.
- How much water do you drink? — A lot! Two bottles a day.
- We need a carton of milk, a jar of honey and two tins of tomatoes.

## Қолданатын тілдік үлгі

Use many with plural countable nouns: How many eggs? We don''t eat many sweets. Use much with uncountable nouns: How much rice? I don''t drink much coffee. Use a lot of with both: a lot of eggs, a lot of rice. In positive sentences, a lot of is more natural than much: I drink a lot of tea, not I drink much tea. To count uncountable food, use a container: a bottle of water, a carton of milk, a jar of honey, a packet of rice, a tin of tomatoes, a box of chocolates.

## Өзіңіз қолданып көріңіз

Ask a partner three questions about food and drink with How much …? and How many …? Answer with a lot, not much, not many or a number.', '## Warm-up

Answer the questions with a partner or think about them.

- What do you usually have for breakfast?
- Do you eat a lot of bread?
- How many cups of tea do you drink a day?

## Breakfast around the world

Read the article. Find two things people eat or drink in each country.

> **Japan.** A lot of people eat rice, fish and miso soup for breakfast. They don''t eat much bread, and they don''t drink much coffee in the morning. Green tea is more popular.

> **Mexico.** Breakfast is often big. Many families eat eggs with beans, tortillas and a lot of spicy sauce.

> **Turkey.** A typical breakfast has many small plates: cheese, olives, tomatoes, cucumbers, honey and a jar of jam. People drink a lot of black tea from small glasses.

> **Kazakhstan.** Many people start the day with tea with milk, bread, butter and sometimes baursaks. How many cups of tea do you drink in the morning?

## Read the example

- How many eggs do you eat a week? — Not many. About two.
- How much water do you drink? — A lot! Two bottles a day.
- We need a carton of milk, a jar of honey and two tins of tomatoes.

## Language to use

Use many with plural countable nouns: How many eggs? We don''t eat many sweets. Use much with uncountable nouns: How much rice? I don''t drink much coffee. Use a lot of with both: a lot of eggs, a lot of rice. In positive sentences, a lot of is more natural than much: I drink a lot of tea, not I drink much tea. To count uncountable food, use a container: a bottle of water, a carton of milk, a jar of honey, a packet of rice, a tin of tomatoes, a box of chocolates.

## Try it yourself

Ask a partner three questions about food and drink with How much …? and How many …? Answer with a lot, not much, not many or a number.') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('vocabulary', 'Ключевые слова', 'Негізгі сөздер', 'Key words', 'Послушайте слова и проверьте их значения.', 'Сөздерді тыңдап, мағынасын тексеріңіз.', 'Listen to the words and check their meanings.', '{"words":[{"term":"bottle","kk":"бөтелке","ru":"бутылка","example":"I drink a bottle of water every day."},{"term":"carton","kk":"қорап (сүт, шырын)","ru":"пакет (молока, сока)","example":"Can you buy a carton of milk?"},{"term":"jar","kk":"шыны банка","ru":"банка (стеклянная)","example":"There''s a jar of honey on the table."},{"term":"packet","kk":"пакет, пачка","ru":"пачка, пакет","example":"We need a packet of rice."},{"term":"tin","kk":"консерві банкасы","ru":"консервная банка","example":"Open a tin of tomatoes."},{"term":"box","kk":"қорап","ru":"коробка","example":"She bought a box of chocolates."},{"term":"bag","kk":"пакет, қап","ru":"пакет, мешок","example":"Put the apples in a bag."}]}'::jsonb, '00000000-0000-4000-8000-000000300301', '00000000-0000-4000-8000-000000003030', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Проверка понимания', 'Мәтінді түсіну', 'Reading check', 'Ответьте на вопросы по статье.', 'Мақала бойынша сұрақтарға жауап беріңіз.', 'Answer the questions about the article.', '{"questions":[{"question":"What do many people in Japan drink in the morning?","options":["Coffee","Green tea","Orange juice"],"correct":1},{"question":"Which breakfast has a lot of small plates?","options":["Turkish","Mexican","Japanese"],"correct":0},{"question":"What do many Mexican families eat for breakfast?","options":["Rice and fish","Eggs, beans and tortillas","Cheese and olives"],"correct":1},{"question":"Which sentence about Japan is true?","options":["People eat a lot of bread.","People don''t eat much bread.","People drink a lot of coffee."],"correct":1}]}'::jsonb, '00000000-0000-4000-8000-000000300302', '00000000-0000-4000-8000-000000003030', 2) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Быстрая проверка', 'Қысқа тексеру', 'Quick check', 'Выберите ответ, подходящий к ситуации.', 'Жағдайға сай жауапты таңдаңыз.', 'Choose the answer that fits the situation.', '{"questions":[{"question":"How ___ eggs do you need?","options":["much","many","a lot"],"correct":1},{"question":"I don''t drink ___ coffee.","options":["many","much","a lot"],"correct":1},{"question":"She eats ___ fruit every day.","options":["a lot of","many","much of"],"correct":0},{"question":"Can you buy a ___ of milk?","options":["carton","tin","box"],"correct":0},{"question":"Choose the correct sentence.","options":["How much bananas do you want?","How many bananas do you want?","How many banana do you want?"],"correct":1}]}'::jsonb, '00000000-0000-4000-8000-000000300303', '00000000-0000-4000-8000-000000003030', 3) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('pronunciation', 'Послушайте и произнесите', 'Тыңдаңыз және айтыңыз', 'Listen and speak', 'Послушайте, повторите каждую фразу и запишите свой голос.', 'Тыңдаңыз, әр сөйлемді қайталаңыз да, даусыңызды жазыңыз.', 'Listen, repeat each phrase, and record yourself.', '{"phrases":[{"text":"How many eggs do you eat a week?"},{"text":"I don''t drink much coffee."},{"text":"Can you buy a carton of milk?"}]}'::jsonb, '00000000-0000-4000-8000-000000300304', '00000000-0000-4000-8000-000000003030', 4) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('writing', 'Письменное задание', 'Жазып көріңіз', 'Put it into writing', 'Ask a partner or someone in your family about what they eat, or write about yourself. Write 5–6 sentences. Use much, many and a lot of, and at least one container, such as a bottle of water.', 'Ask a partner or someone in your family about what they eat, or write about yourself. Write 5–6 sentences. Use much, many and a lot of, and at least one container, such as a bottle of water.', 'Ask a partner or someone in your family about what they eat, or write about yourself. Write 5–6 sentences. Use much, many and a lot of, and at least one container, such as a bottle of water.', '{"min_words":30,"max_words":90,"checklist":["Use many with plural nouns and much with uncountable nouns.","Use a lot of in a positive sentence.","Include one container, such as a bottle of water."]}'::jsonb, '00000000-0000-4000-8000-000000300305', '00000000-0000-4000-8000-000000003030', 5) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003031', '00000000-0000-4000-8000-000000000500', 44, 25, '8.3 Yes, chef!', '8.3 Yes, chef!', '8.3 Yes, chef!', 'Talk about ingredients and give a recipe with a/an, the and no article.', 'Talk about ingredients and give a recipe with a/an, the and no article.', 'Talk about ingredients and give a recipe with a/an, the and no article.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003031', '', '## Прочитайте пример

- Take an onion and a carrot. Peel the onion and chop the carrot.
- Fry the vegetables in a pan for five minutes. Beat two eggs and add them.
- Grate some cheese on top and serve. — I love omelettes! Eggs are cheap and healthy.

## Языковая подсказка

Use a/an the first time you mention one thing: I''ve got an onion and a carrot. Use the when the listener knows which one, often because you mentioned it before: Peel the onion. Use the for things there is only one of in a place: Put it in the oven. Use no article for things in general: I love pasta. Vegetables are good for you.

## Попробуйте сами

Choose a simple dish you can make. Give four steps with the verbs from this lesson. Use a/an, the and no article.', '## Үлгіні оқыңыз

- Take an onion and a carrot. Peel the onion and chop the carrot.
- Fry the vegetables in a pan for five minutes. Beat two eggs and add them.
- Grate some cheese on top and serve. — I love omelettes! Eggs are cheap and healthy.

## Қолданатын тілдік үлгі

Use a/an the first time you mention one thing: I''ve got an onion and a carrot. Use the when the listener knows which one, often because you mentioned it before: Peel the onion. Use the for things there is only one of in a place: Put it in the oven. Use no article for things in general: I love pasta. Vegetables are good for you.

## Өзіңіз қолданып көріңіз

Choose a simple dish you can make. Give four steps with the verbs from this lesson. Use a/an, the and no article.', '## Read the example

- Take an onion and a carrot. Peel the onion and chop the carrot.
- Fry the vegetables in a pan for five minutes. Beat two eggs and add them.
- Grate some cheese on top and serve. — I love omelettes! Eggs are cheap and healthy.

## Language to use

Use a/an the first time you mention one thing: I''ve got an onion and a carrot. Use the when the listener knows which one, often because you mentioned it before: Peel the onion. Use the for things there is only one of in a place: Put it in the oven. Use no article for things in general: I love pasta. Vegetables are good for you.

## Try it yourself

Choose a simple dish you can make. Give four steps with the verbs from this lesson. Use a/an, the and no article.') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('vocabulary', 'Ключевые слова', 'Негізгі сөздер', 'Key words', 'Послушайте слова и проверьте их значения.', 'Сөздерді тыңдап, мағынасын тексеріңіз.', 'Listen to the words and check their meanings.', '{"words":[{"term":"peel","kk":"аршу","ru":"чистить (от кожуры)","example":"Peel the potatoes."},{"term":"chop","kk":"турау","ru":"нарезать","example":"Chop the onion into small pieces."},{"term":"fry","kk":"қуыру","ru":"жарить","example":"Fry the vegetables in a little oil."},{"term":"beat","kk":"көпірту","ru":"взбивать","example":"Beat the eggs with a fork."},{"term":"grate","kk":"үгу","ru":"натирать (на тёрке)","example":"Grate some cheese on top."},{"term":"mix","kk":"араластыру","ru":"смешивать","example":"Mix the flour and the milk."},{"term":"add","kk":"қосу","ru":"добавлять","example":"Add some salt."},{"term":"serve","kk":"дастарқанға беру","ru":"подавать (к столу)","example":"Serve the soup hot."}]}'::jsonb, '00000000-0000-4000-8000-000000300311', '00000000-0000-4000-8000-000000003031', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('pronunciation', 'Послушайте и произнесите', 'Тыңдаңыз және айтыңыз', 'Listen and speak', 'Послушайте, повторите каждую фразу и запишите свой голос.', 'Тыңдаңыз, әр сөйлемді қайталаңыз да, даусыңызды жазыңыз.', 'Listen, repeat each phrase, and record yourself.', '{"phrases":[{"text":"Peel the onion and chop the carrot."},{"text":"Beat two eggs and add them."},{"text":"Grate some cheese on top and serve."}]}'::jsonb, '00000000-0000-4000-8000-000000300312', '00000000-0000-4000-8000-000000003031', 2) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Быстрая проверка', 'Қысқа тексеру', 'Quick check', 'Выберите ответ, подходящий к ситуации.', 'Жағдайға сай жауапты таңдаңыз.', 'Choose the answer that fits the situation.', '{"questions":[{"question":"I''ve got ___ onion and a carrot.","options":["a","an","the"],"correct":1},{"question":"I''ve got an onion. Peel ___ onion first.","options":["a","an","the"],"correct":2},{"question":"___ vegetables are good for you.","options":["The","A","(no article)"],"correct":2},{"question":"Cut the carrot into small pieces. Which verb means this?","options":["chop","fry","serve"],"correct":0},{"question":"Put the cake in ___ oven for forty minutes.","options":["a","the","an"],"correct":1}]}'::jsonb, '00000000-0000-4000-8000-000000300313', '00000000-0000-4000-8000-000000003031', 3) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Послушайте и ответьте', 'Тыңдап, жауап беріңіз', 'Listen and answer', 'Послушайте разговор и выберите правильные ответы. Можно слушать несколько раз.', 'Әңгімені тыңдап, дұрыс жауапты таңдаңыз. Бірнеше рет тыңдауға болады.', 'Listen to the conversation and choose the correct answers. You can play it more than once.', '{"questions":[{"question":"Whose recipe is it?","options":["Dana''s","His mother''s","His grandmother''s"],"correct":2},{"question":"How many potatoes do they need?","options":["Four","Two","Five"],"correct":0},{"question":"What do they fry the onion in?","options":["Oil","Butter","Water"],"correct":1},{"question":"How long does the soup cook?","options":["Five minutes","About twenty minutes","An hour"],"correct":1},{"question":"What do they put on top at the end?","options":["Bread","Salt","Cheese"],"correct":2}],"audio":"/audio/tests/lesson-8-3.mp3","script":"Arman: Dana, can you help me? I want to make my grandmother''s potato soup.\nDana: Sure. What do I do first?\nArman: Take four potatoes and an onion. Peel the potatoes and chop them into small pieces.\nDana: OK. And the onion?\nArman: Chop the onion, too, and fry it in a little butter for five minutes.\nDana: Mmm, it smells good! What''s next?\nArman: Put the potatoes and the onion in a big pot. Add some water and a little salt.\nDana: How long does it cook?\nArman: About twenty minutes. Then we mix it, and at the end we grate some cheese on top.\nDana: Do we serve it with bread?\nArman: Yes, with hot bread. My grandmother always says: soup without bread isn''t dinner!"}'::jsonb, '00000000-0000-4000-8000-000000300314', '00000000-0000-4000-8000-000000003031', 4) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003032', '00000000-0000-4000-8000-000000000500', 45, 25, '8.4 Ordering in a restaurant', '8.4 Ordering in a restaurant', '8.4 Ordering in a restaurant', 'Order food and drink in a restaurant and ask about the menu.', 'Order food and drink in a restaurant and ask about the menu.', 'Order food and drink in a restaurant and ask about the menu.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003032', '', '## Прочитайте пример

- Waiter: Are you ready to order? — Guest: Yes. I''d like the vegetable soup, please.
- Guest: What''s in the chicken salad? — Waiter: Chicken, lettuce, tomatoes and a little cheese.
- Guest: I''ll have that, and a bottle of water. … Could we have the bill, please?

## Языковая подсказка

To order, say: I''d like the soup, please. I''ll have the chicken. Could I have a glass of water? The waiter asks: Are you ready to order? What would you like to drink? Anything else? To ask about food: What''s in the salad? Is it spicy? At the end: Could we have the bill, please?

## Попробуйте сами

Act out ordering a meal for two people. Order a main course and a drink, ask one question about the food, and ask for the bill.', '## Үлгіні оқыңыз

- Waiter: Are you ready to order? — Guest: Yes. I''d like the vegetable soup, please.
- Guest: What''s in the chicken salad? — Waiter: Chicken, lettuce, tomatoes and a little cheese.
- Guest: I''ll have that, and a bottle of water. … Could we have the bill, please?

## Қолданатын тілдік үлгі

To order, say: I''d like the soup, please. I''ll have the chicken. Could I have a glass of water? The waiter asks: Are you ready to order? What would you like to drink? Anything else? To ask about food: What''s in the salad? Is it spicy? At the end: Could we have the bill, please?

## Өзіңіз қолданып көріңіз

Act out ordering a meal for two people. Order a main course and a drink, ask one question about the food, and ask for the bill.', '## Read the example

- Waiter: Are you ready to order? — Guest: Yes. I''d like the vegetable soup, please.
- Guest: What''s in the chicken salad? — Waiter: Chicken, lettuce, tomatoes and a little cheese.
- Guest: I''ll have that, and a bottle of water. … Could we have the bill, please?

## Language to use

To order, say: I''d like the soup, please. I''ll have the chicken. Could I have a glass of water? The waiter asks: Are you ready to order? What would you like to drink? Anything else? To ask about food: What''s in the salad? Is it spicy? At the end: Could we have the bill, please?

## Try it yourself

Act out ordering a meal for two people. Order a main course and a drink, ask one question about the food, and ask for the bill.') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('vocabulary', 'Ключевые слова', 'Негізгі сөздер', 'Key words', 'Послушайте слова и проверьте их значения.', 'Сөздерді тыңдап, мағынасын тексеріңіз.', 'Listen to the words and check their meanings.', '{"words":[{"term":"menu","kk":"мәзір","ru":"меню","example":"Can I see the menu, please?"},{"term":"waiter","kk":"даяшы","ru":"официант","example":"The waiter was very friendly."},{"term":"starter","kk":"тіскебасар","ru":"закуска","example":"I''d like the soup as a starter."},{"term":"main course","kk":"негізгі тағам","ru":"основное блюдо","example":"For the main course, I''ll have the fish."},{"term":"dessert","kk":"десерт","ru":"десерт","example":"Would you like a dessert?"},{"term":"spicy","kk":"ащы","ru":"острый","example":"Is the chicken spicy?"},{"term":"bill","kk":"есеп-шот","ru":"счёт","example":"Could we have the bill, please?"}]}'::jsonb, '00000000-0000-4000-8000-000000300321', '00000000-0000-4000-8000-000000003032', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('pronunciation', 'Послушайте и произнесите', 'Тыңдаңыз және айтыңыз', 'Listen and speak', 'Послушайте, повторите каждую фразу и запишите свой голос.', 'Тыңдаңыз, әр сөйлемді қайталаңыз да, даусыңызды жазыңыз.', 'Listen, repeat each phrase, and record yourself.', '{"phrases":[{"text":"I''d like the vegetable soup, please."},{"text":"What''s in the chicken salad?"},{"text":"Could we have the bill, please?"}]}'::jsonb, '00000000-0000-4000-8000-000000300322', '00000000-0000-4000-8000-000000003032', 2) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Быстрая проверка', 'Қысқа тексеру', 'Quick check', 'Выберите ответ, подходящий к ситуации.', 'Жағдайға сай жауапты таңдаңыз.', 'Choose the answer that fits the situation.', '{"questions":[{"question":"Which sentence does the waiter say?","options":["Are you ready to order?","I''d like the soup.","Could we have the bill?"],"correct":0},{"question":"You want to pay. What do you say?","options":["Could we have the menu?","Could we have the bill, please?","Is it spicy?"],"correct":1},{"question":"___ like the fish, please.","options":["I''d","I''m","I have"],"correct":0}]}'::jsonb, '00000000-0000-4000-8000-000000300323', '00000000-0000-4000-8000-000000003032', 3) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Послушайте и ответьте', 'Тыңдап, жауап беріңіз', 'Listen and answer', 'Послушайте разговор и выберите правильные ответы. Можно слушать несколько раз.', 'Әңгімені тыңдап, дұрыс жауапты таңдаңыз. Бірнеше рет тыңдауға болады.', 'Listen to the conversation and choose the correct answers. You can play it more than once.', '{"questions":[{"question":"What''s in the chicken salad?","options":["Chicken, lettuce, tomatoes and cheese","Chicken, rice and mushrooms","Chicken and potatoes"],"correct":0},{"question":"Is the vegetable soup spicy?","options":["Very spicy","A little","Not at all"],"correct":1},{"question":"What does Aliya drink?","options":["Water","Tea","Orange juice"],"correct":2},{"question":"Do they order the honey cake?","options":["Yes, two pieces.","No, not now.","Yes, one piece."],"correct":1},{"question":"How much is the bill?","options":["8,400 tenge","4,800 tenge","8,000 tenge"],"correct":0},{"question":"How do they pay?","options":["In cash","By card","They don''t pay."],"correct":1}],"audio":"/audio/tests/lesson-8-4.mp3","script":"Waiter: Good evening. Are you ready to order?\nAliya: Yes, I think so. What''s in the chicken salad?\nWaiter: Chicken, lettuce, tomatoes and a little cheese.\nAliya: Lovely. I''d like the chicken salad, please.\nSaule: And is the vegetable soup spicy?\nWaiter: Just a little. It comes with some fresh bread.\nSaule: OK, I''ll have the soup, then. Could I have a glass of water, too?\nWaiter: Of course. And for you? Anything to drink?\nAliya: An orange juice, please.\nWaiter: Anything else? Our honey cake is very popular.\nSaule: Not now, thanks. Maybe later!\nAliya: Excuse me! Could we have the bill, please?\nWaiter: Of course. That''s eight thousand four hundred tenge.\nSaule: Can we pay by card?\nWaiter: Yes, no problem."}'::jsonb, '00000000-0000-4000-8000-000000300324', '00000000-0000-4000-8000-000000003032', 4) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003033', '00000000-0000-4000-8000-000000000500', 46, 30, '8.5 Повторение и практика', '8.5 Қайталау және қолдану', '8.5 Review and use it', 'Talk about the food you eat, say how much and how many, give a recipe, and order food in a restaurant.', 'Talk about the food you eat, say how much and how many, give a recipe, and order food in a restaurant.', 'Talk about the food you eat, say how much and how many, give a recipe, and order food in a restaurant.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003033', '', '## Языковая подсказка

- Countable nouns have a singular and a plural: an egg, two eggs, a tomato, some tomatoes. Uncountable nouns have no plural and no a/an: rice, cheese, butter, pasta, tea. Use some in positive sentences: There are some eggs. There''s some cheese. Use any in negatives and most questions: We haven''t got any rice. Are there any mushrooms? To offer or ask for something, use some: Would you like some tea? Can I have some water?
- Use many with plural countable nouns: How many eggs? We don''t eat many sweets. Use much with uncountable nouns: How much rice? I don''t drink much coffee. Use a lot of with both: a lot of eggs, a lot of rice. In positive sentences, a lot of is more natural than much: I drink a lot of tea, not I drink much tea. To count uncountable food, use a container: a bottle of water, a carton of milk, a jar of honey, a packet of rice, a tin of tomatoes, a box of chocolates.
- Use a/an the first time you mention one thing: I''ve got an onion and a carrot. Use the when the listener knows which one, often because you mentioned it before: Peel the onion. Use the for things there is only one of in a place: Put it in the oven. Use no article for things in general: I love pasta. Vegetables are good for you.
- To order, say: I''d like the soup, please. I''ll have the chicken. Could I have a glass of water? The waiter asks: Are you ready to order? What would you like to drink? Anything else? To ask about food: What''s in the salad? Is it spicy? At the end: Could we have the bill, please?

## Прочитайте пример

Green Garden Café, Almaty ★★★★☆ We went to Green Garden on Saturday. I had the vegetable soup and some fresh bread, and my friend had the chicken salad. The soup was hot and delicious, but there wasn''t any salt on the table. There are a lot of desserts on the menu, so we shared a piece of honey cake. The waiters were friendly. Good food and good prices!

## Попробуйте сами

Write an online review of a real or imaginary restaurant or café. Say where it is and what you ordered. Say one thing that was good and one thing that wasn''t. Use some, any, much or many at least twice, and give the restaurant a score out of five.', '## Қолданатын тілдік үлгі

- Countable nouns have a singular and a plural: an egg, two eggs, a tomato, some tomatoes. Uncountable nouns have no plural and no a/an: rice, cheese, butter, pasta, tea. Use some in positive sentences: There are some eggs. There''s some cheese. Use any in negatives and most questions: We haven''t got any rice. Are there any mushrooms? To offer or ask for something, use some: Would you like some tea? Can I have some water?
- Use many with plural countable nouns: How many eggs? We don''t eat many sweets. Use much with uncountable nouns: How much rice? I don''t drink much coffee. Use a lot of with both: a lot of eggs, a lot of rice. In positive sentences, a lot of is more natural than much: I drink a lot of tea, not I drink much tea. To count uncountable food, use a container: a bottle of water, a carton of milk, a jar of honey, a packet of rice, a tin of tomatoes, a box of chocolates.
- Use a/an the first time you mention one thing: I''ve got an onion and a carrot. Use the when the listener knows which one, often because you mentioned it before: Peel the onion. Use the for things there is only one of in a place: Put it in the oven. Use no article for things in general: I love pasta. Vegetables are good for you.
- To order, say: I''d like the soup, please. I''ll have the chicken. Could I have a glass of water? The waiter asks: Are you ready to order? What would you like to drink? Anything else? To ask about food: What''s in the salad? Is it spicy? At the end: Could we have the bill, please?

## Үлгіні оқыңыз

Green Garden Café, Almaty ★★★★☆ We went to Green Garden on Saturday. I had the vegetable soup and some fresh bread, and my friend had the chicken salad. The soup was hot and delicious, but there wasn''t any salt on the table. There are a lot of desserts on the menu, so we shared a piece of honey cake. The waiters were friendly. Good food and good prices!

## Өзіңіз қолданып көріңіз

Write an online review of a real or imaginary restaurant or café. Say where it is and what you ordered. Say one thing that was good and one thing that wasn''t. Use some, any, much or many at least twice, and give the restaurant a score out of five.', '## Language to use

- Countable nouns have a singular and a plural: an egg, two eggs, a tomato, some tomatoes. Uncountable nouns have no plural and no a/an: rice, cheese, butter, pasta, tea. Use some in positive sentences: There are some eggs. There''s some cheese. Use any in negatives and most questions: We haven''t got any rice. Are there any mushrooms? To offer or ask for something, use some: Would you like some tea? Can I have some water?
- Use many with plural countable nouns: How many eggs? We don''t eat many sweets. Use much with uncountable nouns: How much rice? I don''t drink much coffee. Use a lot of with both: a lot of eggs, a lot of rice. In positive sentences, a lot of is more natural than much: I drink a lot of tea, not I drink much tea. To count uncountable food, use a container: a bottle of water, a carton of milk, a jar of honey, a packet of rice, a tin of tomatoes, a box of chocolates.
- Use a/an the first time you mention one thing: I''ve got an onion and a carrot. Use the when the listener knows which one, often because you mentioned it before: Peel the onion. Use the for things there is only one of in a place: Put it in the oven. Use no article for things in general: I love pasta. Vegetables are good for you.
- To order, say: I''d like the soup, please. I''ll have the chicken. Could I have a glass of water? The waiter asks: Are you ready to order? What would you like to drink? Anything else? To ask about food: What''s in the salad? Is it spicy? At the end: Could we have the bill, please?

## Read the example

Green Garden Café, Almaty ★★★★☆ We went to Green Garden on Saturday. I had the vegetable soup and some fresh bread, and my friend had the chicken salad. The soup was hot and delicious, but there wasn''t any salt on the table. There are a lot of desserts on the menu, so we shared a piece of honey cake. The waiters were friendly. Good food and good prices!

## Try it yourself

Write an online review of a real or imaginary restaurant or café. Say where it is and what you ordered. Say one thing that was good and one thing that wasn''t. Use some, any, much or many at least twice, and give the restaurant a score out of five.') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Тест по разделу', 'Бөлім бойынша тест', 'Unit check', 'Выберите ответ, подходящий к ситуации.', 'Жағдайға сай жауапты таңдаңыз.', 'Choose the answer that fits the situation.', '{"questions":[{"question":"There isn''t ___ milk in the fridge.","options":["some","any","many"],"correct":1},{"question":"How ___ bottles of water do we need?","options":["much","many","a lot"],"correct":1},{"question":"I''ve got ___ apple and a banana.","options":["a","an","the"],"correct":1},{"question":"Can you buy a ___ of tomatoes?","options":["tin","carton","bottle"],"correct":0},{"question":"Fry ___ onions for five minutes.","options":["the","a","an"],"correct":0},{"question":"You want to order. What do you say?","options":["I''d like the chicken, please.","Could we have the bill?","Anything else?"],"correct":0}]}'::jsonb, '00000000-0000-4000-8000-000000300331', '00000000-0000-4000-8000-000000003033', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('writing', 'Письменное задание', 'Жазып көріңіз', 'Put it into writing', 'Write an online review of a real or imaginary restaurant or café. Say where it is and what you ordered. Say one thing that was good and one thing that wasn''t. Use some, any, much or many at least twice, and give the restaurant a score out of five.', 'Write an online review of a real or imaginary restaurant or café. Say where it is and what you ordered. Say one thing that was good and one thing that wasn''t. Use some, any, much or many at least twice, and give the restaurant a score out of five.', 'Write an online review of a real or imaginary restaurant or café. Say where it is and what you ordered. Say one thing that was good and one thing that wasn''t. Use some, any, much or many at least twice, and give the restaurant a score out of five.', '{"min_words":20,"max_words":60,"checklist":["Say where the restaurant is and what you ordered.","Use some/any and much/many at least twice.","Give one good point, one bad point and a score."]}'::jsonb, '00000000-0000-4000-8000-000000300332', '00000000-0000-4000-8000-000000003033', 2) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003308', '00000000-0000-4000-8000-000000000500', 47, 20, 'Progress test 8', 'Progress test 8', 'Progress test 8', 'Check the grammar and vocabulary of Unit 8: Food and drink.', 'Check the grammar and vocabulary of Unit 8: Food and drink.', 'Check the grammar and vocabulary of Unit 8: Food and drink.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003308', '', '## О тесте

This test checks the grammar and vocabulary of Unit 8 (Food and drink). There are two parts with 10 questions each.

- Do the test without looking at the lessons.
- Answer every question, then press Check.
- Send your score to your teacher after each part.', '## Тест туралы

This test checks the grammar and vocabulary of Unit 8 (Food and drink). There are two parts with 10 questions each.

- Do the test without looking at the lessons.
- Answer every question, then press Check.
- Send your score to your teacher after each part.', '## About this test

This test checks the grammar and vocabulary of Unit 8 (Food and drink). There are two parts with 10 questions each.

- Do the test without looking at the lessons.
- Answer every question, then press Check.
- Send your score to your teacher after each part.') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Grammar', 'Grammar', 'Grammar', 'Choose the correct answer.', 'Choose the correct answer.', 'Choose the correct answer.', '{"questions":[{"question":"We haven’t got ___ cheese.","options":["some","a","any"],"correct":2},{"question":"Would you like ___ tea?","options":["any","a","some"],"correct":2},{"question":"There are ___ mushrooms in the fridge.","options":["any","a","some"],"correct":2},{"question":"How ___ eggs do we need?","options":["much","a lot","many"],"correct":2},{"question":"I don’t drink ___ coffee.","options":["many","a few","much"],"correct":2},{"question":"She eats ___ vegetables every day.","options":["much","a","a lot of"],"correct":2},{"question":"I’ve got an onion and a carrot. Peel ___ onion first.","options":["the","an","a"],"correct":0},{"question":"Put the dish in ___ oven for 20 minutes.","options":["an","the","a"],"correct":1},{"question":"Choose the correct sentence.","options":["I love pasta.","I love a pasta.","I love pastas."],"correct":0},{"question":"Can I have ___ glass of water, please?","options":["a","any","some"],"correct":0}],"report":true}'::jsonb, '00000000-0000-4000-8000-000000303081', '00000000-0000-4000-8000-000000003308', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Vocabulary and useful phrases', 'Vocabulary and useful phrases', 'Vocabulary and useful phrases', 'Choose the correct answer.', 'Choose the correct answer.', 'Choose the correct answer.', '{"questions":[{"question":"I need a ___ of milk for the recipe.","options":["slice","carton","piece"],"correct":1},{"question":"Can I have a ___ of bread?","options":["carton","bottle","slice"],"correct":2},{"question":"You need a ___ to cut the vegetables.","options":["knife","pan","oven"],"correct":0},{"question":"___ the potatoes in water for 20 minutes.","options":["Chop","Boil","Fry"],"correct":1},{"question":"I’m ___! I didn’t have lunch.","options":["hungry","thirsty","full"],"correct":0},{"question":"The waiter asks: “What would you like to drink?” Choose the best answer.","options":["A glass of orange juice, please.","Yes, I’d like.","I’m ready to order the bill."],"correct":0},{"question":"What do you say at the end of the meal?","options":["Could we have the bill, please?","Could we have the menu finish?","Are you ready to order?"],"correct":0},{"question":"Is the soup ___? — Yes, it has a lot of chilli in it.","options":["spicy","sweet","fresh"],"correct":0},{"question":"I’ll ___ the chicken, please.","options":["have","eat to","make"],"correct":0},{"question":"What’s ___ the salad? — Tomatoes, cucumber and cheese.","options":["in","on","at"],"correct":0}],"report":true}'::jsonb, '00000000-0000-4000-8000-000000303082', '00000000-0000-4000-8000-000000003308', 2) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003034', '00000000-0000-4000-8000-000000000500', 48, 25, '9.1 People watching', '9.1 People watching', '9.1 People watching', 'Describe what people are wearing and what they are doing now.', 'Describe what people are wearing and what they are doing now.', 'Describe what people are wearing and what they are doing now.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003034', '', '## Прочитайте пример

- Look at that man near the café. He''s wearing jeans, a white T-shirt and sunglasses.
- He''s talking on the phone. He isn''t drinking his coffee!
- Are those girls wearing the same jumper? — Yes, they are. They''re taking a selfie.

## Языковая подсказка

Use the present continuous for actions happening now: am/is/are + verb-ing. She''s wearing a red coat. They''re waiting for the bus. Negative: He isn''t wearing a tie. Question: Are you wearing trainers? — Yes, I am. / No, I''m not. Spelling: make → making, sit → sitting, shop → shopping.

## Попробуйте сами

Look around you or at a photo of a busy street. Describe two people: what they are wearing and what they are doing. Say one thing they aren''t doing.', '## Үлгіні оқыңыз

- Look at that man near the café. He''s wearing jeans, a white T-shirt and sunglasses.
- He''s talking on the phone. He isn''t drinking his coffee!
- Are those girls wearing the same jumper? — Yes, they are. They''re taking a selfie.

## Қолданатын тілдік үлгі

Use the present continuous for actions happening now: am/is/are + verb-ing. She''s wearing a red coat. They''re waiting for the bus. Negative: He isn''t wearing a tie. Question: Are you wearing trainers? — Yes, I am. / No, I''m not. Spelling: make → making, sit → sitting, shop → shopping.

## Өзіңіз қолданып көріңіз

Look around you or at a photo of a busy street. Describe two people: what they are wearing and what they are doing. Say one thing they aren''t doing.', '## Read the example

- Look at that man near the café. He''s wearing jeans, a white T-shirt and sunglasses.
- He''s talking on the phone. He isn''t drinking his coffee!
- Are those girls wearing the same jumper? — Yes, they are. They''re taking a selfie.

## Language to use

Use the present continuous for actions happening now: am/is/are + verb-ing. She''s wearing a red coat. They''re waiting for the bus. Negative: He isn''t wearing a tie. Question: Are you wearing trainers? — Yes, I am. / No, I''m not. Spelling: make → making, sit → sitting, shop → shopping.

## Try it yourself

Look around you or at a photo of a busy street. Describe two people: what they are wearing and what they are doing. Say one thing they aren''t doing.') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('vocabulary', 'Ключевые слова', 'Негізгі сөздер', 'Key words', 'Послушайте слова и проверьте их значения.', 'Сөздерді тыңдап, мағынасын тексеріңіз.', 'Listen to the words and check their meanings.', '{"words":[{"term":"jumper","kk":"жемпір","ru":"свитер","example":"It''s cold, so I''m wearing a warm jumper."},{"term":"trousers","kk":"шалбар","ru":"брюки","example":"He''s wearing grey trousers today."},{"term":"trainers","kk":"кроссовка","ru":"кроссовки","example":"Her trainers are white and blue."},{"term":"coat","kk":"пальто","ru":"пальто","example":"Take your coat. It''s snowing."},{"term":"scarf","kk":"мойынорағыш","ru":"шарф","example":"My grandmother is knitting me a scarf."},{"term":"gloves","kk":"қолғап","ru":"перчатки","example":"I can''t find my gloves."},{"term":"dress","kk":"көйлек","ru":"платье","example":"She''s wearing a green dress to the party."},{"term":"skirt","kk":"юбка","ru":"юбка","example":"This skirt is too long."},{"term":"cap","kk":"кепка","ru":"кепка","example":"The boy is wearing a red cap."},{"term":"sunglasses","kk":"күннен қорғайтын көзілдірік","ru":"солнцезащитные очки","example":"Don''t forget your sunglasses."}]}'::jsonb, '00000000-0000-4000-8000-000000300341', '00000000-0000-4000-8000-000000003034', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('pronunciation', 'Послушайте и произнесите', 'Тыңдаңыз және айтыңыз', 'Listen and speak', 'Послушайте, повторите каждую фразу и запишите свой голос.', 'Тыңдаңыз, әр сөйлемді қайталаңыз да, даусыңызды жазыңыз.', 'Listen, repeat each phrase, and record yourself.', '{"phrases":[{"text":"He''s wearing jeans and sunglasses."},{"text":"They''re taking a selfie."},{"text":"Are you wearing trainers today?"}]}'::jsonb, '00000000-0000-4000-8000-000000300342', '00000000-0000-4000-8000-000000003034', 2) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Быстрая проверка', 'Қысқа тексеру', 'Quick check', 'Выберите ответ, подходящий к ситуации.', 'Жағдайға сай жауапты таңдаңыз.', 'Choose the answer that fits the situation.', '{"questions":[{"question":"Look! She ___ a red coat.","options":["is wearing","wears","wearing"],"correct":0},{"question":"They ___ waiting for the bus.","options":["is","are","am"],"correct":1},{"question":"He ___ wearing a tie today.","options":["isn''t","doesn''t","not"],"correct":0},{"question":"___ you wearing gloves? — Yes, I am.","options":["Do","Are","Is"],"correct":1},{"question":"Choose the correct spelling.","options":["siting","sitting","sitteing"],"correct":1}]}'::jsonb, '00000000-0000-4000-8000-000000300343', '00000000-0000-4000-8000-000000003034', 3) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003035', '00000000-0000-4000-8000-000000000500', 49, 45, '9.2 Job swap', '9.2 Job swap', '9.2 Job swap', 'Talk about what people usually do and what they are doing now with the present simple and present continuous.', 'Talk about what people usually do and what they are doing now with the present simple and present continuous.', 'Talk about what people usually do and what they are doing now with the present simple and present continuous.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003035', '', '## Warm-up

Answer the questions with a partner or think about them.

- What do you usually wear to work or school?
- Is your life different these days? What are you doing that is new?

## Job Swap Week

Read the posts from Job Swap Week. Who is doing whose job?

> **Dana, bank worker:** Normally I work in an office and I wear a suit every day. But this week I''m working at my friend Timur''s bakery! I''m getting up at four and I''m making bread. Right now I''m wearing a white hat, and I''m covered in flour.

> **Timur, baker:** I usually start work very early, but this week I''m sitting at Dana''s desk in the bank. I''m wearing a shirt and tie, and I''m answering emails. These days I''m sleeping until seven. It''s strange!

> **Dana:** The bakery is hard work, but I love it. At the moment, I''m thinking about a new job!

## Прочитайте пример

- Timur usually works in a bakery, but this week he''s working in a bank.
- I normally wear jeans to work. Today I''m wearing a suit for a meeting.
- What do you do? — I''m a teacher. What are you doing? — I''m checking homework.

## Языковая подсказка

Use the present simple for habits and things that are always true: I usually start work at eight. She works in a bank. Use the present continuous for actions now, or for a short time around now: Right now I''m making bread. This week he''s working in a bank. Time expressions help. With usually, normally and every day, use the present simple. With now, right now, at the moment, today, this week, these days and currently, use the present continuous. Some verbs are not usually continuous, such as like, love, want, know and need: I love it, not I''m loving it.

## Попробуйте сами

Tell a partner what you usually do on a weekday and what you are doing these days that is different.', '## Warm-up

Answer the questions with a partner or think about them.

- What do you usually wear to work or school?
- Is your life different these days? What are you doing that is new?

## Job Swap Week

Read the posts from Job Swap Week. Who is doing whose job?

> **Dana, bank worker:** Normally I work in an office and I wear a suit every day. But this week I''m working at my friend Timur''s bakery! I''m getting up at four and I''m making bread. Right now I''m wearing a white hat, and I''m covered in flour.

> **Timur, baker:** I usually start work very early, but this week I''m sitting at Dana''s desk in the bank. I''m wearing a shirt and tie, and I''m answering emails. These days I''m sleeping until seven. It''s strange!

> **Dana:** The bakery is hard work, but I love it. At the moment, I''m thinking about a new job!

## Үлгіні оқыңыз

- Timur usually works in a bakery, but this week he''s working in a bank.
- I normally wear jeans to work. Today I''m wearing a suit for a meeting.
- What do you do? — I''m a teacher. What are you doing? — I''m checking homework.

## Қолданатын тілдік үлгі

Use the present simple for habits and things that are always true: I usually start work at eight. She works in a bank. Use the present continuous for actions now, or for a short time around now: Right now I''m making bread. This week he''s working in a bank. Time expressions help. With usually, normally and every day, use the present simple. With now, right now, at the moment, today, this week, these days and currently, use the present continuous. Some verbs are not usually continuous, such as like, love, want, know and need: I love it, not I''m loving it.

## Өзіңіз қолданып көріңіз

Tell a partner what you usually do on a weekday and what you are doing these days that is different.', '## Warm-up

Answer the questions with a partner or think about them.

- What do you usually wear to work or school?
- Is your life different these days? What are you doing that is new?

## Job Swap Week

Read the posts from Job Swap Week. Who is doing whose job?

> **Dana, bank worker:** Normally I work in an office and I wear a suit every day. But this week I''m working at my friend Timur''s bakery! I''m getting up at four and I''m making bread. Right now I''m wearing a white hat, and I''m covered in flour.

> **Timur, baker:** I usually start work very early, but this week I''m sitting at Dana''s desk in the bank. I''m wearing a shirt and tie, and I''m answering emails. These days I''m sleeping until seven. It''s strange!

> **Dana:** The bakery is hard work, but I love it. At the moment, I''m thinking about a new job!

## Read the example

- Timur usually works in a bakery, but this week he''s working in a bank.
- I normally wear jeans to work. Today I''m wearing a suit for a meeting.
- What do you do? — I''m a teacher. What are you doing? — I''m checking homework.

## Language to use

Use the present simple for habits and things that are always true: I usually start work at eight. She works in a bank. Use the present continuous for actions now, or for a short time around now: Right now I''m making bread. This week he''s working in a bank. Time expressions help. With usually, normally and every day, use the present simple. With now, right now, at the moment, today, this week, these days and currently, use the present continuous. Some verbs are not usually continuous, such as like, love, want, know and need: I love it, not I''m loving it.

## Try it yourself

Tell a partner what you usually do on a weekday and what you are doing these days that is different.') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('vocabulary', 'Ключевые слова', 'Негізгі сөздер', 'Key words', 'Послушайте слова и проверьте их значения.', 'Сөздерді тыңдап, мағынасын тексеріңіз.', 'Listen to the words and check their meanings.', '{"words":[{"term":"at the moment","kk":"қазір","ru":"в данный момент","example":"I''m busy at the moment."},{"term":"right now","kk":"дәл қазір","ru":"прямо сейчас","example":"She''s cooking dinner right now."},{"term":"these days","kk":"қазіргі кезде","ru":"в последнее время, сейчас","example":"These days I''m walking to work."},{"term":"currently","kk":"қазіргі уақытта","ru":"в настоящее время","example":"He''s currently living with his parents."},{"term":"today","kk":"бүгін","ru":"сегодня","example":"Today we''re working from home."},{"term":"normally","kk":"әдетте","ru":"обычно","example":"Normally I get up at seven."},{"term":"job swap","kk":"жұмыс алмасу","ru":"обмен работой","example":"They''re doing a job swap for a week."}]}'::jsonb, '00000000-0000-4000-8000-000000300351', '00000000-0000-4000-8000-000000003035', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Проверка понимания', 'Мәтінді түсіну', 'Reading check', 'Ответьте на вопросы по статье.', 'Мақала бойынша сұрақтарға жауап беріңіз.', 'Answer the questions about the article.', '{"questions":[{"question":"What does Dana usually wear to work?","options":["A suit","A white hat","Jeans"],"correct":0},{"question":"Where is Timur working this week?","options":["At the bakery","At the bank","At home"],"correct":1},{"question":"What time is Dana getting up this week?","options":["At four","At seven","At nine"],"correct":0},{"question":"Which sentence about Timur is true?","options":["He usually starts work late.","He is answering emails this week.","He is making bread this week."],"correct":1}]}'::jsonb, '00000000-0000-4000-8000-000000300352', '00000000-0000-4000-8000-000000003035', 2) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Быстрая проверка', 'Қысқа тексеру', 'Quick check', 'Выберите ответ, подходящий к ситуации.', 'Жағдайға сай жауапты таңдаңыз.', 'Choose the answer that fits the situation.', '{"questions":[{"question":"I usually ___ to work by bus.","options":["go","am going","going"],"correct":0},{"question":"Right now she ___ a uniform.","options":["wears","is wearing","wear"],"correct":1},{"question":"What ___ you do? — I''m a nurse.","options":["are","do","does"],"correct":1},{"question":"This week they ___ in a hotel.","options":["are staying","stay","stays"],"correct":0},{"question":"Choose the correct sentence.","options":["I''m loving this bakery.","I love this bakery.","I am love this bakery."],"correct":1}]}'::jsonb, '00000000-0000-4000-8000-000000300353', '00000000-0000-4000-8000-000000003035', 3) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('pronunciation', 'Послушайте и произнесите', 'Тыңдаңыз және айтыңыз', 'Listen and speak', 'Послушайте, повторите каждую фразу и запишите свой голос.', 'Тыңдаңыз, әр сөйлемді қайталаңыз да, даусыңызды жазыңыз.', 'Listen, repeat each phrase, and record yourself.', '{"phrases":[{"text":"She usually works in a bank, but this week she''s working in a bakery."},{"text":"What are you doing right now?"},{"text":"These days I''m sleeping until seven."}]}'::jsonb, '00000000-0000-4000-8000-000000300354', '00000000-0000-4000-8000-000000003035', 4) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('writing', 'Письменное задание', 'Жазып көріңіз', 'Put it into writing', 'Write 4–5 sentences about your life. Say what you usually do, and what you are doing these days or this week that is different.', 'Write 4–5 sentences about your life. Say what you usually do, and what you are doing these days or this week that is different.', 'Write 4–5 sentences about your life. Say what you usually do, and what you are doing these days or this week that is different.', '{"min_words":30,"max_words":90,"checklist":["Use the present simple for what you usually do.","Use the present continuous for these days or this week.","Use two time expressions, such as usually and at the moment."]}'::jsonb, '00000000-0000-4000-8000-000000300355', '00000000-0000-4000-8000-000000003035', 5) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003036', '00000000-0000-4000-8000-000000000500', 50, 25, '9.3 Shop till you drop', '9.3 Shop till you drop', '9.3 Shop till you drop', 'Talk about shops, services and shopping habits with object pronouns.', 'Talk about shops, services and shopping habits with object pronouns.', 'Talk about shops, services and shopping habits with object pronouns.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003036', '', '## Прочитайте пример

- My brother loves books, so I often buy him a present at the bookshop.
- This bread is still warm. We buy it at the bakery every morning.
- I need some medicine. The pharmacy is closed, so I''m calling my sister. She can help me.

## Языковая подсказка

Object pronouns come after a verb or a preposition: me, you, him, her, it, us, them. I love this jumper. I''m buying it. These trainers are great. Do you like them? Can you help me? I''m going shopping with her. Use it for one thing and them for two or more things or people.

## Попробуйте сами

Talk about three shops in your town. Say what you buy there and who you go with. Use object pronouns: I go there with my mum. I buy them every week.', '## Үлгіні оқыңыз

- My brother loves books, so I often buy him a present at the bookshop.
- This bread is still warm. We buy it at the bakery every morning.
- I need some medicine. The pharmacy is closed, so I''m calling my sister. She can help me.

## Қолданатын тілдік үлгі

Object pronouns come after a verb or a preposition: me, you, him, her, it, us, them. I love this jumper. I''m buying it. These trainers are great. Do you like them? Can you help me? I''m going shopping with her. Use it for one thing and them for two or more things or people.

## Өзіңіз қолданып көріңіз

Talk about three shops in your town. Say what you buy there and who you go with. Use object pronouns: I go there with my mum. I buy them every week.', '## Read the example

- My brother loves books, so I often buy him a present at the bookshop.
- This bread is still warm. We buy it at the bakery every morning.
- I need some medicine. The pharmacy is closed, so I''m calling my sister. She can help me.

## Language to use

Object pronouns come after a verb or a preposition: me, you, him, her, it, us, them. I love this jumper. I''m buying it. These trainers are great. Do you like them? Can you help me? I''m going shopping with her. Use it for one thing and them for two or more things or people.

## Try it yourself

Talk about three shops in your town. Say what you buy there and who you go with. Use object pronouns: I go there with my mum. I buy them every week.') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('vocabulary', 'Ключевые слова', 'Негізгі сөздер', 'Key words', 'Послушайте слова и проверьте их значения.', 'Сөздерді тыңдап, мағынасын тексеріңіз.', 'Listen to the words and check their meanings.', '{"words":[{"term":"bakery","kk":"наубайхана","ru":"пекарня","example":"The bakery opens at seven."},{"term":"butcher''s","kk":"ет дүкені","ru":"мясная лавка","example":"We buy chicken at the butcher''s."},{"term":"pharmacy","kk":"дәріхана","ru":"аптека","example":"Is there a pharmacy near here?"},{"term":"bookshop","kk":"кітап дүкені","ru":"книжный магазин","example":"I love the new bookshop in town."},{"term":"department store","kk":"әмбебап дүкен","ru":"универмаг","example":"You can buy clothes and toys in a department store."},{"term":"hairdresser''s","kk":"шаштараз","ru":"парикмахерская","example":"She''s at the hairdresser''s right now."},{"term":"newsagent''s","kk":"газет дүңгіршегі","ru":"газетный киоск","example":"My grandfather buys a newspaper at the newsagent''s."},{"term":"market","kk":"базар","ru":"рынок","example":"The fruit at the market is cheap."},{"term":"library","kk":"кітапхана","ru":"библиотека","example":"I''m studying at the library today."}]}'::jsonb, '00000000-0000-4000-8000-000000300361', '00000000-0000-4000-8000-000000003036', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('pronunciation', 'Послушайте и произнесите', 'Тыңдаңыз және айтыңыз', 'Listen and speak', 'Послушайте, повторите каждую фразу и запишите свой голос.', 'Тыңдаңыз, әр сөйлемді қайталаңыз да, даусыңызды жазыңыз.', 'Listen, repeat each phrase, and record yourself.', '{"phrases":[{"text":"I love this jumper. I''m buying it."},{"text":"Can you help me, please?"},{"text":"We buy our bread at the bakery."}]}'::jsonb, '00000000-0000-4000-8000-000000300362', '00000000-0000-4000-8000-000000003036', 2) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Быстрая проверка', 'Қысқа тексеру', 'Quick check', 'Выберите ответ, подходящий к ситуации.', 'Жағдайға сай жауапты таңдаңыз.', 'Choose the answer that fits the situation.', '{"questions":[{"question":"These trainers are great. I''m buying ___.","options":["it","them","they"],"correct":1},{"question":"Aigerim is my friend. I''m meeting ___ at six.","options":["she","her","him"],"correct":1},{"question":"Can you help ___? I can''t find my size.","options":["I","me","my"],"correct":1},{"question":"Where do you buy medicine?","options":["At the pharmacy","At the butcher''s","At the bookshop"],"correct":0},{"question":"Where do people sell fruit and vegetables on tables outside?","options":["At a market","At a bank","At a library"],"correct":0}]}'::jsonb, '00000000-0000-4000-8000-000000300363', '00000000-0000-4000-8000-000000003036', 3) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003037', '00000000-0000-4000-8000-000000000500', 51, 25, '9.4 Shopping for clothes', '9.4 Shopping for clothes', '9.4 Shopping for clothes', 'Ask for help in a clothes shop, try things on and pay.', 'Ask for help in a clothes shop, try things on and pay.', 'Ask for help in a clothes shop, try things on and pay.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003037', '', '## Прочитайте пример

- Assistant: Can I help you? — Customer: Yes. Do you have this jumper in a medium?
- Customer: Can I try it on? — Assistant: Of course. The changing rooms are over there.
- Customer: It fits! How much is it? — Assistant: Twelve thousand tenge. — Customer: Great, I''ll take it. Can I pay by card?

## Языковая подсказка

To ask for help, say: Excuse me, do you have this in a medium / in blue? Can I try it on? Where are the changing rooms? The shop assistant asks: Can I help you? What size are you? How is it? To decide, say: It''s too big / too small. It fits. I''ll take it. How much is it? Can I pay by card?

## Попробуйте сами

Act out a conversation in a clothes shop. Ask for a different size, try something on, and decide to buy it or not.', '## Үлгіні оқыңыз

- Assistant: Can I help you? — Customer: Yes. Do you have this jumper in a medium?
- Customer: Can I try it on? — Assistant: Of course. The changing rooms are over there.
- Customer: It fits! How much is it? — Assistant: Twelve thousand tenge. — Customer: Great, I''ll take it. Can I pay by card?

## Қолданатын тілдік үлгі

To ask for help, say: Excuse me, do you have this in a medium / in blue? Can I try it on? Where are the changing rooms? The shop assistant asks: Can I help you? What size are you? How is it? To decide, say: It''s too big / too small. It fits. I''ll take it. How much is it? Can I pay by card?

## Өзіңіз қолданып көріңіз

Act out a conversation in a clothes shop. Ask for a different size, try something on, and decide to buy it or not.', '## Read the example

- Assistant: Can I help you? — Customer: Yes. Do you have this jumper in a medium?
- Customer: Can I try it on? — Assistant: Of course. The changing rooms are over there.
- Customer: It fits! How much is it? — Assistant: Twelve thousand tenge. — Customer: Great, I''ll take it. Can I pay by card?

## Language to use

To ask for help, say: Excuse me, do you have this in a medium / in blue? Can I try it on? Where are the changing rooms? The shop assistant asks: Can I help you? What size are you? How is it? To decide, say: It''s too big / too small. It fits. I''ll take it. How much is it? Can I pay by card?

## Try it yourself

Act out a conversation in a clothes shop. Ask for a different size, try something on, and decide to buy it or not.') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('vocabulary', 'Ключевые слова', 'Негізгі сөздер', 'Key words', 'Послушайте слова и проверьте их значения.', 'Сөздерді тыңдап, мағынасын тексеріңіз.', 'Listen to the words and check their meanings.', '{"words":[{"term":"size","kk":"өлшем","ru":"размер","example":"What size are these jeans?"},{"term":"changing room","kk":"киім өлшейтін бөлме","ru":"примерочная","example":"The changing rooms are next to the stairs."},{"term":"try on","kk":"киіп көру","ru":"примерять","example":"Can I try on this coat?"},{"term":"fit","kk":"шақ келу","ru":"подходить по размеру","example":"These shoes don''t fit me."},{"term":"shop assistant","kk":"сатушы","ru":"продавец-консультант","example":"The shop assistant was very helpful."},{"term":"pay by card","kk":"картамен төлеу","ru":"платить картой","example":"Can I pay by card?"},{"term":"too big","kk":"тым үлкен","ru":"слишком большой","example":"This T-shirt is too big."}]}'::jsonb, '00000000-0000-4000-8000-000000300371', '00000000-0000-4000-8000-000000003037', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('pronunciation', 'Послушайте и произнесите', 'Тыңдаңыз және айтыңыз', 'Listen and speak', 'Послушайте, повторите каждую фразу и запишите свой голос.', 'Тыңдаңыз, әр сөйлемді қайталаңыз да, даусыңызды жазыңыз.', 'Listen, repeat each phrase, and record yourself.', '{"phrases":[{"text":"Do you have this jumper in a medium?"},{"text":"Can I try it on?"},{"text":"It fits. I''ll take it."}]}'::jsonb, '00000000-0000-4000-8000-000000300372', '00000000-0000-4000-8000-000000003037', 2) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Быстрая проверка', 'Қысқа тексеру', 'Quick check', 'Выберите ответ, подходящий к ситуации.', 'Жағдайға сай жауапты таңдаңыз.', 'Choose the answer that fits the situation.', '{"questions":[{"question":"You want to wear the jeans in the shop first. What do you say?","options":["Can I try them on?","Can I pay by card?","I''ll take them."],"correct":0},{"question":"The shoes are too small. Do you have them in a bigger ___?","options":["size","price","card"],"correct":0},{"question":"It fits and you want to buy it. What do you say?","options":["It''s too big.","I''ll take it.","Where are the changing rooms?"],"correct":1}]}'::jsonb, '00000000-0000-4000-8000-000000300373', '00000000-0000-4000-8000-000000003037', 3) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003038', '00000000-0000-4000-8000-000000000500', 52, 30, '9.5 Повторение и практика', '9.5 Қайталау және қолдану', '9.5 Review and use it', 'Describe clothes and what people are doing now, compare habits with now, talk about shops and services, and shop for clothes.', 'Describe clothes and what people are doing now, compare habits with now, talk about shops and services, and shop for clothes.', 'Describe clothes and what people are doing now, compare habits with now, talk about shops and services, and shop for clothes.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003038', '', '## Языковая подсказка

- Use the present continuous for actions happening now: am/is/are + verb-ing. She''s wearing a red coat. They''re waiting for the bus. Negative: He isn''t wearing a tie. Question: Are you wearing trainers? — Yes, I am. / No, I''m not. Spelling: make → making, sit → sitting, shop → shopping.
- Use the present simple for habits and things that are always true: I usually start work at eight. She works in a bank. Use the present continuous for actions now, or for a short time around now: Right now I''m making bread. This week he''s working in a bank. Time expressions help. With usually, normally and every day, use the present simple. With now, right now, at the moment, today, this week, these days and currently, use the present continuous. Some verbs are not usually continuous, such as like, love, want, know and need: I love it, not I''m loving it.
- Object pronouns come after a verb or a preposition: me, you, him, her, it, us, them. I love this jumper. I''m buying it. These trainers are great. Do you like them? Can you help me? I''m going shopping with her. Use it for one thing and them for two or more things or people.
- To ask for help, say: Excuse me, do you have this in a medium / in blue? Can I try it on? Where are the changing rooms? The shop assistant asks: Can I help you? What size are you? How is it? To decide, say: It''s too big / too small. It fits. I''ll take it. How much is it? Can I pay by card?

## Прочитайте пример

Saturday at the shopping centre! I''m here with my sister Aruzhan. She''s trying on a long black coat right now, and I''m waiting for her with two coffees. I usually shop online, but today we''re looking at real clothes. I love these red trainers. Should I buy them? Aruzhan says they''re perfect for me.

## Попробуйте сами

Write a social media post about a real or imaginary shopping trip. Say where you are and what you and your friends or family are doing right now. Describe what someone is wearing, add one thing you usually do, and use at least two object pronouns (me, him, her, it, us, them). Then check your work for spelling and verb forms.', '## Қолданатын тілдік үлгі

- Use the present continuous for actions happening now: am/is/are + verb-ing. She''s wearing a red coat. They''re waiting for the bus. Negative: He isn''t wearing a tie. Question: Are you wearing trainers? — Yes, I am. / No, I''m not. Spelling: make → making, sit → sitting, shop → shopping.
- Use the present simple for habits and things that are always true: I usually start work at eight. She works in a bank. Use the present continuous for actions now, or for a short time around now: Right now I''m making bread. This week he''s working in a bank. Time expressions help. With usually, normally and every day, use the present simple. With now, right now, at the moment, today, this week, these days and currently, use the present continuous. Some verbs are not usually continuous, such as like, love, want, know and need: I love it, not I''m loving it.
- Object pronouns come after a verb or a preposition: me, you, him, her, it, us, them. I love this jumper. I''m buying it. These trainers are great. Do you like them? Can you help me? I''m going shopping with her. Use it for one thing and them for two or more things or people.
- To ask for help, say: Excuse me, do you have this in a medium / in blue? Can I try it on? Where are the changing rooms? The shop assistant asks: Can I help you? What size are you? How is it? To decide, say: It''s too big / too small. It fits. I''ll take it. How much is it? Can I pay by card?

## Үлгіні оқыңыз

Saturday at the shopping centre! I''m here with my sister Aruzhan. She''s trying on a long black coat right now, and I''m waiting for her with two coffees. I usually shop online, but today we''re looking at real clothes. I love these red trainers. Should I buy them? Aruzhan says they''re perfect for me.

## Өзіңіз қолданып көріңіз

Write a social media post about a real or imaginary shopping trip. Say where you are and what you and your friends or family are doing right now. Describe what someone is wearing, add one thing you usually do, and use at least two object pronouns (me, him, her, it, us, them). Then check your work for spelling and verb forms.', '## Language to use

- Use the present continuous for actions happening now: am/is/are + verb-ing. She''s wearing a red coat. They''re waiting for the bus. Negative: He isn''t wearing a tie. Question: Are you wearing trainers? — Yes, I am. / No, I''m not. Spelling: make → making, sit → sitting, shop → shopping.
- Use the present simple for habits and things that are always true: I usually start work at eight. She works in a bank. Use the present continuous for actions now, or for a short time around now: Right now I''m making bread. This week he''s working in a bank. Time expressions help. With usually, normally and every day, use the present simple. With now, right now, at the moment, today, this week, these days and currently, use the present continuous. Some verbs are not usually continuous, such as like, love, want, know and need: I love it, not I''m loving it.
- Object pronouns come after a verb or a preposition: me, you, him, her, it, us, them. I love this jumper. I''m buying it. These trainers are great. Do you like them? Can you help me? I''m going shopping with her. Use it for one thing and them for two or more things or people.
- To ask for help, say: Excuse me, do you have this in a medium / in blue? Can I try it on? Where are the changing rooms? The shop assistant asks: Can I help you? What size are you? How is it? To decide, say: It''s too big / too small. It fits. I''ll take it. How much is it? Can I pay by card?

## Read the example

Saturday at the shopping centre! I''m here with my sister Aruzhan. She''s trying on a long black coat right now, and I''m waiting for her with two coffees. I usually shop online, but today we''re looking at real clothes. I love these red trainers. Should I buy them? Aruzhan says they''re perfect for me.

## Try it yourself

Write a social media post about a real or imaginary shopping trip. Say where you are and what you and your friends or family are doing right now. Describe what someone is wearing, add one thing you usually do, and use at least two object pronouns (me, him, her, it, us, them). Then check your work for spelling and verb forms.') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Тест по разделу', 'Бөлім бойынша тест', 'Unit check', 'Выберите ответ, подходящий к ситуации.', 'Жағдайға сай жауапты таңдаңыз.', 'Choose the answer that fits the situation.', '{"questions":[{"question":"Right now my sister ___ a new dress.","options":["is trying on","tries on","try on"],"correct":0},{"question":"He ___ a suit to work every day.","options":["wears","is wearing","wear"],"correct":0},{"question":"I like these gloves. I''m buying ___.","options":["it","them","they"],"correct":1},{"question":"We usually shop at the market, but today we ___ at the supermarket.","options":["are shopping","shop","shops"],"correct":0},{"question":"Where can you buy bread and cakes?","options":["At the bakery","At the pharmacy","At the bank"],"correct":0},{"question":"You want a different size. What do you ask?","options":["Do you have this in a large?","Can I pay by card?","Can I help you?"],"correct":0}]}'::jsonb, '00000000-0000-4000-8000-000000300381', '00000000-0000-4000-8000-000000003038', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('writing', 'Письменное задание', 'Жазып көріңіз', 'Put it into writing', 'Write a social media post about a real or imaginary shopping trip. Say where you are and what you and your friends or family are doing right now. Describe what someone is wearing, add one thing you usually do, and use at least two object pronouns (me, him, her, it, us, them). Then check your work for spelling and verb forms.', 'Write a social media post about a real or imaginary shopping trip. Say where you are and what you and your friends or family are doing right now. Describe what someone is wearing, add one thing you usually do, and use at least two object pronouns (me, him, her, it, us, them). Then check your work for spelling and verb forms.', 'Write a social media post about a real or imaginary shopping trip. Say where you are and what you and your friends or family are doing right now. Describe what someone is wearing, add one thing you usually do, and use at least two object pronouns (me, him, her, it, us, them). Then check your work for spelling and verb forms.', '{"min_words":20,"max_words":60,"checklist":["Use the present continuous for what is happening now.","Use the present simple for one habit.","Use two object pronouns, then check your spelling."]}'::jsonb, '00000000-0000-4000-8000-000000300382', '00000000-0000-4000-8000-000000003038', 2) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003309', '00000000-0000-4000-8000-000000000500', 53, 20, 'Progress test 9', 'Progress test 9', 'Progress test 9', 'Check the grammar and vocabulary of Unit 9: Shopping.', 'Check the grammar and vocabulary of Unit 9: Shopping.', 'Check the grammar and vocabulary of Unit 9: Shopping.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003309', '', '## О тесте

This test checks the grammar and vocabulary of Unit 9 (Shopping). There are two parts with 10 questions each.

- Do the test without looking at the lessons.
- Answer every question, then press Check.
- Send your score to your teacher after each part.', '## Тест туралы

This test checks the grammar and vocabulary of Unit 9 (Shopping). There are two parts with 10 questions each.

- Do the test without looking at the lessons.
- Answer every question, then press Check.
- Send your score to your teacher after each part.', '## About this test

This test checks the grammar and vocabulary of Unit 9 (Shopping). There are two parts with 10 questions each.

- Do the test without looking at the lessons.
- Answer every question, then press Check.
- Send your score to your teacher after each part.') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Grammar', 'Grammar', 'Grammar', 'Choose the correct answer.', 'Choose the correct answer.', 'Choose the correct answer.', '{"questions":[{"question":"Look! She ___ a red coat.","options":["wears","is wearing","wear"],"correct":1},{"question":"They ___ for the bus right now.","options":["wait","waits","are waiting"],"correct":2},{"question":"He ___ a tie today.","options":["doesn’t wearing","isn’t wearing","not wearing"],"correct":1},{"question":"___ you wearing trainers? — Yes, I am.","options":["Do","Are","Is"],"correct":1},{"question":"I usually ___ to work, but this week I’m taking the bus.","options":["am walking","walk","walking"],"correct":1},{"question":"Right now, Mum ___ dinner.","options":["cooks","is cooking","cook"],"correct":1},{"question":"She ___ in a bank. It’s her job.","options":["works","is working now","work"],"correct":0},{"question":"I love these jeans. I’m buying ___.","options":["them","it","they"],"correct":0},{"question":"Where’s Daniyar? I need to talk to ___.","options":["him","he","his"],"correct":0},{"question":"Can you help ___, please? I can’t find my size.","options":["I","me","my"],"correct":1}],"report":true}'::jsonb, '00000000-0000-4000-8000-000000303091', '00000000-0000-4000-8000-000000003309', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Vocabulary and useful phrases', 'Vocabulary and useful phrases', 'Vocabulary and useful phrases', 'Choose the correct answer.', 'Choose the correct answer.', 'Choose the correct answer.', '{"questions":[{"question":"Can I ___ this jacket on, please?","options":["fit","take","try"],"correct":2},{"question":"Where are the ___ rooms?","options":["trying","changing","fitting on"],"correct":1},{"question":"It’s too small. Do you have it in a ___?","options":["cheap","large","sale"],"correct":1},{"question":"The shop assistant asks: “What ___ are you?”","options":["fit","size","price"],"correct":1},{"question":"It ___ perfectly. I’ll take it.","options":["wears","tries","fits"],"correct":2},{"question":"Can I pay by ___?","options":["cash money","card","receipt"],"correct":1},{"question":"You wear ___ on your feet.","options":["trainers","a scarf","a jumper"],"correct":0},{"question":"It’s cold outside. Put on a warm ___.","options":["sandals","jumper","shorts"],"correct":1},{"question":"The shoes were in the ___, so they were 50% cheaper.","options":["receipt","sale","changing room"],"correct":1},{"question":"How much ___ these boots?","options":["is","are","does"],"correct":1}],"report":true}'::jsonb, '00000000-0000-4000-8000-000000303092', '00000000-0000-4000-8000-000000003309', 2) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003323', '00000000-0000-4000-8000-000000000500', 54, 45, 'Skills test · Units 7–9', 'Skills test · Units 7–9', 'Skills test · Units 7–9', 'Reading, listening and writing practice for Units 7–9.', 'Reading, listening and writing practice for Units 7–9.', 'Reading, listening and writing practice for Units 7–9.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003323', '', '## О тесте

This test has three parts: reading, listening and writing.

- **Reading:** read the text and answer the questions.
- **Listening:** play the recording and answer the questions. You can listen more than once. The transcript appears after you check your answers.
- **Writing:** write your text and send it to your teacher.

Send your reading and listening scores to your teacher too.', '## Тест туралы

This test has three parts: reading, listening and writing.

- **Reading:** read the text and answer the questions.
- **Listening:** play the recording and answer the questions. You can listen more than once. The transcript appears after you check your answers.
- **Writing:** write your text and send it to your teacher.

Send your reading and listening scores to your teacher too.', '## About this test

This test has three parts: reading, listening and writing.

- **Reading:** read the text and answer the questions.
- **Listening:** play the recording and answer the questions. You can listen more than once. The transcript appears after you check your answers.
- **Writing:** write your text and send it to your teacher.

Send your reading and listening scores to your teacher too.') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Reading', 'Reading', 'Reading', 'Read Sam’s post and choose the correct answers.', 'Read Sam’s post and choose the correct answers.', 'Read Sam’s post and choose the correct answers.', '{"questions":[{"question":"Where is Sam now?","options":["On a train","In a café","In the mountains"],"correct":1},{"question":"Why couldn’t Sam sleep on the train?","options":["The train was cold.","The journey was short.","The man next to Sam was noisy."],"correct":2},{"question":"Why didn’t Sam go to the mountains?","options":["Sam was ill.","It rained.","The bus was full."],"correct":1},{"question":"What did Sam buy as a present?","options":["A warm hat","Dried apricots and nuts","Black tea"],"correct":1},{"question":"What was the problem with the hat?","options":["It was too big.","It was too expensive.","It was the wrong colour."],"correct":0},{"question":"Which sentence is true?","options":["Sam usually loves shopping.","Sam doesn’t usually like shopping.","Sam went shopping every day."],"correct":1}],"passage":"## My last day in Almaty\nRight now I’m sitting in a small café near the Green Bazaar and I’m drinking a cup of black tea with milk. It’s my last day in Kazakhstan, so I’m writing about my week.\n\nOn Monday I took the train from Astana. The journey was long — almost thirteen hours — and I couldn’t sleep because the man next to me was very noisy. In Almaty I wanted to go to the mountains, but on Tuesday and Wednesday it rained, so I couldn’t go.\n\nThis morning I went shopping at the bazaar. It wasn’t quiet! There were hundreds of people. I bought dried apricots and nuts for my mum and a warm hat for me. The hat was too big at first, but the seller found a smaller one. I don’t usually like shopping, but today I loved it.\n\nNow the people around me are eating lagman and laughing. I’m going to miss this place!","report":true}'::jsonb, '00000000-0000-4000-8000-000000303231', '00000000-0000-4000-8000-000000003323', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Listening', 'Listening', 'Listening', 'Listen to Daniyar in a clothes shop and choose the correct answers.', 'Listen to Daniyar in a clothes shop and choose the correct answers.', 'Listen to Daniyar in a clothes shop and choose the correct answers.', '{"questions":[{"question":"What colour jacket does Daniyar ask for first?","options":["Blue","Black","Brown"],"correct":0},{"question":"Where are the changing rooms?","options":["Next to the shoes","Next to the door","Upstairs"],"correct":0},{"question":"What’s the problem with the medium jacket?","options":["It’s a bit small.","It’s too big.","It’s the wrong colour."],"correct":0},{"question":"Which jacket does he buy?","options":["A large blue jacket","A large black jacket","A medium black jacket"],"correct":1},{"question":"What’s special about today?","options":["The jackets are free.","Everything is 20% cheaper.","The shop closes early."],"correct":1},{"question":"How does he pay?","options":["By card","In cash","He doesn’t buy anything."],"correct":0}],"audio":"/audio/tests/skills-7-9.mp3","script":"Assistant: Hello! Can I help you?\nDaniyar: Yes, please. Do you have this jacket in blue?\nAssistant: Let me look. Yes, we do. What size are you?\nDaniyar: Medium, I think.\nAssistant: Here you are. The changing rooms are over there, next to the shoes.\nAssistant: How is it?\nDaniyar: Hmm, it’s a bit small. Have you got a large?\nAssistant: Sorry, not in blue. We’ve got a large in black.\nDaniyar: OK. Can I try the black one?\nAssistant: Of course.\nDaniyar: Yes, this one fits. I’ll take it. How much is it?\nAssistant: It’s twenty-four thousand tenge, but today everything is twenty per cent cheaper.\nDaniyar: Great! Can I pay by card?\nAssistant: Yes, of course.","report":true}'::jsonb, '00000000-0000-4000-8000-000000303232', '00000000-0000-4000-8000-000000003323', 2) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('writing', 'Письмо', 'Жазылым', 'Writing', 'You’re on a day out in a town or city. Write a Telegram message to a friend. Say where you are and what you’re doing right now, what you did this morning, and something you bought or ate. Write 60–100 words.', 'You’re on a day out in a town or city. Write a Telegram message to a friend. Say where you are and what you’re doing right now, what you did this morning, and something you bought or ate. Write 60–100 words.', 'You’re on a day out in a town or city. Write a Telegram message to a friend. Say where you are and what you’re doing right now, what you did this morning, and something you bought or ate. Write 60–100 words.', '{"min_words":60,"max_words":100,"checklist":["Use the present continuous for now.","Use the past simple for this morning.","Name something you bought or ate.","End with a question for your friend."]}'::jsonb, '00000000-0000-4000-8000-000000303233', '00000000-0000-4000-8000-000000003323', 3) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003039', '00000000-0000-4000-8000-000000000500', 55, 25, '10.1 The right location', '10.1 The right location', '10.1 The right location', 'Talk about and compare outdoor places with comparatives.', 'Talk about and compare outdoor places with comparatives.', 'Talk about and compare outdoor places with comparatives.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003039', '', '## Прочитайте пример

- Burabay is greener than Charyn Canyon. It has lakes, forests and hills.
- In summer, Charyn Canyon is hotter and drier than Burabay, so take a lot of water.
- Burabay is more popular, but for me Charyn is more beautiful. And the road is quieter!

## Языковая подсказка

To compare two things, use a comparative + than. For most short adjectives, add -er: cold → colder, high → higher. Double the last letter after one vowel: big → bigger, hot → hotter. Change y to i: dry → drier, noisy → noisier. For longer adjectives, use more: more beautiful, more expensive. Learn good → better, bad → worse, far → further. Don''t use more with -er: bigger, not more bigger.

## Попробуйте сами

Choose two places in your country for a weekend trip. Compare them in three ways: the weather, the landscape and the price. Which one do you choose?', '## Үлгіні оқыңыз

- Burabay is greener than Charyn Canyon. It has lakes, forests and hills.
- In summer, Charyn Canyon is hotter and drier than Burabay, so take a lot of water.
- Burabay is more popular, but for me Charyn is more beautiful. And the road is quieter!

## Қолданатын тілдік үлгі

To compare two things, use a comparative + than. For most short adjectives, add -er: cold → colder, high → higher. Double the last letter after one vowel: big → bigger, hot → hotter. Change y to i: dry → drier, noisy → noisier. For longer adjectives, use more: more beautiful, more expensive. Learn good → better, bad → worse, far → further. Don''t use more with -er: bigger, not more bigger.

## Өзіңіз қолданып көріңіз

Choose two places in your country for a weekend trip. Compare them in three ways: the weather, the landscape and the price. Which one do you choose?', '## Read the example

- Burabay is greener than Charyn Canyon. It has lakes, forests and hills.
- In summer, Charyn Canyon is hotter and drier than Burabay, so take a lot of water.
- Burabay is more popular, but for me Charyn is more beautiful. And the road is quieter!

## Language to use

To compare two things, use a comparative + than. For most short adjectives, add -er: cold → colder, high → higher. Double the last letter after one vowel: big → bigger, hot → hotter. Change y to i: dry → drier, noisy → noisier. For longer adjectives, use more: more beautiful, more expensive. Learn good → better, bad → worse, far → further. Don''t use more with -er: bigger, not more bigger.

## Try it yourself

Choose two places in your country for a weekend trip. Compare them in three ways: the weather, the landscape and the price. Which one do you choose?') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('vocabulary', 'Ключевые слова', 'Негізгі сөздер', 'Key words', 'Послушайте слова и проверьте их значения.', 'Сөздерді тыңдап, мағынасын тексеріңіз.', 'Listen to the words and check their meanings.', '{"words":[{"term":"mountain","kk":"тау","ru":"гора","example":"We can see the mountains from our window."},{"term":"hill","kk":"төбе","ru":"холм","example":"A hill is lower than a mountain."},{"term":"forest","kk":"орман","ru":"лес","example":"We walked through the forest for two hours."},{"term":"lake","kk":"көл","ru":"озеро","example":"The water in the lake is very clean."},{"term":"river","kk":"өзен","ru":"река","example":"The river is wider near the town."},{"term":"island","kk":"арал","ru":"остров","example":"You can only get to the island by boat."},{"term":"beach","kk":"жағажай","ru":"пляж","example":"The beach is sandy and quiet."},{"term":"desert","kk":"шөл","ru":"пустыня","example":"It hardly ever rains in the desert."},{"term":"sea","kk":"теңіз","ru":"море","example":"Kazakhstan has a coast on the Caspian Sea."},{"term":"jungle","kk":"джунгли","ru":"джунгли","example":"Many animals live in the jungle."}]}'::jsonb, '00000000-0000-4000-8000-000000300391', '00000000-0000-4000-8000-000000003039', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('pronunciation', 'Послушайте и произнесите', 'Тыңдаңыз және айтыңыз', 'Listen and speak', 'Послушайте, повторите каждую фразу и запишите свой голос.', 'Тыңдаңыз, әр сөйлемді қайталаңыз да, даусыңызды жазыңыз.', 'Listen, repeat each phrase, and record yourself.', '{"phrases":[{"text":"Burabay is greener than Charyn Canyon."},{"text":"In summer, it''s hotter and drier."},{"text":"For me, Charyn is more beautiful."}]}'::jsonb, '00000000-0000-4000-8000-000000300392', '00000000-0000-4000-8000-000000003039', 2) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Быстрая проверка', 'Қысқа тексеру', 'Quick check', 'Выберите ответ, подходящий к ситуации.', 'Жағдайға сай жауапты таңдаңыз.', 'Choose the answer that fits the situation.', '{"questions":[{"question":"A mountain is ___ than a hill.","options":["higher","more high","highest"],"correct":0},{"question":"Charyn Canyon is ___ than Burabay in summer.","options":["hoter","hotter","more hot"],"correct":1},{"question":"This beach is ___ than the beach near our hotel.","options":["more beautiful","beautifuller","most beautiful"],"correct":0},{"question":"The weather today is ___ than yesterday. It''s raining again!","options":["worse","badder","more bad"],"correct":0},{"question":"Choose the correct sentence.","options":["The river is more longer than the road.","The river is longer than the road.","The river is long than the road."],"correct":1}]}'::jsonb, '00000000-0000-4000-8000-000000300393', '00000000-0000-4000-8000-000000003039', 3) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003040', '00000000-0000-4000-8000-000000000500', 56, 45, '10.2 Where on Earth?', '10.2 Where on Earth?', '10.2 Where on Earth?', 'Talk about places around the world, seasons and the weather with superlatives.', 'Talk about places around the world, seasons and the weather with superlatives.', 'Talk about places around the world, seasons and the weather with superlatives.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003040', '', '## Warm-up

Answer the questions with a partner or think about them.

- What is the hottest month where you live?
- What is your favourite season? Why?

## Three extreme places

Read about three extreme places. Which place would you like to visit? Which one wouldn''t you like to visit?

> **The Atacama Desert, Chile.** This is one of the driest places on Earth. Some parts of it get almost no rain at all. Scientists test machines for Mars here, because the land looks like another planet.

> **Oymyakon, Russia.** This village is one of the coldest places in the world where people live all year. In winter it is often colder than minus 50°C, and it is dark for most of the day. A few hundred people live there.

> **Mawsynram, India.** This is one of the wettest places on Earth. From June to September, it rains almost every day. Some people here use umbrellas made from leaves and bamboo.

## Прочитайте пример

- Winter is the coldest season in Astana. It''s often snowing, and it''s very windy.
- Which is the best season to visit Almaty? — I think autumn is the best. It''s sunny but not too hot.
- Mawsynram in India is one of the wettest places on Earth.

## Языковая подсказка

To compare one thing with all the others in a group, use the + superlative. Short adjectives take -est: cold → the coldest, big → the biggest, dry → the driest. Longer adjectives take the most: the most beautiful. Learn good → the best, bad → the worst, far → the furthest. We often add in or on: the coldest town in the world, the wettest place on Earth. One of the takes a plural noun: one of the driest places.

## Попробуйте сами

Talk about your country. Which is the hottest month, the coldest month and the best season to visit? Give a reason for each.', '## Warm-up

Answer the questions with a partner or think about them.

- What is the hottest month where you live?
- What is your favourite season? Why?

## Three extreme places

Read about three extreme places. Which place would you like to visit? Which one wouldn''t you like to visit?

> **The Atacama Desert, Chile.** This is one of the driest places on Earth. Some parts of it get almost no rain at all. Scientists test machines for Mars here, because the land looks like another planet.

> **Oymyakon, Russia.** This village is one of the coldest places in the world where people live all year. In winter it is often colder than minus 50°C, and it is dark for most of the day. A few hundred people live there.

> **Mawsynram, India.** This is one of the wettest places on Earth. From June to September, it rains almost every day. Some people here use umbrellas made from leaves and bamboo.

## Үлгіні оқыңыз

- Winter is the coldest season in Astana. It''s often snowing, and it''s very windy.
- Which is the best season to visit Almaty? — I think autumn is the best. It''s sunny but not too hot.
- Mawsynram in India is one of the wettest places on Earth.

## Қолданатын тілдік үлгі

To compare one thing with all the others in a group, use the + superlative. Short adjectives take -est: cold → the coldest, big → the biggest, dry → the driest. Longer adjectives take the most: the most beautiful. Learn good → the best, bad → the worst, far → the furthest. We often add in or on: the coldest town in the world, the wettest place on Earth. One of the takes a plural noun: one of the driest places.

## Өзіңіз қолданып көріңіз

Talk about your country. Which is the hottest month, the coldest month and the best season to visit? Give a reason for each.', '## Warm-up

Answer the questions with a partner or think about them.

- What is the hottest month where you live?
- What is your favourite season? Why?

## Three extreme places

Read about three extreme places. Which place would you like to visit? Which one wouldn''t you like to visit?

> **The Atacama Desert, Chile.** This is one of the driest places on Earth. Some parts of it get almost no rain at all. Scientists test machines for Mars here, because the land looks like another planet.

> **Oymyakon, Russia.** This village is one of the coldest places in the world where people live all year. In winter it is often colder than minus 50°C, and it is dark for most of the day. A few hundred people live there.

> **Mawsynram, India.** This is one of the wettest places on Earth. From June to September, it rains almost every day. Some people here use umbrellas made from leaves and bamboo.

## Read the example

- Winter is the coldest season in Astana. It''s often snowing, and it''s very windy.
- Which is the best season to visit Almaty? — I think autumn is the best. It''s sunny but not too hot.
- Mawsynram in India is one of the wettest places on Earth.

## Language to use

To compare one thing with all the others in a group, use the + superlative. Short adjectives take -est: cold → the coldest, big → the biggest, dry → the driest. Longer adjectives take the most: the most beautiful. Learn good → the best, bad → the worst, far → the furthest. We often add in or on: the coldest town in the world, the wettest place on Earth. One of the takes a plural noun: one of the driest places.

## Try it yourself

Talk about your country. Which is the hottest month, the coldest month and the best season to visit? Give a reason for each.') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('vocabulary', 'Ключевые слова', 'Негізгі сөздер', 'Key words', 'Послушайте слова и проверьте их значения.', 'Сөздерді тыңдап, мағынасын тексеріңіз.', 'Listen to the words and check their meanings.', '{"words":[{"term":"spring","kk":"көктем","ru":"весна","example":"The trees are green again in spring."},{"term":"summer","kk":"жаз","ru":"лето","example":"We go to the lake every summer."},{"term":"autumn","kk":"күз","ru":"осень","example":"Autumn is the best time for apples."},{"term":"winter","kk":"қыс","ru":"зима","example":"Winter in Astana is long and cold."},{"term":"sunny","kk":"шуақты","ru":"солнечный","example":"It''s a sunny day. Let''s go outside."},{"term":"cloudy","kk":"бұлтты","ru":"облачный","example":"It''s cloudy, but it isn''t raining."},{"term":"windy","kk":"желді","ru":"ветреный","example":"It''s too windy for a picnic."},{"term":"foggy","kk":"тұманды","ru":"туманный","example":"It was foggy, so the plane was late."},{"term":"It''s raining.","kk":"Жаңбыр жауып тұр.","ru":"Идёт дождь.","example":"It''s raining. Take an umbrella."},{"term":"It''s snowing.","kk":"Қар жауып тұр.","ru":"Идёт снег.","example":"Look, it''s snowing!"}]}'::jsonb, '00000000-0000-4000-8000-000000300401', '00000000-0000-4000-8000-000000003040', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Проверка понимания', 'Мәтінді түсіну', 'Reading check', 'Ответьте на вопросы по статье.', 'Мақала бойынша сұрақтарға жауап беріңіз.', 'Answer the questions about the article.', '{"questions":[{"question":"Which place gets almost no rain?","options":["The Atacama Desert","Mawsynram","Oymyakon"],"correct":0},{"question":"Where is Oymyakon?","options":["In Chile","In India","In Russia"],"correct":2},{"question":"What happens in Mawsynram from June to September?","options":["It snows a lot.","It rains almost every day.","It is very dry."],"correct":1},{"question":"Why do scientists go to the Atacama Desert?","options":["To test machines for Mars","To study rain","To visit the village"],"correct":0}]}'::jsonb, '00000000-0000-4000-8000-000000300402', '00000000-0000-4000-8000-000000003040', 2) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Быстрая проверка', 'Қысқа тексеру', 'Quick check', 'Выберите ответ, подходящий к ситуации.', 'Жағдайға сай жауапты таңдаңыз.', 'Choose the answer that fits the situation.', '{"questions":[{"question":"Everest is the ___ mountain in the world.","options":["higher","highest","most high"],"correct":1},{"question":"For me, spring is the ___ season of the year.","options":["best","goodest","better"],"correct":0},{"question":"It''s ___ today. Take an umbrella.","options":["raining","sunny","snow"],"correct":0},{"question":"Which is the ___ month in your city?","options":["coldest","most cold","colder"],"correct":0},{"question":"Choose the correct sentence.","options":["It''s the most dry place in the country.","It''s the driest place in the country.","It''s the dryest place in the country."],"correct":1}]}'::jsonb, '00000000-0000-4000-8000-000000300403', '00000000-0000-4000-8000-000000003040', 3) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('pronunciation', 'Послушайте и произнесите', 'Тыңдаңыз және айтыңыз', 'Listen and speak', 'Послушайте, повторите каждую фразу и запишите свой голос.', 'Тыңдаңыз, әр сөйлемді қайталаңыз да, даусыңызды жазыңыз.', 'Listen, repeat each phrase, and record yourself.', '{"phrases":[{"text":"Winter is the coldest season in Astana."},{"text":"I think autumn is the best season."},{"text":"It''s one of the wettest places on Earth."}]}'::jsonb, '00000000-0000-4000-8000-000000300404', '00000000-0000-4000-8000-000000003040', 4) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('writing', 'Письменное задание', 'Жазып көріңіз', 'Put it into writing', 'Write 4–5 sentences about the weather and the seasons where you live. Say which season is the best and which is the worst, and why. Use at least two superlatives.', 'Write 4–5 sentences about the weather and the seasons where you live. Say which season is the best and which is the worst, and why. Use at least two superlatives.', 'Write 4–5 sentences about the weather and the seasons where you live. Say which season is the best and which is the worst, and why. Use at least two superlatives.', '{"min_words":30,"max_words":90,"checklist":["Use at least two superlatives, such as the coldest or the best.","Use two weather words, such as windy or snowing.","Give a reason with because."]}'::jsonb, '00000000-0000-4000-8000-000000300405', '00000000-0000-4000-8000-000000003040', 5) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003041', '00000000-0000-4000-8000-000000000500', 57, 25, '10.3 Survival', '10.3 Survival', '10.3 Survival', 'Talk about living outdoors with verb + to + infinitive and phrasal verbs.', 'Talk about living outdoors with verb + to + infinitive and phrasal verbs.', 'Talk about living outdoors with verb + to + infinitive and phrasal verbs.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003041', '', '## Прочитайте пример

- We decided to set off at six, before the hottest part of the day.
- It started to rain, so we put on our jackets. We needed to find a dry place.
- We got lost, but we didn''t give up. We tried to find the river on the map.

## Языковая подсказка

Some verbs are followed by to + infinitive: want, need, decide, plan, try, learn, hope, forget, remember, would like. We need to find water. She decided to set off early. Don''t forget to take a map. For a negative, use not to: Try not to get lost. Don''t use -ing or a verb without to after these verbs: I want to go, not I want going or I want go.

## Попробуйте сами

You are lost in a forest for one night. Choose five things you want to have with you and explain why: I want to take a knife to … We need to …', '## Үлгіні оқыңыз

- We decided to set off at six, before the hottest part of the day.
- It started to rain, so we put on our jackets. We needed to find a dry place.
- We got lost, but we didn''t give up. We tried to find the river on the map.

## Қолданатын тілдік үлгі

Some verbs are followed by to + infinitive: want, need, decide, plan, try, learn, hope, forget, remember, would like. We need to find water. She decided to set off early. Don''t forget to take a map. For a negative, use not to: Try not to get lost. Don''t use -ing or a verb without to after these verbs: I want to go, not I want going or I want go.

## Өзіңіз қолданып көріңіз

You are lost in a forest for one night. Choose five things you want to have with you and explain why: I want to take a knife to … We need to …', '## Read the example

- We decided to set off at six, before the hottest part of the day.
- It started to rain, so we put on our jackets. We needed to find a dry place.
- We got lost, but we didn''t give up. We tried to find the river on the map.

## Language to use

Some verbs are followed by to + infinitive: want, need, decide, plan, try, learn, hope, forget, remember, would like. We need to find water. She decided to set off early. Don''t forget to take a map. For a negative, use not to: Try not to get lost. Don''t use -ing or a verb without to after these verbs: I want to go, not I want going or I want go.

## Try it yourself

You are lost in a forest for one night. Choose five things you want to have with you and explain why: I want to take a knife to … We need to …') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('vocabulary', 'Ключевые слова', 'Негізгі сөздер', 'Key words', 'Послушайте слова и проверьте их значения.', 'Сөздерді тыңдап, мағынасын тексеріңіз.', 'Listen to the words and check their meanings.', '{"words":[{"term":"set off","kk":"жолға шығу","ru":"отправляться в путь","example":"We set off before sunrise."},{"term":"put on","kk":"кию","ru":"надевать","example":"Put on your hat. It''s cold."},{"term":"take off","kk":"шешу","ru":"снимать (одежду)","example":"Take off your wet socks."},{"term":"look for","kk":"іздеу","ru":"искать","example":"We''re looking for a place to sleep."},{"term":"find out","kk":"білу, анықтау","ru":"узнавать, выяснять","example":"Let''s find out where the nearest village is."},{"term":"give up","kk":"берілу, тастау","ru":"сдаваться, бросать","example":"Don''t give up. We''re nearly there!"}]}'::jsonb, '00000000-0000-4000-8000-000000300411', '00000000-0000-4000-8000-000000003041', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('pronunciation', 'Послушайте и произнесите', 'Тыңдаңыз және айтыңыз', 'Listen and speak', 'Послушайте, повторите каждую фразу и запишите свой голос.', 'Тыңдаңыз, әр сөйлемді қайталаңыз да, даусыңызды жазыңыз.', 'Listen, repeat each phrase, and record yourself.', '{"phrases":[{"text":"We decided to set off at six."},{"text":"We needed to find a dry place."},{"text":"Don''t give up. We''re nearly there!"}]}'::jsonb, '00000000-0000-4000-8000-000000300412', '00000000-0000-4000-8000-000000003041', 2) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Быстрая проверка', 'Қысқа тексеру', 'Quick check', 'Выберите ответ, подходящий к ситуации.', 'Жағдайға сай жауапты таңдаңыз.', 'Choose the answer that fits the situation.', '{"questions":[{"question":"We need ___ some water.","options":["to find","finding","find"],"correct":0},{"question":"Don''t forget ___ a torch.","options":["take","to take","taking"],"correct":1},{"question":"It''s cold. ___ your hat.","options":["Put on","Take off","Give up"],"correct":0},{"question":"I''m ___ my phone. Have you seen it?","options":["looking for","finding out","setting off"],"correct":0},{"question":"She decided ___ her walk early because of the storm.","options":["finish","finishing","to finish"],"correct":2}]}'::jsonb, '00000000-0000-4000-8000-000000300413', '00000000-0000-4000-8000-000000003041', 3) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003042', '00000000-0000-4000-8000-000000000500', 58, 25, '10.4 Invitations', '10.4 Invitations', '10.4 Invitations', 'Make, accept and say no to invitations.', 'Make, accept and say no to invitations.', 'Make, accept and say no to invitations.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003042', '', '## Прочитайте пример

- Aliya: I''m having a barbecue by the lake on Saturday. Would you like to come? — Ben: I''d love to! What time does it start?
- Aliya: At four. Do you want to come too, Marat? — Marat: I''m sorry, I can''t. I''m working on Saturday.
- Ben: Can I bring anything? — Aliya: Maybe some fruit. Thanks!

## Языковая подсказка

To invite, say: Would you like to come to my party on Saturday? Do you want to join us? Are you free on Friday evening? To accept: I''d love to! That sounds great. Thanks for inviting me. To say no politely: I''m sorry, I can''t. I''m busy on Saturday. I''d love to, but I''m working. To ask for details: What time does it start? Where is it? Can I bring anything?

## Попробуйте сами

Invite two classmates to a day outdoors. One person accepts and asks for details. The other person says no politely and gives a reason.', '## Үлгіні оқыңыз

- Aliya: I''m having a barbecue by the lake on Saturday. Would you like to come? — Ben: I''d love to! What time does it start?
- Aliya: At four. Do you want to come too, Marat? — Marat: I''m sorry, I can''t. I''m working on Saturday.
- Ben: Can I bring anything? — Aliya: Maybe some fruit. Thanks!

## Қолданатын тілдік үлгі

To invite, say: Would you like to come to my party on Saturday? Do you want to join us? Are you free on Friday evening? To accept: I''d love to! That sounds great. Thanks for inviting me. To say no politely: I''m sorry, I can''t. I''m busy on Saturday. I''d love to, but I''m working. To ask for details: What time does it start? Where is it? Can I bring anything?

## Өзіңіз қолданып көріңіз

Invite two classmates to a day outdoors. One person accepts and asks for details. The other person says no politely and gives a reason.', '## Read the example

- Aliya: I''m having a barbecue by the lake on Saturday. Would you like to come? — Ben: I''d love to! What time does it start?
- Aliya: At four. Do you want to come too, Marat? — Marat: I''m sorry, I can''t. I''m working on Saturday.
- Ben: Can I bring anything? — Aliya: Maybe some fruit. Thanks!

## Language to use

To invite, say: Would you like to come to my party on Saturday? Do you want to join us? Are you free on Friday evening? To accept: I''d love to! That sounds great. Thanks for inviting me. To say no politely: I''m sorry, I can''t. I''m busy on Saturday. I''d love to, but I''m working. To ask for details: What time does it start? Where is it? Can I bring anything?

## Try it yourself

Invite two classmates to a day outdoors. One person accepts and asks for details. The other person says no politely and gives a reason.') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('vocabulary', 'Ключевые слова', 'Негізгі сөздер', 'Key words', 'Послушайте слова и проверьте их значения.', 'Сөздерді тыңдап, мағынасын тексеріңіз.', 'Listen to the words and check their meanings.', '{"words":[{"term":"invite","kk":"шақыру","ru":"приглашать","example":"I want to invite you to my party."},{"term":"invitation","kk":"шақыру","ru":"приглашение","example":"Thanks for the invitation!"},{"term":"barbecue","kk":"барбекю, шашлық","ru":"барбекю, шашлыки","example":"We''re having a barbecue in the garden."},{"term":"free","kk":"бос","ru":"свободный","example":"Are you free on Friday evening?"},{"term":"busy","kk":"бос емес","ru":"занятый","example":"Sorry, I''m busy this weekend."},{"term":"bring","kk":"әкелу","ru":"приносить","example":"Can I bring anything?"},{"term":"join","kk":"қосылу","ru":"присоединяться","example":"Do you want to join us?"}]}'::jsonb, '00000000-0000-4000-8000-000000300421', '00000000-0000-4000-8000-000000003042', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('pronunciation', 'Послушайте и произнесите', 'Тыңдаңыз және айтыңыз', 'Listen and speak', 'Послушайте, повторите каждую фразу и запишите свой голос.', 'Тыңдаңыз, әр сөйлемді қайталаңыз да, даусыңызды жазыңыз.', 'Listen, repeat each phrase, and record yourself.', '{"phrases":[{"text":"Would you like to come to my party?"},{"text":"I''d love to! What time does it start?"},{"text":"I''m sorry, I can''t. I''m busy on Saturday."}]}'::jsonb, '00000000-0000-4000-8000-000000300422', '00000000-0000-4000-8000-000000003042', 2) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Быстрая проверка', 'Қысқа тексеру', 'Quick check', 'Выберите ответ, подходящий к ситуации.', 'Жағдайға сай жауапты таңдаңыз.', 'Choose the answer that fits the situation.', '{"questions":[{"question":"Your friend invites you and you want to go. What do you say?","options":["I''d love to!","I''m sorry, I can''t.","Are you free?"],"correct":0},{"question":"___ you like to come to the lake with us?","options":["Would","Do","Are"],"correct":0},{"question":"You can''t go. What do you say politely?","options":["No.","I''d love to, but I''m busy.","That sounds great."],"correct":1}]}'::jsonb, '00000000-0000-4000-8000-000000300423', '00000000-0000-4000-8000-000000003042', 3) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003043', '00000000-0000-4000-8000-000000000500', 59, 30, '10.5 Повторение и практика', '10.5 Қайталау және қолдану', '10.5 Review and use it', 'Compare places and landscapes, talk about the weather and extreme places, plan a day outdoors, and make and answer invitations.', 'Compare places and landscapes, talk about the weather and extreme places, plan a day outdoors, and make and answer invitations.', 'Compare places and landscapes, talk about the weather and extreme places, plan a day outdoors, and make and answer invitations.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003043', '', '## Языковая подсказка

- To compare two things, use a comparative + than. For most short adjectives, add -er: cold → colder, high → higher. Double the last letter after one vowel: big → bigger, hot → hotter. Change y to i: dry → drier, noisy → noisier. For longer adjectives, use more: more beautiful, more expensive. Learn good → better, bad → worse, far → further. Don''t use more with -er: bigger, not more bigger.
- To compare one thing with all the others in a group, use the + superlative. Short adjectives take -est: cold → the coldest, big → the biggest, dry → the driest. Longer adjectives take the most: the most beautiful. Learn good → the best, bad → the worst, far → the furthest. We often add in or on: the coldest town in the world, the wettest place on Earth. One of the takes a plural noun: one of the driest places.
- Some verbs are followed by to + infinitive: want, need, decide, plan, try, learn, hope, forget, remember, would like. We need to find water. She decided to set off early. Don''t forget to take a map. For a negative, use not to: Try not to get lost. Don''t use -ing or a verb without to after these verbs: I want to go, not I want going or I want go.
- To invite, say: Would you like to come to my party on Saturday? Do you want to join us? Are you free on Friday evening? To accept: I''d love to! That sounds great. Thanks for inviting me. To say no politely: I''m sorry, I can''t. I''m busy on Saturday. I''d love to, but I''m working. To ask for details: What time does it start? Where is it? Can I bring anything?

## Прочитайте пример

Mountain Pro hiking boots ★★★★☆ I bought these boots for a weekend in the mountains near Almaty. They''re lighter than my old boots and much more comfortable. I walked easily on the steep paths, and my feet stayed dry in the rain. The only problem: they dry slowly after you wash them. For this price, they''re the best boots in the shop!

## Попробуйте сами

Write a short online review of something you use outdoors, such as a tent, a jacket, a bike or boots. Say what it is and where you used it, say what is good and bad about it, compare it with another product, and use two adverbs of manner, such as easily, quickly, slowly or well.', '## Қолданатын тілдік үлгі

- To compare two things, use a comparative + than. For most short adjectives, add -er: cold → colder, high → higher. Double the last letter after one vowel: big → bigger, hot → hotter. Change y to i: dry → drier, noisy → noisier. For longer adjectives, use more: more beautiful, more expensive. Learn good → better, bad → worse, far → further. Don''t use more with -er: bigger, not more bigger.
- To compare one thing with all the others in a group, use the + superlative. Short adjectives take -est: cold → the coldest, big → the biggest, dry → the driest. Longer adjectives take the most: the most beautiful. Learn good → the best, bad → the worst, far → the furthest. We often add in or on: the coldest town in the world, the wettest place on Earth. One of the takes a plural noun: one of the driest places.
- Some verbs are followed by to + infinitive: want, need, decide, plan, try, learn, hope, forget, remember, would like. We need to find water. She decided to set off early. Don''t forget to take a map. For a negative, use not to: Try not to get lost. Don''t use -ing or a verb without to after these verbs: I want to go, not I want going or I want go.
- To invite, say: Would you like to come to my party on Saturday? Do you want to join us? Are you free on Friday evening? To accept: I''d love to! That sounds great. Thanks for inviting me. To say no politely: I''m sorry, I can''t. I''m busy on Saturday. I''d love to, but I''m working. To ask for details: What time does it start? Where is it? Can I bring anything?

## Үлгіні оқыңыз

Mountain Pro hiking boots ★★★★☆ I bought these boots for a weekend in the mountains near Almaty. They''re lighter than my old boots and much more comfortable. I walked easily on the steep paths, and my feet stayed dry in the rain. The only problem: they dry slowly after you wash them. For this price, they''re the best boots in the shop!

## Өзіңіз қолданып көріңіз

Write a short online review of something you use outdoors, such as a tent, a jacket, a bike or boots. Say what it is and where you used it, say what is good and bad about it, compare it with another product, and use two adverbs of manner, such as easily, quickly, slowly or well.', '## Language to use

- To compare two things, use a comparative + than. For most short adjectives, add -er: cold → colder, high → higher. Double the last letter after one vowel: big → bigger, hot → hotter. Change y to i: dry → drier, noisy → noisier. For longer adjectives, use more: more beautiful, more expensive. Learn good → better, bad → worse, far → further. Don''t use more with -er: bigger, not more bigger.
- To compare one thing with all the others in a group, use the + superlative. Short adjectives take -est: cold → the coldest, big → the biggest, dry → the driest. Longer adjectives take the most: the most beautiful. Learn good → the best, bad → the worst, far → the furthest. We often add in or on: the coldest town in the world, the wettest place on Earth. One of the takes a plural noun: one of the driest places.
- Some verbs are followed by to + infinitive: want, need, decide, plan, try, learn, hope, forget, remember, would like. We need to find water. She decided to set off early. Don''t forget to take a map. For a negative, use not to: Try not to get lost. Don''t use -ing or a verb without to after these verbs: I want to go, not I want going or I want go.
- To invite, say: Would you like to come to my party on Saturday? Do you want to join us? Are you free on Friday evening? To accept: I''d love to! That sounds great. Thanks for inviting me. To say no politely: I''m sorry, I can''t. I''m busy on Saturday. I''d love to, but I''m working. To ask for details: What time does it start? Where is it? Can I bring anything?

## Read the example

Mountain Pro hiking boots ★★★★☆ I bought these boots for a weekend in the mountains near Almaty. They''re lighter than my old boots and much more comfortable. I walked easily on the steep paths, and my feet stayed dry in the rain. The only problem: they dry slowly after you wash them. For this price, they''re the best boots in the shop!

## Try it yourself

Write a short online review of something you use outdoors, such as a tent, a jacket, a bike or boots. Say what it is and where you used it, say what is good and bad about it, compare it with another product, and use two adverbs of manner, such as easily, quickly, slowly or well.') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Тест по разделу', 'Бөлім бойынша тест', 'Unit check', 'Выберите ответ, подходящий к ситуации.', 'Жағдайға сай жауапты таңдаңыз.', 'Choose the answer that fits the situation.', '{"questions":[{"question":"The city is ___ than the village.","options":["noisier","more noisy","noisyer"],"correct":0},{"question":"Winter is the ___ season here.","options":["coldest","colder","most cold"],"correct":0},{"question":"We decided ___ early in the morning.","options":["to set off","setting off","set off"],"correct":0},{"question":"It''s hot. You can ___ your jacket.","options":["take off","put on","look for"],"correct":0},{"question":"Which word describes weather with a lot of wind?","options":["windy","foggy","cloudy"],"correct":0},{"question":"Someone invites you, but you can''t go. What do you say?","options":["I''m sorry, I can''t. I''m busy.","I''d love to!","What time does it start?"],"correct":0}]}'::jsonb, '00000000-0000-4000-8000-000000300431', '00000000-0000-4000-8000-000000003043', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('writing', 'Письменное задание', 'Жазып көріңіз', 'Put it into writing', 'Write a short online review of something you use outdoors, such as a tent, a jacket, a bike or boots. Say what it is and where you used it, say what is good and bad about it, compare it with another product, and use two adverbs of manner, such as easily, quickly, slowly or well.', 'Write a short online review of something you use outdoors, such as a tent, a jacket, a bike or boots. Say what it is and where you used it, say what is good and bad about it, compare it with another product, and use two adverbs of manner, such as easily, quickly, slowly or well.', 'Write a short online review of something you use outdoors, such as a tent, a jacket, a bike or boots. Say what it is and where you used it, say what is good and bad about it, compare it with another product, and use two adverbs of manner, such as easily, quickly, slowly or well.', '{"min_words":20,"max_words":60,"checklist":["Say what the product is and where you used it.","Use one comparative and one superlative.","Use two adverbs of manner, such as easily or slowly."]}'::jsonb, '00000000-0000-4000-8000-000000300432', '00000000-0000-4000-8000-000000003043', 2) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003310', '00000000-0000-4000-8000-000000000500', 60, 20, 'Progress test 10', 'Progress test 10', 'Progress test 10', 'Check the grammar and vocabulary of Unit 10: The great outdoors.', 'Check the grammar and vocabulary of Unit 10: The great outdoors.', 'Check the grammar and vocabulary of Unit 10: The great outdoors.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003310', '', '## О тесте

This test checks the grammar and vocabulary of Unit 10 (The great outdoors). There are two parts with 10 questions each.

- Do the test without looking at the lessons.
- Answer every question, then press Check.
- Send your score to your teacher after each part.', '## Тест туралы

This test checks the grammar and vocabulary of Unit 10 (The great outdoors). There are two parts with 10 questions each.

- Do the test without looking at the lessons.
- Answer every question, then press Check.
- Send your score to your teacher after each part.', '## About this test

This test checks the grammar and vocabulary of Unit 10 (The great outdoors). There are two parts with 10 questions each.

- Do the test without looking at the lessons.
- Answer every question, then press Check.
- Send your score to your teacher after each part.') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Grammar', 'Grammar', 'Grammar', 'Choose the correct answer.', 'Choose the correct answer.', 'Choose the correct answer.', '{"questions":[{"question":"Astana is ___ than Almaty in winter.","options":["colder","more cold","coldest"],"correct":0},{"question":"This path is ___ than the other one.","options":["more dangerous","dangerouser","most dangerous"],"correct":0},{"question":"The weather today is ___ than yesterday.","options":["gooder","more good","better"],"correct":2},{"question":"Is the lake ___ from here than the waterfall?","options":["further","farer","more far"],"correct":0},{"question":"Mawsynram is one of the ___ places on Earth.","options":["wetest","most wet","wettest"],"correct":2},{"question":"This is the ___ beautiful beach in the country.","options":["more","most","much"],"correct":1},{"question":"That was the ___ day of my holiday. It rained all day.","options":["baddest","worse","worst"],"correct":2},{"question":"We need ___ water before we start the walk.","options":["finding","find","to find"],"correct":2},{"question":"She decided ___ off early in the morning.","options":["setting","to set","set"],"correct":1},{"question":"Try ___ get lost in the forest!","options":["to not","don’t","not to"],"correct":2}],"report":true}'::jsonb, '00000000-0000-4000-8000-000000303101', '00000000-0000-4000-8000-000000003310', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Vocabulary and useful phrases', 'Vocabulary and useful phrases', 'Vocabulary and useful phrases', 'Choose the correct answer.', 'Choose the correct answer.', 'Choose the correct answer.', '{"questions":[{"question":"The ___ is very dry. It almost never rains there.","options":["desert","rainforest","lake"],"correct":0},{"question":"We ___ off at six in the morning to climb the mountain.","options":["went","set","put"],"correct":1},{"question":"Would you like to come to my party? — I’d ___ to!","options":["love","enjoy","want"],"correct":0},{"question":"Which answer says no politely?","options":["No. I don’t come.","I’m sorry, I can’t. I’m busy on Saturday.","I not free."],"correct":1},{"question":"Are you ___ on Friday evening? Let’s have dinner.","options":["free","empty","busy to"],"correct":0},{"question":"What time does the party ___?","options":["start","begin to","open up"],"correct":0},{"question":"Take a ___ so you don’t get lost.","options":["tent","map","sleeping bag"],"correct":1},{"question":"He drives very ___. He never goes too fast.","options":["careful","care","carefully"],"correct":2},{"question":"The mountain is 4,000 metres ___.","options":["high","tall up","height"],"correct":0},{"question":"Thanks for ___ me to your barbecue!","options":["inviting","invite","to invite"],"correct":0}],"report":true}'::jsonb, '00000000-0000-4000-8000-000000303102', '00000000-0000-4000-8000-000000003310', 2) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003044', '00000000-0000-4000-8000-000000000500', 61, 25, '11.1 Healthy body, healthy mind', '11.1 Healthy body, healthy mind', '11.1 Healthy body, healthy mind', 'Name parts of the body and give advice with should and shouldn''t.', 'Name parts of the body and give advice with should and shouldn''t.', 'Name parts of the body and give advice with should and shouldn''t.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003044', '', '## Прочитайте пример

- My eyes hurt after work. — You should take a break from your computer every hour.
- My back and my neck hurt. — You shouldn''t sit for so long. You should go for a walk at lunchtime.
- Should I drink coffee in the evening? — No, you shouldn''t. It''s bad for your sleep.

## Языковая подсказка

Use should + base verb to give advice, and shouldn''t + base verb to say something is a bad idea: You should drink more water. You shouldn''t sit for hours. Should is the same for all people, and the next verb has no to and no -s: He should rest, not He should to rest or He shoulds rest. For a question, put should first: Should I see a doctor? — Yes, you should. / No, you shouldn''t.

## Попробуйте сами

A friend works at a computer all day and often feels tired. Give three pieces of advice with should and two with shouldn''t.', '## Үлгіні оқыңыз

- My eyes hurt after work. — You should take a break from your computer every hour.
- My back and my neck hurt. — You shouldn''t sit for so long. You should go for a walk at lunchtime.
- Should I drink coffee in the evening? — No, you shouldn''t. It''s bad for your sleep.

## Қолданатын тілдік үлгі

Use should + base verb to give advice, and shouldn''t + base verb to say something is a bad idea: You should drink more water. You shouldn''t sit for hours. Should is the same for all people, and the next verb has no to and no -s: He should rest, not He should to rest or He shoulds rest. For a question, put should first: Should I see a doctor? — Yes, you should. / No, you shouldn''t.

## Өзіңіз қолданып көріңіз

A friend works at a computer all day and often feels tired. Give three pieces of advice with should and two with shouldn''t.', '## Read the example

- My eyes hurt after work. — You should take a break from your computer every hour.
- My back and my neck hurt. — You shouldn''t sit for so long. You should go for a walk at lunchtime.
- Should I drink coffee in the evening? — No, you shouldn''t. It''s bad for your sleep.

## Language to use

Use should + base verb to give advice, and shouldn''t + base verb to say something is a bad idea: You should drink more water. You shouldn''t sit for hours. Should is the same for all people, and the next verb has no to and no -s: He should rest, not He should to rest or He shoulds rest. For a question, put should first: Should I see a doctor? — Yes, you should. / No, you shouldn''t.

## Try it yourself

A friend works at a computer all day and often feels tired. Give three pieces of advice with should and two with shouldn''t.') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('vocabulary', 'Ключевые слова', 'Негізгі сөздер', 'Key words', 'Послушайте слова и проверьте их значения.', 'Сөздерді тыңдап, мағынасын тексеріңіз.', 'Listen to the words and check their meanings.', '{"words":[{"term":"head","kk":"бас","ru":"голова","example":"Put a hat on your head. It''s cold."},{"term":"eye","kk":"көз","ru":"глаз","example":"Close your eyes and relax."},{"term":"ear","kk":"құлақ","ru":"ухо","example":"We hear with our ears."},{"term":"nose","kk":"мұрын","ru":"нос","example":"I''ve got a cold and my nose is red."},{"term":"neck","kk":"мойын","ru":"шея","example":"Wear a scarf around your neck."},{"term":"arm","kk":"қол (иықтан білекке дейін)","ru":"рука (от плеча до кисти)","example":"He broke his arm playing football."},{"term":"hand","kk":"қол (саусақтары бар бөлігі)","ru":"кисть, рука","example":"Wash your hands before you eat."},{"term":"leg","kk":"аяқ (санынан табанына дейін)","ru":"нога","example":"My legs are tired after the walk."},{"term":"foot","kk":"табан, аяқ","ru":"стопа, ступня","example":"This shoe is too small for my foot."},{"term":"stomach","kk":"асқазан, іш","ru":"живот, желудок","example":"Don''t swim with a full stomach."},{"term":"heart","kk":"жүрек","ru":"сердце","example":"Running is good for your heart."},{"term":"brain","kk":"ми","ru":"мозг","example":"Sleep is important for your brain."}]}'::jsonb, '00000000-0000-4000-8000-000000300441', '00000000-0000-4000-8000-000000003044', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('pronunciation', 'Послушайте и произнесите', 'Тыңдаңыз және айтыңыз', 'Listen and speak', 'Послушайте, повторите каждую фразу и запишите свой голос.', 'Тыңдаңыз, әр сөйлемді қайталаңыз да, даусыңызды жазыңыз.', 'Listen, repeat each phrase, and record yourself.', '{"phrases":[{"text":"You should take a break every hour."},{"text":"You shouldn''t sit for so long."},{"text":"Should I see a doctor?"}]}'::jsonb, '00000000-0000-4000-8000-000000300442', '00000000-0000-4000-8000-000000003044', 2) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Быстрая проверка', 'Қысқа тексеру', 'Quick check', 'Выберите ответ, подходящий к ситуации.', 'Жағдайға сай жауапты таңдаңыз.', 'Choose the answer that fits the situation.', '{"questions":[{"question":"You look tired. You ___ go to bed early.","options":["should","shouldn''t","should to"],"correct":0},{"question":"You ___ eat so many sweets. They''re bad for your teeth.","options":["should","shouldn''t","don''t should"],"correct":1},{"question":"Choose the correct sentence.","options":["She shoulds drink more water.","She should to drink more water.","She should drink more water."],"correct":2},{"question":"___ I take this medicine before or after food?","options":["Should","Do should","Shall to"],"correct":0},{"question":"We hear with our ___.","options":["ears","eyes","noses"],"correct":0}]}'::jsonb, '00000000-0000-4000-8000-000000300443', '00000000-0000-4000-8000-000000003044', 3) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003045', '00000000-0000-4000-8000-000000000500', 62, 45, '11.2 Have you ever …?', '11.2 Have you ever …?', '11.2 Have you ever …?', 'Talk about your experiences with the present perfect, ever and never.', 'Talk about your experiences with the present perfect, ever and never.', 'Talk about your experiences with the present perfect, ever and never.', false, true) on conflict do nothing;
commit;
