-- Step 5. Plans, payment details and courses, part 4 of 4.
begin;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003045', '', '## Warm-up

Answer the questions with a partner or think about them.

- What is the most exciting thing you have ever done?
- Is there something you have never done but would like to try?

## Never too late

Read about three people who tried something new. Who do you think is the bravest?

> **Gulnar, 68, Taraz.** Gulnar started running when she was sixty. "My doctor said I should do more exercise, so I bought some trainers." Now she has run three marathons. "I''ve never felt better. My heart is stronger and I sleep well."

> **Arman, 24, Aktau.** Arman started surfing on the Caspian Sea when he was a teenager. He has broken his arm once and his leg twice, but he hasn''t given up. "I''ve been to Bali and Portugal for surfing, but the Caspian is still my favourite place."

> **Zhanna, 35, Astana.** Zhanna didn''t learn to swim as a child. "I was always afraid of the water." Last spring she went to her first swimming lesson. "I''ve only done ten lessons, but now I can swim to the end of the pool. Next summer I want to swim in the sea!"

## Прочитайте пример

- Have you ever ridden a horse? — Yes, I have. I''ve ridden a horse in the mountains near Almaty.
- Have you ever been to another country? — No, I haven''t. But I''d like to go to Georgia.
- My grandmother has never seen the sea, but she has run a marathon!

## Языковая подсказка

Use the present perfect to talk about experiences in your life when you don''t say when: have/has + past participle. I''ve eaten horse meat. She has run three marathons. Negative: He hasn''t broken his leg. Use never for no time in your life: I''ve never ridden a camel. Question: Have you ever been to Turkey? — Yes, I have. / No, I haven''t. Regular past participles end in -ed: visited, tried. Many common verbs are irregular: be → been, eat → eaten, see → seen, ride → ridden, win → won, break → broken. Been to means you went and came back.

## Попробуйте сами

Write three Have you ever …? questions for a classmate, for example about food, travel and sport. Then answer them yourself with Yes, I have or No, I haven''t, and add one more sentence.', '## Warm-up

Answer the questions with a partner or think about them.

- What is the most exciting thing you have ever done?
- Is there something you have never done but would like to try?

## Never too late

Read about three people who tried something new. Who do you think is the bravest?

> **Gulnar, 68, Taraz.** Gulnar started running when she was sixty. "My doctor said I should do more exercise, so I bought some trainers." Now she has run three marathons. "I''ve never felt better. My heart is stronger and I sleep well."

> **Arman, 24, Aktau.** Arman started surfing on the Caspian Sea when he was a teenager. He has broken his arm once and his leg twice, but he hasn''t given up. "I''ve been to Bali and Portugal for surfing, but the Caspian is still my favourite place."

> **Zhanna, 35, Astana.** Zhanna didn''t learn to swim as a child. "I was always afraid of the water." Last spring she went to her first swimming lesson. "I''ve only done ten lessons, but now I can swim to the end of the pool. Next summer I want to swim in the sea!"

## Үлгіні оқыңыз

- Have you ever ridden a horse? — Yes, I have. I''ve ridden a horse in the mountains near Almaty.
- Have you ever been to another country? — No, I haven''t. But I''d like to go to Georgia.
- My grandmother has never seen the sea, but she has run a marathon!

## Қолданатын тілдік үлгі

Use the present perfect to talk about experiences in your life when you don''t say when: have/has + past participle. I''ve eaten horse meat. She has run three marathons. Negative: He hasn''t broken his leg. Use never for no time in your life: I''ve never ridden a camel. Question: Have you ever been to Turkey? — Yes, I have. / No, I haven''t. Regular past participles end in -ed: visited, tried. Many common verbs are irregular: be → been, eat → eaten, see → seen, ride → ridden, win → won, break → broken. Been to means you went and came back.

## Өзіңіз қолданып көріңіз

Write three Have you ever …? questions for a classmate, for example about food, travel and sport. Then answer them yourself with Yes, I have or No, I haven''t, and add one more sentence.', '## Warm-up

Answer the questions with a partner or think about them.

- What is the most exciting thing you have ever done?
- Is there something you have never done but would like to try?

## Never too late

Read about three people who tried something new. Who do you think is the bravest?

> **Gulnar, 68, Taraz.** Gulnar started running when she was sixty. "My doctor said I should do more exercise, so I bought some trainers." Now she has run three marathons. "I''ve never felt better. My heart is stronger and I sleep well."

> **Arman, 24, Aktau.** Arman started surfing on the Caspian Sea when he was a teenager. He has broken his arm once and his leg twice, but he hasn''t given up. "I''ve been to Bali and Portugal for surfing, but the Caspian is still my favourite place."

> **Zhanna, 35, Astana.** Zhanna didn''t learn to swim as a child. "I was always afraid of the water." Last spring she went to her first swimming lesson. "I''ve only done ten lessons, but now I can swim to the end of the pool. Next summer I want to swim in the sea!"

## Read the example

- Have you ever ridden a horse? — Yes, I have. I''ve ridden a horse in the mountains near Almaty.
- Have you ever been to another country? — No, I haven''t. But I''d like to go to Georgia.
- My grandmother has never seen the sea, but she has run a marathon!

## Language to use

Use the present perfect to talk about experiences in your life when you don''t say when: have/has + past participle. I''ve eaten horse meat. She has run three marathons. Negative: He hasn''t broken his leg. Use never for no time in your life: I''ve never ridden a camel. Question: Have you ever been to Turkey? — Yes, I have. / No, I haven''t. Regular past participles end in -ed: visited, tried. Many common verbs are irregular: be → been, eat → eaten, see → seen, ride → ridden, win → won, break → broken. Been to means you went and came back.

## Try it yourself

Write three Have you ever …? questions for a classmate, for example about food, travel and sport. Then answer them yourself with Yes, I have or No, I haven''t, and add one more sentence.') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('vocabulary', 'Ключевые слова', 'Негізгі сөздер', 'Key words', 'Послушайте слова и проверьте их значения.', 'Сөздерді тыңдап, мағынасын тексеріңіз.', 'Listen to the words and check their meanings.', '{"words":[{"term":"be – was/were – been","kk":"болу","ru":"быть","example":"Have you ever been to Turkistan?"},{"term":"eat – ate – eaten","kk":"жеу","ru":"есть, кушать","example":"I''ve never eaten sushi."},{"term":"see – saw – seen","kk":"көру","ru":"видеть","example":"Have you seen this film?"},{"term":"ride – rode – ridden","kk":"міну (атқа, велосипедке)","ru":"ездить верхом, кататься","example":"She has ridden a camel in the desert."},{"term":"run – ran – run","kk":"жүгіру","ru":"бегать","example":"He has run two marathons."},{"term":"win – won – won","kk":"жеңу, ұту","ru":"побеждать, выигрывать","example":"Our team has won the cup three times."},{"term":"break – broke – broken","kk":"сындыру","ru":"ломать","example":"I''ve broken my arm twice."},{"term":"take – took – taken","kk":"алу; қабылдау","ru":"брать; принимать","example":"Have you taken your medicine?"},{"term":"forget – forgot – forgotten","kk":"ұмыту","ru":"забывать","example":"Oh no! I''ve forgotten my keys."},{"term":"go – went – gone","kk":"бару","ru":"идти, ехать","example":"Ali isn''t here. He''s gone to the gym."}]}'::jsonb, '00000000-0000-4000-8000-000000300451', '00000000-0000-4000-8000-000000003045', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Проверка понимания', 'Мәтінді түсіну', 'Reading check', 'Ответьте на вопросы по статье.', 'Мақала бойынша сұрақтарға жауап беріңіз.', 'Answer the questions about the article.', '{"questions":[{"question":"Why did Gulnar start running?","options":["Her doctor said she should do more exercise.","She wanted to win a prize.","Her friends were runners."],"correct":0},{"question":"How many marathons has Gulnar run?","options":["One","Three","Sixty"],"correct":1},{"question":"Which sentence about Arman is true?","options":["He has never broken a bone.","He has broken his leg twice.","He has never surfed outside Kazakhstan."],"correct":1},{"question":"What is Arman''s favourite place for surfing?","options":["Bali","Portugal","The Caspian Sea"],"correct":2},{"question":"Why didn''t Zhanna swim before?","options":["She didn''t have time.","She was afraid of the water.","There wasn''t a pool in her city."],"correct":1}]}'::jsonb, '00000000-0000-4000-8000-000000300452', '00000000-0000-4000-8000-000000003045', 2) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Быстрая проверка', 'Қысқа тексеру', 'Quick check', 'Выберите ответ, подходящий к ситуации.', 'Жағдайға сай жауапты таңдаңыз.', 'Choose the answer that fits the situation.', '{"questions":[{"question":"Have you ever ___ to Georgia?","options":["been","went","go"],"correct":0},{"question":"She has never ___ a horse.","options":["rode","ridden","ride"],"correct":1},{"question":"Have you ever seen a camel? — Yes, I ___.","options":["have","did","has"],"correct":0},{"question":"My brother ___ broken his arm twice.","options":["have","has","is"],"correct":1},{"question":"Choose the correct sentence.","options":["I have never eaten horse meat.","I never have eaten horse meat.","I have eaten never horse meat."],"correct":0}]}'::jsonb, '00000000-0000-4000-8000-000000300453', '00000000-0000-4000-8000-000000003045', 3) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('pronunciation', 'Послушайте и произнесите', 'Тыңдаңыз және айтыңыз', 'Listen and speak', 'Послушайте, повторите каждую фразу и запишите свой голос.', 'Тыңдаңыз, әр сөйлемді қайталаңыз да, даусыңызды жазыңыз.', 'Listen, repeat each phrase, and record yourself.', '{"phrases":[{"text":"Have you ever ridden a horse?"},{"text":"Yes, I have. / No, I haven''t."},{"text":"I''ve never eaten sushi."}]}'::jsonb, '00000000-0000-4000-8000-000000300454', '00000000-0000-4000-8000-000000003045', 4) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('writing', 'Письменное задание', 'Жазып көріңіз', 'Put it into writing', 'Write 4–5 sentences about your experiences. Write about two things you have done and two things you have never done. Say which one you would like to try.', 'Write 4–5 sentences about your experiences. Write about two things you have done and two things you have never done. Say which one you would like to try.', 'Write 4–5 sentences about your experiences. Write about two things you have done and two things you have never done. Say which one you would like to try.', '{"min_words":30,"max_words":90,"checklist":["Use have/has + past participle.","Use never at least once.","Use two irregular past participles, such as been, eaten or seen."]}'::jsonb, '00000000-0000-4000-8000-000000300455', '00000000-0000-4000-8000-000000003045', 5) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003046', '00000000-0000-4000-8000-000000000500', 63, 25, '11.3 Sporting life', '11.3 Sporting life', '11.3 Sporting life', 'Talk about sports with play, go and do, and use the present perfect and the past simple.', 'Talk about sports with play, go and do, and use the present perfect and the past simple.', 'Talk about sports with play, go and do, and use the present perfect and the past simple.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003046', '', '## Прочитайте пример

- Have you ever done judo? — Yes, I have. I did judo at school for three years.
- I''ve never played golf, but I played tennis with my brother last weekend.
- Have you ever been skiing? — Yes, I went skiing in Shymbulak two years ago. It was amazing!

## Языковая подсказка

Use play with ball games and games with a racket: play football, play tennis. Use go with activities that end in -ing: go swimming, go skiing. Use do with other activities and martial arts: do yoga, do judo, do gymnastics. Use the present perfect for an experience when you don''t say when: I''ve tried surfing. Use the past simple when you say when: I tried surfing last summer / two years ago / in 2019. Don''t use the present perfect with a past time: I went skiing last year, not I''ve gone skiing last year.

## Попробуйте сами

Ask a classmate: Have you ever tried …? If they say Yes, I have, ask When did you …? and Did you like it? Then tell the class about one of their answers.', '## Үлгіні оқыңыз

- Have you ever done judo? — Yes, I have. I did judo at school for three years.
- I''ve never played golf, but I played tennis with my brother last weekend.
- Have you ever been skiing? — Yes, I went skiing in Shymbulak two years ago. It was amazing!

## Қолданатын тілдік үлгі

Use play with ball games and games with a racket: play football, play tennis. Use go with activities that end in -ing: go swimming, go skiing. Use do with other activities and martial arts: do yoga, do judo, do gymnastics. Use the present perfect for an experience when you don''t say when: I''ve tried surfing. Use the past simple when you say when: I tried surfing last summer / two years ago / in 2019. Don''t use the present perfect with a past time: I went skiing last year, not I''ve gone skiing last year.

## Өзіңіз қолданып көріңіз

Ask a classmate: Have you ever tried …? If they say Yes, I have, ask When did you …? and Did you like it? Then tell the class about one of their answers.', '## Read the example

- Have you ever done judo? — Yes, I have. I did judo at school for three years.
- I''ve never played golf, but I played tennis with my brother last weekend.
- Have you ever been skiing? — Yes, I went skiing in Shymbulak two years ago. It was amazing!

## Language to use

Use play with ball games and games with a racket: play football, play tennis. Use go with activities that end in -ing: go swimming, go skiing. Use do with other activities and martial arts: do yoga, do judo, do gymnastics. Use the present perfect for an experience when you don''t say when: I''ve tried surfing. Use the past simple when you say when: I tried surfing last summer / two years ago / in 2019. Don''t use the present perfect with a past time: I went skiing last year, not I''ve gone skiing last year.

## Try it yourself

Ask a classmate: Have you ever tried …? If they say Yes, I have, ask When did you …? and Did you like it? Then tell the class about one of their answers.') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('vocabulary', 'Ключевые слова', 'Негізгі сөздер', 'Key words', 'Послушайте слова и проверьте их значения.', 'Сөздерді тыңдап, мағынасын тексеріңіз.', 'Listen to the words and check their meanings.', '{"words":[{"term":"football","kk":"футбол","ru":"футбол","example":"We play football in the park on Sundays."},{"term":"basketball","kk":"баскетбол","ru":"баскетбол","example":"He''s tall, so he''s good at basketball."},{"term":"tennis","kk":"теннис","ru":"теннис","example":"Do you want to play tennis this afternoon?"},{"term":"badminton","kk":"бадминтон","ru":"бадминтон","example":"We play badminton in the garden."},{"term":"golf","kk":"гольф","ru":"гольф","example":"My uncle plays golf every Saturday."},{"term":"swimming","kk":"жүзу","ru":"плавание","example":"I go swimming twice a week."},{"term":"cycling","kk":"велосипед тебу","ru":"езда на велосипеде","example":"Let''s go cycling by the river."},{"term":"skiing","kk":"шаңғы тебу","ru":"катание на лыжах","example":"We go skiing in the mountains in January."},{"term":"skating","kk":"коньки тебу","ru":"катание на коньках","example":"She went skating at Medeu."},{"term":"surfing","kk":"серфинг","ru":"сёрфинг","example":"The waves are great for surfing."},{"term":"yoga","kk":"йога","ru":"йога","example":"I do yoga every morning."},{"term":"judo","kk":"дзюдо","ru":"дзюдо","example":"My son does judo after school."}]}'::jsonb, '00000000-0000-4000-8000-000000300461', '00000000-0000-4000-8000-000000003046', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('pronunciation', 'Послушайте и произнесите', 'Тыңдаңыз және айтыңыз', 'Listen and speak', 'Послушайте, повторите каждую фразу и запишите свой голос.', 'Тыңдаңыз, әр сөйлемді қайталаңыз да, даусыңызды жазыңыз.', 'Listen, repeat each phrase, and record yourself.', '{"phrases":[{"text":"Have you ever done judo?"},{"text":"I went skiing two years ago."},{"text":"I''ve never played golf."}]}'::jsonb, '00000000-0000-4000-8000-000000300462', '00000000-0000-4000-8000-000000003046', 2) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Быстрая проверка', 'Қысқа тексеру', 'Quick check', 'Выберите ответ, подходящий к ситуации.', 'Жағдайға сай жауапты таңдаңыз.', 'Choose the answer that fits the situation.', '{"questions":[{"question":"My sister ___ gymnastics three times a week.","options":["does","plays","goes"],"correct":0},{"question":"Let''s ___ cycling on Saturday.","options":["play","go","do"],"correct":1},{"question":"Do you ___ badminton?","options":["do","go","play"],"correct":2},{"question":"I ___ to Shymbulak last winter.","options":["went","have gone","have been"],"correct":0},{"question":"Have you ever tried surfing? — Yes. I ___ it in Turkey two years ago.","options":["have tried","tried","try"],"correct":1}]}'::jsonb, '00000000-0000-4000-8000-000000300463', '00000000-0000-4000-8000-000000003046', 3) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003047', '00000000-0000-4000-8000-000000000500', 64, 25, '11.4 At the doctor''s', '11.4 At the doctor''s', '11.4 At the doctor''s', 'Explain a health problem, understand the doctor''s advice and make an appointment.', 'Explain a health problem, understand the doctor''s advice and make an appointment.', 'Explain a health problem, understand the doctor''s advice and make an appointment.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003047', '', '## Прочитайте пример

- Doctor: Good morning. What''s the matter? — Patient: I don''t feel well. I''ve got a sore throat and a temperature.
- Doctor: When did it start? — Patient: Two days ago. And my head hurts too.
- Doctor: You''ve got a cold. You should stay at home and drink lots of water. Take this medicine three times a day.

## Языковая подсказка

The doctor asks: What''s the matter? What''s wrong? When did it start? To explain the problem, use I''ve got + illness: I''ve got a headache / a sore throat / a cough / a cold / a temperature. Or use hurt: My back hurts. My feet hurt. To feel bad in general, say: I don''t feel well. The doctor gives advice: You should stay in bed. Take this medicine three times a day. Drink lots of water. To make an appointment, say: Can I make an appointment with the doctor, please?

## Попробуйте сами

Act out a visit to the doctor. The patient explains two problems and says when they started. The doctor asks one question and gives two pieces of advice.', '## Үлгіні оқыңыз

- Doctor: Good morning. What''s the matter? — Patient: I don''t feel well. I''ve got a sore throat and a temperature.
- Doctor: When did it start? — Patient: Two days ago. And my head hurts too.
- Doctor: You''ve got a cold. You should stay at home and drink lots of water. Take this medicine three times a day.

## Қолданатын тілдік үлгі

The doctor asks: What''s the matter? What''s wrong? When did it start? To explain the problem, use I''ve got + illness: I''ve got a headache / a sore throat / a cough / a cold / a temperature. Or use hurt: My back hurts. My feet hurt. To feel bad in general, say: I don''t feel well. The doctor gives advice: You should stay in bed. Take this medicine three times a day. Drink lots of water. To make an appointment, say: Can I make an appointment with the doctor, please?

## Өзіңіз қолданып көріңіз

Act out a visit to the doctor. The patient explains two problems and says when they started. The doctor asks one question and gives two pieces of advice.', '## Read the example

- Doctor: Good morning. What''s the matter? — Patient: I don''t feel well. I''ve got a sore throat and a temperature.
- Doctor: When did it start? — Patient: Two days ago. And my head hurts too.
- Doctor: You''ve got a cold. You should stay at home and drink lots of water. Take this medicine three times a day.

## Language to use

The doctor asks: What''s the matter? What''s wrong? When did it start? To explain the problem, use I''ve got + illness: I''ve got a headache / a sore throat / a cough / a cold / a temperature. Or use hurt: My back hurts. My feet hurt. To feel bad in general, say: I don''t feel well. The doctor gives advice: You should stay in bed. Take this medicine three times a day. Drink lots of water. To make an appointment, say: Can I make an appointment with the doctor, please?

## Try it yourself

Act out a visit to the doctor. The patient explains two problems and says when they started. The doctor asks one question and gives two pieces of advice.') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('vocabulary', 'Ключевые слова', 'Негізгі сөздер', 'Key words', 'Послушайте слова и проверьте их значения.', 'Сөздерді тыңдап, мағынасын тексеріңіз.', 'Listen to the words and check their meanings.', '{"words":[{"term":"headache","kk":"бас ауруы","ru":"головная боль","example":"I''ve got a headache. Have you got any tablets?"},{"term":"sore throat","kk":"тамақ ауруы","ru":"боль в горле","example":"I''ve got a sore throat, so I can''t sing."},{"term":"cough","kk":"жөтел","ru":"кашель","example":"He''s got a bad cough."},{"term":"cold","kk":"суық тию","ru":"простуда","example":"Stay at home if you''ve got a cold."},{"term":"temperature","kk":"қызу, температура","ru":"температура","example":"She''s got a temperature of 38."},{"term":"stomach ache","kk":"іш ауруы","ru":"боль в животе","example":"I ate too much and now I''ve got stomach ache."},{"term":"hurt","kk":"ауыру","ru":"болеть","example":"My back hurts."},{"term":"medicine","kk":"дәрі","ru":"лекарство","example":"Take this medicine after meals."},{"term":"appointment","kk":"қабылдауға жазылу","ru":"запись (к врачу)","example":"I''ve got an appointment at ten."}]}'::jsonb, '00000000-0000-4000-8000-000000300471', '00000000-0000-4000-8000-000000003047', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('pronunciation', 'Послушайте и произнесите', 'Тыңдаңыз және айтыңыз', 'Listen and speak', 'Послушайте, повторите каждую фразу и запишите свой голос.', 'Тыңдаңыз, әр сөйлемді қайталаңыз да, даусыңызды жазыңыз.', 'Listen, repeat each phrase, and record yourself.', '{"phrases":[{"text":"What''s the matter?"},{"text":"I don''t feel well. I''ve got a sore throat."},{"text":"Can I make an appointment with the doctor, please?"}]}'::jsonb, '00000000-0000-4000-8000-000000300472', '00000000-0000-4000-8000-000000003047', 2) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Быстрая проверка', 'Қысқа тексеру', 'Quick check', 'Выберите ответ, подходящий к ситуации.', 'Жағдайға сай жауапты таңдаңыз.', 'Choose the answer that fits the situation.', '{"questions":[{"question":"What does the doctor ask?","options":["What do you matter?","What''s the matter?","Are you matter?"],"correct":1},{"question":"My head hurts. I''ve got a ___.","options":["sore throat","cough","headache"],"correct":2},{"question":"I can''t walk far today. My feet ___.","options":["hurt","hurts","are hurt"],"correct":0},{"question":"Take this ___ three times a day.","options":["appointment","medicine","temperature"],"correct":1}]}'::jsonb, '00000000-0000-4000-8000-000000300473', '00000000-0000-4000-8000-000000003047', 3) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003048', '00000000-0000-4000-8000-000000000500', 65, 30, '11.5 Повторение и практика', '11.5 Қайталау және қолдану', '11.5 Review and use it', 'Talk about the body and health, give advice, talk about your experiences and sports, and explain a health problem to a doctor.', 'Talk about the body and health, give advice, talk about your experiences and sports, and explain a health problem to a doctor.', 'Talk about the body and health, give advice, talk about your experiences and sports, and explain a health problem to a doctor.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003048', '', '## Языковая подсказка

- Use should + base verb to give advice, and shouldn''t + base verb to say something is a bad idea: You should drink more water. You shouldn''t sit for hours. Should is the same for all people, and the next verb has no to and no -s: He should rest, not He should to rest or He shoulds rest. For a question, put should first: Should I see a doctor? — Yes, you should. / No, you shouldn''t.
- Use the present perfect to talk about experiences in your life when you don''t say when: have/has + past participle. I''ve eaten horse meat. She has run three marathons. Negative: He hasn''t broken his leg. Use never for no time in your life: I''ve never ridden a camel. Question: Have you ever been to Turkey? — Yes, I have. / No, I haven''t. Regular past participles end in -ed: visited, tried. Many common verbs are irregular: be → been, eat → eaten, see → seen, ride → ridden, win → won, break → broken. Been to means you went and came back.
- Use play with ball games and games with a racket: play football, play tennis. Use go with activities that end in -ing: go swimming, go skiing. Use do with other activities and martial arts: do yoga, do judo, do gymnastics. Use the present perfect for an experience when you don''t say when: I''ve tried surfing. Use the past simple when you say when: I tried surfing last summer / two years ago / in 2019. Don''t use the present perfect with a past time: I went skiing last year, not I''ve gone skiing last year.
- The doctor asks: What''s the matter? What''s wrong? When did it start? To explain the problem, use I''ve got + illness: I''ve got a headache / a sore throat / a cough / a cold / a temperature. Or use hurt: My back hurts. My feet hurt. To feel bad in general, say: I don''t feel well. The doctor gives advice: You should stay in bed. Take this medicine three times a day. Drink lots of water. To make an appointment, say: Can I make an appointment with the doctor, please?

## Прочитайте пример

Hi Dana! Great idea! I''ve tried a lot of sports. I went skiing in Shymbulak two years ago, and last summer I did yoga in the park every morning. I liked yoga best because it''s relaxing and you don''t need much money. You should start slowly, maybe two or three times a week. And you shouldn''t do exercise after a big meal! Good luck, Madina

## Попробуйте сами

A friend wants to get fit and asks for your advice. Write a reply. Say which sports or activities you have tried and when you did them, say which one you liked best, and give two pieces of advice with should and shouldn''t.', '## Қолданатын тілдік үлгі

- Use should + base verb to give advice, and shouldn''t + base verb to say something is a bad idea: You should drink more water. You shouldn''t sit for hours. Should is the same for all people, and the next verb has no to and no -s: He should rest, not He should to rest or He shoulds rest. For a question, put should first: Should I see a doctor? — Yes, you should. / No, you shouldn''t.
- Use the present perfect to talk about experiences in your life when you don''t say when: have/has + past participle. I''ve eaten horse meat. She has run three marathons. Negative: He hasn''t broken his leg. Use never for no time in your life: I''ve never ridden a camel. Question: Have you ever been to Turkey? — Yes, I have. / No, I haven''t. Regular past participles end in -ed: visited, tried. Many common verbs are irregular: be → been, eat → eaten, see → seen, ride → ridden, win → won, break → broken. Been to means you went and came back.
- Use play with ball games and games with a racket: play football, play tennis. Use go with activities that end in -ing: go swimming, go skiing. Use do with other activities and martial arts: do yoga, do judo, do gymnastics. Use the present perfect for an experience when you don''t say when: I''ve tried surfing. Use the past simple when you say when: I tried surfing last summer / two years ago / in 2019. Don''t use the present perfect with a past time: I went skiing last year, not I''ve gone skiing last year.
- The doctor asks: What''s the matter? What''s wrong? When did it start? To explain the problem, use I''ve got + illness: I''ve got a headache / a sore throat / a cough / a cold / a temperature. Or use hurt: My back hurts. My feet hurt. To feel bad in general, say: I don''t feel well. The doctor gives advice: You should stay in bed. Take this medicine three times a day. Drink lots of water. To make an appointment, say: Can I make an appointment with the doctor, please?

## Үлгіні оқыңыз

Hi Dana! Great idea! I''ve tried a lot of sports. I went skiing in Shymbulak two years ago, and last summer I did yoga in the park every morning. I liked yoga best because it''s relaxing and you don''t need much money. You should start slowly, maybe two or three times a week. And you shouldn''t do exercise after a big meal! Good luck, Madina

## Өзіңіз қолданып көріңіз

A friend wants to get fit and asks for your advice. Write a reply. Say which sports or activities you have tried and when you did them, say which one you liked best, and give two pieces of advice with should and shouldn''t.', '## Language to use

- Use should + base verb to give advice, and shouldn''t + base verb to say something is a bad idea: You should drink more water. You shouldn''t sit for hours. Should is the same for all people, and the next verb has no to and no -s: He should rest, not He should to rest or He shoulds rest. For a question, put should first: Should I see a doctor? — Yes, you should. / No, you shouldn''t.
- Use the present perfect to talk about experiences in your life when you don''t say when: have/has + past participle. I''ve eaten horse meat. She has run three marathons. Negative: He hasn''t broken his leg. Use never for no time in your life: I''ve never ridden a camel. Question: Have you ever been to Turkey? — Yes, I have. / No, I haven''t. Regular past participles end in -ed: visited, tried. Many common verbs are irregular: be → been, eat → eaten, see → seen, ride → ridden, win → won, break → broken. Been to means you went and came back.
- Use play with ball games and games with a racket: play football, play tennis. Use go with activities that end in -ing: go swimming, go skiing. Use do with other activities and martial arts: do yoga, do judo, do gymnastics. Use the present perfect for an experience when you don''t say when: I''ve tried surfing. Use the past simple when you say when: I tried surfing last summer / two years ago / in 2019. Don''t use the present perfect with a past time: I went skiing last year, not I''ve gone skiing last year.
- The doctor asks: What''s the matter? What''s wrong? When did it start? To explain the problem, use I''ve got + illness: I''ve got a headache / a sore throat / a cough / a cold / a temperature. Or use hurt: My back hurts. My feet hurt. To feel bad in general, say: I don''t feel well. The doctor gives advice: You should stay in bed. Take this medicine three times a day. Drink lots of water. To make an appointment, say: Can I make an appointment with the doctor, please?

## Read the example

Hi Dana! Great idea! I''ve tried a lot of sports. I went skiing in Shymbulak two years ago, and last summer I did yoga in the park every morning. I liked yoga best because it''s relaxing and you don''t need much money. You should start slowly, maybe two or three times a week. And you shouldn''t do exercise after a big meal! Good luck, Madina

## Try it yourself

A friend wants to get fit and asks for your advice. Write a reply. Say which sports or activities you have tried and when you did them, say which one you liked best, and give two pieces of advice with should and shouldn''t.') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Тест по разделу', 'Бөлім бойынша тест', 'Unit check', 'Выберите ответ, подходящий к ситуации.', 'Жағдайға сай жауапты таңдаңыз.', 'Choose the answer that fits the situation.', '{"questions":[{"question":"You''ve got a cough. You ___ smoke.","options":["should","shouldn''t","don''t should"],"correct":1},{"question":"Have you ever ___ a horse?","options":["rode","ride","ridden"],"correct":2},{"question":"We ___ to Turkey in 2022.","options":["went","have gone","have been"],"correct":0},{"question":"Which is correct?","options":["play yoga","do yoga","go yoga"],"correct":1},{"question":"My throat hurts. I''ve got a ___.","options":["headache","stomach ache","sore throat"],"correct":2},{"question":"I''ve ___ seen the sea. I''d love to go one day!","options":["never","ever","yet"],"correct":0}]}'::jsonb, '00000000-0000-4000-8000-000000300481', '00000000-0000-4000-8000-000000003048', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('writing', 'Письменное задание', 'Жазып көріңіз', 'Put it into writing', 'A friend wants to get fit and asks for your advice. Write a reply. Say which sports or activities you have tried and when you did them, say which one you liked best, and give two pieces of advice with should and shouldn''t.', 'A friend wants to get fit and asks for your advice. Write a reply. Say which sports or activities you have tried and when you did them, say which one you liked best, and give two pieces of advice with should and shouldn''t.', 'A friend wants to get fit and asks for your advice. Write a reply. Say which sports or activities you have tried and when you did them, say which one you liked best, and give two pieces of advice with should and shouldn''t.', '{"min_words":20,"max_words":60,"checklist":["Use the present perfect for an experience (I''ve tried …).","Use the past simple with a time (two years ago, last summer).","Give advice with should and shouldn''t."]}'::jsonb, '00000000-0000-4000-8000-000000300482', '00000000-0000-4000-8000-000000003048', 2) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003311', '00000000-0000-4000-8000-000000000500', 66, 20, 'Progress test 11', 'Progress test 11', 'Progress test 11', 'Check the grammar and vocabulary of Unit 11: The body.', 'Check the grammar and vocabulary of Unit 11: The body.', 'Check the grammar and vocabulary of Unit 11: The body.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003311', '', '## О тесте

This test checks the grammar and vocabulary of Unit 11 (The body). There are two parts with 10 questions each.

- Do the test without looking at the lessons.
- Answer every question, then press Check.
- Send your score to your teacher after each part.', '## Тест туралы

This test checks the grammar and vocabulary of Unit 11 (The body). There are two parts with 10 questions each.

- Do the test without looking at the lessons.
- Answer every question, then press Check.
- Send your score to your teacher after each part.', '## About this test

This test checks the grammar and vocabulary of Unit 11 (The body). There are two parts with 10 questions each.

- Do the test without looking at the lessons.
- Answer every question, then press Check.
- Send your score to your teacher after each part.') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Grammar', 'Grammar', 'Grammar', 'Choose the correct answer.', 'Choose the correct answer.', 'Choose the correct answer.', '{"questions":[{"question":"You look pale. You ___ see a doctor.","options":["shouldn’t","should","should to"],"correct":1},{"question":"You ___ carry heavy bags with a bad back.","options":["should","don’t should","shouldn’t"],"correct":2},{"question":"___ I stay at home today? — Yes, you should.","options":["Do","Should","Am"],"correct":1},{"question":"Have you ever ___ to Turkistan?","options":["been","went","go"],"correct":0},{"question":"My dad has never ___ a camel.","options":["ridden","rode","ride"],"correct":0},{"question":"Our team ___ the cup last Saturday.","options":["has won","won","have won"],"correct":1},{"question":"___ your sister ever tried judo?","options":["Have","Did","Has"],"correct":2},{"question":"I broke my arm two years ___.","options":["before","last","ago"],"correct":2},{"question":"When ___ you start doing yoga?","options":["have","did","are"],"correct":1},{"question":"I’ve ___ been skiing. Is it difficult?","options":["never","ever","yet"],"correct":0}],"report":true}'::jsonb, '00000000-0000-4000-8000-000000303111', '00000000-0000-4000-8000-000000003311', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Vocabulary and useful phrases', 'Vocabulary and useful phrases', 'Vocabulary and useful phrases', 'Choose the correct answer.', 'Choose the correct answer.', 'Choose the correct answer.', '{"questions":[{"question":"You see with your ___.","options":["eyes","ears","hands"],"correct":0},{"question":"You wear a scarf around your ___.","options":["neck","stomach","leg"],"correct":0},{"question":"You wear gloves on your ___.","options":["feet","hands","ears"],"correct":1},{"question":"Your ___ sends blood around your body.","options":["brain","stomach","heart"],"correct":2},{"question":"We ___ tennis every Sunday.","options":["play","go","do"],"correct":0},{"question":"She ___ karate at a club near her house.","options":["plays","does","goes"],"correct":1},{"question":"Let’s go ___ at the ice rink.","options":["surfing","golf","skating"],"correct":2},{"question":"I feel hot. I’ve got a ___ of 38.","options":["temperature","headache","cough"],"correct":0},{"question":"The doctor asks: “What’s the ___?”","options":["matter","mattering","trouble you"],"correct":0},{"question":"I’d like to make an ___ with the doctor, please.","options":["medicine","appointment","temperature"],"correct":1}],"report":true}'::jsonb, '00000000-0000-4000-8000-000000303112', '00000000-0000-4000-8000-000000003311', 2) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003049', '00000000-0000-4000-8000-000000000500', 67, 25, '12.1 Plans for the future', '12.1 Plans for the future', '12.1 Plans for the future', 'Talk about your plans with be going to and future time expressions.', 'Talk about your plans with be going to and future time expressions.', 'Talk about your plans with be going to and future time expressions.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003049', '', '## Прочитайте пример

- What are you going to do at the weekend? — I''m going to help my parents in the garden.
- My sister is going to start university next month. She''s going to study medicine.
- I''m not going to stay in this job for long. One day I''m going to open my own café.

## Языковая подсказка

Use be going to + base verb for plans and intentions: I''m going to start a new job next month. She''s going to visit her grandparents at the weekend. Negative: We aren''t going to buy a car. Question: Are you going to watch the match tonight? — Yes, I am. / No, I''m not. What are you going to do tomorrow? Future time expressions usually go at the end of the sentence: this afternoon, tonight, tomorrow, at the weekend, next month, soon, one day.

## Попробуйте сами

Tell a classmate about your plans: one plan for tonight, one for the weekend, one for next year, and one big dream for one day. Then ask about their plans.', '## Үлгіні оқыңыз

- What are you going to do at the weekend? — I''m going to help my parents in the garden.
- My sister is going to start university next month. She''s going to study medicine.
- I''m not going to stay in this job for long. One day I''m going to open my own café.

## Қолданатын тілдік үлгі

Use be going to + base verb for plans and intentions: I''m going to start a new job next month. She''s going to visit her grandparents at the weekend. Negative: We aren''t going to buy a car. Question: Are you going to watch the match tonight? — Yes, I am. / No, I''m not. What are you going to do tomorrow? Future time expressions usually go at the end of the sentence: this afternoon, tonight, tomorrow, at the weekend, next month, soon, one day.

## Өзіңіз қолданып көріңіз

Tell a classmate about your plans: one plan for tonight, one for the weekend, one for next year, and one big dream for one day. Then ask about their plans.', '## Read the example

- What are you going to do at the weekend? — I''m going to help my parents in the garden.
- My sister is going to start university next month. She''s going to study medicine.
- I''m not going to stay in this job for long. One day I''m going to open my own café.

## Language to use

Use be going to + base verb for plans and intentions: I''m going to start a new job next month. She''s going to visit her grandparents at the weekend. Negative: We aren''t going to buy a car. Question: Are you going to watch the match tonight? — Yes, I am. / No, I''m not. What are you going to do tomorrow? Future time expressions usually go at the end of the sentence: this afternoon, tonight, tomorrow, at the weekend, next month, soon, one day.

## Try it yourself

Tell a classmate about your plans: one plan for tonight, one for the weekend, one for next year, and one big dream for one day. Then ask about their plans.') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('vocabulary', 'Ключевые слова', 'Негізгі сөздер', 'Key words', 'Послушайте слова и проверьте их значения.', 'Сөздерді тыңдап, мағынасын тексеріңіз.', 'Listen to the words and check their meanings.', '{"words":[{"term":"this afternoon","kk":"бүгін түстен кейін","ru":"сегодня днём","example":"I''m going to call the bank this afternoon."},{"term":"tonight","kk":"бүгін кешке","ru":"сегодня вечером","example":"What are you doing tonight?"},{"term":"tomorrow","kk":"ертең","ru":"завтра","example":"I''m going to get up early tomorrow."},{"term":"at the weekend","kk":"демалыс күндері","ru":"на выходных","example":"Let''s go to the mountains at the weekend."},{"term":"next month","kk":"келесі айда","ru":"в следующем месяце","example":"They''re going to move house next month."},{"term":"soon","kk":"жақында","ru":"скоро","example":"We''re going to leave soon. Get your coat."},{"term":"one day","kk":"бір күні","ru":"однажды, когда-нибудь","example":"One day I''m going to travel around the world."},{"term":"plan","kk":"жоспар","ru":"план","example":"Have you got any plans for the summer?"}]}'::jsonb, '00000000-0000-4000-8000-000000300491', '00000000-0000-4000-8000-000000003049', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('pronunciation', 'Послушайте и произнесите', 'Тыңдаңыз және айтыңыз', 'Listen and speak', 'Послушайте, повторите каждую фразу и запишите свой голос.', 'Тыңдаңыз, әр сөйлемді қайталаңыз да, даусыңызды жазыңыз.', 'Listen, repeat each phrase, and record yourself.', '{"phrases":[{"text":"What are you going to do at the weekend?"},{"text":"I''m going to help my parents."},{"text":"One day I''m going to open my own café."}]}'::jsonb, '00000000-0000-4000-8000-000000300492', '00000000-0000-4000-8000-000000003049', 2) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Быстрая проверка', 'Қысқа тексеру', 'Quick check', 'Выберите ответ, подходящий к ситуации.', 'Жағдайға сай жауапты таңдаңыз.', 'Choose the answer that fits the situation.', '{"questions":[{"question":"I ___ going to visit my aunt tomorrow.","options":["is","am","are"],"correct":1},{"question":"What ___ you going to do tonight?","options":["is","are","do"],"correct":1},{"question":"They ___ going to buy a new car. They don''t have the money.","options":["aren''t","isn''t","don''t"],"correct":0},{"question":"Choose the correct sentence.","options":["She going to study medicine.","She''s going study medicine.","She''s going to study medicine."],"correct":2},{"question":"It''s Monday today. I''m going to see her on Saturday — ___.","options":["at the weekend","last week","tonight"],"correct":0}]}'::jsonb, '00000000-0000-4000-8000-000000300493', '00000000-0000-4000-8000-000000003049', 3) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003050', '00000000-0000-4000-8000-000000000500', 68, 45, '12.2 The world in 2050', '12.2 The world in 2050', '12.2 The world in 2050', 'Make predictions about the future with will and won''t.', 'Make predictions about the future with will and won''t.', 'Make predictions about the future with will and won''t.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003050', '', '## Warm-up

Answer the questions with a partner or think about them.

- How was life different 30 years ago?
- What will be different 30 years from now?

## Life in 2050

Read four predictions about life in 2050. Do you agree with them? Which one do you think is the most likely?

> **Cars.** There won''t be any petrol cars in big cities. Most cars will be electric, and many of them will drive themselves. Some people think we will have flying taxis, but they will be very expensive.

> **Work.** Robots will do a lot of boring jobs, like cleaning and checking tickets. People will work from home more often, and some people will only work four days a week.

> **School.** Students will still go to school, but they won''t carry heavy books. They will learn with computers, and teachers will help each student in a different way.

> **Food.** We will eat less meat. Some meat will come from laboratories, not farms. In big cities, people will grow vegetables on the roofs of buildings.

## Прочитайте пример

- I think most people will work from home. Offices will be smaller.
- There won''t be any petrol cars in Almaty. All the buses will be electric.
- Will people live on the Moon? — I don''t think they will. It''s too expensive!

## Языковая подсказка

Use will + base verb to make predictions about the future: Robots will do a lot of jobs. Will is the same for all people, and the next verb has no to: She will be famous, not She will to be famous. Negative: won''t (will not): We won''t use cash. Question: Will people live on Mars? — Yes, they will. / No, they won''t. We often say I think … will … or I don''t think … will …: I don''t think cars will fly.

## Попробуйте сами

Make four predictions about your city in 2050: transport, work, homes and food. Use will twice, won''t once and I don''t think … will once.', '## Warm-up

Answer the questions with a partner or think about them.

- How was life different 30 years ago?
- What will be different 30 years from now?

## Life in 2050

Read four predictions about life in 2050. Do you agree with them? Which one do you think is the most likely?

> **Cars.** There won''t be any petrol cars in big cities. Most cars will be electric, and many of them will drive themselves. Some people think we will have flying taxis, but they will be very expensive.

> **Work.** Robots will do a lot of boring jobs, like cleaning and checking tickets. People will work from home more often, and some people will only work four days a week.

> **School.** Students will still go to school, but they won''t carry heavy books. They will learn with computers, and teachers will help each student in a different way.

> **Food.** We will eat less meat. Some meat will come from laboratories, not farms. In big cities, people will grow vegetables on the roofs of buildings.

## Үлгіні оқыңыз

- I think most people will work from home. Offices will be smaller.
- There won''t be any petrol cars in Almaty. All the buses will be electric.
- Will people live on the Moon? — I don''t think they will. It''s too expensive!

## Қолданатын тілдік үлгі

Use will + base verb to make predictions about the future: Robots will do a lot of jobs. Will is the same for all people, and the next verb has no to: She will be famous, not She will to be famous. Negative: won''t (will not): We won''t use cash. Question: Will people live on Mars? — Yes, they will. / No, they won''t. We often say I think … will … or I don''t think … will …: I don''t think cars will fly.

## Өзіңіз қолданып көріңіз

Make four predictions about your city in 2050: transport, work, homes and food. Use will twice, won''t once and I don''t think … will once.', '## Warm-up

Answer the questions with a partner or think about them.

- How was life different 30 years ago?
- What will be different 30 years from now?

## Life in 2050

Read four predictions about life in 2050. Do you agree with them? Which one do you think is the most likely?

> **Cars.** There won''t be any petrol cars in big cities. Most cars will be electric, and many of them will drive themselves. Some people think we will have flying taxis, but they will be very expensive.

> **Work.** Robots will do a lot of boring jobs, like cleaning and checking tickets. People will work from home more often, and some people will only work four days a week.

> **School.** Students will still go to school, but they won''t carry heavy books. They will learn with computers, and teachers will help each student in a different way.

> **Food.** We will eat less meat. Some meat will come from laboratories, not farms. In big cities, people will grow vegetables on the roofs of buildings.

## Read the example

- I think most people will work from home. Offices will be smaller.
- There won''t be any petrol cars in Almaty. All the buses will be electric.
- Will people live on the Moon? — I don''t think they will. It''s too expensive!

## Language to use

Use will + base verb to make predictions about the future: Robots will do a lot of jobs. Will is the same for all people, and the next verb has no to: She will be famous, not She will to be famous. Negative: won''t (will not): We won''t use cash. Question: Will people live on Mars? — Yes, they will. / No, they won''t. We often say I think … will … or I don''t think … will …: I don''t think cars will fly.

## Try it yourself

Make four predictions about your city in 2050: transport, work, homes and food. Use will twice, won''t once and I don''t think … will once.') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('vocabulary', 'Ключевые слова', 'Негізгі сөздер', 'Key words', 'Послушайте слова и проверьте их значения.', 'Сөздерді тыңдап, мағынасын тексеріңіз.', 'Listen to the words and check their meanings.', '{"words":[{"term":"future","kk":"болашақ","ru":"будущее","example":"Nobody knows the future."},{"term":"predict","kk":"болжау","ru":"предсказывать","example":"It''s difficult to predict the weather."},{"term":"robot","kk":"робот","ru":"робот","example":"A robot cleans the floors in our office."},{"term":"electric car","kk":"электромобиль","ru":"электромобиль","example":"My uncle has bought an electric car."},{"term":"technology","kk":"технология","ru":"технология","example":"Technology changes very fast."},{"term":"planet","kk":"ғаламшар","ru":"планета","example":"Mars is the fourth planet from the Sun."},{"term":"cash","kk":"қолма-қол ақша","ru":"наличные","example":"I never pay in cash. I use my phone."},{"term":"work from home","kk":"үйден жұмыс істеу","ru":"работать из дома","example":"I work from home on Fridays."}]}'::jsonb, '00000000-0000-4000-8000-000000300501', '00000000-0000-4000-8000-000000003050', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Проверка понимания', 'Мәтінді түсіну', 'Reading check', 'Ответьте на вопросы по статье.', 'Мақала бойынша сұрақтарға жауап беріңіз.', 'Answer the questions about the article.', '{"questions":[{"question":"What will most cars be like in 2050?","options":["Electric","Very old","Flying"],"correct":0},{"question":"Which jobs will robots do?","options":["Interesting jobs","Boring jobs, like cleaning","Teaching"],"correct":1},{"question":"What won''t students carry?","options":["Computers","Heavy books","Lunch"],"correct":1},{"question":"Where will some meat come from?","options":["Laboratories","The sea","Roofs"],"correct":0},{"question":"Where will people in big cities grow vegetables?","options":["In laboratories","On farms outside the city","On the roofs of buildings"],"correct":2}]}'::jsonb, '00000000-0000-4000-8000-000000300502', '00000000-0000-4000-8000-000000003050', 2) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Быстрая проверка', 'Қысқа тексеру', 'Quick check', 'Выберите ответ, подходящий к ситуации.', 'Жағдайға сай жауапты таңдаңыз.', 'Choose the answer that fits the situation.', '{"questions":[{"question":"In 2050, robots ___ a lot of jobs.","options":["will do","will to do","do will"],"correct":0},{"question":"I don''t think we ___ cash in the future.","options":["will use","won''t use","use will"],"correct":0},{"question":"___ people live on Mars one day?","options":["Will","Are","Do"],"correct":0},{"question":"Will cars fly? — No, they ___.","options":["willn''t","won''t","don''t"],"correct":1},{"question":"Choose the correct sentence.","options":["Everyone will has a robot.","Everyone will have a robot.","Everyone will to have a robot."],"correct":1}]}'::jsonb, '00000000-0000-4000-8000-000000300503', '00000000-0000-4000-8000-000000003050', 3) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('pronunciation', 'Послушайте и произнесите', 'Тыңдаңыз және айтыңыз', 'Listen and speak', 'Послушайте, повторите каждую фразу и запишите свой голос.', 'Тыңдаңыз, әр сөйлемді қайталаңыз да, даусыңызды жазыңыз.', 'Listen, repeat each phrase, and record yourself.', '{"phrases":[{"text":"I think most people will work from home."},{"text":"There won''t be any petrol cars."},{"text":"Will people live on the Moon?"}]}'::jsonb, '00000000-0000-4000-8000-000000300504', '00000000-0000-4000-8000-000000003050', 4) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('writing', 'Письменное задание', 'Жазып көріңіз', 'Put it into writing', 'Write 4–5 sentences about life in 2050. Make predictions about two of these: transport, work, school, homes or food. Use will, won''t and I don''t think … will.', 'Write 4–5 sentences about life in 2050. Make predictions about two of these: transport, work, school, homes or food. Use will, won''t and I don''t think … will.', 'Write 4–5 sentences about life in 2050. Make predictions about two of these: transport, work, school, homes or food. Use will, won''t and I don''t think … will.', '{"min_words":30,"max_words":90,"checklist":["Use will and won''t.","Use I think or I don''t think.","Write about two different topics."]}'::jsonb, '00000000-0000-4000-8000-000000300505', '00000000-0000-4000-8000-000000003050', 5) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003051', '00000000-0000-4000-8000-000000000500', 69, 25, '12.3 Life online', '12.3 Life online', '12.3 Life online', 'Talk about the internet and social media, and say what is possible with might and might not.', 'Talk about the internet and social media, and say what is possible with might and might not.', 'Talk about the internet and social media, and say what is possible with might and might not.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003051', '', '## Прочитайте пример

- I follow a lot of cooking blogs, and I sometimes share recipes with my friends.
- I might upload the photos from the party tonight, but I might not tag everyone.
- Look, our video is trending! — Really? It might get a million likes!

## Языковая подсказка

Use might + base verb when something is possible but not certain: I might post the photos tonight. It might rain later. Might is the same for all people, and the next verb has no to: She might come, not She might to come. Negative: might not: We might not have Wi-Fi in the mountains. Compare: I''m going to upload the video (a plan) and I might upload the video (maybe).

## Попробуйте сами

Talk about your online life. Which apps do you use? Who do you follow? Then say two things you might do online this week and one thing you might not do.', '## Үлгіні оқыңыз

- I follow a lot of cooking blogs, and I sometimes share recipes with my friends.
- I might upload the photos from the party tonight, but I might not tag everyone.
- Look, our video is trending! — Really? It might get a million likes!

## Қолданатын тілдік үлгі

Use might + base verb when something is possible but not certain: I might post the photos tonight. It might rain later. Might is the same for all people, and the next verb has no to: She might come, not She might to come. Negative: might not: We might not have Wi-Fi in the mountains. Compare: I''m going to upload the video (a plan) and I might upload the video (maybe).

## Өзіңіз қолданып көріңіз

Talk about your online life. Which apps do you use? Who do you follow? Then say two things you might do online this week and one thing you might not do.', '## Read the example

- I follow a lot of cooking blogs, and I sometimes share recipes with my friends.
- I might upload the photos from the party tonight, but I might not tag everyone.
- Look, our video is trending! — Really? It might get a million likes!

## Language to use

Use might + base verb when something is possible but not certain: I might post the photos tonight. It might rain later. Might is the same for all people, and the next verb has no to: She might come, not She might to come. Negative: might not: We might not have Wi-Fi in the mountains. Compare: I''m going to upload the video (a plan) and I might upload the video (maybe).

## Try it yourself

Talk about your online life. Which apps do you use? Who do you follow? Then say two things you might do online this week and one thing you might not do.') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('vocabulary', 'Ключевые слова', 'Негізгі сөздер', 'Key words', 'Послушайте слова и проверьте их значения.', 'Сөздерді тыңдап, мағынасын тексеріңіз.', 'Listen to the words and check their meanings.', '{"words":[{"term":"post","kk":"жариялау","ru":"публиковать, выкладывать","example":"She posts a new photo every day."},{"term":"share","kk":"бөлісу","ru":"делиться","example":"Can you share the link with me?"},{"term":"like","kk":"лайк басу","ru":"ставить лайк","example":"Twenty people liked my photo."},{"term":"follow","kk":"жазылу (біреудің парақшасына)","ru":"подписываться","example":"I follow my favourite singer online."},{"term":"tag","kk":"белгілеу (фотода)","ru":"отмечать (на фото)","example":"Please don''t tag me in that photo!"},{"term":"upload","kk":"жүктеп салу","ru":"загружать","example":"I''m uploading the video now."},{"term":"chat","kk":"чатта сөйлесу","ru":"переписываться в чате","example":"I chat with my cousin in Canada every evening."},{"term":"blog","kk":"блог жазу","ru":"вести блог","example":"She blogs about travel and food."},{"term":"connect","kk":"байланысу","ru":"связываться, общаться","example":"The internet helps us connect with people around the world."},{"term":"trend","kk":"трендке шығу","ru":"быть в трендах","example":"That song is trending everywhere."}]}'::jsonb, '00000000-0000-4000-8000-000000300511', '00000000-0000-4000-8000-000000003051', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('pronunciation', 'Послушайте и произнесите', 'Тыңдаңыз және айтыңыз', 'Listen and speak', 'Послушайте, повторите каждую фразу и запишите свой голос.', 'Тыңдаңыз, әр сөйлемді қайталаңыз да, даусыңызды жазыңыз.', 'Listen, repeat each phrase, and record yourself.', '{"phrases":[{"text":"I might upload the photos tonight."},{"text":"We might not have Wi-Fi in the mountains."},{"text":"Look, our video is trending!"}]}'::jsonb, '00000000-0000-4000-8000-000000300512', '00000000-0000-4000-8000-000000003051', 2) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Быстрая проверка', 'Қысқа тексеру', 'Quick check', 'Выберите ответ, подходящий к ситуации.', 'Жағдайға сай жауапты таңдаңыз.', 'Choose the answer that fits the situation.', '{"questions":[{"question":"Take an umbrella. It ___ rain later.","options":["might","might to","mights"],"correct":0},{"question":"I''m not sure. I ___ come to the party.","options":["might not","not might","don''t might"],"correct":0},{"question":"Choose the correct sentence.","options":["She might to call you later.","She might call you later.","She mights call you later."],"correct":1},{"question":"Please don''t ___ me in that photo. I look terrible!","options":["tag","follow","blog"],"correct":0},{"question":"I''m going to ___ the video to my channel tonight.","options":["upload","chat","trend"],"correct":0}]}'::jsonb, '00000000-0000-4000-8000-000000300513', '00000000-0000-4000-8000-000000003051', 3) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003052', '00000000-0000-4000-8000-000000000500', 70, 25, '12.4 Let''s meet up', '12.4 Let''s meet up', '12.4 Let''s meet up', 'Arrange to meet a friend and use common collocations with get.', 'Arrange to meet a friend and use common collocations with get.', 'Arrange to meet a friend and use common collocations with get.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003052', '', '## Прочитайте пример

- Dana: Are you free after work? Shall we get some coffee? — Asel: Sounds good! Where shall we meet?
- Dana: How about the café opposite the park, at six? — Asel: Perfect. See you there!
- Asel: Sorry, I''m running late. The bus is very slow. I''ll get there at quarter past six.

## Языковая подсказка

To arrange to meet, say: Are you free on Friday? Shall we get some coffee? What time shall we meet? Where shall we meet? To agree, say: Sounds good! See you there. If you are late, say: Sorry, I''m running late. I''ll get there in ten minutes. Get has many meanings: get there / get home (arrive), get lunch / get some coffee / get money (buy or take), get tired / get hungry (become).

## Попробуйте сами

Send a classmate a message to arrange to meet after class. Agree on a time and a place. Then send a second message to say you''re running late and when you''ll get there.', '## Үлгіні оқыңыз

- Dana: Are you free after work? Shall we get some coffee? — Asel: Sounds good! Where shall we meet?
- Dana: How about the café opposite the park, at six? — Asel: Perfect. See you there!
- Asel: Sorry, I''m running late. The bus is very slow. I''ll get there at quarter past six.

## Қолданатын тілдік үлгі

To arrange to meet, say: Are you free on Friday? Shall we get some coffee? What time shall we meet? Where shall we meet? To agree, say: Sounds good! See you there. If you are late, say: Sorry, I''m running late. I''ll get there in ten minutes. Get has many meanings: get there / get home (arrive), get lunch / get some coffee / get money (buy or take), get tired / get hungry (become).

## Өзіңіз қолданып көріңіз

Send a classmate a message to arrange to meet after class. Agree on a time and a place. Then send a second message to say you''re running late and when you''ll get there.', '## Read the example

- Dana: Are you free after work? Shall we get some coffee? — Asel: Sounds good! Where shall we meet?
- Dana: How about the café opposite the park, at six? — Asel: Perfect. See you there!
- Asel: Sorry, I''m running late. The bus is very slow. I''ll get there at quarter past six.

## Language to use

To arrange to meet, say: Are you free on Friday? Shall we get some coffee? What time shall we meet? Where shall we meet? To agree, say: Sounds good! See you there. If you are late, say: Sorry, I''m running late. I''ll get there in ten minutes. Get has many meanings: get there / get home (arrive), get lunch / get some coffee / get money (buy or take), get tired / get hungry (become).

## Try it yourself

Send a classmate a message to arrange to meet after class. Agree on a time and a place. Then send a second message to say you''re running late and when you''ll get there.') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('vocabulary', 'Ключевые слова', 'Негізгі сөздер', 'Key words', 'Послушайте слова и проверьте их значения.', 'Сөздерді тыңдап, мағынасын тексеріңіз.', 'Listen to the words and check their meanings.', '{"words":[{"term":"get there","kk":"жету, келу","ru":"добраться","example":"How long does it take to get there?"},{"term":"get home","kk":"үйге жету","ru":"добраться домой","example":"I usually get home at seven."},{"term":"get lunch","kk":"түскі ас алу","ru":"взять обед","example":"Let''s get lunch in the canteen."},{"term":"get some coffee","kk":"кофе алу","ru":"взять кофе","example":"Shall we get some coffee before class?"},{"term":"get money","kk":"ақша алу","ru":"снять деньги","example":"I need to get money from the cash machine."},{"term":"get tired","kk":"шаршау","ru":"уставать","example":"I get tired if I work late."},{"term":"get hungry","kk":"қарын ашу","ru":"проголодаться","example":"I''m getting hungry. Is there any bread?"},{"term":"running late","kk":"кешігіп жатырмын","ru":"опаздываю","example":"Sorry, I''m running late!"},{"term":"meet up","kk":"кездесу","ru":"встречаться","example":"Let''s meet up next week."}]}'::jsonb, '00000000-0000-4000-8000-000000300521', '00000000-0000-4000-8000-000000003052', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('pronunciation', 'Послушайте и произнесите', 'Тыңдаңыз және айтыңыз', 'Listen and speak', 'Послушайте, повторите каждую фразу и запишите свой голос.', 'Тыңдаңыз, әр сөйлемді қайталаңыз да, даусыңызды жазыңыз.', 'Listen, repeat each phrase, and record yourself.', '{"phrases":[{"text":"Are you free after work?"},{"text":"Shall we get some coffee?"},{"text":"Sorry, I''m running late. I''ll get there in ten minutes."}]}'::jsonb, '00000000-0000-4000-8000-000000300522', '00000000-0000-4000-8000-000000003052', 2) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Быстрая проверка', 'Қысқа тексеру', 'Quick check', 'Выберите ответ, подходящий к ситуации.', 'Жағдайға сай жауапты таңдаңыз.', 'Choose the answer that fits the situation.', '{"questions":[{"question":"___ we get some coffee after class?","options":["Shall","Do","Are"],"correct":0},{"question":"Sorry, I''m running late. I''ll ___ there at six thirty.","options":["get","go","make"],"correct":0},{"question":"It''s two o''clock and I haven''t eaten. I''m getting ___.","options":["tired","hungry","home"],"correct":1},{"question":"Your friend asks: \"Shall we meet at six?\" You agree. What do you say?","options":["Sounds good! See you there.","I''m running late.","Where shall we meet?"],"correct":0}]}'::jsonb, '00000000-0000-4000-8000-000000300523', '00000000-0000-4000-8000-000000003052', 3) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003053', '00000000-0000-4000-8000-000000000500', 71, 30, '12.5 Повторение и практика', '12.5 Қайталау және қолдану', '12.5 Review and use it', 'Talk about plans and arrangements, make predictions about the future, talk about life online, and arrange to meet a friend.', 'Talk about plans and arrangements, make predictions about the future, talk about life online, and arrange to meet a friend.', 'Talk about plans and arrangements, make predictions about the future, talk about life online, and arrange to meet a friend.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003053', '', '## Языковая подсказка

- Use be going to + base verb for plans and intentions: I''m going to start a new job next month. She''s going to visit her grandparents at the weekend. Negative: We aren''t going to buy a car. Question: Are you going to watch the match tonight? — Yes, I am. / No, I''m not. What are you going to do tomorrow? Future time expressions usually go at the end of the sentence: this afternoon, tonight, tomorrow, at the weekend, next month, soon, one day.
- Use will + base verb to make predictions about the future: Robots will do a lot of jobs. Will is the same for all people, and the next verb has no to: She will be famous, not She will to be famous. Negative: won''t (will not): We won''t use cash. Question: Will people live on Mars? — Yes, they will. / No, they won''t. We often say I think … will … or I don''t think … will …: I don''t think cars will fly.
- Use might + base verb when something is possible but not certain: I might post the photos tonight. It might rain later. Might is the same for all people, and the next verb has no to: She might come, not She might to come. Negative: might not: We might not have Wi-Fi in the mountains. Compare: I''m going to upload the video (a plan) and I might upload the video (maybe).
- To arrange to meet, say: Are you free on Friday? Shall we get some coffee? What time shall we meet? Where shall we meet? To agree, say: Sounds good! See you there. If you are late, say: Sorry, I''m running late. I''ll get there in ten minutes. Get has many meanings: get there / get home (arrive), get lunch / get some coffee / get money (buy or take), get tired / get hungry (become).

## Прочитайте пример

Hi Aidos! Guess what? I''m going to visit my cousins in Aktau next July. We''re going to swim in the Caspian Sea every day, and I''m going to learn to surf! I think it will be really hot, so I won''t do much in the afternoons. If I have time, I might go to Mangystau to see the desert. What are you going to do in the summer? Write soon, Nurlan

## Попробуйте сами

Write a message to a friend about your plans for next summer. Say what you are going to do and when, make one prediction about it with will or won''t, and say one thing you might do if you have time. Ask your friend about their plans.', '## Қолданатын тілдік үлгі

- Use be going to + base verb for plans and intentions: I''m going to start a new job next month. She''s going to visit her grandparents at the weekend. Negative: We aren''t going to buy a car. Question: Are you going to watch the match tonight? — Yes, I am. / No, I''m not. What are you going to do tomorrow? Future time expressions usually go at the end of the sentence: this afternoon, tonight, tomorrow, at the weekend, next month, soon, one day.
- Use will + base verb to make predictions about the future: Robots will do a lot of jobs. Will is the same for all people, and the next verb has no to: She will be famous, not She will to be famous. Negative: won''t (will not): We won''t use cash. Question: Will people live on Mars? — Yes, they will. / No, they won''t. We often say I think … will … or I don''t think … will …: I don''t think cars will fly.
- Use might + base verb when something is possible but not certain: I might post the photos tonight. It might rain later. Might is the same for all people, and the next verb has no to: She might come, not She might to come. Negative: might not: We might not have Wi-Fi in the mountains. Compare: I''m going to upload the video (a plan) and I might upload the video (maybe).
- To arrange to meet, say: Are you free on Friday? Shall we get some coffee? What time shall we meet? Where shall we meet? To agree, say: Sounds good! See you there. If you are late, say: Sorry, I''m running late. I''ll get there in ten minutes. Get has many meanings: get there / get home (arrive), get lunch / get some coffee / get money (buy or take), get tired / get hungry (become).

## Үлгіні оқыңыз

Hi Aidos! Guess what? I''m going to visit my cousins in Aktau next July. We''re going to swim in the Caspian Sea every day, and I''m going to learn to surf! I think it will be really hot, so I won''t do much in the afternoons. If I have time, I might go to Mangystau to see the desert. What are you going to do in the summer? Write soon, Nurlan

## Өзіңіз қолданып көріңіз

Write a message to a friend about your plans for next summer. Say what you are going to do and when, make one prediction about it with will or won''t, and say one thing you might do if you have time. Ask your friend about their plans.', '## Language to use

- Use be going to + base verb for plans and intentions: I''m going to start a new job next month. She''s going to visit her grandparents at the weekend. Negative: We aren''t going to buy a car. Question: Are you going to watch the match tonight? — Yes, I am. / No, I''m not. What are you going to do tomorrow? Future time expressions usually go at the end of the sentence: this afternoon, tonight, tomorrow, at the weekend, next month, soon, one day.
- Use will + base verb to make predictions about the future: Robots will do a lot of jobs. Will is the same for all people, and the next verb has no to: She will be famous, not She will to be famous. Negative: won''t (will not): We won''t use cash. Question: Will people live on Mars? — Yes, they will. / No, they won''t. We often say I think … will … or I don''t think … will …: I don''t think cars will fly.
- Use might + base verb when something is possible but not certain: I might post the photos tonight. It might rain later. Might is the same for all people, and the next verb has no to: She might come, not She might to come. Negative: might not: We might not have Wi-Fi in the mountains. Compare: I''m going to upload the video (a plan) and I might upload the video (maybe).
- To arrange to meet, say: Are you free on Friday? Shall we get some coffee? What time shall we meet? Where shall we meet? To agree, say: Sounds good! See you there. If you are late, say: Sorry, I''m running late. I''ll get there in ten minutes. Get has many meanings: get there / get home (arrive), get lunch / get some coffee / get money (buy or take), get tired / get hungry (become).

## Read the example

Hi Aidos! Guess what? I''m going to visit my cousins in Aktau next July. We''re going to swim in the Caspian Sea every day, and I''m going to learn to surf! I think it will be really hot, so I won''t do much in the afternoons. If I have time, I might go to Mangystau to see the desert. What are you going to do in the summer? Write soon, Nurlan

## Try it yourself

Write a message to a friend about your plans for next summer. Say what you are going to do and when, make one prediction about it with will or won''t, and say one thing you might do if you have time. Ask your friend about their plans.') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Тест по разделу', 'Бөлім бойынша тест', 'Unit check', 'Выберите ответ, подходящий к ситуации.', 'Жағдайға сай жауапты таңдаңыз.', 'Choose the answer that fits the situation.', '{"questions":[{"question":"We ___ going to visit Turkistan next month.","options":["is","am","are"],"correct":2},{"question":"I think people ___ on Mars one day.","options":["will live","will to live","live will"],"correct":0},{"question":"I''m not sure. We ___ go to the beach tomorrow.","options":["might","might to","are might"],"correct":0},{"question":"I''m going to ___ the photos from the trip tonight.","options":["follow","upload","trend"],"correct":1},{"question":"Sorry, I''m running late. I''ll ___ there in ten minutes.","options":["make","do","get"],"correct":2},{"question":"Which time expression is in the future?","options":["yesterday","next month","last week"],"correct":1}]}'::jsonb, '00000000-0000-4000-8000-000000300531', '00000000-0000-4000-8000-000000003053', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('writing', 'Письменное задание', 'Жазып көріңіз', 'Put it into writing', 'Write a message to a friend about your plans for next summer. Say what you are going to do and when, make one prediction about it with will or won''t, and say one thing you might do if you have time. Ask your friend about their plans.', 'Write a message to a friend about your plans for next summer. Say what you are going to do and when, make one prediction about it with will or won''t, and say one thing you might do if you have time. Ask your friend about their plans.', 'Write a message to a friend about your plans for next summer. Say what you are going to do and when, make one prediction about it with will or won''t, and say one thing you might do if you have time. Ask your friend about their plans.', '{"min_words":20,"max_words":60,"checklist":["Use be going to for two plans.","Make one prediction with will or won''t.","Use might for one possibility.","Use a future time expression, such as next July or one day."]}'::jsonb, '00000000-0000-4000-8000-000000300532', '00000000-0000-4000-8000-000000003053', 2) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003312', '00000000-0000-4000-8000-000000000500', 72, 20, 'Progress test 12', 'Progress test 12', 'Progress test 12', 'Check the grammar and vocabulary of Unit 12: Modern lives.', 'Check the grammar and vocabulary of Unit 12: Modern lives.', 'Check the grammar and vocabulary of Unit 12: Modern lives.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003312', '', '## О тесте

This test checks the grammar and vocabulary of Unit 12 (Modern lives). There are two parts with 10 questions each.

- Do the test without looking at the lessons.
- Answer every question, then press Check.
- Send your score to your teacher after each part.', '## Тест туралы

This test checks the grammar and vocabulary of Unit 12 (Modern lives). There are two parts with 10 questions each.

- Do the test without looking at the lessons.
- Answer every question, then press Check.
- Send your score to your teacher after each part.', '## About this test

This test checks the grammar and vocabulary of Unit 12 (Modern lives). There are two parts with 10 questions each.

- Do the test without looking at the lessons.
- Answer every question, then press Check.
- Send your score to your teacher after each part.') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Grammar', 'Grammar', 'Grammar', 'Choose the correct answer.', 'Choose the correct answer.', 'Choose the correct answer.', '{"questions":[{"question":"What ___ you going to do on Saturday?","options":["is","do","are"],"correct":2},{"question":"He ___ going to look for a new job.","options":["are","is","am"],"correct":1},{"question":"I ___ going to watch TV tonight. I’m too tired.","options":["’m not","not","don’t"],"correct":0},{"question":"Where ___ going to stay in London?","options":["are you","you are","you"],"correct":0},{"question":"It ___ be cold tomorrow. Take a warm coat.","options":["will","will to","is"],"correct":0},{"question":"I don’t think robots ___ teachers in the future.","options":["replace will","will replace","will to replace"],"correct":1},{"question":"___ people still use cash in 2050?","options":["Will","Are","Do"],"correct":0},{"question":"We ___ go to the cinema tonight. We aren’t sure yet.","options":["might","might to","are might"],"correct":0},{"question":"Ali ___ come to the party. He’s very busy this week.","options":["not might","doesn’t might","might not"],"correct":2},{"question":"Choose the correct sentence.","options":["They might to travel by train.","They might travelling by train.","They might travel by train."],"correct":2}],"report":true}'::jsonb, '00000000-0000-4000-8000-000000303121', '00000000-0000-4000-8000-000000003312', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Vocabulary and useful phrases', 'Vocabulary and useful phrases', 'Vocabulary and useful phrases', 'Choose the correct answer.', 'Choose the correct answer.', 'Choose the correct answer.', '{"questions":[{"question":"Today is Friday. I’ll see you on Saturday or Sunday — ___.","options":["next month","this afternoon","at the weekend"],"correct":2},{"question":"It’s 11 o’clock in the morning. I have a meeting at 3 pm ___.","options":["this afternoon","tonight","last night"],"correct":0},{"question":"I want to be a famous singer ___.","options":["yesterday","last year","one day"],"correct":2},{"question":"It’s March now, so ___ is April.","options":["last month","next month","tonight"],"correct":1},{"question":"I need to get ___ from the cash machine.","options":["hungry","money","home"],"correct":1},{"question":"I usually get ___ at seven and have dinner with my family.","options":["home","lunch","tired"],"correct":0},{"question":"I worked for ten hours today. I’m getting ___.","options":["tired","lunch","money"],"correct":0},{"question":"Can you ___ the link to the video with me?","options":["trend","share","follow"],"correct":1},{"question":"This song is ___ all over the world today. Everyone is talking about it.","options":["trending","tagging","uploading"],"correct":0},{"question":"I ___ my favourite football player online, so I see all his posts.","options":["upload","follow","tag"],"correct":1}],"report":true}'::jsonb, '00000000-0000-4000-8000-000000303122', '00000000-0000-4000-8000-000000003312', 2) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003324', '00000000-0000-4000-8000-000000000500', 73, 45, 'Skills test · Units 10–12', 'Skills test · Units 10–12', 'Skills test · Units 10–12', 'Reading, listening and writing practice for Units 10–12.', 'Reading, listening and writing practice for Units 10–12.', 'Reading, listening and writing practice for Units 10–12.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003324', '', '## О тесте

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
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Reading', 'Reading', 'Reading', 'Read Aliya’s blog post and choose the correct answers.', 'Read Aliya’s blog post and choose the correct answers.', 'Read Aliya’s blog post and choose the correct answers.', '{"questions":[{"question":"Why was Aliya worried before the week started?","options":["She checks her phone a lot.","Her phone was broken.","She didn’t have any money."],"correct":0},{"question":"Which days were the most difficult?","options":["The last two days","The first two days","The third day"],"correct":1},{"question":"What happened when she looked for a new café?","options":["She met a friend.","She got lost.","She lost her bag."],"correct":1},{"question":"What happened to her sleep?","options":["She couldn’t sleep.","She slept better.","She slept on the bus."],"correct":1},{"question":"How many of the messages were important?","options":["214","Five","A hundred"],"correct":1},{"question":"What is she going to do now?","options":["Never use her phone again","Buy a new phone","Not use her phone after 10 pm"],"correct":2}],"passage":"## A week without my phone\nLast month I tried something new: a week without my smartphone. I got my first phone when I was twelve, and I check it about a hundred times a day, so I was a bit worried.\n\nThe first two days were the hardest. I didn’t know the time, and I couldn’t find my way to a new café without a map. I got lost twice! But on the third day something changed. I read a book on the bus, I talked to my neighbours, and I went to bed earlier. I slept better than ever.\n\nAt the end of the week I turned my phone on. I had 214 messages, but only five were important.\n\nNow I’m going to make some changes. I’m not going to use my phone after 10 pm, and I’m going to leave it in my bag at dinner. I might try another week without my phone in the summer. I don’t think it will be easy, but it will be good for me.","report":true}'::jsonb, '00000000-0000-4000-8000-000000303241', '00000000-0000-4000-8000-000000003324', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Listening', 'Listening', 'Listening', 'Listen to Marat inviting Zarina on a trip and choose the correct answers.', 'Listen to Marat inviting Zarina on a trip and choose the correct answers.', 'Listen to Marat inviting Zarina on a trip and choose the correct answers.', '{"questions":[{"question":"Where are they going on Saturday?","options":["To the sports centre","To Kolsai Lakes","To a barbecue in the city"],"correct":1},{"question":"How long does the journey take?","options":["About six hours","About five hours","About two hours"],"correct":1},{"question":"What time are they going to leave?","options":["At six","At five","At seven"],"correct":0},{"question":"What might happen in the evening?","options":["It might snow.","It might be very hot.","It might rain."],"correct":2},{"question":"What is Zarina going to bring?","options":["Meat","A warm tent","Sandwiches and fruit"],"correct":2},{"question":"Where are they going to meet?","options":["At the lake","Outside the sports centre","At Zarina’s house"],"correct":1}],"audio":"/audio/tests/skills-10-12.mp3","script":"Marat: Hi Zarina! Are you free this Saturday?\nZarina: I think so. Why?\nMarat: Some friends and I are going to drive to Kolsai Lakes. Would you like to come?\nZarina: I’d love to! How long does it take to get there?\nMarat: About five hours from Almaty. We’re going to leave at six in the morning.\nZarina: Six? That’s early! What’s the weather going to be like?\nMarat: The forecast says it will be sunny, but it might rain in the evening. Bring a warm jacket. It’s colder in the mountains.\nZarina: OK. Shall I bring some food?\nMarat: Yes, please. Maybe some sandwiches and fruit. We’re going to have a barbecue by the lake, and we’ll buy the meat.\nZarina: Great. Where shall we meet?\nMarat: Outside the sports centre on Abai Street.\nZarina: Perfect. See you on Saturday!","report":true}'::jsonb, '00000000-0000-4000-8000-000000303242', '00000000-0000-4000-8000-000000003324', 2) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('writing', 'Письмо', 'Жазылым', 'Writing', 'Write an email to a friend about a day out you are planning for next month. Say where you are going to go and how you will get there, what the weather will be like, and what you might do there. Invite your friend to come. Write 60–100 words.', 'Write an email to a friend about a day out you are planning for next month. Say where you are going to go and how you will get there, what the weather will be like, and what you might do there. Invite your friend to come. Write 60–100 words.', 'Write an email to a friend about a day out you are planning for next month. Say where you are going to go and how you will get there, what the weather will be like, and what you might do there. Invite your friend to come. Write 60–100 words.', '{"min_words":60,"max_words":100,"checklist":["Use be going to for your plans.","Make a prediction with will.","Use might for a possibility.","Invite your friend with Would you like to …?"]}'::jsonb, '00000000-0000-4000-8000-000000303243', '00000000-0000-4000-8000-000000003324', 3) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003341', '00000000-0000-4000-8000-000000000500', 74, 60, 'End-of-course test · Units 1–12', 'End-of-course test · Units 1–12', 'End-of-course test · Units 1–12', 'Grammar, vocabulary, reading, listening and writing from the whole course.', 'Grammar, vocabulary, reading, listening and writing from the whole course.', 'Grammar, vocabulary, reading, listening and writing from the whole course.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003341', '', '## О тесте

This test covers the whole course, especially Units 7–12. It has six parts: grammar, vocabulary, reading, two listening parts and writing.

- Do the test without looking at the lessons.
- You can play each recording more than once.
- Send your score to your teacher after each part, and send your writing at the end.', '## Тест туралы

This test covers the whole course, especially Units 7–12. It has six parts: grammar, vocabulary, reading, two listening parts and writing.

- Do the test without looking at the lessons.
- You can play each recording more than once.
- Send your score to your teacher after each part, and send your writing at the end.', '## About this test

This test covers the whole course, especially Units 7–12. It has six parts: grammar, vocabulary, reading, two listening parts and writing.

- Do the test without looking at the lessons.
- You can play each recording more than once.
- Send your score to your teacher after each part, and send your writing at the end.') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Grammar', 'Grammar', 'Grammar', 'Choose the correct answer.', 'Choose the correct answer.', 'Choose the correct answer.', '{"questions":[{"question":"We ___ find a taxi, so we walked home.","options":["can’t","couldn’t","didn’t could"],"correct":1},{"question":"There ___ any free seats on the train.","options":["weren’t","wasn’t","didn’t"],"correct":0},{"question":"How ___ eggs do you need for the cake?","options":["much","many","any"],"correct":1},{"question":"Look! The children ___ in the snow.","options":["play","plays","are playing"],"correct":2},{"question":"A plane ticket is ___ than a train ticket.","options":["expensiver","more expensive","most expensive"],"correct":1},{"question":"She decided ___ a new language this year.","options":["learning","to learn","learn"],"correct":1},{"question":"Have you ever ___ a camel?","options":["ridden","rode","ride"],"correct":0},{"question":"You ___ go to bed late before an exam.","options":["shouldn’t","should","don’t should"],"correct":0},{"question":"We ___ going to visit my grandparents next week.","options":["are","is","will"],"correct":0},{"question":"I think it ___ be sunny tomorrow.","options":["is","going","will"],"correct":2}],"report":true}'::jsonb, '00000000-0000-4000-8000-000000303411', '00000000-0000-4000-8000-000000003341', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Vocabulary', 'Vocabulary', 'Vocabulary', 'Choose the correct answer.', 'Choose the correct answer.', 'Choose the correct answer.', '{"questions":[{"question":"We missed the last bus, so we went home ___.","options":["on foot","by foot","with foot"],"correct":0},{"question":"Could we have the ___, please? We’d like to pay.","options":["menu","bill","order"],"correct":1},{"question":"Excuse me, can I ___ these trousers on?","options":["try","fit","wear"],"correct":0},{"question":"Let’s have a picnic. It’s warm and ___ today.","options":["sunny","foggy","snowing"],"correct":0},{"question":"Thanks for the ___ to your party!","options":["barbecue","busy","invitation"],"correct":2},{"question":"He plays ___ every Saturday with his friends.","options":["yoga","football","skiing"],"correct":1},{"question":"I’ve got a ___. My head really hurts.","options":["headache","sore throat","cough"],"correct":0},{"question":"I can’t come tomorrow morning. I’ve got a doctor’s ___.","options":["medicine","temperature","appointment"],"correct":2},{"question":"I’m going to ___ the photos so my friends can see them.","options":["upload","follow","trend"],"correct":0},{"question":"Sorry I’m late! I couldn’t ___ there earlier.","options":["make","get","do"],"correct":1}],"report":true}'::jsonb, '00000000-0000-4000-8000-000000303412', '00000000-0000-4000-8000-000000003341', 2) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Reading', 'Reading', 'Reading', 'Read Yerlan’s email and choose the correct answers.', 'Read Yerlan’s email and choose the correct answers.', 'Read Yerlan’s email and choose the correct answers.', '{"questions":[{"question":"Why did Yerlan move to Astana?","options":["To study","To be near his family","For a new job"],"correct":2},{"question":"What happened when he first arrived?","options":["He lost his job.","He got lost on the bus.","He missed his train."],"correct":1},{"question":"Why does he live with two other people?","options":["He doesn’t like being alone.","It’s cheaper.","The flat is very big."],"correct":1},{"question":"What is he going to do next year?","options":["Move back to the village","Change his job","Look for his own flat"],"correct":2},{"question":"What does he say about the weather in Astana?","options":["It’s colder and windier than in the south.","It’s hotter than in the south.","It’s always sunny."],"correct":0}],"passage":"## A new life in the city\nHi Bota,\n\nSorry for my late reply! Three months ago I moved from our village to Astana for my new job. I’m working as a receptionist at a hotel near the river.\n\nCity life is very different. Everything is bigger, busier and more expensive than at home. At first I couldn’t find my way, and I got lost on the bus twice! Now I know the city better, and I love the parks and the cafés.\n\nI’m living in a small flat with two other people. It isn’t very comfortable, but it’s cheaper than living alone. Next year I’m going to look for my own flat.\n\nThe only problem is the weather. It’s much colder and windier than in the south! You should bring a very warm coat if you visit in winter.\n\nAre you going to come in the summer? I think you’ll love it.\n\nYerlan","report":true}'::jsonb, '00000000-0000-4000-8000-000000303413', '00000000-0000-4000-8000-000000003341', 3) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Listening 1', 'Listening 1', 'Listening 1', 'Listen to Erzhan calling a medical centre and choose the correct answers.', 'Listen to Erzhan calling a medical centre and choose the correct answers.', 'Listen to Erzhan calling a medical centre and choose the correct answers.', '{"questions":[{"question":"What’s the matter with Erzhan?","options":["A headache","Stomach ache","A cough and a sore throat"],"correct":2},{"question":"When did it start?","options":["Yesterday","Two weeks ago","Four days ago"],"correct":2},{"question":"Why can’t he go at 10:15?","options":["He’s working.","He’s at the gym.","He’s travelling."],"correct":0},{"question":"What time is his appointment?","options":["4:30 pm","10:15 am","4:15 pm"],"correct":0},{"question":"What should he do?","options":["Take some medicine now","Get there ten minutes early and drink water","Call the doctor again tomorrow"],"correct":1}],"audio":"/audio/tests/end-of-course-1.mp3","script":"Receptionist: Good morning, Green Street Medical Centre.\nErzhan: Hello. I’d like to make an appointment with a doctor, please.\nReceptionist: Of course. What’s the matter?\nErzhan: I’ve got a bad cough and a sore throat. It started four days ago.\nReceptionist: Have you got a temperature?\nErzhan: Yes, a little. Thirty-seven point eight this morning.\nReceptionist: OK. Doctor Omarova can see you tomorrow at a quarter past ten. Is that OK?\nErzhan: I’m sorry, I’m working tomorrow morning. Is there anything in the afternoon?\nReceptionist: Let me see. Yes, there’s an appointment at half past four.\nErzhan: Perfect. I’ll take that.\nReceptionist: Can I have your name, please?\nErzhan: Erzhan Nurlanov.\nReceptionist: Thank you. Please get here ten minutes early. And you should drink lots of water.","report":true}'::jsonb, '00000000-0000-4000-8000-000000303414', '00000000-0000-4000-8000-000000003341', 4) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Listening 2', 'Listening 2', 'Listening 2', 'Listen to an interview with a travel blogger and choose the correct answers.', 'Listen to an interview with a travel blogger and choose the correct answers.', 'Listen to an interview with a travel blogger and choose the correct answers.', '{"questions":[{"question":"How many countries has Timur been to?","options":["13","50","23"],"correct":2},{"question":"Where did he go last year?","options":["Brazil","Japan","Kyrgyzstan"],"correct":0},{"question":"When does he post a new video?","options":["Every day","Once a month","Every Friday"],"correct":2},{"question":"What is he going to do next month?","options":["Go to Japan","Travel across Kazakhstan by train","Open a hotel"],"correct":1},{"question":"What would he like to do one day?","options":["Open a small hotel","Write a book","Stop travelling"],"correct":0}],"audio":"/audio/tests/end-of-course-2.mp3","script":"Interviewer: Today I’m talking to Timur, a travel blogger from Shymkent. Timur, how many countries have you been to?\nTimur: Twenty-three! I’ve been to most countries in Asia, and last year I went to Brazil.\nInterviewer: What’s the most beautiful place you’ve ever seen?\nTimur: That’s difficult. Probably the mountains in Kyrgyzstan. They’re more beautiful than any photo.\nInterviewer: How many people follow your blog?\nTimur: About fifty thousand. I post a new video every Friday.\nInterviewer: And what are you going to do next?\nTimur: Next month I’m going to travel across Kazakhstan by train. Then I might go to Japan in the autumn, but I’m not sure yet.\nInterviewer: Will you ever stop travelling?\nTimur: I don’t think so! But one day I’d like to open a small hotel in Turkistan.","report":true}'::jsonb, '00000000-0000-4000-8000-000000303415', '00000000-0000-4000-8000-000000003341', 5) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('writing', 'Письмо', 'Жазылым', 'Writing', 'Write about your English course and your plans. Say what you have learnt, which part was the most difficult and why, and what you are going to do next to improve your English. Write 80–150 words.', 'Write about your English course and your plans. Say what you have learnt, which part was the most difficult and why, and what you are going to do next to improve your English. Write 80–150 words.', 'Write about your English course and your plans. Say what you have learnt, which part was the most difficult and why, and what you are going to do next to improve your English. Write 80–150 words.', '{"min_words":80,"max_words":150,"checklist":["Use the present perfect (I have learnt …).","Use the past simple for something that happened in the course.","Use be going to for your plans.","Use a superlative (the most difficult, the best)."]}'::jsonb, '00000000-0000-4000-8000-000000303416', '00000000-0000-4000-8000-000000003341', 6) on conflict do nothing;
insert into public.courses (id, slug, title, title_kk, title_en, subtitle, subtitle_kk, subtitle_en, description, description_kk, description_en, level, category, glyph, cover_url, is_published, sort) values ('00000000-0000-4000-8000-000000000600', 'american-english-a2', 'American English', 'American English', 'American English', 'Американский вариант · Разделы 7–8', 'Американдық нұсқа · 7–8-бөлім', 'American edition · Units 7–8: Clothes and shopping, Outdoor places and plans', 'Уроки по американскому варианту программы Elementary: опишите, во что одеты люди и что они делают сейчас, сравните привычки с сегодняшним днём и купите одежду в магазине.', 'Elementary бағдарламасының американдық нұсқасы бойынша сабақтар: адамдардың не киіп жүргенін және қазір не істеп жатқанын сипаттаңыз, әдеттерді бүгінгі күнмен салыстырыңыз және дүкеннен киім сатып алыңыз.', 'Lessons from the American edition of the Elementary syllabus: describe what people are wearing and doing now, buy clothes in a store, compare outdoor places, and invite a friend for a day outside.', 'A2', 'general', 'general', '/images/english-city/elementary-a2.webp', true, 26) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003601', '00000000-0000-4000-8000-000000000600', 1, 25, '7.1 Во что они одеты?', '7.1 Олар не киіп жүр?', '7.1 What are they wearing?', 'Опишите одежду и действия, происходящие сейчас.', 'Киім мен қазір болып жатқан әрекеттерді сипаттаңыз.', 'Describe clothes and actions happening now.', true, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003601', '', '## Прочитайте пример

- Aida is wearing a green sweater. She is looking at a coat.
- Two friends are waiting near the shoe store. They are not buying anything.
- Is Daniyar trying on a jacket? — Yes, he is.

## Языковая подсказка

Для действия сейчас используйте am/is/are + глагол-ing: She is wearing a coat. В отрицании поставьте not после be, в вопросе — be перед подлежащим: Are they waiting? Take → taking, run → running.

## Попробуйте сами

Посмотрите на людей вокруг или представьте улицу. Опишите три действия и два предмета одежды. Задайте вопрос об одном человеке.', '## Үлгіні оқыңыз

- Aida is wearing a green sweater. She is looking at a coat.
- Two friends are waiting near the shoe store. They are not buying anything.
- Is Daniyar trying on a jacket? — Yes, he is.

## Қолданатын тілдік үлгі

Қазір болып жатқан әрекет үшін am/is/are + етістік-ing қолданыңыз: She is wearing a coat. Болымсыз сөйлемде be-ден кейін not қойыңыз. Сұрақта be бастауыштың алдына шығады: Are they waiting? Take → taking, run → running.

## Өзіңіз қолданып көріңіз

Айналадағы адамдарға қараңыз немесе көшені елестетіңіз. Үш әрекет пен екі киімді сипаттаңыз. Бір адам туралы сұрақ қойыңыз.', '## Read the example

- Aida is wearing a green sweater. She is looking at a coat.
- Two friends are waiting near the shoe store. They are not buying anything.
- Is Daniyar trying on a jacket? — Yes, he is.

## Language to use

For an action happening now, use am/is/are + verb-ing: I am looking. She is wearing a coat. For a negative, add not after be. In a question, put be before the subject: Are they waiting? Write taking, not takeing; write running with double n.

## Try it yourself

Look at people around you or imagine a street. Describe three actions and two items of clothing. Ask one question about a person.') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('vocabulary', 'Ключевые слова', 'Негізгі сөздер', 'Key words', 'Послушайте слова и проверьте их значения.', 'Сөздерді тыңдап, мағынасын тексеріңіз.', 'Listen to the words and check their meanings.', '{"words":[{"term":"sweater","kk":"жемпір","ru":"свитер","example":"She is wearing a green sweater."},{"term":"coat","kk":"пальто","ru":"пальто","example":"This coat is warm."},{"term":"boots","kk":"етік","ru":"сапоги","example":"He is cleaning his boots."},{"term":"try on","kk":"киіп көру","ru":"примерять","example":"I am trying on a jacket."}]}'::jsonb, '00000000-0000-4000-8000-000000360011', '00000000-0000-4000-8000-000000003601', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('pronunciation', 'Послушайте и произнесите', 'Тыңдаңыз және айтыңыз', 'Listen and speak', 'Послушайте, повторите каждую фразу и запишите свой голос.', 'Тыңдаңыз, әр сөйлемді қайталаңыз да, даусыңызды жазыңыз.', 'Listen, repeat each phrase, and record yourself.', '{"phrases":[{"text":"She is wearing a green sweater."},{"text":"They are not buying anything."},{"text":"Are you trying on these boots?"}]}'::jsonb, '00000000-0000-4000-8000-000000360012', '00000000-0000-4000-8000-000000003601', 2) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Быстрая проверка', 'Қысқа тексеру', 'Quick check', 'Выберите ответ, подходящий к ситуации.', 'Жағдайға сай жауапты таңдаңыз.', 'Choose the answer that fits the situation.', '{"questions":[{"question":"Look! Aida ___ a jacket.","options":["tries on","is trying on","try on"],"correct":1},{"question":"They ___ waiting outside now.","options":["is","am","are"],"correct":2},{"question":"Which question asks about an action now?","options":["Is he wearing boots?","Does he wear boots every winter?","Did he buy boots yesterday?"],"correct":0}]}'::jsonb, '00000000-0000-4000-8000-000000360013', '00000000-0000-4000-8000-000000003601', 3) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003602', '00000000-0000-4000-8000-000000000600', 2, 25, '7.2 Обычно и сегодня', '7.2 Әдетте және бүгін', '7.2 Usually and today', 'Сравните повседневные привычки с действиями сейчас.', 'Күнделікті әдеттерді қазір болып жатқан әрекетпен салыстырыңыз.', 'Contrast everyday habits with actions happening now.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003602', '', '## Прочитайте пример

- I usually study at home on Saturday, but today I am shopping with my sister.
- My sister works in a bank. This week she is helping a friend in a store.
- Do you like this sweater? — Yes, but I want a smaller size.

## Языковая подсказка

Для привычек используйте Present Simple: She works in a bank every day. Для действия сейчас или временной ситуации — Present Progressive: This week she is helping in a store. Usually и every Saturday обозначают привычку; now, at the moment, this week помогают описать текущую ситуацию. Like и want обычно употребляются в Present Simple: I like this coat.

## Попробуйте сами

Расскажите, что вы обычно делаете по субботам и что делаете сегодня. Составьте два противопоставления с but.', '## Үлгіні оқыңыз

- I usually study at home on Saturday, but today I am shopping with my sister.
- My sister works in a bank. This week she is helping a friend in a store.
- Do you like this sweater? — Yes, but I want a smaller size.

## Қолданатын тілдік үлгі

Әдеттегі іске Present Simple қолданыңыз: She works in a bank every day. Қазіргі не уақытша іске Present Progressive қолданыңыз: This week she is helping in a store. Usually, every Saturday — әдет; now, at the moment, this week — осы уақыттағы іс. Like және want әдетте Present Simple-де қолданылады: I like this coat.

## Өзіңіз қолданып көріңіз

Сенбіде әдетте не істейтініңізді және бүгін не істеп жатқаныңызды айтыңыз. But арқылы екі салыстыру жасаңыз.', '## Read the example

- I usually study at home on Saturday, but today I am shopping with my sister.
- My sister works in a bank. This week she is helping a friend in a store.
- Do you like this sweater? — Yes, but I want a smaller size.

## Language to use

Use the simple present for habits: She works in a bank every day. Use the present progressive for an action now or a temporary situation: This week she is helping in a store. Time phrases help: usually/every Saturday versus now/at the moment/this week. With like and want, normally use the simple present: I like this coat, not I am liking this coat.

## Try it yourself

Say what you usually do on Saturday and what you are doing today. Make two contrasts with but.') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('vocabulary', 'Ключевые слова', 'Негізгі сөздер', 'Key words', 'Послушайте слова и проверьте их значения.', 'Сөздерді тыңдап, мағынасын тексеріңіз.', 'Listen to the words and check their meanings.', '{"words":[{"term":"usually","kk":"әдетте","ru":"обычно","example":"I usually shop online."},{"term":"at the moment","kk":"дәл қазір","ru":"в данный момент","example":"She is working at the moment."},{"term":"this week","kk":"осы аптада","ru":"на этой неделе","example":"We are staying in town this week."},{"term":"shop online","kk":"интернеттен сауда жасау","ru":"делать покупки онлайн","example":"He shops online every month."}]}'::jsonb, '00000000-0000-4000-8000-000000360021', '00000000-0000-4000-8000-000000003602', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('pronunciation', 'Послушайте и произнесите', 'Тыңдаңыз және айтыңыз', 'Listen and speak', 'Послушайте, повторите каждую фразу и запишите свой голос.', 'Тыңдаңыз, әр сөйлемді қайталаңыз да, даусыңызды жазыңыз.', 'Listen, repeat each phrase, and record yourself.', '{"phrases":[{"text":"I usually study at home, but today I am shopping."},{"text":"She is helping a friend this week."},{"text":"I like this sweater, but I want a smaller size."}]}'::jsonb, '00000000-0000-4000-8000-000000360022', '00000000-0000-4000-8000-000000003602', 2) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Быстрая проверка', 'Қысқа тексеру', 'Quick check', 'Выберите ответ, подходящий к ситуации.', 'Жағдайға сай жауапты таңдаңыз.', 'Choose the answer that fits the situation.', '{"questions":[{"question":"Every Saturday, he ___ online.","options":["shops","is shopping","shop"],"correct":0},{"question":"At the moment, we ___ for a bus.","options":["wait","waits","are waiting"],"correct":2},{"question":"Choose the natural sentence.","options":["I am wanting that coat.","I want that coat.","I wanting that coat."],"correct":1}]}'::jsonb, '00000000-0000-4000-8000-000000360023', '00000000-0000-4000-8000-000000003602', 3) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003603', '00000000-0000-4000-8000-000000000600', 3, 25, '7.3 Выбираем размер', '7.3 Өлшемін таңдау', '7.3 Finding the right size', 'Используйте объектные местоимения и попросите помощь при покупке одежды.', 'Толықтауыш есімдіктерін қолданып, киім алғанда көмек сұраңыз.', 'Use object pronouns and ask for help when buying clothes.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003603', '', '## Прочитайте пример

- Customer: Do you have this jacket in a medium? — Assistant: Yes. Would you like to try it on?
- Customer: Where are the fitting rooms? — Assistant: They are next to the checkout.
- Customer: These shoes are comfortable. I will take them. Can you help me?

## Языковая подсказка

После глагола используйте me, you, him, her, it, us, them: I like it. Одну вещь заменяет it, несколько — them. В try it on / try them on местоимение стоит между try и on. Спросите вежливо: Do you have this in a medium? Where are the fitting rooms?

## Попробуйте сами

Разыграйте разговор в магазине: попросите другой размер, разрешение примерить вещь и скажите, хотите ли её купить. Дважды используйте it или them.', '## Үлгіні оқыңыз

- Customer: Do you have this jacket in a medium? — Assistant: Yes. Would you like to try it on?
- Customer: Where are the fitting rooms? — Assistant: They are next to the checkout.
- Customer: These shoes are comfortable. I will take them. Can you help me?

## Қолданатын тілдік үлгі

Етістіктен кейін me, you, him, her, it, us, them есімдіктерін қолданыңыз: I like it. Бір затты it, көп затты them алмастырады. Try it on / try them on тіркестерінде есімдік try мен on арасына қойылады. Сыпайы сұраңыз: Do you have this in a medium? Where are the fitting rooms?

## Өзіңіз қолданып көріңіз

Дүкендегі әңгімені құрастырыңыз. Басқа өлшем сұрап, киіп көруге рұқсат алыңыз және сатып алғыңыз келетінін айтыңыз. It не them есімдігін екі рет қолданыңыз.', '## Read the example

- Customer: Do you have this jacket in a medium? — Assistant: Yes. Would you like to try it on?
- Customer: Where are the fitting rooms? — Assistant: They are next to the checkout.
- Customer: These shoes are comfortable. I will take them. Can you help me?

## Language to use

After a verb, use me, you, him, her, it, us or them: I like this coat. I like it. These boots are nice. Can I try them on? Replace a singular thing with it and plural things with them. In try it on / try them on, the pronoun goes between try and on. Ask politely: Do you have this in a medium? Where are the fitting rooms?

## Try it yourself

Act out a store conversation. Ask for a different size, ask to try it on, and say whether you want to buy it. Use it or them twice.') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('vocabulary', 'Ключевые слова', 'Негізгі сөздер', 'Key words', 'Послушайте слова и проверьте их значения.', 'Сөздерді тыңдап, мағынасын тексеріңіз.', 'Listen to the words and check their meanings.', '{"words":[{"term":"size","kk":"өлшем","ru":"размер","example":"Do you have this in my size?"},{"term":"fitting room","kk":"киім өлшейтін бөлме","ru":"примерочная","example":"The fitting room is over there."},{"term":"checkout","kk":"касса","ru":"касса","example":"Please pay at the checkout."},{"term":"comfortable","kk":"ыңғайлы","ru":"удобный","example":"These shoes are comfortable."}]}'::jsonb, '00000000-0000-4000-8000-000000360031', '00000000-0000-4000-8000-000000003603', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('pronunciation', 'Послушайте и произнесите', 'Тыңдаңыз және айтыңыз', 'Listen and speak', 'Послушайте, повторите каждую фразу и запишите свой голос.', 'Тыңдаңыз, әр сөйлемді қайталаңыз да, даусыңызды жазыңыз.', 'Listen, repeat each phrase, and record yourself.', '{"phrases":[{"text":"Do you have this jacket in a medium?"},{"text":"Can I try them on?"},{"text":"These shoes are comfortable. I will take them."}]}'::jsonb, '00000000-0000-4000-8000-000000360032', '00000000-0000-4000-8000-000000003603', 2) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Быстрая проверка', 'Қысқа тексеру', 'Quick check', 'Выберите ответ, подходящий к ситуации.', 'Жағдайға сай жауапты таңдаңыз.', 'Choose the answer that fits the situation.', '{"questions":[{"question":"These shoes look good. Can I try ___ on?","options":["it","they","them"],"correct":2},{"question":"I like this coat. I want to buy ___.","options":["it","him","them"],"correct":0},{"question":"You need a different size. What do you ask?","options":["What time is breakfast?","Do you have this in a medium?","How often do you study?"],"correct":1}]}'::jsonb, '00000000-0000-4000-8000-000000360033', '00000000-0000-4000-8000-000000003603', 3) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003604', '00000000-0000-4000-8000-000000000600', 4, 30, '7.4 Повторение и практика', '7.4 Қайталау және қолдану', '7.4 Review and use it', 'Опишите действия людей сейчас, сравните привычки с сегодняшними действиями и попросите одежду в магазине.', 'Адамдардың қазір не істеп жатқанын сипаттап, әдеттегі ісін бүгінгі әрекетімен салыстырыңыз және дүкенде киім сұраңыз.', 'Describe what people are doing, compare routines with today, and ask for clothes in a store.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003604', '', '## Языковая подсказка

- Для действия сейчас используйте am/is/are + глагол-ing: She is wearing a coat. В отрицании поставьте not после be, в вопросе — be перед подлежащим: Are they waiting? Take → taking, run → running.
- Для привычек используйте Present Simple: She works in a bank every day. Для действия сейчас или временной ситуации — Present Progressive: This week she is helping in a store. Usually и every Saturday обозначают привычку; now, at the moment, this week помогают описать текущую ситуацию. Like и want обычно употребляются в Present Simple: I like this coat.
- После глагола используйте me, you, him, her, it, us, them: I like it. Одну вещь заменяет it, несколько — them. В try it on / try them on местоимение стоит между try и on. Спросите вежливо: Do you have this in a medium? Where are the fitting rooms?

## Прочитайте пример

We are shopping in the city today. Aida is wearing a blue jacket and trying on some shoes. I usually buy clothes online, but today I am visiting small stores. Our friend is waiting outside. He likes the jacket, too.

## Попробуйте сами

Напишите подпись к настоящему или вымышленному фото на торговой улице. Опишите двух людей, их одежду и действия сейчас. Сравните одно действие с привычкой. Проверьте орфографию и формы be.', '## Қолданатын тілдік үлгі

- Қазір болып жатқан әрекет үшін am/is/are + етістік-ing қолданыңыз: She is wearing a coat. Болымсыз сөйлемде be-ден кейін not қойыңыз. Сұрақта be бастауыштың алдына шығады: Are they waiting? Take → taking, run → running.
- Әдеттегі іске Present Simple қолданыңыз: She works in a bank every day. Қазіргі не уақытша іске Present Progressive қолданыңыз: This week she is helping in a store. Usually, every Saturday — әдет; now, at the moment, this week — осы уақыттағы іс. Like және want әдетте Present Simple-де қолданылады: I like this coat.
- Етістіктен кейін me, you, him, her, it, us, them есімдіктерін қолданыңыз: I like it. Бір затты it, көп затты them алмастырады. Try it on / try them on тіркестерінде есімдік try мен on арасына қойылады. Сыпайы сұраңыз: Do you have this in a medium? Where are the fitting rooms?

## Үлгіні оқыңыз

We are shopping in the city today. Aida is wearing a blue jacket and trying on some shoes. I usually buy clothes online, but today I am visiting small stores. Our friend is waiting outside. He likes the jacket, too.

## Өзіңіз қолданып көріңіз

Сауда көшесіндегі нақты немесе ойдан шығарылған суретке мәтін жазыңыз. Екі адам мен олардың киімін, қазір не істеп жатқанын сипаттаңыз. Бір әрекетті әдеттегі іспен салыстырыңыз. Емле мен be формаларын тексеріңіз.', '## Language to use

- For an action happening now, use am/is/are + verb-ing: I am looking. She is wearing a coat. For a negative, add not after be. In a question, put be before the subject: Are they waiting? Write taking, not takeing; write running with double n.
- Use the simple present for habits: She works in a bank every day. Use the present progressive for an action now or a temporary situation: This week she is helping in a store. Time phrases help: usually/every Saturday versus now/at the moment/this week. With like and want, normally use the simple present: I like this coat, not I am liking this coat.
- After a verb, use me, you, him, her, it, us or them: I like this coat. I like it. These boots are nice. Can I try them on? Replace a singular thing with it and plural things with them. In try it on / try them on, the pronoun goes between try and on. Ask politely: Do you have this in a medium? Where are the fitting rooms?

## Read the example

We are shopping in the city today. Aida is wearing a blue jacket and trying on some shoes. I usually buy clothes online, but today I am visiting small stores. Our friend is waiting outside. He likes the jacket, too.

## Try it yourself

Write a caption for a real or imaginary photo in a shopping street. Describe two people and their clothes, say what they are doing now, and contrast one action with a usual habit. Check your spelling and forms of be.') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Тест по разделу', 'Бөлім бойынша тест', 'Unit check', 'Выберите ответ, подходящий к ситуации.', 'Жағдайға сай жауапты таңдаңыз.', 'Choose the answer that fits the situation.', '{"questions":[{"question":"Right now, she ___ a blue coat.","options":["is wearing","wears","wear"],"correct":0},{"question":"I usually ___ clothes online.","options":["am buying","buy","buys"],"correct":1},{"question":"Do you like these boots? — Yes, I like ___.","options":["they","it","them"],"correct":2},{"question":"This week, he ___ in a different store.","options":["is working","work","working"],"correct":0},{"question":"Which sentence is correct?","options":["Can I try on them?","Can I try them on?","Can I them try on?"],"correct":1}]}'::jsonb, '00000000-0000-4000-8000-000000360041', '00000000-0000-4000-8000-000000003604', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('writing', 'Письменное задание', 'Жазып көріңіз', 'Put it into writing', 'Напишите подпись к настоящему или вымышленному фото на торговой улице. Опишите двух людей, их одежду и действия сейчас. Сравните одно действие с привычкой. Проверьте орфографию и формы be.', 'Сауда көшесіндегі нақты немесе ойдан шығарылған суретке мәтін жазыңыз. Екі адам мен олардың киімін, қазір не істеп жатқанын сипаттаңыз. Бір әрекетті әдеттегі іспен салыстырыңыз. Емле мен be формаларын тексеріңіз.', 'Write a caption for a real or imaginary photo in a shopping street. Describe two people and their clothes, say what they are doing now, and contrast one action with a usual habit. Check your spelling and forms of be.', '{"min_words":20,"max_words":60,"checklist":["Describe two people and their clothes.","Use am/is/are + verb-ing for actions now.","Contrast a habit with today and check your work."]}'::jsonb, '00000000-0000-4000-8000-000000360042', '00000000-0000-4000-8000-000000003604', 2) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003605', '00000000-0000-4000-8000-000000000600', 5, 25, '8.1 Где тише?', '8.1 Қай жер тынышырақ?', '8.1 Which place is quieter?', 'Сравните два места или природных ландшафта.', 'Табиғаттағы екі орынды салыстырыңыз.', 'Compare two landscapes or outdoor places.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003605', '', '## Прочитайте пример

- The lake is quieter than the city park.
- The mountain trail is longer than the riverside path.
- For me, the valley is more beautiful than the beach.

## Языковая подсказка

Для сравнения двух предметов используйте сравнительную степень + than: colder than. К коротким прилагательным часто добавляют -er: big → bigger, busy → busier. С длинными используйте more: more beautiful than. Исключения: good → better, bad → worse. Не соединяйте more и -er: bigger, не more bigger.

## Попробуйте сами

Сравните знакомый парк и горную тропу. Составьте три сравнения о шуме, размере или красоте. Выберите место для спокойного отдыха.', '## Үлгіні оқыңыз

- The lake is quieter than the city park.
- The mountain trail is longer than the riverside path.
- For me, the valley is more beautiful than the beach.

## Қолданатын тілдік үлгі

Екі затты салыстыруда салыстырмалы шырай + than қолданылады: colder than. Көптеген қысқа сын есімге -er жалғанады: big → bigger, busy → busier. Ұзын сын есімнің алдына more қойылады: more beautiful than. Ерекше формалар: good → better, bad → worse. More bigger демеңіз: bigger деңіз.

## Өзіңіз қолданып көріңіз

Өзіңіз білетін саябақ пен тау соқпағын салыстырыңыз. Шу, көлем немесе әсемдік туралы үш салыстыру жасаңыз. Тыныш демалысқа бір орынды таңдаңыз.', '## Read the example

- The lake is quieter than the city park.
- The mountain trail is longer than the riverside path.
- For me, the valley is more beautiful than the beach.

## Language to use

Use a comparative + than to compare two things: quieter than, colder than. For many short adjectives add -er; double the final consonant in big → bigger; change y in busy → busier. For longer adjectives use more: more beautiful than. Learn good → better and bad → worse. Do not combine more with -er: bigger, not more bigger.

## Try it yourself

Compare a park and a mountain trail you know. Make three comparisons about noise, size or beauty. Choose a place for a relaxing afternoon.') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('vocabulary', 'Ключевые слова', 'Негізгі сөздер', 'Key words', 'Послушайте слова и проверьте их значения.', 'Сөздерді тыңдап, мағынасын тексеріңіз.', 'Listen to the words and check their meanings.', '{"words":[{"term":"lake","kk":"көл","ru":"озеро","example":"The lake is quieter than the park."},{"term":"valley","kk":"аңғар","ru":"долина","example":"The valley is wide and green."},{"term":"trail","kk":"соқпақ","ru":"тропа","example":"This trail is longer than that one."},{"term":"river","kk":"өзен","ru":"река","example":"The river is wider here."}]}'::jsonb, '00000000-0000-4000-8000-000000360051', '00000000-0000-4000-8000-000000003605', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('pronunciation', 'Послушайте и произнесите', 'Тыңдаңыз және айтыңыз', 'Listen and speak', 'Послушайте, повторите каждую фразу и запишите свой голос.', 'Тыңдаңыз, әр сөйлемді қайталаңыз да, даусыңызды жазыңыз.', 'Listen, repeat each phrase, and record yourself.', '{"phrases":[{"text":"The lake is quieter than the park."},{"text":"This trail is longer than that one."},{"text":"The valley is more beautiful than the beach."}]}'::jsonb, '00000000-0000-4000-8000-000000360052', '00000000-0000-4000-8000-000000003605', 2) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Быстрая проверка', 'Қысқа тексеру', 'Quick check', 'Выберите ответ, подходящий к ситуации.', 'Жағдайға сай жауапты таңдаңыз.', 'Choose the answer that fits the situation.', '{"questions":[{"question":"This trail is ___ than the road.","options":["quiet","quieter","quietest"],"correct":1},{"question":"The valley is more beautiful ___ the car park.","options":["that","then","than"],"correct":2},{"question":"Which comparison is correct?","options":["This lake is bigger than that lake.","This lake is more bigger than that lake.","This lake is biggest than that lake."],"correct":0}]}'::jsonb, '00000000-0000-4000-8000-000000360053', '00000000-0000-4000-8000-000000003605', 3) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003606', '00000000-0000-4000-8000-000000000600', 6, 25, '8.2 Лучший день для прогулки', '8.2 Баруға ең қолайлы күн', '8.2 The best day to go', 'Используйте превосходную степень и расскажите о временах года и погоде.', 'Күшейтпелі салыстыру формаларын қолданып, жыл мезгілі мен ауа райы туралы айтыңыз.', 'Use superlatives and talk about seasons and weather.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003606', '', '## Прочитайте пример

- Of these three months, July is the hottest. October is the coldest.
- For our group, spring is the best season for a picnic.
- Yesterday it was windy. We walked carefully on the wet path.

## Языковая подсказка

Чтобы выделить один предмет из группы, используйте the + превосходную степень: the coldest day, the most beautiful place. Для коротких прилагательных часто используют -est, для длинных — most. Good → the best, bad → the worst. Два предмета: colder than; выбор из трёх и более: the coldest. Действие описывают наречием: walk slowly, drive carefully. Good → well: she swims well.

## Попробуйте сами

Выберите лучший сезон для отдыха на природе в вашем регионе. Назовите самый жаркий и самый холодный сезон, затем дайте один совет со словом carefully или slowly.', '## Үлгіні оқыңыз

- Of these three months, July is the hottest. October is the coldest.
- For our group, spring is the best season for a picnic.
- Yesterday it was windy. We walked carefully on the wet path.

## Қолданатын тілдік үлгі

Бір топтан ерекшелеу үшін the + ең жоғарғы шырай формасын қолданыңыз: the coldest day, the most beautiful place. Қысқа сын есімдерге көбіне -est, ұзындарына most қолданылады. Good → the best, bad → the worst. Екі затқа colder than, үш не одан көптің ішінен таңдауға the coldest қолданыңыз. Әрекетті үстеумен сипаттаңыз: walk slowly, drive carefully. Good → well: she swims well.

## Өзіңіз қолданып көріңіз

Өз өңіріңізде табиғатта демалуға ең жақсы мезгілді таңдаңыз. Ең ыстық және ең суық мезгілді атап, carefully не slowly сөзімен қауіпсіздікке қатысты бір нұсқау айтыңыз.', '## Read the example

- Of these three months, July is the hottest. October is the coldest.
- For our group, spring is the best season for a picnic.
- Yesterday it was windy. We walked carefully on the wet path.

## Language to use

Use the + superlative to choose one from a group: the coldest day, the most beautiful place. Add -est to many short adjectives; use most with longer ones. Good → the best; bad → the worst. Compare two with colder than; choose one from three or more with the coldest. Describe an action with an adverb: walk slowly, drive carefully. Good changes to well: she swims well.

## Try it yourself

Choose the best season for an outdoor activity in your area. Say which season is the hottest and the coldest, then give one safety instruction with carefully or slowly.') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('vocabulary', 'Ключевые слова', 'Негізгі сөздер', 'Key words', 'Послушайте слова и проверьте их значения.', 'Сөздерді тыңдап, мағынасын тексеріңіз.', 'Listen to the words and check their meanings.', '{"words":[{"term":"sunny","kk":"күн ашық","ru":"солнечный","example":"It is sunny today."},{"term":"windy","kk":"желді","ru":"ветреный","example":"It was windy near the lake."},{"term":"season","kk":"жыл мезгілі","ru":"время года","example":"Spring is my favorite season."},{"term":"carefully","kk":"абайлап","ru":"осторожно","example":"Walk carefully on the wet path."}]}'::jsonb, '00000000-0000-4000-8000-000000360061', '00000000-0000-4000-8000-000000003606', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('pronunciation', 'Послушайте и произнесите', 'Тыңдаңыз және айтыңыз', 'Listen and speak', 'Послушайте, повторите каждую фразу и запишите свой голос.', 'Тыңдаңыз, әр сөйлемді қайталаңыз да, даусыңызды жазыңыз.', 'Listen, repeat each phrase, and record yourself.', '{"phrases":[{"text":"Spring is the best season for a picnic."},{"text":"It was windy near the lake."},{"text":"We walked carefully on the wet path."}]}'::jsonb, '00000000-0000-4000-8000-000000360062', '00000000-0000-4000-8000-000000003606', 2) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Быстрая проверка', 'Қысқа тексеру', 'Quick check', 'Выберите ответ, подходящий к ситуации.', 'Жағдайға сай жауапты таңдаңыз.', 'Choose the answer that fits the situation.', '{"questions":[{"question":"Of these three days, Monday is ___ coldest.","options":["the","a","than"],"correct":0},{"question":"This is the ___ beautiful place in the park.","options":["more","most","much"],"correct":1},{"question":"Choose the sentence with an adverb describing an action.","options":["The path is careful.","It is a slowly day.","We walked slowly."],"correct":2}]}'::jsonb, '00000000-0000-4000-8000-000000360063', '00000000-0000-4000-8000-000000003606', 3) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003607', '00000000-0000-4000-8000-000000000600', 7, 25, '8.3 Пойдём на природу?', '8.3 Табиғатқа шығайық па?', '8.3 Shall we go outdoors?', 'Спланируйте день на природе, пригласите друга и ответьте на приглашение.', 'Табиғаттағы демалысты жоспарлап, шақыру жасаңыз және оған жауап беріңіз.', 'Plan an outdoor day and make or respond to an invitation.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003607', '', '## Прочитайте пример

- We plan to walk around the lake. We need to take water and a warm jacket.
- Let’s set off at nine. Can you pick me up near the station?
- Would you like to join us? — I’d love to. / I’d love to, but I have to work.

## Языковая подсказка

После want, need, plan используйте to + начальную форму глагола: We need to take water. Set off означает отправиться в путь, pick up — забрать или поднять. С местоимением: pick it up. Приглашение: Would you like to join us? Согласие: I’d love to. Вежливый отказ: I’d love to, but I have to work. Возможность выражает can: We can visit the lake.

## Попробуйте сами

Спланируйте короткую прогулку в знакомом парке. Назовите две нужные вещи, договоритесь о времени встречи и пригласите друга. Потренируйте согласие и отказ.', '## Үлгіні оқыңыз

- We plan to walk around the lake. We need to take water and a warm jacket.
- Let’s set off at nine. Can you pick me up near the station?
- Would you like to join us? — I’d love to. / I’d love to, but I have to work.

## Қолданатын тілдік үлгі

Want, need, plan етістіктерінен кейін to + негізгі етістік қолданыңыз: We need to take water. Set off — сапарға шығу, pick up — алып кету не жинап алу. Есімдікпен pick it up деңіз. Шақыру: Would you like to join us? Келісу: I’d love to. Сыпайы бас тарту: I’d love to, but I have to work. Мүмкіндікті can арқылы айтыңыз: We can visit the lake.

## Өзіңіз қолданып көріңіз

Таныс саябақта қысқа серуен жоспарлаңыз. Алатын екі затыңызды атап, кездесу уақытын келісіңіз және досыңызды шақырыңыз. Келісу мен бас тартуды жаттықтырыңыз.', '## Read the example

- We plan to walk around the lake. We need to take water and a warm jacket.
- Let’s set off at nine. Can you pick me up near the station?
- Would you like to join us? — I’d love to. / I’d love to, but I have to work.

## Language to use

After want, need and plan, use to + base verb: We plan to walk. We need to take water. Some verbs have a particle: set off means start a journey; pick up means collect. With a pronoun, say pick it up. Invite someone with Would you like to join us? Accept with I’d love to, or decline politely: I’d love to, but I have to work. These patterns use can for possibility: We can visit the lake.

## Try it yourself

Plan a short walk in a familiar park. Name two things you need to take, agree on a meeting time, and invite a friend. Practice accepting and declining.') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('vocabulary', 'Ключевые слова', 'Негізгі сөздер', 'Key words', 'Послушайте слова и проверьте их значения.', 'Сөздерді тыңдап, мағынасын тексеріңіз.', 'Listen to the words and check their meanings.', '{"words":[{"term":"set off","kk":"жолға шығу","ru":"отправляться в путь","example":"We set off at nine."},{"term":"pick up","kk":"алып кету","ru":"забирать","example":"Can you pick me up?"},{"term":"join","kk":"қосылу","ru":"присоединяться","example":"Would you like to join us?"},{"term":"warm jacket","kk":"жылы күрте","ru":"тёплая куртка","example":"I need to take a warm jacket."}]}'::jsonb, '00000000-0000-4000-8000-000000360071', '00000000-0000-4000-8000-000000003607', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('pronunciation', 'Послушайте и произнесите', 'Тыңдаңыз және айтыңыз', 'Listen and speak', 'Послушайте, повторите каждую фразу и запишите свой голос.', 'Тыңдаңыз, әр сөйлемді қайталаңыз да, даусыңызды жазыңыз.', 'Listen, repeat each phrase, and record yourself.', '{"phrases":[{"text":"We need to take water and a warm jacket."},{"text":"Can you pick me up near the station?"},{"text":"I’d love to, but I have to work."}]}'::jsonb, '00000000-0000-4000-8000-000000360072', '00000000-0000-4000-8000-000000003607', 2) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Быстрая проверка', 'Қысқа тексеру', 'Quick check', 'Выберите ответ, подходящий к ситуации.', 'Жағдайға сай жауапты таңдаңыз.', 'Choose the answer that fits the situation.', '{"questions":[{"question":"We plan ___ around the lake.","options":["walk","walking","to walk"],"correct":2},{"question":"Which reply politely declines an invitation?","options":["I’d love to, but I have to work.","Yes, I’d love to.","That sounds great!"],"correct":0},{"question":"Which sentence is correct?","options":["Can you pick up me?","Can you pick me up?","Can you me pick up?"],"correct":1}]}'::jsonb, '00000000-0000-4000-8000-000000360073', '00000000-0000-4000-8000-000000003607', 3) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003608', '00000000-0000-4000-8000-000000000600', 8, 30, '8.4 Повторение и практика', '8.4 Қайталау және қолдану', '8.4 Review and use it', 'Сравните места на природе, спланируйте отдых, пригласите друга и опишите памятный день.', 'Табиғаттағы орындарды салыстырып, демалыс жоспарын құрыңыз, досыңызды шақырыңыз және есте қалған күнді сипаттаңыз.', 'Compare outdoor places, plan a day outside, invite a friend, and describe a memorable day.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003608', '', '## Языковая подсказка

- Для сравнения двух предметов используйте сравнительную степень + than: colder than. К коротким прилагательным часто добавляют -er: big → bigger, busy → busier. С длинными используйте more: more beautiful than. Исключения: good → better, bad → worse. Не соединяйте more и -er: bigger, не more bigger.
- Чтобы выделить один предмет из группы, используйте the + превосходную степень: the coldest day, the most beautiful place. Для коротких прилагательных часто используют -est, для длинных — most. Good → the best, bad → the worst. Два предмета: colder than; выбор из трёх и более: the coldest. Действие описывают наречием: walk slowly, drive carefully. Good → well: she swims well.
- После want, need, plan используйте to + начальную форму глагола: We need to take water. Set off означает отправиться в путь, pick up — забрать или поднять. С местоимением: pick it up. Приглашение: Would you like to join us? Согласие: I’d love to. Вежливый отказ: I’d love to, but I have to work. Возможность выражает can: We can visit the lake.

## Прочитайте пример

Last Sunday we visited a lake near Almaty. It was colder than the city, but the sky was clear. We walked slowly along the shore and looked at the mountains. The quietest place was behind the trees. I remember the day because I saw an eagle.

## Попробуйте сами

Напишите о настоящем или вымышленном дне на природе. Укажите место и погоду, сравните два места и опишите одно действие наречием, например slowly или carefully. Объясните, почему день запомнился.', '## Қолданатын тілдік үлгі

- Екі затты салыстыруда салыстырмалы шырай + than қолданылады: colder than. Көптеген қысқа сын есімге -er жалғанады: big → bigger, busy → busier. Ұзын сын есімнің алдына more қойылады: more beautiful than. Ерекше формалар: good → better, bad → worse. More bigger демеңіз: bigger деңіз.
- Бір топтан ерекшелеу үшін the + ең жоғарғы шырай формасын қолданыңыз: the coldest day, the most beautiful place. Қысқа сын есімдерге көбіне -est, ұзындарына most қолданылады. Good → the best, bad → the worst. Екі затқа colder than, үш не одан көптің ішінен таңдауға the coldest қолданыңыз. Әрекетті үстеумен сипаттаңыз: walk slowly, drive carefully. Good → well: she swims well.
- Want, need, plan етістіктерінен кейін to + негізгі етістік қолданыңыз: We need to take water. Set off — сапарға шығу, pick up — алып кету не жинап алу. Есімдікпен pick it up деңіз. Шақыру: Would you like to join us? Келісу: I’d love to. Сыпайы бас тарту: I’d love to, but I have to work. Мүмкіндікті can арқылы айтыңыз: We can visit the lake.

## Үлгіні оқыңыз

Last Sunday we visited a lake near Almaty. It was colder than the city, but the sky was clear. We walked slowly along the shore and looked at the mountains. The quietest place was behind the trees. I remember the day because I saw an eagle.

## Өзіңіз қолданып көріңіз

Табиғатта өткен нақты не ойдан шығарылған күн туралы жазыңыз. Қайда барғаныңызды, ауа райының қандай болғанын айтыңыз. Екі орынды салыстырып, бір әрекетті slowly не carefully сияқты үстеумен сипаттаңыз. Күннің неге есте қалғанын жазыңыз.', '## Language to use

- Use a comparative + than to compare two things: quieter than, colder than. For many short adjectives add -er; double the final consonant in big → bigger; change y in busy → busier. For longer adjectives use more: more beautiful than. Learn good → better and bad → worse. Do not combine more with -er: bigger, not more bigger.
- Use the + superlative to choose one from a group: the coldest day, the most beautiful place. Add -est to many short adjectives; use most with longer ones. Good → the best; bad → the worst. Compare two with colder than; choose one from three or more with the coldest. Describe an action with an adverb: walk slowly, drive carefully. Good changes to well: she swims well.
- After want, need and plan, use to + base verb: We plan to walk. We need to take water. Some verbs have a particle: set off means start a journey; pick up means collect. With a pronoun, say pick it up. Invite someone with Would you like to join us? Accept with I’d love to, or decline politely: I’d love to, but I have to work. These patterns use can for possibility: We can visit the lake.

## Read the example

Last Sunday we visited a lake near Almaty. It was colder than the city, but the sky was clear. We walked slowly along the shore and looked at the mountains. The quietest place was behind the trees. I remember the day because I saw an eagle.

## Try it yourself

Write about a real or imaginary day outdoors. Say where you went and what the weather was like. Compare two places, describe one action with an adverb such as slowly or carefully, and say why the day was memorable.') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Тест по разделу', 'Бөлім бойынша тест', 'Unit check', 'Выберите ответ, подходящий к ситуации.', 'Жағдайға сай жауапты таңдаңыз.', 'Choose the answer that fits the situation.', '{"questions":[{"question":"The mountain path is ___ than the city road.","options":["narrower","narrowest","most narrow"],"correct":0},{"question":"Of these three places, the lake is the ___.","options":["quiet","quietest","quieter"],"correct":1},{"question":"We need ___ warm clothes.","options":["take","taking","to take"],"correct":2},{"question":"Choose a correct invitation.","options":["Would you like to join us?","Would you like join us?","Would you liking to join us?"],"correct":0},{"question":"They crossed the wet path ___.","options":["careful","carefully","more careful"],"correct":1}]}'::jsonb, '00000000-0000-4000-8000-000000360081', '00000000-0000-4000-8000-000000003608', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('writing', 'Письменное задание', 'Жазып көріңіз', 'Put it into writing', 'Напишите о настоящем или вымышленном дне на природе. Укажите место и погоду, сравните два места и опишите одно действие наречием, например slowly или carefully. Объясните, почему день запомнился.', 'Табиғатта өткен нақты не ойдан шығарылған күн туралы жазыңыз. Қайда барғаныңызды, ауа райының қандай болғанын айтыңыз. Екі орынды салыстырып, бір әрекетті slowly не carefully сияқты үстеумен сипаттаңыз. Күннің неге есте қалғанын жазыңыз.', 'Write about a real or imaginary day outdoors. Say where you went and what the weather was like. Compare two places, describe one action with an adverb such as slowly or carefully, and say why the day was memorable.', '{"min_words":20,"max_words":60,"checklist":["Describe the place and weather.","Compare two places and use an adverb of manner.","Explain why the day was memorable."]}'::jsonb, '00000000-0000-4000-8000-000000360082', '00000000-0000-4000-8000-000000003608', 2) on conflict do nothing;
commit;
