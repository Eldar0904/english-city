-- Step 3. Plans, payment details and courses, part 2 of 4.
begin;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003007', '', '## Прочитайте пример

- Nuri: I like outdoor movies. Let’s go to the park on Saturday.
- Dana: Good idea. How about meeting at six?
- Nuri: Perfect. We can get tea first.

## Языковая подсказка

Говорите о предпочтениях с like + существительное или like + глагол на -ing. Предложение можно начать с Let’s + глагол или How about + -ing? Good idea! выражает согласие.

## Попробуйте сами

Предложите два занятия. Объясните, какое нравится больше, и договоритесь о времени.', '## Үлгіні оқыңыз

- Nuri: I like outdoor movies. Let’s go to the park on Saturday.
- Dana: Good idea. How about meeting at six?
- Nuri: Perfect. We can get tea first.

## Қолданатын тілдік үлгі

Ұнайтын іс туралы like + зат есім немесе like + -ing арқылы айтыңыз. Ұсыныс үшін Let’s + етістік немесе How about + -ing? үлгісін қолданыңыз. Good idea! келісуді білдіреді.

## Өзіңіз қолданып көріңіз

Екі іс ұсыныңыз. Біреуін неге таңдайтыныңызды айтып, уақытты келісіңіз.', '## Read the example

- Nuri: I like outdoor movies. Let’s go to the park on Saturday.
- Dana: Good idea. How about meeting at six?
- Nuri: Perfect. We can get tea first.

## Language to use

Use like + noun or like + verb-ing to talk about what you enjoy. Use Let’s + base verb or How about + -ing? to make a suggestion. Good idea! accepts it; How about Monday instead? offers a change.

## Try it yourself

Suggest two activities. Say why you prefer one and agree on a time.') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('vocabulary', 'Ключевые слова', 'Негізгі сөздер', 'Key words', 'Послушайте слова и проверьте их значения.', 'Сөздерді тыңдап, мағынасын тексеріңіз.', 'Listen to the words and check their meanings.', '{"words":[{"term":"outdoor movie","kk":"ашық аспан астындағы кино","ru":"кино под открытым небом","example":"There’s an outdoor movie on Saturday."},{"term":"instead","kk":"оның орнына","ru":"вместо этого","example":"Let’s meet at six instead."},{"term":"plan","kk":"жоспар","ru":"план","example":"We have a plan for Saturday."},{"term":"good idea","kk":"жақсы ой","ru":"хорошая идея","example":"A trip to the park is a good idea."}]}'::jsonb, '00000000-0000-4000-8000-000000300071', '00000000-0000-4000-8000-000000003007', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('pronunciation', 'Послушайте и произнесите', 'Тыңдаңыз және айтыңыз', 'Listen and speak', 'Послушайте, повторите каждую фразу и запишите свой голос.', 'Тыңдаңыз, әр сөйлемді қайталаңыз да, даусыңызды жазыңыз.', 'Listen, repeat each phrase, and record yourself.', '{"phrases":[{"text":"Let’s go to the park on Saturday."},{"text":"How about meeting at six?"}]}'::jsonb, '00000000-0000-4000-8000-000000300072', '00000000-0000-4000-8000-000000003007', 2) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Быстрая проверка', 'Қысқа тексеру', 'Quick check', 'Выберите ответ, подходящий к ситуации.', 'Жағдайға сай жауапты таңдаңыз.', 'Choose the answer that fits the situation.', '{"questions":[{"question":"How about ___ at six?","options":["meet","meeting","meets"],"correct":1},{"question":"Choose the suggestion.","options":["I like films.","The park is open.","Let’s go to the park."],"correct":2},{"question":"Which answer accepts a suggestion?","options":["Good idea!","Last Friday.","No, I am not."],"correct":0}]}'::jsonb, '00000000-0000-4000-8000-000000300073', '00000000-0000-4000-8000-000000003007', 3) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003008', '00000000-0000-4000-8000-000000000500', 9, 30, '2.4 Повторение и практика', '2.4 Қайталау және қолдану', '2.4 Review and use it', 'Опишите распорядок дня и предложите план.', 'Күн тәртібін сипаттап, жоспар ұсыныңыз.', 'Describe a routine and suggest a plan.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003008', '', '## Языковая подсказка

- В утверждениях с he, she или it добавляйте -s или -es к глаголу. После doesn’t используйте начальную форму. С I, you, we и they употребляется don’t.
- Слова частотности обычно стоят перед смысловым глаголом, но после be. С точным временем используйте at, с днями — on, с частями дня — in.
- Говорите о предпочтениях с like + существительное или like + глагол на -ing. Предложение можно начать с Let’s + глагол или How about + -ing? Good idea! выражает согласие.

## Прочитайте пример

First, I have breakfast with my family at nine. Next, I meet a friend in the park. I like taking photos, but I don’t like shopping. Finally, I cook dinner at home.

## Попробуйте сами

Напишите короткий пост об идеальной субботе. Расскажите, что вы делаете сначала, затем и в конце. Добавьте любимое и нелюбимое занятие.', '## Қолданатын тілдік үлгі

- Болымды сөйлемде he, she немесе it есімдігінен кейін етістікке -s не -es қосылады. Болымсыз түрде doesn’t-тен кейін етістік бастапқы қалпында тұрады. I, you, we, they есімдіктерімен don’t қолданылады.
- Жиілікті білдіретін сөздер әдетте негізгі етістіктің алдында, ал be етістігінен кейін тұрады. Сағатпен at, апта күнімен on, күннің мезгілімен in қолданылады.
- Ұнайтын іс туралы like + зат есім немесе like + -ing арқылы айтыңыз. Ұсыныс үшін Let’s + етістік немесе How about + -ing? үлгісін қолданыңыз. Good idea! келісуді білдіреді.

## Үлгіні оқыңыз

First, I have breakfast with my family at nine. Next, I meet a friend in the park. I like taking photos, but I don’t like shopping. Finally, I cook dinner at home.

## Өзіңіз қолданып көріңіз

Өзіңізге ұнайтын сенбі туралы қысқа блог жазбасын жазыңыз. Алдымен, одан кейін және соңында не істейтініңізді айтыңыз. Бір ұнайтын және бір ұнамайтын істі қосыңыз.', '## Language to use

- In positive sentences, add -s or -es with he, she or it. Use doesn’t + the base verb for a negative: He doesn’t take the bus. Use don’t with I, you, we and they.
- Frequency words normally go before an action verb: I usually walk. With be they normally come after it: I’m often busy. Use at for a clock time, on for days and in for parts of the day.
- Use like + noun or like + verb-ing to talk about what you enjoy. Use Let’s + base verb or How about + -ing? to make a suggestion. Good idea! accepts it; How about Monday instead? offers a change.

## Read the example

First, I have breakfast with my family at nine. Next, I meet a friend in the park. I like taking photos, but I don’t like shopping. Finally, I cook dinner at home.

## Try it yourself

Write a short blog post about your ideal Saturday. Tell us what you do first, next and finally. Add one activity you like and one you don’t like.') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Тест по разделу', 'Бөлім бойынша тест', 'Unit check', 'Выберите ответ, подходящий к ситуации.', 'Жағдайға сай жауапты таңдаңыз.', 'Choose the answer that fits the situation.', '{"questions":[{"question":"On weekdays she ___ lunch at noon.","options":["have","has","having"],"correct":1},{"question":"They ___ work on Sundays.","options":["doesn’t","aren’t","don’t"],"correct":2},{"question":"I usually have tea ___ the morning.","options":["in","on","at"],"correct":0},{"question":"What comes after First in a sequence?","options":["Never","Next","At six"],"correct":1},{"question":"Let’s ___ for a walk.","options":["going","goes","go"],"correct":2}]}'::jsonb, '00000000-0000-4000-8000-000000300081', '00000000-0000-4000-8000-000000003008', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('writing', 'Письменное задание', 'Жазып көріңіз', 'Put it into writing', 'Напишите короткий пост об идеальной субботе. Расскажите, что вы делаете сначала, затем и в конце. Добавьте любимое и нелюбимое занятие.', 'Өзіңізге ұнайтын сенбі туралы қысқа блог жазбасын жазыңыз. Алдымен, одан кейін және соңында не істейтініңізді айтыңыз. Бір ұнайтын және бір ұнамайтын істі қосыңыз.', 'Write a short blog post about your ideal Saturday. Tell us what you do first, next and finally. Add one activity you like and one you don’t like.', '{"min_words":20,"max_words":60,"checklist":["Use first, next and finally.","Include one time.","Use like and don’t like."]}'::jsonb, '00000000-0000-4000-8000-000000300082', '00000000-0000-4000-8000-000000003008', 2) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003302', '00000000-0000-4000-8000-000000000500', 10, 20, 'Progress test 2', 'Progress test 2', 'Progress test 2', 'Check the grammar and vocabulary of Unit 2: A day in your life.', 'Check the grammar and vocabulary of Unit 2: A day in your life.', 'Check the grammar and vocabulary of Unit 2: A day in your life.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003302', '', '## О тесте

This test checks the grammar and vocabulary of Unit 2 (A day in your life). There are two parts with 10 questions each.

- Do the test without looking at the lessons.
- Answer every question, then press Check.
- Send your score to your teacher after each part.', '## Тест туралы

This test checks the grammar and vocabulary of Unit 2 (A day in your life). There are two parts with 10 questions each.

- Do the test without looking at the lessons.
- Answer every question, then press Check.
- Send your score to your teacher after each part.', '## About this test

This test checks the grammar and vocabulary of Unit 2 (A day in your life). There are two parts with 10 questions each.

- Do the test without looking at the lessons.
- Answer every question, then press Check.
- Send your score to your teacher after each part.') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Grammar', 'Grammar', 'Grammar', 'Choose the correct answer.', 'Choose the correct answer.', 'Choose the correct answer.', '{"questions":[{"question":"She ___ to work by bus.","options":["goes","go","going"],"correct":0},{"question":"My brother ___ watch TV in the morning.","options":["doesn’t","don’t","isn’t"],"correct":0},{"question":"We ___ live near the school.","options":["don’t","doesn’t","aren’t"],"correct":0},{"question":"He ___ his homework after dinner.","options":["do","dos","does"],"correct":2},{"question":"Choose the correct sentence.","options":["I always am late.","Always I am late.","I am always late."],"correct":2},{"question":"Choose the sentence with the correct word order.","options":["She drinks never coffee.","Never she drinks coffee.","She never drinks coffee."],"correct":2},{"question":"The film starts ___ eight o’clock.","options":["in","on","at"],"correct":2},{"question":"I go swimming ___ Saturdays.","options":["at","on","in"],"correct":1},{"question":"My dad likes ___ in the garden.","options":["working","work","works"],"correct":0},{"question":"How about ___ a pizza tonight?","options":["making","make","makes"],"correct":0}],"report":true}'::jsonb, '00000000-0000-4000-8000-000000303021', '00000000-0000-4000-8000-000000003302', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Vocabulary and useful phrases', 'Vocabulary and useful phrases', 'Vocabulary and useful phrases', 'Choose the correct answer.', 'Choose the correct answer.', 'Choose the correct answer.', '{"questions":[{"question":"I ___ up at seven every day.","options":["have","wake","take"],"correct":1},{"question":"She goes to work ___ bus.","options":["on","by","with"],"correct":1},{"question":"I ___ work at nine and finish at six.","options":["wake","have","start"],"correct":2},{"question":"Which word means “not ever”?","options":["never","usually","sometimes"],"correct":0},{"question":"Which word means “most of the time”?","options":["never","usually","sometimes"],"correct":1},{"question":"We have dinner ___ the evening.","options":["on","in","at"],"correct":1},{"question":"Your friend says: “Let’s go to the cinema.” You agree. What do you say?","options":["No, I’m not.","I’m from Almaty.","Good idea!"],"correct":2},{"question":"Which sentence is a suggestion?","options":["I meet friends at six.","We met at six.","Let’s meet at six."],"correct":2},{"question":"First, I have a shower. ___, I have breakfast. Finally, I go to work.","options":["Never","Next","Instead"],"correct":1},{"question":"I can’t come on Friday. How about Saturday ___?","options":["never","instead","usually"],"correct":1}],"report":true}'::jsonb, '00000000-0000-4000-8000-000000303022', '00000000-0000-4000-8000-000000003302', 2) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003009', '00000000-0000-4000-8000-000000000500', 11, 25, '3.1 Вопросы о работе', '3.1 Жұмыс туралы сұрау', '3.1 Ask about a job', 'Задавайте вопросы о работе с ответом «да» или «нет» в простом настоящем времени.', 'Жұмыс туралы осы шақта «иә» не «жоқ» деп жауап берілетін сұрақтар қойыңыз.', 'Ask and answer simple present yes/no questions about jobs.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003009', '', '## Прочитайте пример

- Do you work in a hospital? — No, I don’t.
- Do you use a camera at work? — Yes, I do.
- Does your sister work with you? — No, she doesn’t.

## Языковая подсказка

Начинайте вопрос с do для I, you, we, they и с does для he, she, it. Основной глагол остаётся в начальной форме. Краткий ответ: Yes, I do или No, she doesn’t.

## Попробуйте сами

Выберите профессию и составьте три общих вопроса, по которым её можно угадать.', '## Үлгіні оқыңыз

- Do you work in a hospital? — No, I don’t.
- Do you use a camera at work? — Yes, I do.
- Does your sister work with you? — No, she doesn’t.

## Қолданатын тілдік үлгі

I, you, we, they есімдіктерімен сұрақты do, ал he, she, it есімдіктерімен does сөзінен бастаңыз. Негізгі етістік бастапқы қалпында қалады. Қысқа жауап: Yes, I do немесе No, she doesn’t.

## Өзіңіз қолданып көріңіз

Мамандық таңдаңыз. Біреу оны таба алуы үшін «иә» не «жоқ» деп жауап берілетін үш сұрақ құрастырыңыз.', '## Read the example

- Do you work in a hospital? — No, I don’t.
- Do you use a camera at work? — Yes, I do.
- Does your sister work with you? — No, she doesn’t.

## Language to use

Start yes/no questions with do for I, you, we or they, and does for he, she or it. Keep the main verb in its base form. Answer with Yes, I do or No, she doesn’t.

## Try it yourself

Choose a job and write three yes/no questions that would help someone guess it.') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('vocabulary', 'Ключевые слова', 'Негізгі сөздер', 'Key words', 'Послушайте слова и проверьте их значения.', 'Сөздерді тыңдап, мағынасын тексеріңіз.', 'Listen to the words and check their meanings.', '{"words":[{"term":"photographer","kk":"фотограф","ru":"фотограф","example":"A photographer uses a camera."},{"term":"receptionist","kk":"қабылдау бөлімінің қызметкері","ru":"администратор на стойке","example":"The receptionist answers calls."},{"term":"coworker","kk":"әріптес","ru":"коллега","example":"My coworker starts at nine."},{"term":"office","kk":"кеңсе","ru":"офис","example":"I work in an office."}]}'::jsonb, '00000000-0000-4000-8000-000000300091', '00000000-0000-4000-8000-000000003009', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('pronunciation', 'Послушайте и произнесите', 'Тыңдаңыз және айтыңыз', 'Listen and speak', 'Послушайте, повторите каждую фразу и запишите свой голос.', 'Тыңдаңыз, әр сөйлемді қайталаңыз да, даусыңызды жазыңыз.', 'Listen, repeat each phrase, and record yourself.', '{"phrases":[{"text":"Do you work in a hospital?"},{"text":"Does your sister work with you?"}]}'::jsonb, '00000000-0000-4000-8000-000000300092', '00000000-0000-4000-8000-000000003009', 2) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Быстрая проверка', 'Қысқа тексеру', 'Quick check', 'Выберите ответ, подходящий к ситуации.', 'Жағдайға сай жауапты таңдаңыз.', 'Choose the answer that fits the situation.', '{"questions":[{"question":"___ your brother work in an office?","options":["Do","Does","Is"],"correct":1},{"question":"Does she answer calls? — Yes, she ___.","options":["do","is","does"],"correct":2},{"question":"Which question is correct?","options":["Does he use a camera?","Does he uses a camera?","Do he uses a camera?"],"correct":0}]}'::jsonb, '00000000-0000-4000-8000-000000300093', '00000000-0000-4000-8000-000000003009', 3) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003010', '00000000-0000-4000-8000-000000000500', 12, 25, '3.2 Что нужно делать?', '3.2 Не істеу міндетті?', '3.2 What is required?', 'Различайте обязательные и необязательные действия на работе или учёбе.', 'Жұмыстағы не оқудағы міндет пен таңдауды ажыратыңыз.', 'Separate requirements from choices at work or school.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003010', '', '## Прочитайте пример

- On my first day, I have to arrive by nine.
- I don’t have to wear a uniform. Our trainer has to check each computer before class.

## Языковая подсказка

Have to и has to обозначают необходимость. Don’t have to и doesn’t have to говорят, что обязанности нет, но действие разрешено.

## Попробуйте сами

Запишите для нового ученика два требования и одно действие по желанию. Укажите время для каждого требования.', '## Үлгіні оқыңыз

- On my first day, I have to arrive by nine.
- I don’t have to wear a uniform. Our trainer has to check each computer before class.

## Қолданатын тілдік үлгі

Have to және has to әрекеттің міндетті екенін білдіреді. Don’t have to және doesn’t have to әрекеттің міндетті емес екенін білдіреді. Бұл әрекетке тыйым салынғанын білдірмейді.

## Өзіңіз қолданып көріңіз

Жаңа оқушыға екі міндет пен бір еркін таңдау жазыңыз. Әр міндетке уақытын қосыңыз.', '## Read the example

- On my first day, I have to arrive by nine.
- I don’t have to wear a uniform. Our trainer has to check each computer before class.

## Language to use

Have to and has to mean something is required. Don’t have to and doesn’t have to mean there is no requirement. They do not mean the action is forbidden.

## Try it yourself

Write two requirements and one choice for a new student. Add a time expression to each requirement.') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('vocabulary', 'Ключевые слова', 'Негізгі сөздер', 'Key words', 'Послушайте слова и проверьте их значения.', 'Сөздерді тыңдап, мағынасын тексеріңіз.', 'Listen to the words and check their meanings.', '{"words":[{"term":"uniform","kk":"арнайы киім","ru":"форма","example":"You don’t have to wear a uniform."},{"term":"by nine","kk":"сағат тоғыздан кешікпей","ru":"не позднее девяти","example":"Be here by nine."},{"term":"sign in","kk":"келгенін тіркеу","ru":"отметиться","example":"We sign in at the front desk."},{"term":"training","kk":"дайындық","ru":"обучение","example":"The training starts today."}]}'::jsonb, '00000000-0000-4000-8000-000000300101', '00000000-0000-4000-8000-000000003010', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('pronunciation', 'Послушайте и произнесите', 'Тыңдаңыз және айтыңыз', 'Listen and speak', 'Послушайте, повторите каждую фразу и запишите свой голос.', 'Тыңдаңыз, әр сөйлемді қайталаңыз да, даусыңызды жазыңыз.', 'Listen, repeat each phrase, and record yourself.', '{"phrases":[{"text":"I have to arrive by nine."},{"text":"I don’t have to wear a uniform."}]}'::jsonb, '00000000-0000-4000-8000-000000300102', '00000000-0000-4000-8000-000000003010', 2) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Быстрая проверка', 'Қысқа тексеру', 'Quick check', 'Выберите ответ, подходящий к ситуации.', 'Жағдайға сай жауапты таңдаңыз.', 'Choose the answer that fits the situation.', '{"questions":[{"question":"The training is optional. You ___ attend.","options":["has to","don’t have to","have to"],"correct":1},{"question":"Our trainer ___ check the computers.","options":["don’t have to","have to","has to"],"correct":2},{"question":"What does arrive by nine mean?","options":["Arrive at nine or earlier.","Arrive after nine.","Arrive nine minutes late."],"correct":0}]}'::jsonb, '00000000-0000-4000-8000-000000300103', '00000000-0000-4000-8000-000000003010', 3) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003011', '00000000-0000-4000-8000-000000000500', 13, 25, '3.3 Звонок о занятиях', '3.3 Курс туралы қоңырау', '3.3 A call about a class', 'Узнайте о курсе и оставьте телефонное сообщение.', 'Курс туралы ақпарат сұрап, телефон арқылы хабар қалдырыңыз.', 'Ask for course information and leave a phone message.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003011', '', '## Прочитайте пример

- Aziz: Hello. When does the evening course start?
- Office: It starts next Tuesday.
- Aziz: Could I leave a message for the teacher? This is Aziz. Please call me about the class.

## Языковая подсказка

When спрашивает о времени, where — о месте, who — о человеке, how much — о цене. Оставьте имя, причину звонка и способ связаться с вами.

## Попробуйте сами

Спросите, когда начнётся занятие и где записаться. Затем оставьте преподавателю короткое сообщение.', '## Үлгіні оқыңыз

- Aziz: Hello. When does the evening course start?
- Office: It starts next Tuesday.
- Aziz: Could I leave a message for the teacher? This is Aziz. Please call me about the class.

## Қолданатын тілдік үлгі

Уақытты when, орынды where, адамды who, бағаны how much арқылы сұраңыз. Хабар қалдырғанда атыңызды, қоңыраудың себебін және байланыс жолын айтыңыз.

## Өзіңіз қолданып көріңіз

Сабақтың қашан басталатынын және қайда тіркелуге болатынын сұраңыз. Содан кейін мұғалімге қысқа хабар қалдырыңыз.', '## Read the example

- Aziz: Hello. When does the evening course start?
- Office: It starts next Tuesday.
- Aziz: Could I leave a message for the teacher? This is Aziz. Please call me about the class.

## Language to use

Use when for time, where for place, who for a person and how much for price. To leave a message, give your name, your reason for calling and a way to contact you.

## Try it yourself

Ask when the class starts and where to register. Then leave a short message for the teacher.') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('vocabulary', 'Ключевые слова', 'Негізгі сөздер', 'Key words', 'Послушайте слова и проверьте их значения.', 'Сөздерді тыңдап, мағынасын тексеріңіз.', 'Listen to the words and check their meanings.', '{"words":[{"term":"enroll","kk":"оқуға тіркелу","ru":"записываться на курс","example":"Where do I enroll?"},{"term":"take a course","kk":"курсқа қатысу","ru":"пройти курс","example":"I want to take a course after work."},{"term":"leave a message","kk":"хабар қалдыру","ru":"оставить сообщение","example":"Can I leave a message?"},{"term":"call back","kk":"кері қоңырау шалу","ru":"перезвонить","example":"Please call me back tomorrow."}]}'::jsonb, '00000000-0000-4000-8000-000000300111', '00000000-0000-4000-8000-000000003011', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('pronunciation', 'Послушайте и произнесите', 'Тыңдаңыз және айтыңыз', 'Listen and speak', 'Послушайте, повторите каждую фразу и запишите свой голос.', 'Тыңдаңыз, әр сөйлемді қайталаңыз да, даусыңызды жазыңыз.', 'Listen, repeat each phrase, and record yourself.', '{"phrases":[{"text":"When does the evening course start?"},{"text":"Could I leave a message for the teacher?"}]}'::jsonb, '00000000-0000-4000-8000-000000300112', '00000000-0000-4000-8000-000000003011', 2) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Быстрая проверка', 'Қысқа тексеру', 'Quick check', 'Выберите ответ, подходящий к ситуации.', 'Жағдайға сай жауапты таңдаңыз.', 'Choose the answer that fits the situation.', '{"questions":[{"question":"___ is the course? — It’s at the library.","options":["When","Where","How much"],"correct":1},{"question":"___ does it cost?","options":["Who","Where","How much"],"correct":2},{"question":"What should you include in a message?","options":["Your name and why you called.","Only the weather.","A list of every course."],"correct":0}]}'::jsonb, '00000000-0000-4000-8000-000000300113', '00000000-0000-4000-8000-000000003011', 3) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003012', '00000000-0000-4000-8000-000000000500', 14, 30, '3.4 Повторение и практика', '3.4 Қайталау және қолдану', '3.4 Review and use it', 'Расспросите о работе или учёбе и оставьте понятное сообщение.', 'Жұмыс не оқу туралы сұхбаттасып, түсінікті хабар қалдырыңыз.', 'Interview someone about work or study and leave a clear message.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003012', '', '## Языковая подсказка

- Начинайте вопрос с do для I, you, we, they и с does для he, she, it. Основной глагол остаётся в начальной форме. Краткий ответ: Yes, I do или No, she doesn’t.
- Have to и has to обозначают необходимость. Don’t have to и doesn’t have to говорят, что обязанности нет, но действие разрешено.
- When спрашивает о времени, where — о месте, who — о человеке, how much — о цене. Оставьте имя, причину звонка и способ связаться с вами.

## Прочитайте пример

Hi Noor! You can try the evening design class. It meets on Tuesdays. You have to bring a laptop, but you don’t have to buy any software. What time do you finish work?

## Попробуйте сами

Ответьте на сообщение на форуме: «Я хочу освоить новый навык после работы». Предложите курс, назовите одно требование и задайте вопрос.', '## Қолданатын тілдік үлгі

- I, you, we, they есімдіктерімен сұрақты do, ал he, she, it есімдіктерімен does сөзінен бастаңыз. Негізгі етістік бастапқы қалпында қалады. Қысқа жауап: Yes, I do немесе No, she doesn’t.
- Have to және has to әрекеттің міндетті екенін білдіреді. Don’t have to және doesn’t have to әрекеттің міндетті емес екенін білдіреді. Бұл әрекетке тыйым салынғанын білдірмейді.
- Уақытты when, орынды where, адамды who, бағаны how much арқылы сұраңыз. Хабар қалдырғанда атыңызды, қоңыраудың себебін және байланыс жолын айтыңыз.

## Үлгіні оқыңыз

Hi Noor! You can try the evening design class. It meets on Tuesdays. You have to bring a laptop, but you don’t have to buy any software. What time do you finish work?

## Өзіңіз қолданып көріңіз

«Жұмыстан кейін жаңа дағды үйренгім келеді» деген форум жазбасына жауап жазыңыз. Бір курс ұсыныңыз, бір талабын айтыңыз және бір сұрақ қойыңыз.', '## Language to use

- Start yes/no questions with do for I, you, we or they, and does for he, she or it. Keep the main verb in its base form. Answer with Yes, I do or No, she doesn’t.
- Have to and has to mean something is required. Don’t have to and doesn’t have to mean there is no requirement. They do not mean the action is forbidden.
- Use when for time, where for place, who for a person and how much for price. To leave a message, give your name, your reason for calling and a way to contact you.

## Read the example

Hi Noor! You can try the evening design class. It meets on Tuesdays. You have to bring a laptop, but you don’t have to buy any software. What time do you finish work?

## Try it yourself

Write a reply to a forum post: ‘I want to learn a new skill after work.’ Suggest a practical course, mention one requirement and ask a question.') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Тест по разделу', 'Бөлім бойынша тест', 'Unit check', 'Выберите ответ, подходящий к ситуации.', 'Жағдайға сай жауапты таңдаңыз.', 'Choose the answer that fits the situation.', '{"questions":[{"question":"___ she work on Fridays?","options":["Does","Do","Is"],"correct":0},{"question":"She doesn’t ___ a laptop at work.","options":["uses","use","using"],"correct":1},{"question":"You ___ pay today. You can pay next week.","options":["has to","are","don’t have to"],"correct":2},{"question":"___ does the course start? — On Monday.","options":["When","Who","Where"],"correct":0},{"question":"Which is a request to leave a message?","options":["I leave for work at seven.","Could I leave a message?","Is this message old?"],"correct":1}]}'::jsonb, '00000000-0000-4000-8000-000000300121', '00000000-0000-4000-8000-000000003012', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('writing', 'Письменное задание', 'Жазып көріңіз', 'Put it into writing', 'Ответьте на сообщение на форуме: «Я хочу освоить новый навык после работы». Предложите курс, назовите одно требование и задайте вопрос.', '«Жұмыстан кейін жаңа дағды үйренгім келеді» деген форум жазбасына жауап жазыңыз. Бір курс ұсыныңыз, бір талабын айтыңыз және бір сұрақ қойыңыз.', 'Write a reply to a forum post: ‘I want to learn a new skill after work.’ Suggest a practical course, mention one requirement and ask a question.', '{"min_words":20,"max_words":60,"checklist":["Suggest a course.","Use have to or don’t have to.","End the question with a question mark."]}'::jsonb, '00000000-0000-4000-8000-000000300122', '00000000-0000-4000-8000-000000003012', 2) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003303', '00000000-0000-4000-8000-000000000500', 15, 20, 'Progress test 3', 'Progress test 3', 'Progress test 3', 'Check the grammar and vocabulary of Unit 3: Work and study.', 'Check the grammar and vocabulary of Unit 3: Work and study.', 'Check the grammar and vocabulary of Unit 3: Work and study.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003303', '', '## О тесте

This test checks the grammar and vocabulary of Unit 3 (Work and study). There are two parts with 10 questions each.

- Do the test without looking at the lessons.
- Answer every question, then press Check.
- Send your score to your teacher after each part.', '## Тест туралы

This test checks the grammar and vocabulary of Unit 3 (Work and study). There are two parts with 10 questions each.

- Do the test without looking at the lessons.
- Answer every question, then press Check.
- Send your score to your teacher after each part.', '## About this test

This test checks the grammar and vocabulary of Unit 3 (Work and study). There are two parts with 10 questions each.

- Do the test without looking at the lessons.
- Answer every question, then press Check.
- Send your score to your teacher after each part.') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Grammar', 'Grammar', 'Grammar', 'Choose the correct answer.', 'Choose the correct answer.', 'Choose the correct answer.', '{"questions":[{"question":"___ you work at the weekend?","options":["Does","Do","Are"],"correct":1},{"question":"___ your sister work in a bank?","options":["Does","Do","Is"],"correct":0},{"question":"Does he use a computer at work? — Yes, he ___.","options":["is","do","does"],"correct":2},{"question":"Do they have lunch at work? — No, they ___.","options":["doesn’t","aren’t","don’t"],"correct":2},{"question":"Which question is correct?","options":["Where does she works?","Where she works?","Where does she work?"],"correct":2},{"question":"Nurses sometimes ___ work at night.","options":["has to","have to","having to"],"correct":1},{"question":"My boss ___ start work at eight.","options":["have to","has to","have"],"correct":1},{"question":"It’s a free class. You ___ pay.","options":["don’t have to","have to","has to"],"correct":0},{"question":"___ is your teacher? — Mr Bekov.","options":["Where","When","Who"],"correct":2},{"question":"___ does the course cost? — 20,000 tenge.","options":["How many","How much","What time"],"correct":1}],"report":true}'::jsonb, '00000000-0000-4000-8000-000000303031', '00000000-0000-4000-8000-000000003303', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Vocabulary and useful phrases', 'Vocabulary and useful phrases', 'Vocabulary and useful phrases', 'Choose the correct answer.', 'Choose the correct answer.', 'Choose the correct answer.', '{"questions":[{"question":"A ___ takes photos for a job.","options":["receptionist","photographer","doctor"],"correct":1},{"question":"A ___ answers the phone and helps visitors at a hotel.","options":["photographer","receptionist","farmer"],"correct":1},{"question":"The people you work with are your ___.","options":["classmates","cousins","coworkers"],"correct":2},{"question":"I want to ___ a course in design.","options":["give","put","take"],"correct":2},{"question":"To join the course, you have to ___ online.","options":["return","enroll","cross"],"correct":1},{"question":"I’m busy now. Please ___ me back after six.","options":["call","take","leave"],"correct":0},{"question":"She isn’t here right now. Can I take a ___?","options":["message","course","class"],"correct":0},{"question":"Be at the office ___ nine. Don’t be late!","options":["by","in","on"],"correct":0},{"question":"On the phone, which question is polite?","options":["I speak teacher?","Could I speak to the teacher, please?","Teacher me, please?"],"correct":1},{"question":"You don’t have to wear a ___ at our school. Wear your own clothes.","options":["uniform","office","training"],"correct":0}],"report":true}'::jsonb, '00000000-0000-4000-8000-000000303032', '00000000-0000-4000-8000-000000003303', 2) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003321', '00000000-0000-4000-8000-000000000500', 16, 45, 'Skills test · Units 1–3', 'Skills test · Units 1–3', 'Skills test · Units 1–3', 'Reading, listening and writing practice for Units 1–3.', 'Reading, listening and writing practice for Units 1–3.', 'Reading, listening and writing practice for Units 1–3.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003321', '', '## О тесте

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
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Reading', 'Reading', 'Reading', 'Read Madina’s blog post and choose the correct answers.', 'Read Madina’s blog post and choose the correct answers.', 'Read Madina’s blog post and choose the correct answers.', '{"questions":[{"question":"Where does Madina live now?","options":["In Pavlodar","In Astana","In Ireland"],"correct":1},{"question":"Who is older?","options":["Madina","Gulnara","They are the same age."],"correct":0},{"question":"What time does Madina get up?","options":["At 7:00","At 5:30","At 4:00"],"correct":1},{"question":"Where does she have breakfast?","options":["At home","At her English class","At the hotel"],"correct":2},{"question":"Which sentence is true?","options":["She has to wear a uniform.","She has to work at weekends.","She doesn’t have to wear a uniform."],"correct":0},{"question":"What does she usually do at the weekend?","options":["She stays at home.","She meets friends or visits her parents.","She goes to an English class."],"correct":1}],"passage":"## A day in my life\nHi! I’m Madina and I’m 26. I’m from Pavlodar, but I live in Astana now with my sister, Gulnara. She’s a student. She’s tall and has long straight hair. People often think we’re twins, but I’m two years older!\n\nI’m a receptionist at a big hotel in the city centre. I start work at seven, so I get up at half past five. I don’t have breakfast at home. I have coffee and a sandwich at the hotel. I answer the phone, help guests and give them information about the city. I have to wear a uniform, but I don’t have to work at weekends.\n\nI finish work at four. On Mondays and Wednesdays I go to an English class. My teacher, Mr Collins, is from Ireland. He’s very funny! At the weekend I usually meet friends or visit my parents in Pavlodar. I never stay at home on Saturday!","report":true}'::jsonb, '00000000-0000-4000-8000-000000303211', '00000000-0000-4000-8000-000000003321', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Listening', 'Listening', 'Listening', 'Listen to Timur calling a language school and choose the correct answers.', 'Listen to Timur calling a language school and choose the correct answers.', 'Listen to Timur calling a language school and choose the correct answers.', '{"questions":[{"question":"Which days are the classes?","options":["Mondays and Wednesdays","Tuesdays and Thursdays","Saturdays and Sundays"],"correct":1},{"question":"What time do the classes finish?","options":["At 6:30","At 7:30","At 8:00"],"correct":2},{"question":"How much is the course?","options":["30,000 tenge a month","13,000 tenge a month","30,000 tenge a week"],"correct":0},{"question":"What does Timur have to do before the first class?","options":["Buy a book","Call the teacher","Do a short test"],"correct":2},{"question":"Where is the school?","options":["Opposite a bank","Next to a bookshop","Next to a hotel"],"correct":1},{"question":"Who is going to call Timur?","options":["Ms Davis","The receptionist","Mr Collins"],"correct":0}],"audio":"/audio/tests/skills-1-3.mp3","script":"Receptionist: Good morning, City Language School. Can I help you?\nTimur: Hello. I’d like some information about your evening classes, please.\nReceptionist: Of course. We have English classes on Tuesdays and Thursdays.\nTimur: What time do they start?\nReceptionist: At half past six, and they finish at eight.\nTimur: And how much does the course cost?\nReceptionist: It’s thirty thousand tenge a month.\nTimur: Do I have to buy a book?\nReceptionist: No, you don’t. The book is free. But you have to do a short test before the first class.\nTimur: OK. Where is the school?\nReceptionist: We’re on Abai Street, next to the big bookshop.\nTimur: Great. Can I leave my name? It’s Timur Akhmetov.\nReceptionist: Thank you, Timur. Our teacher, Ms Davis, can call you back this afternoon.\nTimur: Perfect. Thanks very much. Goodbye.","report":true}'::jsonb, '00000000-0000-4000-8000-000000303212', '00000000-0000-4000-8000-000000003321', 2) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('writing', 'Письмо', 'Жазылым', 'Writing', 'Write an email to a new classmate. Say where you are from, describe someone in your family, and say what you do (your job or your studies) and what you do on a typical day. Ask two questions. Write 60–100 words.', 'Write an email to a new classmate. Say where you are from, describe someone in your family, and say what you do (your job or your studies) and what you do on a typical day. Ask two questions. Write 60–100 words.', 'Write an email to a new classmate. Say where you are from, describe someone in your family, and say what you do (your job or your studies) and what you do on a typical day. Ask two questions. Write 60–100 words.', '{"min_words":60,"max_words":100,"checklist":["Say where you are from.","Describe a person with is and has.","Describe your day in the present simple.","Ask two questions."]}'::jsonb, '00000000-0000-4000-8000-000000303213', '00000000-0000-4000-8000-000000003321', 3) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003013', '00000000-0000-4000-8000-000000000500', 17, 45, '4.1 What do you do?', '4.1 What do you do?', '4.1 What do you do?', 'Name jobs and talk about what people do at work with the present simple.', 'Name jobs and talk about what people do at work with the present simple.', 'Name jobs and talk about what people do at work with the present simple.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003013', '', '## Warm-up

Answer the questions with a partner or think about them.

- What do people in your family do?
- What is your dream job? Why?

## Прочитайте пример

- What does your sister do? — She''s a journalist. She writes for a news website.
- Does your father work in an office? — No, he doesn''t. He''s a mechanic. He works with cars.
- I don''t wear a uniform at work, but my husband does. He''s a police officer.

## Языковая подсказка

Use the present simple for jobs and work routines. With he, she and it, add -s to the verb: She works in a hospital. He flies all over the world (fly → flies). Negative: don''t / doesn''t + base verb: I don''t work at the weekend. My brother doesn''t wear a uniform. Questions: Do you work in an office? — Yes, I do. Does she travel a lot? — No, she doesn''t. To ask about a job, say: What do you do? — I''m a journalist. What does your mother do? — She''s an engineer. Use a or an before a job: a designer, an engineer.

## Попробуйте сами

Think of three people you know. Your classmate asks yes/no questions to guess each person''s job: Does she work in an office? Does he wear a uniform? Does she work with children? Answer only Yes, she does or No, he doesn''t.', '## Warm-up

Answer the questions with a partner or think about them.

- What do people in your family do?
- What is your dream job? Why?

## Үлгіні оқыңыз

- What does your sister do? — She''s a journalist. She writes for a news website.
- Does your father work in an office? — No, he doesn''t. He''s a mechanic. He works with cars.
- I don''t wear a uniform at work, but my husband does. He''s a police officer.

## Қолданатын тілдік үлгі

Use the present simple for jobs and work routines. With he, she and it, add -s to the verb: She works in a hospital. He flies all over the world (fly → flies). Negative: don''t / doesn''t + base verb: I don''t work at the weekend. My brother doesn''t wear a uniform. Questions: Do you work in an office? — Yes, I do. Does she travel a lot? — No, she doesn''t. To ask about a job, say: What do you do? — I''m a journalist. What does your mother do? — She''s an engineer. Use a or an before a job: a designer, an engineer.

## Өзіңіз қолданып көріңіз

Think of three people you know. Your classmate asks yes/no questions to guess each person''s job: Does she work in an office? Does he wear a uniform? Does she work with children? Answer only Yes, she does or No, he doesn''t.', '## Warm-up

Answer the questions with a partner or think about them.

- What do people in your family do?
- What is your dream job? Why?

## Read the example

- What does your sister do? — She''s a journalist. She writes for a news website.
- Does your father work in an office? — No, he doesn''t. He''s a mechanic. He works with cars.
- I don''t wear a uniform at work, but my husband does. He''s a police officer.

## Language to use

Use the present simple for jobs and work routines. With he, she and it, add -s to the verb: She works in a hospital. He flies all over the world (fly → flies). Negative: don''t / doesn''t + base verb: I don''t work at the weekend. My brother doesn''t wear a uniform. Questions: Do you work in an office? — Yes, I do. Does she travel a lot? — No, she doesn''t. To ask about a job, say: What do you do? — I''m a journalist. What does your mother do? — She''s an engineer. Use a or an before a job: a designer, an engineer.

## Try it yourself

Think of three people you know. Your classmate asks yes/no questions to guess each person''s job: Does she work in an office? Does he wear a uniform? Does she work with children? Answer only Yes, she does or No, he doesn''t.') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('vocabulary', 'Ключевые слова', 'Негізгі сөздер', 'Key words', 'Послушайте слова и проверьте их значения.', 'Сөздерді тыңдап, мағынасын тексеріңіз.', 'Listen to the words and check their meanings.', '{"words":[{"term":"doctor","kk":"дәрігер","ru":"врач","example":"The doctor works at the city hospital."},{"term":"nurse","kk":"мейіргер","ru":"медсестра, медбрат","example":"My mother is a nurse."},{"term":"engineer","kk":"инженер","ru":"инженер","example":"He''s an engineer at a big factory."},{"term":"journalist","kk":"журналист","ru":"журналист","example":"The journalist writes for a newspaper."},{"term":"mechanic","kk":"механик, автослесарь","ru":"механик, автослесарь","example":"The mechanic checks my car every year."},{"term":"pilot","kk":"ұшқыш","ru":"пилот, лётчик","example":"A pilot flies planes."},{"term":"hairdresser","kk":"шаштараз","ru":"парикмахер","example":"My hairdresser is very good."},{"term":"designer","kk":"дизайнер","ru":"дизайнер","example":"She''s a designer. She makes websites."},{"term":"shop assistant","kk":"сатушы","ru":"продавец","example":"The shop assistant helps customers."},{"term":"police officer","kk":"полицей","ru":"полицейский","example":"A police officer helps keep people safe."}]}'::jsonb, '00000000-0000-4000-8000-000000300131', '00000000-0000-4000-8000-000000003013', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('pronunciation', 'Послушайте и произнесите', 'Тыңдаңыз және айтыңыз', 'Listen and speak', 'Послушайте, повторите каждую фразу и запишите свой голос.', 'Тыңдаңыз, әр сөйлемді қайталаңыз да, даусыңызды жазыңыз.', 'Listen, repeat each phrase, and record yourself.', '{"phrases":[{"text":"What does your sister do?"},{"text":"She''s a journalist."},{"text":"Does your father work in an office? — No, he doesn''t."}]}'::jsonb, '00000000-0000-4000-8000-000000300132', '00000000-0000-4000-8000-000000003013', 2) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Быстрая проверка', 'Қысқа тексеру', 'Quick check', 'Выберите ответ, подходящий к ситуации.', 'Жағдайға сай жауапты таңдаңыз.', 'Choose the answer that fits the situation.', '{"questions":[{"question":"My brother ___ in a bank.","options":["work","works","working"],"correct":1},{"question":"___ your mother wear a uniform?","options":["Does","Do","Is"],"correct":0},{"question":"They ___ work at the weekend.","options":["doesn''t","aren''t","don''t"],"correct":2},{"question":"A ___ works with cars.","options":["mechanic","journalist","nurse"],"correct":0},{"question":"What does she do? — ___","options":["She''s work in a hospital.","She''s an engineer.","She does an engineer."],"correct":1}]}'::jsonb, '00000000-0000-4000-8000-000000300133', '00000000-0000-4000-8000-000000003013', 3) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003014', '00000000-0000-4000-8000-000000000500', 18, 25, '4.2 A day at work', '4.2 A day at work', '4.2 A day at work', 'Talk about work routines and what you have to and don''t have to do.', 'Talk about work routines and what you have to and don''t have to do.', 'Talk about work routines and what you have to and don''t have to do.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003014', '', '## Прочитайте пример

- Do you have to work long hours? — Yes, I do. I start early in the morning and finish late in the afternoon.
- My sister has a nine-to-five job. She doesn''t have to work at the weekend.
- He''s a pilot, so he has to travel a lot, but he doesn''t have to go to meetings.

## Языковая подсказка

Use have to + base verb when something is necessary: I have to start work at eight. With he, she and it, use has to: She has to wear a uniform. Use don''t have to / doesn''t have to when something isn''t necessary — it''s your choice: We don''t have to work on Saturdays. He doesn''t have to go to meetings. Questions: Do you have to travel a lot? — Yes, I do. / No, I don''t. Does she have to work long hours? Time expressions: early in the morning, late in the afternoon, at midday (12 pm), at midnight (12 am), a nine-to-five job (from 9 am to 5 pm).

## Попробуйте сами

Choose a job, but don''t say what it is. Tell a classmate four things you have to do and two things you don''t have to do. Your classmate guesses the job.', '## Үлгіні оқыңыз

- Do you have to work long hours? — Yes, I do. I start early in the morning and finish late in the afternoon.
- My sister has a nine-to-five job. She doesn''t have to work at the weekend.
- He''s a pilot, so he has to travel a lot, but he doesn''t have to go to meetings.

## Қолданатын тілдік үлгі

Use have to + base verb when something is necessary: I have to start work at eight. With he, she and it, use has to: She has to wear a uniform. Use don''t have to / doesn''t have to when something isn''t necessary — it''s your choice: We don''t have to work on Saturdays. He doesn''t have to go to meetings. Questions: Do you have to travel a lot? — Yes, I do. / No, I don''t. Does she have to work long hours? Time expressions: early in the morning, late in the afternoon, at midday (12 pm), at midnight (12 am), a nine-to-five job (from 9 am to 5 pm).

## Өзіңіз қолданып көріңіз

Choose a job, but don''t say what it is. Tell a classmate four things you have to do and two things you don''t have to do. Your classmate guesses the job.', '## Read the example

- Do you have to work long hours? — Yes, I do. I start early in the morning and finish late in the afternoon.
- My sister has a nine-to-five job. She doesn''t have to work at the weekend.
- He''s a pilot, so he has to travel a lot, but he doesn''t have to go to meetings.

## Language to use

Use have to + base verb when something is necessary: I have to start work at eight. With he, she and it, use has to: She has to wear a uniform. Use don''t have to / doesn''t have to when something isn''t necessary — it''s your choice: We don''t have to work on Saturdays. He doesn''t have to go to meetings. Questions: Do you have to travel a lot? — Yes, I do. / No, I don''t. Does she have to work long hours? Time expressions: early in the morning, late in the afternoon, at midday (12 pm), at midnight (12 am), a nine-to-five job (from 9 am to 5 pm).

## Try it yourself

Choose a job, but don''t say what it is. Tell a classmate four things you have to do and two things you don''t have to do. Your classmate guesses the job.') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('vocabulary', 'Ключевые слова', 'Негізгі сөздер', 'Key words', 'Послушайте слова и проверьте их значения.', 'Сөздерді тыңдап, мағынасын тексеріңіз.', 'Listen to the words and check their meanings.', '{"words":[{"term":"wear a uniform","kk":"форма кию","ru":"носить форму","example":"Nurses have to wear a uniform."},{"term":"work long hours","kk":"ұзақ уақыт жұмыс істеу","ru":"работать допоздна, много часов","example":"Doctors often work long hours."},{"term":"travel a lot","kk":"көп сапарлау","ru":"много путешествовать, ездить","example":"I travel a lot for my job."},{"term":"go to meetings","kk":"жиналыстарға қатысу","ru":"ходить на совещания","example":"My boss goes to meetings every day."},{"term":"work from home","kk":"үйден жұмыс істеу","ru":"работать из дома","example":"I work from home on Fridays."},{"term":"meet new people","kk":"жаңа адамдармен танысу","ru":"знакомиться с новыми людьми","example":"I meet new people every day in my job."},{"term":"nine to five","kk":"тоғыздан беске дейін","ru":"с девяти до пяти","example":"He has a nine-to-five job in a bank."},{"term":"midday","kk":"түс мезгілі (12:00)","ru":"полдень","example":"We have lunch at midday."},{"term":"midnight","kk":"түн ортасы (00:00)","ru":"полночь","example":"The restaurant closes at midnight."},{"term":"early in the morning","kk":"таңертең ерте","ru":"рано утром","example":"Bakers start work early in the morning."}]}'::jsonb, '00000000-0000-4000-8000-000000300141', '00000000-0000-4000-8000-000000003014', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('pronunciation', 'Послушайте и произнесите', 'Тыңдаңыз және айтыңыз', 'Listen and speak', 'Послушайте, повторите каждую фразу и запишите свой голос.', 'Тыңдаңыз, әр сөйлемді қайталаңыз да, даусыңызды жазыңыз.', 'Listen, repeat each phrase, and record yourself.', '{"phrases":[{"text":"Do you have to work long hours?"},{"text":"She doesn''t have to work at the weekend."},{"text":"He has to travel a lot."}]}'::jsonb, '00000000-0000-4000-8000-000000300142', '00000000-0000-4000-8000-000000003014', 2) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Быстрая проверка', 'Қысқа тексеру', 'Quick check', 'Выберите ответ, подходящий к ситуации.', 'Жағдайға сай жауапты таңдаңыз.', 'Choose the answer that fits the situation.', '{"questions":[{"question":"She ___ wear a uniform at work.","options":["have to","has to","haves to"],"correct":1},{"question":"We ___ work on Sundays. The office is closed.","options":["don''t have to","doesn''t have to","not have to"],"correct":0},{"question":"___ he have to go to a lot of meetings?","options":["Do","Is","Does"],"correct":2},{"question":"The restaurant closes at ___. That''s 12 am.","options":["midday","midnight","nine to five"],"correct":1},{"question":"Choose the correct sentence.","options":["You haven''t to come tomorrow.","You don''t have to come tomorrow.","You don''t has to come tomorrow."],"correct":1}]}'::jsonb, '00000000-0000-4000-8000-000000300143', '00000000-0000-4000-8000-000000003014', 3) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003015', '00000000-0000-4000-8000-000000000500', 19, 45, '4.3 Back to school', '4.3 Back to school', '4.3 Back to school', 'Talk about studying and ask questions with question words.', 'Talk about studying and ask questions with question words.', 'Talk about studying and ask questions with question words.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003015', '', '## Back to school

Read about three adults who study. Who studies for fun? Who studies for a new job?

> **Aigerim, 34, Shymkent.** I''m a nurse, and I love my job, but I want to become a doctor. I do a degree course in medicine at the weekends. It''s a very long course — six years! I study every evening after work, and I take a lot of exams. I''m always tired, but I''m happy.

> **Ruslan, 52, Pavlodar.** I''m an engineer. I don''t have to study for my job, but I love languages, so I do a Japanese course on Tuesday and Thursday evenings. We don''t take any exams. Our teacher is from Osaka and the lessons are really fun.

> **Zhanna, 27, Almaty.** I''m a shop assistant, but I don''t want to work in a shop all my life. I want to be a hairdresser. I go to a college near my flat and train to be a hairdresser. The course takes ten months, and at the end I get a qualification. Then I want to open my own salon!

## Прочитайте пример

- What do you study? — I study English and economics. — Why do you study English? — Because I want to work abroad.
- How long does the course take? — Ten months. At the end I get a qualification.
- Where does your brother go to university? — In Almaty. He wants to get a degree in engineering.

## Языковая подсказка

Put the question word first, then do or does, then the person and the base verb: What do you study? Where does she work? When do you have lessons? Why do you want to be a doctor? Who do you study with? How long does the course take? How much does the course cost? What time do you finish? With be, don''t use do: Where is the college? Who is your teacher? Education collocations: do a course, take an exam, get a degree, get a qualification, go to university, study a subject, train to be a nurse.

## Попробуйте сами

Interview a classmate about something they study or want to study. Ask at least five questions with different question words: what, where, when, why, who, how long and how much. Then tell the class one interesting answer.', '## Back to school

Read about three adults who study. Who studies for fun? Who studies for a new job?

> **Aigerim, 34, Shymkent.** I''m a nurse, and I love my job, but I want to become a doctor. I do a degree course in medicine at the weekends. It''s a very long course — six years! I study every evening after work, and I take a lot of exams. I''m always tired, but I''m happy.

> **Ruslan, 52, Pavlodar.** I''m an engineer. I don''t have to study for my job, but I love languages, so I do a Japanese course on Tuesday and Thursday evenings. We don''t take any exams. Our teacher is from Osaka and the lessons are really fun.

> **Zhanna, 27, Almaty.** I''m a shop assistant, but I don''t want to work in a shop all my life. I want to be a hairdresser. I go to a college near my flat and train to be a hairdresser. The course takes ten months, and at the end I get a qualification. Then I want to open my own salon!

## Үлгіні оқыңыз

- What do you study? — I study English and economics. — Why do you study English? — Because I want to work abroad.
- How long does the course take? — Ten months. At the end I get a qualification.
- Where does your brother go to university? — In Almaty. He wants to get a degree in engineering.

## Қолданатын тілдік үлгі

Put the question word first, then do or does, then the person and the base verb: What do you study? Where does she work? When do you have lessons? Why do you want to be a doctor? Who do you study with? How long does the course take? How much does the course cost? What time do you finish? With be, don''t use do: Where is the college? Who is your teacher? Education collocations: do a course, take an exam, get a degree, get a qualification, go to university, study a subject, train to be a nurse.

## Өзіңіз қолданып көріңіз

Interview a classmate about something they study or want to study. Ask at least five questions with different question words: what, where, when, why, who, how long and how much. Then tell the class one interesting answer.', '## Back to school

Read about three adults who study. Who studies for fun? Who studies for a new job?

> **Aigerim, 34, Shymkent.** I''m a nurse, and I love my job, but I want to become a doctor. I do a degree course in medicine at the weekends. It''s a very long course — six years! I study every evening after work, and I take a lot of exams. I''m always tired, but I''m happy.

> **Ruslan, 52, Pavlodar.** I''m an engineer. I don''t have to study for my job, but I love languages, so I do a Japanese course on Tuesday and Thursday evenings. We don''t take any exams. Our teacher is from Osaka and the lessons are really fun.

> **Zhanna, 27, Almaty.** I''m a shop assistant, but I don''t want to work in a shop all my life. I want to be a hairdresser. I go to a college near my flat and train to be a hairdresser. The course takes ten months, and at the end I get a qualification. Then I want to open my own salon!

## Read the example

- What do you study? — I study English and economics. — Why do you study English? — Because I want to work abroad.
- How long does the course take? — Ten months. At the end I get a qualification.
- Where does your brother go to university? — In Almaty. He wants to get a degree in engineering.

## Language to use

Put the question word first, then do or does, then the person and the base verb: What do you study? Where does she work? When do you have lessons? Why do you want to be a doctor? Who do you study with? How long does the course take? How much does the course cost? What time do you finish? With be, don''t use do: Where is the college? Who is your teacher? Education collocations: do a course, take an exam, get a degree, get a qualification, go to university, study a subject, train to be a nurse.

## Try it yourself

Interview a classmate about something they study or want to study. Ask at least five questions with different question words: what, where, when, why, who, how long and how much. Then tell the class one interesting answer.') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('vocabulary', 'Ключевые слова', 'Негізгі сөздер', 'Key words', 'Послушайте слова и проверьте их значения.', 'Сөздерді тыңдап, мағынасын тексеріңіз.', 'Listen to the words and check their meanings.', '{"words":[{"term":"do a course","kk":"курста оқу","ru":"проходить курс","example":"I do a cooking course on Saturdays."},{"term":"take an exam","kk":"емтихан тапсыру","ru":"сдавать экзамен","example":"We take an exam at the end of the year."},{"term":"get a degree","kk":"диплом алу (жоғары білім)","ru":"получить высшее образование, диплом","example":"She wants to get a degree in law."},{"term":"get a qualification","kk":"біліктілік алу","ru":"получить квалификацию","example":"You need a qualification to do this job."},{"term":"go to university","kk":"университетте оқу","ru":"учиться в университете","example":"My cousin goes to university in Astana."},{"term":"study a subject","kk":"пән оқу","ru":"изучать предмет","example":"What subjects do you study?"},{"term":"train to be","kk":"… болуға оқу, дайындалу","ru":"учиться на (профессию)","example":"He wants to train to be a pilot."},{"term":"how long","kk":"қанша уақыт","ru":"сколько времени, как долго","example":"How long does the course take?"}]}'::jsonb, '00000000-0000-4000-8000-000000300151', '00000000-0000-4000-8000-000000003015', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Проверка понимания', 'Мәтінді түсіну', 'Reading check', 'Ответьте на вопросы по статье.', 'Мақала бойынша сұрақтарға жауап беріңіз.', 'Answer the questions about the article.', '{"questions":[{"question":"Why does Aigerim study medicine?","options":["She wants to become a doctor.","She doesn''t like her job.","Her parents are doctors."],"correct":0},{"question":"How long is Aigerim''s course?","options":["Ten months","Six years","Two years"],"correct":1},{"question":"Why does Ruslan do a Japanese course?","options":["He has to for his job.","He wants a new job.","He loves languages."],"correct":2},{"question":"Which sentence about Ruslan''s course is true?","options":["The teacher is from Osaka.","They take a lot of exams.","The lessons are on Mondays."],"correct":0},{"question":"What does Zhanna get at the end of her course?","options":["A degree","A qualification","A new salon"],"correct":1}]}'::jsonb, '00000000-0000-4000-8000-000000300152', '00000000-0000-4000-8000-000000003015', 2) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Быстрая проверка', 'Қысқа тексеру', 'Quick check', 'Выберите ответ, подходящий к ситуации.', 'Жағдайға сай жауапты таңдаңыз.', 'Choose the answer that fits the situation.', '{"questions":[{"question":"___ does the course cost? — 50,000 tenge a month.","options":["How long","How much","What time"],"correct":1},{"question":"Where ___ your sister go to university?","options":["do","is","does"],"correct":2},{"question":"___ do you study with? — With my friend Asel.","options":["Who","Where","What"],"correct":0},{"question":"I want to ___ a degree in economics.","options":["make","get","go"],"correct":1},{"question":"We ___ an exam at the end of the course.","options":["take","make","go"],"correct":0}]}'::jsonb, '00000000-0000-4000-8000-000000300153', '00000000-0000-4000-8000-000000003015', 3) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('pronunciation', 'Послушайте и произнесите', 'Тыңдаңыз және айтыңыз', 'Listen and speak', 'Послушайте, повторите каждую фразу и запишите свой голос.', 'Тыңдаңыз, әр сөйлемді қайталаңыз да, даусыңызды жазыңыз.', 'Listen, repeat each phrase, and record yourself.', '{"phrases":[{"text":"What do you study?"},{"text":"How long does the course take?"},{"text":"Why do you want to be a doctor?"}]}'::jsonb, '00000000-0000-4000-8000-000000300154', '00000000-0000-4000-8000-000000003015', 4) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('writing', 'Письменное задание', 'Жазып көріңіз', 'Put it into writing', 'Write 4–5 sentences about something you study now or want to study. Say what it is, where and when you study it, how long the course takes, and why you study it.', 'Write 4–5 sentences about something you study now or want to study. Say what it is, where and when you study it, how long the course takes, and why you study it.', 'Write 4–5 sentences about something you study now or want to study. Say what it is, where and when you study it, how long the course takes, and why you study it.', '{"min_words":30,"max_words":90,"checklist":["Use two education collocations, such as do a course or take an exam.","Say how long the course takes.","Give a reason with because."]}'::jsonb, '00000000-0000-4000-8000-000000300155', '00000000-0000-4000-8000-000000003015', 5) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003056', '00000000-0000-4000-8000-000000000500', 20, 25, '4.4 First day at work', '4.4 First day at work', '4.4 First day at work', 'Introduce yourself and other people at work, and start a conversation with a new colleague.', 'Introduce yourself and other people at work, and start a conversation with a new colleague.', 'Introduce yourself and other people at work, and start a conversation with a new colleague.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003056', '', '## Прочитайте пример

- Manager: Dana, this is Timur. He''s our new engineer. — Dana: Hi, Timur. Nice to meet you. — Timur: Nice to meet you, too.
- Dana: Which team are you in? — Timur: The design team. I work with Aliya. — Dana: Oh, Aliya is great!
- Dana: Well, my desk is next to the kitchen. Let me know if you need anything. — Timur: Thanks a lot. See you later!

## Языковая подсказка

To introduce another person, say: This is Asel. She''s our new designer. To introduce yourself, say: Hi, I''m Nurlan. I work in the sales department. To answer, say: Nice to meet you. — Nice to meet you, too. To start a conversation, ask easy questions in the present simple: Where are you from? What do you do? Which team are you in? How do you get to work? To offer help, say: Let me know if you need anything. To end the conversation, say: See you later. Have a good day!

## Попробуйте сами

Work in groups of three. It''s your first day at a new company. One person introduces the new colleague to another. Then ask the new colleague three questions about their job and life, and end the conversation politely.', '## Үлгіні оқыңыз

- Manager: Dana, this is Timur. He''s our new engineer. — Dana: Hi, Timur. Nice to meet you. — Timur: Nice to meet you, too.
- Dana: Which team are you in? — Timur: The design team. I work with Aliya. — Dana: Oh, Aliya is great!
- Dana: Well, my desk is next to the kitchen. Let me know if you need anything. — Timur: Thanks a lot. See you later!

## Қолданатын тілдік үлгі

To introduce another person, say: This is Asel. She''s our new designer. To introduce yourself, say: Hi, I''m Nurlan. I work in the sales department. To answer, say: Nice to meet you. — Nice to meet you, too. To start a conversation, ask easy questions in the present simple: Where are you from? What do you do? Which team are you in? How do you get to work? To offer help, say: Let me know if you need anything. To end the conversation, say: See you later. Have a good day!

## Өзіңіз қолданып көріңіз

Work in groups of three. It''s your first day at a new company. One person introduces the new colleague to another. Then ask the new colleague three questions about their job and life, and end the conversation politely.', '## Read the example

- Manager: Dana, this is Timur. He''s our new engineer. — Dana: Hi, Timur. Nice to meet you. — Timur: Nice to meet you, too.
- Dana: Which team are you in? — Timur: The design team. I work with Aliya. — Dana: Oh, Aliya is great!
- Dana: Well, my desk is next to the kitchen. Let me know if you need anything. — Timur: Thanks a lot. See you later!

## Language to use

To introduce another person, say: This is Asel. She''s our new designer. To introduce yourself, say: Hi, I''m Nurlan. I work in the sales department. To answer, say: Nice to meet you. — Nice to meet you, too. To start a conversation, ask easy questions in the present simple: Where are you from? What do you do? Which team are you in? How do you get to work? To offer help, say: Let me know if you need anything. To end the conversation, say: See you later. Have a good day!

## Try it yourself

Work in groups of three. It''s your first day at a new company. One person introduces the new colleague to another. Then ask the new colleague three questions about their job and life, and end the conversation politely.') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('vocabulary', 'Ключевые слова', 'Негізгі сөздер', 'Key words', 'Послушайте слова и проверьте их значения.', 'Сөздерді тыңдап, мағынасын тексеріңіз.', 'Listen to the words and check their meanings.', '{"words":[{"term":"This is …","kk":"Бұл — … (таныстыру)","ru":"Это … (представление)","example":"This is Asel, our new designer."},{"term":"Nice to meet you.","kk":"Танысқаныма қуаныштымын.","ru":"Приятно познакомиться.","example":"Hi, I''m Timur. — Nice to meet you."},{"term":"colleague","kk":"әріптес","ru":"коллега","example":"My colleagues are very friendly."},{"term":"manager","kk":"менеджер, басшы","ru":"менеджер, руководитель","example":"My manager is from Turkey."},{"term":"employee","kk":"қызметкер","ru":"сотрудник, работник","example":"The company has 200 employees."},{"term":"team","kk":"команда, топ","ru":"команда","example":"Which team are you in?"},{"term":"department","kk":"бөлім","ru":"отдел","example":"She works in the sales department."},{"term":"Let me know.","kk":"Маған хабарла.","ru":"Дай(те) мне знать.","example":"Let me know if you need anything."}]}'::jsonb, '00000000-0000-4000-8000-000000300561', '00000000-0000-4000-8000-000000003056', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('pronunciation', 'Послушайте и произнесите', 'Тыңдаңыз және айтыңыз', 'Listen and speak', 'Послушайте, повторите каждую фразу и запишите свой голос.', 'Тыңдаңыз, әр сөйлемді қайталаңыз да, даусыңызды жазыңыз.', 'Listen, repeat each phrase, and record yourself.', '{"phrases":[{"text":"This is Timur. He''s our new engineer."},{"text":"Nice to meet you, too."},{"text":"Let me know if you need anything."}]}'::jsonb, '00000000-0000-4000-8000-000000300562', '00000000-0000-4000-8000-000000003056', 2) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Быстрая проверка', 'Қысқа тексеру', 'Quick check', 'Выберите ответ, подходящий к ситуации.', 'Жағдайға сай жауапты таңдаңыз.', 'Choose the answer that fits the situation.', '{"questions":[{"question":"Your manager introduces a new colleague. What does she say?","options":["This is Asel.","Here Asel is.","She is this Asel."],"correct":0},{"question":"Hi, I''m Timur. — ___","options":["Thanks a lot.","Nice to meet you.","See you later."],"correct":1},{"question":"Which ___ are you in? — The design team.","options":["team","employee","colleague"],"correct":0},{"question":"Let me ___ if you need anything.","options":["know","knowing","to know"],"correct":0}]}'::jsonb, '00000000-0000-4000-8000-000000300563', '00000000-0000-4000-8000-000000003056', 3) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003016', '00000000-0000-4000-8000-000000000500', 21, 30, '4.5 Повторение и практика', '4.5 Қайталау және қолдану', '4.5 Review and use it', 'Talk about jobs and what people do at work, say what you have to and don''t have to do, ask questions about work and study, and meet new colleagues.', 'Talk about jobs and what people do at work, say what you have to and don''t have to do, ask questions about work and study, and meet new colleagues.', 'Talk about jobs and what people do at work, say what you have to and don''t have to do, ask questions about work and study, and meet new colleagues.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003016', '', '## Языковая подсказка

- Use the present simple for jobs and work routines. With he, she and it, add -s to the verb: She works in a hospital. He flies all over the world (fly → flies). Negative: don''t / doesn''t + base verb: I don''t work at the weekend. My brother doesn''t wear a uniform. Questions: Do you work in an office? — Yes, I do. Does she travel a lot? — No, she doesn''t. To ask about a job, say: What do you do? — I''m a journalist. What does your mother do? — She''s an engineer. Use a or an before a job: a designer, an engineer.
- Use have to + base verb when something is necessary: I have to start work at eight. With he, she and it, use has to: She has to wear a uniform. Use don''t have to / doesn''t have to when something isn''t necessary — it''s your choice: We don''t have to work on Saturdays. He doesn''t have to go to meetings. Questions: Do you have to travel a lot? — Yes, I do. / No, I don''t. Does she have to work long hours? Time expressions: early in the morning, late in the afternoon, at midday (12 pm), at midnight (12 am), a nine-to-five job (from 9 am to 5 pm).
- Put the question word first, then do or does, then the person and the base verb: What do you study? Where does she work? When do you have lessons? Why do you want to be a doctor? Who do you study with? How long does the course take? How much does the course cost? What time do you finish? With be, don''t use do: Where is the college? Who is your teacher? Education collocations: do a course, take an exam, get a degree, get a qualification, go to university, study a subject, train to be a nurse.
- To introduce another person, say: This is Asel. She''s our new designer. To introduce yourself, say: Hi, I''m Nurlan. I work in the sales department. To answer, say: Nice to meet you. — Nice to meet you, too. To start a conversation, ask easy questions in the present simple: Where are you from? What do you do? Which team are you in? How do you get to work? To offer help, say: Let me know if you need anything. To end the conversation, say: See you later. Have a good day!

## Прочитайте пример

My aunt Saule is a pilot. She works for an airline in Astana. She doesn''t have a nine-to-five job. Sometimes she starts work early in the morning and sometimes she finishes at midnight. She has to wear a uniform and she has to travel a lot. She doesn''t have to work every weekend. She loves her job because she meets new people every day.

## Попробуйте сами

Write a short profile of a person you know with an interesting job. Say what they do and where they work, what time they start and finish, two things they have to do and one thing they don''t have to do, and what they like about their job.', '## Қолданатын тілдік үлгі

- Use the present simple for jobs and work routines. With he, she and it, add -s to the verb: She works in a hospital. He flies all over the world (fly → flies). Negative: don''t / doesn''t + base verb: I don''t work at the weekend. My brother doesn''t wear a uniform. Questions: Do you work in an office? — Yes, I do. Does she travel a lot? — No, she doesn''t. To ask about a job, say: What do you do? — I''m a journalist. What does your mother do? — She''s an engineer. Use a or an before a job: a designer, an engineer.
- Use have to + base verb when something is necessary: I have to start work at eight. With he, she and it, use has to: She has to wear a uniform. Use don''t have to / doesn''t have to when something isn''t necessary — it''s your choice: We don''t have to work on Saturdays. He doesn''t have to go to meetings. Questions: Do you have to travel a lot? — Yes, I do. / No, I don''t. Does she have to work long hours? Time expressions: early in the morning, late in the afternoon, at midday (12 pm), at midnight (12 am), a nine-to-five job (from 9 am to 5 pm).
- Put the question word first, then do or does, then the person and the base verb: What do you study? Where does she work? When do you have lessons? Why do you want to be a doctor? Who do you study with? How long does the course take? How much does the course cost? What time do you finish? With be, don''t use do: Where is the college? Who is your teacher? Education collocations: do a course, take an exam, get a degree, get a qualification, go to university, study a subject, train to be a nurse.
- To introduce another person, say: This is Asel. She''s our new designer. To introduce yourself, say: Hi, I''m Nurlan. I work in the sales department. To answer, say: Nice to meet you. — Nice to meet you, too. To start a conversation, ask easy questions in the present simple: Where are you from? What do you do? Which team are you in? How do you get to work? To offer help, say: Let me know if you need anything. To end the conversation, say: See you later. Have a good day!

## Үлгіні оқыңыз

My aunt Saule is a pilot. She works for an airline in Astana. She doesn''t have a nine-to-five job. Sometimes she starts work early in the morning and sometimes she finishes at midnight. She has to wear a uniform and she has to travel a lot. She doesn''t have to work every weekend. She loves her job because she meets new people every day.

## Өзіңіз қолданып көріңіз

Write a short profile of a person you know with an interesting job. Say what they do and where they work, what time they start and finish, two things they have to do and one thing they don''t have to do, and what they like about their job.', '## Language to use

- Use the present simple for jobs and work routines. With he, she and it, add -s to the verb: She works in a hospital. He flies all over the world (fly → flies). Negative: don''t / doesn''t + base verb: I don''t work at the weekend. My brother doesn''t wear a uniform. Questions: Do you work in an office? — Yes, I do. Does she travel a lot? — No, she doesn''t. To ask about a job, say: What do you do? — I''m a journalist. What does your mother do? — She''s an engineer. Use a or an before a job: a designer, an engineer.
- Use have to + base verb when something is necessary: I have to start work at eight. With he, she and it, use has to: She has to wear a uniform. Use don''t have to / doesn''t have to when something isn''t necessary — it''s your choice: We don''t have to work on Saturdays. He doesn''t have to go to meetings. Questions: Do you have to travel a lot? — Yes, I do. / No, I don''t. Does she have to work long hours? Time expressions: early in the morning, late in the afternoon, at midday (12 pm), at midnight (12 am), a nine-to-five job (from 9 am to 5 pm).
- Put the question word first, then do or does, then the person and the base verb: What do you study? Where does she work? When do you have lessons? Why do you want to be a doctor? Who do you study with? How long does the course take? How much does the course cost? What time do you finish? With be, don''t use do: Where is the college? Who is your teacher? Education collocations: do a course, take an exam, get a degree, get a qualification, go to university, study a subject, train to be a nurse.
- To introduce another person, say: This is Asel. She''s our new designer. To introduce yourself, say: Hi, I''m Nurlan. I work in the sales department. To answer, say: Nice to meet you. — Nice to meet you, too. To start a conversation, ask easy questions in the present simple: Where are you from? What do you do? Which team are you in? How do you get to work? To offer help, say: Let me know if you need anything. To end the conversation, say: See you later. Have a good day!

## Read the example

My aunt Saule is a pilot. She works for an airline in Astana. She doesn''t have a nine-to-five job. Sometimes she starts work early in the morning and sometimes she finishes at midnight. She has to wear a uniform and she has to travel a lot. She doesn''t have to work every weekend. She loves her job because she meets new people every day.

## Try it yourself

Write a short profile of a person you know with an interesting job. Say what they do and where they work, what time they start and finish, two things they have to do and one thing they don''t have to do, and what they like about their job.') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Тест по разделу', 'Бөлім бойынша тест', 'Unit check', 'Выберите ответ, подходящий к ситуации.', 'Жағдайға сай жауапты таңдаңыз.', 'Choose the answer that fits the situation.', '{"questions":[{"question":"My father ___ in a hospital. He''s a doctor.","options":["work","works","working"],"correct":1},{"question":"___ your sister have to wear a uniform?","options":["Does","Do","Has"],"correct":0},{"question":"I''m lucky. I ___ work at the weekend.","options":["haven''t to","doesn''t have to","don''t have to"],"correct":2},{"question":"How ___ does the course take? — Two years.","options":["long","much","time"],"correct":0},{"question":"She wants to ___ to be a hairdresser.","options":["study","train","take"],"correct":1},{"question":"Your manager says: \"This is Dana.\" What do you say to Dana?","options":["Nice to meet you.","See you later.","Let me know."],"correct":0}]}'::jsonb, '00000000-0000-4000-8000-000000300161', '00000000-0000-4000-8000-000000003016', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('writing', 'Письменное задание', 'Жазып көріңіз', 'Put it into writing', 'Write a short profile of a person you know with an interesting job. Say what they do and where they work, what time they start and finish, two things they have to do and one thing they don''t have to do, and what they like about their job.', 'Write a short profile of a person you know with an interesting job. Say what they do and where they work, what time they start and finish, two things they have to do and one thing they don''t have to do, and what they like about their job.', 'Write a short profile of a person you know with an interesting job. Say what they do and where they work, what time they start and finish, two things they have to do and one thing they don''t have to do, and what they like about their job.', '{"min_words":20,"max_words":60,"checklist":["Use the present simple with he or she (works, doesn''t work).","Use has to and doesn''t have to.","Use two job phrases, such as wear a uniform or travel a lot.","Use a time expression, such as early in the morning."]}'::jsonb, '00000000-0000-4000-8000-000000300162', '00000000-0000-4000-8000-000000003016', 2) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003304', '00000000-0000-4000-8000-000000000500', 22, 20, 'Progress test 4', 'Progress test 4', 'Progress test 4', 'Check the grammar and vocabulary of Unit 4: Work and study.', 'Check the grammar and vocabulary of Unit 4: Work and study.', 'Check the grammar and vocabulary of Unit 4: Work and study.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003304', '', '## О тесте

This test checks the grammar and vocabulary of Unit 4 (Work and study). There are two parts with 10 questions each.

- Do the test without looking at the lessons.
- Answer every question, then press Check.
- Send your score to your teacher after each part.', '## Тест туралы

This test checks the grammar and vocabulary of Unit 4 (Work and study). There are two parts with 10 questions each.

- Do the test without looking at the lessons.
- Answer every question, then press Check.
- Send your score to your teacher after each part.', '## About this test

This test checks the grammar and vocabulary of Unit 4 (Work and study). There are two parts with 10 questions each.

- Do the test without looking at the lessons.
- Answer every question, then press Check.
- Send your score to your teacher after each part.') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Grammar', 'Grammar', 'Grammar', 'Choose the correct answer.', 'Choose the correct answer.', 'Choose the correct answer.', '{"questions":[{"question":"My mother ___ in a school. She''s a teacher.","options":["work","working","works"],"correct":2},{"question":"___ your brother wear a uniform at work?","options":["Do","Does","Is"],"correct":1},{"question":"We ___ work on Fridays. We work from home.","options":["doesn''t","don''t","aren''t"],"correct":1},{"question":"He ___ have an interesting job. He''s bored.","options":["don''t","isn''t","doesn''t"],"correct":2},{"question":"Nurses ___ work at night sometimes.","options":["has to","have to","haves to"],"correct":1},{"question":"She ___ get up early. She starts work at eleven.","options":["don''t have to","hasn''t to","doesn''t have to"],"correct":2},{"question":"___ you have to travel a lot for your job?","options":["Does","Are","Do"],"correct":2},{"question":"___ does your course start? — In September.","options":["When","Who","How much"],"correct":0},{"question":"___ does the course take? — Six months.","options":["How much","What time","How long"],"correct":2},{"question":"___ do you want to be a pilot? — Because I love planes.","options":["Why","Where","Who"],"correct":0}],"report":true}'::jsonb, '00000000-0000-4000-8000-000000303041', '00000000-0000-4000-8000-000000003304', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Vocabulary and useful phrases', 'Vocabulary and useful phrases', 'Vocabulary and useful phrases', 'Choose the correct answer.', 'Choose the correct answer.', 'Choose the correct answer.', '{"questions":[{"question":"A ___ flies planes all over the world.","options":["pilot","mechanic","designer"],"correct":0},{"question":"A ___ writes for a newspaper or a news website.","options":["journalist","nurse","hairdresser"],"correct":0},{"question":"A ___ helps customers in a shop.","options":["police officer","shop assistant","engineer"],"correct":1},{"question":"He works from 9 am to 5 pm. He has a ___ job.","options":["midday","long hours","nine-to-five"],"correct":2},{"question":"I go to bed at ___. That''s 12 am.","options":["midnight","midday","morning"],"correct":0},{"question":"Doctors often work long ___.","options":["times","hours","days"],"correct":1},{"question":"I want to ___ a course in photography.","options":["make","do","get"],"correct":1},{"question":"We ___ an exam at the end of the year.","options":["make","take","go"],"correct":1},{"question":"She wants to ___ a degree in medicine.","options":["get","do","make"],"correct":0},{"question":"Your manager says: “This is Timur, our new engineer.” Choose the best answer.","options":["See you later, Timur.","Nice to meet you, Timur.","Yes, I do."],"correct":1}],"report":true}'::jsonb, '00000000-0000-4000-8000-000000303042', '00000000-0000-4000-8000-000000003304', 2) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003017', '00000000-0000-4000-8000-000000000500', 23, 45, '5.1 Home sweet home', '5.1 Home sweet home', '5.1 Home sweet home', 'Name rooms and furniture, and say what there is in a home and where things are.', 'Name rooms and furniture, and say what there is in a home and where things are.', 'Name rooms and furniture, and say what there is in a home and where things are.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003017', '', '## Warm-up

Answer the questions with a partner or think about them.

- Which room in your home do you like most? Why?
- What is your favourite place in your town or city?

## Прочитайте пример

- Is there a dining room in your flat? — No, there isn''t. We eat in the kitchen.
- There''s a big sofa in the living room, and there are two armchairs next to the window.
- The washing machine is in the bathroom, between the sink and the shower.

## Языковая подсказка

Use there is (there''s) with one thing and there are with two or more: There''s a sofa in the living room. There are two cupboards in the kitchen. Negative: There isn''t a dishwasher. There aren''t any plants. Questions: Is there a shower? — Yes, there is. / No, there isn''t. Are there any chairs? — Yes, there are. / No, there aren''t. Use some in positive sentences and any in negatives and questions with plural nouns. Prepositions of place: in, on, under, behind, next to, near, opposite, between: The lamp is next to the bed. The cat is under the table.

## Попробуйте сами

Describe your kitchen or your living room to a classmate. Say five things that there are, two things that there aren''t, and where three things are. Your classmate draws the room, then you check the picture.', '## Warm-up

Answer the questions with a partner or think about them.

- Which room in your home do you like most? Why?
- What is your favourite place in your town or city?

## Үлгіні оқыңыз

- Is there a dining room in your flat? — No, there isn''t. We eat in the kitchen.
- There''s a big sofa in the living room, and there are two armchairs next to the window.
- The washing machine is in the bathroom, between the sink and the shower.

## Қолданатын тілдік үлгі

Use there is (there''s) with one thing and there are with two or more: There''s a sofa in the living room. There are two cupboards in the kitchen. Negative: There isn''t a dishwasher. There aren''t any plants. Questions: Is there a shower? — Yes, there is. / No, there isn''t. Are there any chairs? — Yes, there are. / No, there aren''t. Use some in positive sentences and any in negatives and questions with plural nouns. Prepositions of place: in, on, under, behind, next to, near, opposite, between: The lamp is next to the bed. The cat is under the table.

## Өзіңіз қолданып көріңіз

Describe your kitchen or your living room to a classmate. Say five things that there are, two things that there aren''t, and where three things are. Your classmate draws the room, then you check the picture.', '## Warm-up

Answer the questions with a partner or think about them.

- Which room in your home do you like most? Why?
- What is your favourite place in your town or city?

## Read the example

- Is there a dining room in your flat? — No, there isn''t. We eat in the kitchen.
- There''s a big sofa in the living room, and there are two armchairs next to the window.
- The washing machine is in the bathroom, between the sink and the shower.

## Language to use

Use there is (there''s) with one thing and there are with two or more: There''s a sofa in the living room. There are two cupboards in the kitchen. Negative: There isn''t a dishwasher. There aren''t any plants. Questions: Is there a shower? — Yes, there is. / No, there isn''t. Are there any chairs? — Yes, there are. / No, there aren''t. Use some in positive sentences and any in negatives and questions with plural nouns. Prepositions of place: in, on, under, behind, next to, near, opposite, between: The lamp is next to the bed. The cat is under the table.

## Try it yourself

Describe your kitchen or your living room to a classmate. Say five things that there are, two things that there aren''t, and where three things are. Your classmate draws the room, then you check the picture.') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('vocabulary', 'Ключевые слова', 'Негізгі сөздер', 'Key words', 'Послушайте слова и проверьте их значения.', 'Сөздерді тыңдап, мағынасын тексеріңіз.', 'Listen to the words and check their meanings.', '{"words":[{"term":"sofa","kk":"диван","ru":"диван","example":"We watch TV on the sofa."},{"term":"armchair","kk":"кресло","ru":"кресло","example":"My grandfather sits in his armchair every evening."},{"term":"cupboard","kk":"шкаф (сөре шкаф)","ru":"шкаф","example":"The cups are in the cupboard."},{"term":"cooker","kk":"плита","ru":"плита","example":"There''s a new cooker in the kitchen."},{"term":"fridge","kk":"тоңазытқыш","ru":"холодильник","example":"Put the milk in the fridge."},{"term":"sink","kk":"раковина","ru":"раковина","example":"The dirty plates are in the sink."},{"term":"washing machine","kk":"кір жуғыш машина","ru":"стиральная машина","example":"The washing machine is very noisy."},{"term":"shower","kk":"душ","ru":"душ","example":"I have a shower every morning."},{"term":"behind","kk":"артында","ru":"за, позади","example":"The bag is behind the door."},{"term":"opposite","kk":"қарсы бетінде","ru":"напротив","example":"The bathroom is opposite the bedroom."}]}'::jsonb, '00000000-0000-4000-8000-000000300171', '00000000-0000-4000-8000-000000003017', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('pronunciation', 'Послушайте и произнесите', 'Тыңдаңыз және айтыңыз', 'Listen and speak', 'Послушайте, повторите каждую фразу и запишите свой голос.', 'Тыңдаңыз, әр сөйлемді қайталаңыз да, даусыңызды жазыңыз.', 'Listen, repeat each phrase, and record yourself.', '{"phrases":[{"text":"Is there a dining room in your flat?"},{"text":"There are two armchairs next to the window."},{"text":"The washing machine is between the sink and the shower."}]}'::jsonb, '00000000-0000-4000-8000-000000300172', '00000000-0000-4000-8000-000000003017', 2) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Быстрая проверка', 'Қысқа тексеру', 'Quick check', 'Выберите ответ, подходящий к ситуации.', 'Жағдайға сай жауапты таңдаңыз.', 'Choose the answer that fits the situation.', '{"questions":[{"question":"___ a lamp next to the bed.","options":["There are","There''s","It''s"],"correct":1},{"question":"Are there ___ chairs in the kitchen?","options":["any","some","a"],"correct":0},{"question":"There ___ any plants in my flat.","options":["isn''t","aren''t","not"],"correct":1},{"question":"You keep milk and cheese cold in the ___.","options":["cooker","sink","fridge"],"correct":2},{"question":"Is there a shower in the bathroom? — Yes, ___.","options":["there is","it is","there are"],"correct":0}]}'::jsonb, '00000000-0000-4000-8000-000000300173', '00000000-0000-4000-8000-000000003017', 3) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003018', '00000000-0000-4000-8000-000000000500', 24, 25, '5.2 Around town', '5.2 Around town', '5.2 Around town', 'Talk about places in a town, and say what people can and can''t do with can for ability.', 'Talk about places in a town, and say what people can and can''t do with can for ability.', 'Talk about places in a town, and say what people can and can''t do with can for ability.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003018', '', '## Прочитайте пример

- Can you swim? — Yes, I can. I go to the swimming pool near the gym on Saturdays.
- My sister can''t cook, so she eats at a restaurant near her office.
- You can borrow books at the library and you can see old photos of the city at the museum.

## Языковая подсказка

Use can + base verb for ability: I can swim. She can speak three languages. Negative: can''t (cannot): He can''t drive. Can is the same for all people, and the next verb has no to: She can cook, not She can to cook or She cans cook. Question: Can you play the guitar? — Yes, I can. / No, I can''t. You can add well or very well: My brother can dance very well. Can also tells us what is possible in a place: You can borrow books at the library.

## Попробуйте сами

Find three things a classmate can do and two things they can''t do: swim, drive, cook, play an instrument, speak another language. Then match each skill to a place in your town: Ali can swim, so he can go to the swimming pool.', '## Үлгіні оқыңыз

- Can you swim? — Yes, I can. I go to the swimming pool near the gym on Saturdays.
- My sister can''t cook, so she eats at a restaurant near her office.
- You can borrow books at the library and you can see old photos of the city at the museum.

## Қолданатын тілдік үлгі

Use can + base verb for ability: I can swim. She can speak three languages. Negative: can''t (cannot): He can''t drive. Can is the same for all people, and the next verb has no to: She can cook, not She can to cook or She cans cook. Question: Can you play the guitar? — Yes, I can. / No, I can''t. You can add well or very well: My brother can dance very well. Can also tells us what is possible in a place: You can borrow books at the library.

## Өзіңіз қолданып көріңіз

Find three things a classmate can do and two things they can''t do: swim, drive, cook, play an instrument, speak another language. Then match each skill to a place in your town: Ali can swim, so he can go to the swimming pool.', '## Read the example

- Can you swim? — Yes, I can. I go to the swimming pool near the gym on Saturdays.
- My sister can''t cook, so she eats at a restaurant near her office.
- You can borrow books at the library and you can see old photos of the city at the museum.

## Language to use

Use can + base verb for ability: I can swim. She can speak three languages. Negative: can''t (cannot): He can''t drive. Can is the same for all people, and the next verb has no to: She can cook, not She can to cook or She cans cook. Question: Can you play the guitar? — Yes, I can. / No, I can''t. You can add well or very well: My brother can dance very well. Can also tells us what is possible in a place: You can borrow books at the library.

## Try it yourself

Find three things a classmate can do and two things they can''t do: swim, drive, cook, play an instrument, speak another language. Then match each skill to a place in your town: Ali can swim, so he can go to the swimming pool.') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('vocabulary', 'Ключевые слова', 'Негізгі сөздер', 'Key words', 'Послушайте слова и проверьте их значения.', 'Сөздерді тыңдап, мағынасын тексеріңіз.', 'Listen to the words and check their meanings.', '{"words":[{"term":"gym","kk":"спортзал","ru":"спортзал","example":"I go to the gym three times a week."},{"term":"library","kk":"кітапхана","ru":"библиотека","example":"You can borrow books at the library."},{"term":"market","kk":"базар","ru":"рынок","example":"We buy fruit at the market."},{"term":"museum","kk":"мұражай","ru":"музей","example":"The museum is closed on Mondays."},{"term":"hospital","kk":"аурухана","ru":"больница","example":"My aunt is a nurse at the hospital."},{"term":"supermarket","kk":"супермаркет","ru":"супермаркет","example":"The supermarket is open until midnight."},{"term":"underground","kk":"метро","ru":"метро","example":"You can take the underground to the city centre."},{"term":"swim","kk":"жүзу","ru":"плавать","example":"Can you swim?"},{"term":"drive","kk":"көлік жүргізу","ru":"водить машину","example":"My mother can drive, but my father can''t."}]}'::jsonb, '00000000-0000-4000-8000-000000300181', '00000000-0000-4000-8000-000000003018', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('pronunciation', 'Послушайте и произнесите', 'Тыңдаңыз және айтыңыз', 'Listen and speak', 'Послушайте, повторите каждую фразу и запишите свой голос.', 'Тыңдаңыз, әр сөйлемді қайталаңыз да, даусыңызды жазыңыз.', 'Listen, repeat each phrase, and record yourself.', '{"phrases":[{"text":"Can you swim? — Yes, I can."},{"text":"My sister can''t cook."},{"text":"You can borrow books at the library."}]}'::jsonb, '00000000-0000-4000-8000-000000300182', '00000000-0000-4000-8000-000000003018', 2) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Быстрая проверка', 'Қысқа тексеру', 'Quick check', 'Выберите ответ, подходящий к ситуации.', 'Жағдайға сай жауапты таңдаңыз.', 'Choose the answer that fits the situation.', '{"questions":[{"question":"She ___ speak English and Turkish.","options":["can","cans","can to"],"correct":0},{"question":"___ you play the piano? — No, I can''t.","options":["Do","Are","Can"],"correct":2},{"question":"My grandfather ___ use a smartphone. He doesn''t understand it.","options":["can","can''t","isn''t"],"correct":1},{"question":"You can borrow books at the ___.","options":["gym","library","hospital"],"correct":1},{"question":"Choose the correct sentence.","options":["He can to drive.","He cans drive.","He can drive."],"correct":2}]}'::jsonb, '00000000-0000-4000-8000-000000300183', '00000000-0000-4000-8000-000000003018', 3) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003019', '00000000-0000-4000-8000-000000000500', 25, 45, '5.3 Make yourself at home', '5.3 Make yourself at home', '5.3 Make yourself at home', 'Give instructions and house rules with imperatives, and describe places with adjectives.', 'Give instructions and house rules with imperatives, and describe places with adjectives.', 'Give instructions and house rules with imperatives, and describe places with adjectives.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003019', '', '## Welcome to our flat

Read Gulnar''s message to the guests in her holiday flat in Almaty. Find two things the guests can''t do.

> **Welcome to our flat!** We hope you love it. The flat is small, but it''s modern and very comfortable, and the view of the mountains from the living room is amazing.

> **In the flat.** The keys for the balcony are in the cupboard next to the fridge. There are clean towels in the bathroom, under the sink. The washing machine is in the kitchen. Please use it in the day, not after 10 pm. It''s very noisy!

> **House rules.** Please take off your shoes at the door. Don''t smoke in the flat or on the balcony. Please don''t move the big armchair. It''s very old and it''s my grandmother''s favourite!

> **Around here.** There''s a great market opposite the building, and the underground station is five minutes away. Don''t eat at the café on the corner. It''s expensive and the food is terrible. Try the little restaurant behind the museum. It''s popular with local people.

> Enjoy your stay! Call me if there''s a problem. Gulnar

## Прочитайте пример

- Please take off your shoes at the door. Don''t use the washing machine after ten.
- The view from the living room is amazing, but the building is old and a bit ugly.
- Don''t eat at that café. The food is terrible. Try the restaurant behind the museum. It''s very popular.

## Языковая подсказка

Use the imperative (the base verb, with no subject) to give instructions and rules: Take off your shoes. Close the window. Add please to be polite: Please sit down. Negative: Don''t + base verb: Don''t smoke. Please don''t move the armchair. Adjectives describe places. They go before a noun or after be, and they don''t change for plurals: a modern kitchen, two modern kitchens, The view is amazing. Positive: amazing, beautiful, interesting, modern, popular. Negative: boring, terrible, ugly. Others: big, small, old, tall, strange.

## Попробуйте сами

Write four house rules for your home or your classroom: two with Please … and two with Don''t …. Then describe your favourite building in your town with three adjectives.', '## Welcome to our flat

Read Gulnar''s message to the guests in her holiday flat in Almaty. Find two things the guests can''t do.

> **Welcome to our flat!** We hope you love it. The flat is small, but it''s modern and very comfortable, and the view of the mountains from the living room is amazing.

> **In the flat.** The keys for the balcony are in the cupboard next to the fridge. There are clean towels in the bathroom, under the sink. The washing machine is in the kitchen. Please use it in the day, not after 10 pm. It''s very noisy!

> **House rules.** Please take off your shoes at the door. Don''t smoke in the flat or on the balcony. Please don''t move the big armchair. It''s very old and it''s my grandmother''s favourite!

> **Around here.** There''s a great market opposite the building, and the underground station is five minutes away. Don''t eat at the café on the corner. It''s expensive and the food is terrible. Try the little restaurant behind the museum. It''s popular with local people.

> Enjoy your stay! Call me if there''s a problem. Gulnar

## Үлгіні оқыңыз

- Please take off your shoes at the door. Don''t use the washing machine after ten.
- The view from the living room is amazing, but the building is old and a bit ugly.
- Don''t eat at that café. The food is terrible. Try the restaurant behind the museum. It''s very popular.

## Қолданатын тілдік үлгі

Use the imperative (the base verb, with no subject) to give instructions and rules: Take off your shoes. Close the window. Add please to be polite: Please sit down. Negative: Don''t + base verb: Don''t smoke. Please don''t move the armchair. Adjectives describe places. They go before a noun or after be, and they don''t change for plurals: a modern kitchen, two modern kitchens, The view is amazing. Positive: amazing, beautiful, interesting, modern, popular. Negative: boring, terrible, ugly. Others: big, small, old, tall, strange.

## Өзіңіз қолданып көріңіз

Write four house rules for your home or your classroom: two with Please … and two with Don''t …. Then describe your favourite building in your town with three adjectives.', '## Welcome to our flat

Read Gulnar''s message to the guests in her holiday flat in Almaty. Find two things the guests can''t do.

> **Welcome to our flat!** We hope you love it. The flat is small, but it''s modern and very comfortable, and the view of the mountains from the living room is amazing.

> **In the flat.** The keys for the balcony are in the cupboard next to the fridge. There are clean towels in the bathroom, under the sink. The washing machine is in the kitchen. Please use it in the day, not after 10 pm. It''s very noisy!

> **House rules.** Please take off your shoes at the door. Don''t smoke in the flat or on the balcony. Please don''t move the big armchair. It''s very old and it''s my grandmother''s favourite!

> **Around here.** There''s a great market opposite the building, and the underground station is five minutes away. Don''t eat at the café on the corner. It''s expensive and the food is terrible. Try the little restaurant behind the museum. It''s popular with local people.

> Enjoy your stay! Call me if there''s a problem. Gulnar

## Read the example

- Please take off your shoes at the door. Don''t use the washing machine after ten.
- The view from the living room is amazing, but the building is old and a bit ugly.
- Don''t eat at that café. The food is terrible. Try the restaurant behind the museum. It''s very popular.

## Language to use

Use the imperative (the base verb, with no subject) to give instructions and rules: Take off your shoes. Close the window. Add please to be polite: Please sit down. Negative: Don''t + base verb: Don''t smoke. Please don''t move the armchair. Adjectives describe places. They go before a noun or after be, and they don''t change for plurals: a modern kitchen, two modern kitchens, The view is amazing. Positive: amazing, beautiful, interesting, modern, popular. Negative: boring, terrible, ugly. Others: big, small, old, tall, strange.

## Try it yourself

Write four house rules for your home or your classroom: two with Please … and two with Don''t …. Then describe your favourite building in your town with three adjectives.') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('vocabulary', 'Ключевые слова', 'Негізгі сөздер', 'Key words', 'Послушайте слова и проверьте их значения.', 'Сөздерді тыңдап, мағынасын тексеріңіз.', 'Listen to the words and check their meanings.', '{"words":[{"term":"amazing","kk":"керемет","ru":"потрясающий","example":"The view of the mountains is amazing."},{"term":"beautiful","kk":"әдемі","ru":"красивый","example":"It''s a beautiful old building."},{"term":"modern","kk":"заманауи","ru":"современный","example":"They live in a modern flat."},{"term":"popular","kk":"танымал","ru":"популярный","example":"This café is popular with students."},{"term":"boring","kk":"іш пыстырарлық","ru":"скучный","example":"The museum is a bit boring."},{"term":"terrible","kk":"өте нашар","ru":"ужасный","example":"The coffee here is terrible."},{"term":"ugly","kk":"ұсқынсыз","ru":"некрасивый, уродливый","example":"I think that tower is ugly."},{"term":"strange","kk":"оғаш, біртүрлі","ru":"странный","example":"It''s a strange building with no windows."},{"term":"take off","kk":"шешу","ru":"снимать (обувь, одежду)","example":"Please take off your shoes."}]}'::jsonb, '00000000-0000-4000-8000-000000300191', '00000000-0000-4000-8000-000000003019', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Проверка понимания', 'Мәтінді түсіну', 'Reading check', 'Ответьте на вопросы по статье.', 'Мақала бойынша сұрақтарға жауап беріңіз.', 'Answer the questions about the article.', '{"questions":[{"question":"What can the guests see from the living room?","options":["The market","The mountains","The museum"],"correct":1},{"question":"Where are the balcony keys?","options":["In the cupboard next to the fridge","Under the sink","On the balcony"],"correct":0},{"question":"When can''t the guests use the washing machine?","options":["In the morning","In the afternoon","After 10 pm"],"correct":2},{"question":"Why can''t the guests move the big armchair?","options":["It''s very heavy.","It''s old and it''s Gulnar''s grandmother''s favourite.","It''s new."],"correct":1},{"question":"What does Gulnar say about the café on the corner?","options":["It''s expensive and the food is terrible.","It''s popular with local people.","It''s behind the museum."],"correct":0}]}'::jsonb, '00000000-0000-4000-8000-000000300192', '00000000-0000-4000-8000-000000003019', 2) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Быстрая проверка', 'Қысқа тексеру', 'Quick check', 'Выберите ответ, подходящий к ситуации.', 'Жағдайға сай жауапты таңдаңыз.', 'Choose the answer that fits the situation.', '{"questions":[{"question":"___ your shoes at the door, please.","options":["Taking off","Take off","To take off"],"correct":1},{"question":"___ smoke in the flat.","options":["Don''t","Not","No"],"correct":0},{"question":"Please ___ quiet in the library.","options":["are","is","be"],"correct":2},{"question":"The food at that café is ___. Don''t eat there!","options":["amazing","popular","terrible"],"correct":2},{"question":"Choose the correct sentence.","options":["They live in two moderns flats.","They live in two modern flats.","They live in two flats moderns."],"correct":1}]}'::jsonb, '00000000-0000-4000-8000-000000300193', '00000000-0000-4000-8000-000000003019', 3) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('pronunciation', 'Послушайте и произнесите', 'Тыңдаңыз және айтыңыз', 'Listen and speak', 'Послушайте, повторите каждую фразу и запишите свой голос.', 'Тыңдаңыз, әр сөйлемді қайталаңыз да, даусыңызды жазыңыз.', 'Listen, repeat each phrase, and record yourself.', '{"phrases":[{"text":"Please take off your shoes at the door."},{"text":"Don''t use the washing machine after ten."},{"text":"The view from the living room is amazing."}]}'::jsonb, '00000000-0000-4000-8000-000000300194', '00000000-0000-4000-8000-000000003019', 4) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('writing', 'Письменное задание', 'Жазып көріңіз', 'Put it into writing', 'Write 4–5 sentences about your favourite place in your town: a café, a park, a museum or a market. Say where it is, describe it with two or three adjectives, and say what you can do there. End with one instruction for a visitor.', 'Write 4–5 sentences about your favourite place in your town: a café, a park, a museum or a market. Say where it is, describe it with two or three adjectives, and say what you can do there. End with one instruction for a visitor.', 'Write 4–5 sentences about your favourite place in your town: a café, a park, a museum or a market. Say where it is, describe it with two or three adjectives, and say what you can do there. End with one instruction for a visitor.', '{"min_words":30,"max_words":90,"checklist":["Use two or three adjectives.","Use can to say what you can do there.","Give one instruction, such as Try … or Don''t …."]}'::jsonb, '00000000-0000-4000-8000-000000300195', '00000000-0000-4000-8000-000000003019', 5) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003055', '00000000-0000-4000-8000-000000000500', 26, 25, '5.4 Can I use your Wi-Fi?', '5.4 Can I use your Wi-Fi?', '5.4 Can I use your Wi-Fi?', 'Ask for permission and make requests politely when you visit someone''s home.', 'Ask for permission and make requests politely when you visit someone''s home.', 'Ask for permission and make requests politely when you visit someone''s home.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003055', '', '## Прочитайте пример

- Can I use your Wi-Fi, please? — Of course. The password is on the fridge.
- Can you show me how the shower works? — Sure. Turn it to the left for hot water.
- Can I put my bag here? — Sorry, not there. Please put it in the cupboard next to the door.

## Языковая подсказка

Ask for permission with Can I + base verb …?: Can I use your Wi-Fi? Can I open the window? Make a request with Can you + base verb …?: Can you show me the bathroom? Can you help me with my bag? To say yes: Of course. Sure, go ahead. Yes, no problem. To say no politely, say sorry and give a reason: Sorry, the Wi-Fi isn''t working today. I''m afraid you can''t. My brother is asleep. Add please at the end to be polite: Can I have a glass of water, please?

## Попробуйте сами

You''re staying at a classmate''s home for the first time. Ask for permission three times and make two requests. Your classmate says yes to three and no to two, with a reason.', '## Үлгіні оқыңыз

- Can I use your Wi-Fi, please? — Of course. The password is on the fridge.
- Can you show me how the shower works? — Sure. Turn it to the left for hot water.
- Can I put my bag here? — Sorry, not there. Please put it in the cupboard next to the door.

## Қолданатын тілдік үлгі

Ask for permission with Can I + base verb …?: Can I use your Wi-Fi? Can I open the window? Make a request with Can you + base verb …?: Can you show me the bathroom? Can you help me with my bag? To say yes: Of course. Sure, go ahead. Yes, no problem. To say no politely, say sorry and give a reason: Sorry, the Wi-Fi isn''t working today. I''m afraid you can''t. My brother is asleep. Add please at the end to be polite: Can I have a glass of water, please?

## Өзіңіз қолданып көріңіз

You''re staying at a classmate''s home for the first time. Ask for permission three times and make two requests. Your classmate says yes to three and no to two, with a reason.', '## Read the example

- Can I use your Wi-Fi, please? — Of course. The password is on the fridge.
- Can you show me how the shower works? — Sure. Turn it to the left for hot water.
- Can I put my bag here? — Sorry, not there. Please put it in the cupboard next to the door.

## Language to use

Ask for permission with Can I + base verb …?: Can I use your Wi-Fi? Can I open the window? Make a request with Can you + base verb …?: Can you show me the bathroom? Can you help me with my bag? To say yes: Of course. Sure, go ahead. Yes, no problem. To say no politely, say sorry and give a reason: Sorry, the Wi-Fi isn''t working today. I''m afraid you can''t. My brother is asleep. Add please at the end to be polite: Can I have a glass of water, please?

## Try it yourself

You''re staying at a classmate''s home for the first time. Ask for permission three times and make two requests. Your classmate says yes to three and no to two, with a reason.') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('vocabulary', 'Ключевые слова', 'Негізгі сөздер', 'Key words', 'Послушайте слова и проверьте их значения.', 'Сөздерді тыңдап, мағынасын тексеріңіз.', 'Listen to the words and check their meanings.', '{"words":[{"term":"Can I …?","kk":"… бола ма? (рұқсат сұрау)","ru":"Можно мне …?","example":"Can I sit here?"},{"term":"Can you …?","kk":"… бере аласыз ба? (өтініш)","ru":"Не могли бы вы …?","example":"Can you close the door, please?"},{"term":"Of course.","kk":"Әрине.","ru":"Конечно.","example":"Can I come in? — Of course."},{"term":"Go ahead.","kk":"Мархабат, жасай беріңіз.","ru":"Пожалуйста, давайте.","example":"Can I use your phone? — Sure, go ahead."},{"term":"I''m afraid …","kk":"Өкінішке қарай …","ru":"Боюсь, что … (к сожалению)","example":"I''m afraid the lift isn''t working."},{"term":"password","kk":"құпия сөз","ru":"пароль","example":"What''s the Wi-Fi password?"},{"term":"towel","kk":"сүлгі","ru":"полотенце","example":"Can I have a towel, please?"},{"term":"guest","kk":"қонақ","ru":"гость","example":"Our guests arrive on Friday."}]}'::jsonb, '00000000-0000-4000-8000-000000300551', '00000000-0000-4000-8000-000000003055', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('pronunciation', 'Послушайте и произнесите', 'Тыңдаңыз және айтыңыз', 'Listen and speak', 'Послушайте, повторите каждую фразу и запишите свой голос.', 'Тыңдаңыз, әр сөйлемді қайталаңыз да, даусыңызды жазыңыз.', 'Listen, repeat each phrase, and record yourself.', '{"phrases":[{"text":"Can I use your Wi-Fi, please?"},{"text":"Can you show me how the shower works?"},{"text":"Sorry, I''m afraid you can''t."}]}'::jsonb, '00000000-0000-4000-8000-000000300552', '00000000-0000-4000-8000-000000003055', 2) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Быстрая проверка', 'Қысқа тексеру', 'Quick check', 'Выберите ответ, подходящий к ситуации.', 'Жағдайға сай жауапты таңдаңыз.', 'Choose the answer that fits the situation.', '{"questions":[{"question":"___ I open the window? It''s very hot.","options":["Do","Can","Am"],"correct":1},{"question":"Can you ___ me with my bag, please?","options":["help","to help","helping"],"correct":0},{"question":"Can I use your phone? — Sure, ___.","options":["go ahead","I can''t","I''m afraid"],"correct":0},{"question":"Which answer says no politely?","options":["No. Don''t.","Of course.","Sorry, I''m afraid the Wi-Fi isn''t working."],"correct":2}]}'::jsonb, '00000000-0000-4000-8000-000000300553', '00000000-0000-4000-8000-000000003055', 3) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003020', '00000000-0000-4000-8000-000000000500', 27, 30, '5.5 Повторение и практика', '5.5 Қайталау және қолдану', '5.5 Review and use it', 'Describe a home and where things are, talk about places in a town and what you can do, give instructions and house rules, and ask for permission.', 'Describe a home and where things are, talk about places in a town and what you can do, give instructions and house rules, and ask for permission.', 'Describe a home and where things are, talk about places in a town and what you can do, give instructions and house rules, and ask for permission.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003020', '', '## Языковая подсказка

- Use there is (there''s) with one thing and there are with two or more: There''s a sofa in the living room. There are two cupboards in the kitchen. Negative: There isn''t a dishwasher. There aren''t any plants. Questions: Is there a shower? — Yes, there is. / No, there isn''t. Are there any chairs? — Yes, there are. / No, there aren''t. Use some in positive sentences and any in negatives and questions with plural nouns. Prepositions of place: in, on, under, behind, next to, near, opposite, between: The lamp is next to the bed. The cat is under the table.
- Use can + base verb for ability: I can swim. She can speak three languages. Negative: can''t (cannot): He can''t drive. Can is the same for all people, and the next verb has no to: She can cook, not She can to cook or She cans cook. Question: Can you play the guitar? — Yes, I can. / No, I can''t. You can add well or very well: My brother can dance very well. Can also tells us what is possible in a place: You can borrow books at the library.
- Use the imperative (the base verb, with no subject) to give instructions and rules: Take off your shoes. Close the window. Add please to be polite: Please sit down. Negative: Don''t + base verb: Don''t smoke. Please don''t move the armchair. Adjectives describe places. They go before a noun or after be, and they don''t change for plurals: a modern kitchen, two modern kitchens, The view is amazing. Positive: amazing, beautiful, interesting, modern, popular. Negative: boring, terrible, ugly. Others: big, small, old, tall, strange.
- Ask for permission with Can I + base verb …?: Can I use your Wi-Fi? Can I open the window? Make a request with Can you + base verb …?: Can you show me the bathroom? Can you help me with my bag? To say yes: Of course. Sure, go ahead. Yes, no problem. To say no politely, say sorry and give a reason: Sorry, the Wi-Fi isn''t working today. I''m afraid you can''t. My brother is asleep. Add please at the end to be polite: Can I have a glass of water, please?

## Прочитайте пример

Hi Timur! Of course you can stay with us. Our flat isn''t big, but it''s comfortable. There are two bedrooms, and your room has a bed, a lamp and a big cupboard. The towels are in the bathroom, under the sink. Please take off your shoes at the door, and don''t play loud music after ten. There''s an amazing market near our building. You can buy fresh bread there in the morning! See you on Friday, Dana

## Попробуйте сами

Write a message to a friend who wants to stay in your home for a weekend. Describe your home and one room in it, say where two things are, give two house rules, and recommend a place near your home.', '## Қолданатын тілдік үлгі

- Use there is (there''s) with one thing and there are with two or more: There''s a sofa in the living room. There are two cupboards in the kitchen. Negative: There isn''t a dishwasher. There aren''t any plants. Questions: Is there a shower? — Yes, there is. / No, there isn''t. Are there any chairs? — Yes, there are. / No, there aren''t. Use some in positive sentences and any in negatives and questions with plural nouns. Prepositions of place: in, on, under, behind, next to, near, opposite, between: The lamp is next to the bed. The cat is under the table.
- Use can + base verb for ability: I can swim. She can speak three languages. Negative: can''t (cannot): He can''t drive. Can is the same for all people, and the next verb has no to: She can cook, not She can to cook or She cans cook. Question: Can you play the guitar? — Yes, I can. / No, I can''t. You can add well or very well: My brother can dance very well. Can also tells us what is possible in a place: You can borrow books at the library.
- Use the imperative (the base verb, with no subject) to give instructions and rules: Take off your shoes. Close the window. Add please to be polite: Please sit down. Negative: Don''t + base verb: Don''t smoke. Please don''t move the armchair. Adjectives describe places. They go before a noun or after be, and they don''t change for plurals: a modern kitchen, two modern kitchens, The view is amazing. Positive: amazing, beautiful, interesting, modern, popular. Negative: boring, terrible, ugly. Others: big, small, old, tall, strange.
- Ask for permission with Can I + base verb …?: Can I use your Wi-Fi? Can I open the window? Make a request with Can you + base verb …?: Can you show me the bathroom? Can you help me with my bag? To say yes: Of course. Sure, go ahead. Yes, no problem. To say no politely, say sorry and give a reason: Sorry, the Wi-Fi isn''t working today. I''m afraid you can''t. My brother is asleep. Add please at the end to be polite: Can I have a glass of water, please?

## Үлгіні оқыңыз

Hi Timur! Of course you can stay with us. Our flat isn''t big, but it''s comfortable. There are two bedrooms, and your room has a bed, a lamp and a big cupboard. The towels are in the bathroom, under the sink. Please take off your shoes at the door, and don''t play loud music after ten. There''s an amazing market near our building. You can buy fresh bread there in the morning! See you on Friday, Dana

## Өзіңіз қолданып көріңіз

Write a message to a friend who wants to stay in your home for a weekend. Describe your home and one room in it, say where two things are, give two house rules, and recommend a place near your home.', '## Language to use

- Use there is (there''s) with one thing and there are with two or more: There''s a sofa in the living room. There are two cupboards in the kitchen. Negative: There isn''t a dishwasher. There aren''t any plants. Questions: Is there a shower? — Yes, there is. / No, there isn''t. Are there any chairs? — Yes, there are. / No, there aren''t. Use some in positive sentences and any in negatives and questions with plural nouns. Prepositions of place: in, on, under, behind, next to, near, opposite, between: The lamp is next to the bed. The cat is under the table.
- Use can + base verb for ability: I can swim. She can speak three languages. Negative: can''t (cannot): He can''t drive. Can is the same for all people, and the next verb has no to: She can cook, not She can to cook or She cans cook. Question: Can you play the guitar? — Yes, I can. / No, I can''t. You can add well or very well: My brother can dance very well. Can also tells us what is possible in a place: You can borrow books at the library.
- Use the imperative (the base verb, with no subject) to give instructions and rules: Take off your shoes. Close the window. Add please to be polite: Please sit down. Negative: Don''t + base verb: Don''t smoke. Please don''t move the armchair. Adjectives describe places. They go before a noun or after be, and they don''t change for plurals: a modern kitchen, two modern kitchens, The view is amazing. Positive: amazing, beautiful, interesting, modern, popular. Negative: boring, terrible, ugly. Others: big, small, old, tall, strange.
- Ask for permission with Can I + base verb …?: Can I use your Wi-Fi? Can I open the window? Make a request with Can you + base verb …?: Can you show me the bathroom? Can you help me with my bag? To say yes: Of course. Sure, go ahead. Yes, no problem. To say no politely, say sorry and give a reason: Sorry, the Wi-Fi isn''t working today. I''m afraid you can''t. My brother is asleep. Add please at the end to be polite: Can I have a glass of water, please?

## Read the example

Hi Timur! Of course you can stay with us. Our flat isn''t big, but it''s comfortable. There are two bedrooms, and your room has a bed, a lamp and a big cupboard. The towels are in the bathroom, under the sink. Please take off your shoes at the door, and don''t play loud music after ten. There''s an amazing market near our building. You can buy fresh bread there in the morning! See you on Friday, Dana

## Try it yourself

Write a message to a friend who wants to stay in your home for a weekend. Describe your home and one room in it, say where two things are, give two house rules, and recommend a place near your home.') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Тест по разделу', 'Бөлім бойынша тест', 'Unit check', 'Выберите ответ, подходящий к ситуации.', 'Жағдайға сай жауапты таңдаңыз.', 'Choose the answer that fits the situation.', '{"questions":[{"question":"___ two bedrooms in our flat.","options":["There''s","There are","It''s"],"correct":1},{"question":"The towels are ___ the sink.","options":["under","between","opposite of"],"correct":0},{"question":"My brother can ___ very well.","options":["to swim","swims","swim"],"correct":2},{"question":"___ eat in the library, please.","options":["Don''t","Not","No"],"correct":0},{"question":"I love this café. It''s ___ with students.","options":["ugly","popular","boring"],"correct":1},{"question":"You want to use your friend''s Wi-Fi. What do you say?","options":["Use your Wi-Fi.","Can you use the Wi-Fi?","Can I use your Wi-Fi, please?"],"correct":2}]}'::jsonb, '00000000-0000-4000-8000-000000300201', '00000000-0000-4000-8000-000000003020', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('writing', 'Письменное задание', 'Жазып көріңіз', 'Put it into writing', 'Write a message to a friend who wants to stay in your home for a weekend. Describe your home and one room in it, say where two things are, give two house rules, and recommend a place near your home.', 'Write a message to a friend who wants to stay in your home for a weekend. Describe your home and one room in it, say where two things are, give two house rules, and recommend a place near your home.', 'Write a message to a friend who wants to stay in your home for a weekend. Describe your home and one room in it, say where two things are, give two house rules, and recommend a place near your home.', '{"min_words":20,"max_words":60,"checklist":["Use there is and there are.","Use two prepositions of place, such as under or next to.","Give two instructions, one with Please … and one with Don''t ….","Describe a place with an adjective, such as amazing or modern."]}'::jsonb, '00000000-0000-4000-8000-000000300202', '00000000-0000-4000-8000-000000003020', 2) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003305', '00000000-0000-4000-8000-000000000500', 28, 20, 'Progress test 5', 'Progress test 5', 'Progress test 5', 'Check the grammar and vocabulary of Unit 5: Places.', 'Check the grammar and vocabulary of Unit 5: Places.', 'Check the grammar and vocabulary of Unit 5: Places.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003305', '', '## О тесте

This test checks the grammar and vocabulary of Unit 5 (Places). There are two parts with 10 questions each.

- Do the test without looking at the lessons.
- Answer every question, then press Check.
- Send your score to your teacher after each part.', '## Тест туралы

This test checks the grammar and vocabulary of Unit 5 (Places). There are two parts with 10 questions each.

- Do the test without looking at the lessons.
- Answer every question, then press Check.
- Send your score to your teacher after each part.', '## About this test

This test checks the grammar and vocabulary of Unit 5 (Places). There are two parts with 10 questions each.

- Do the test without looking at the lessons.
- Answer every question, then press Check.
- Send your score to your teacher after each part.') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Grammar', 'Grammar', 'Grammar', 'Choose the correct answer.', 'Choose the correct answer.', 'Choose the correct answer.', '{"questions":[{"question":"___ a big sofa in the living room.","options":["There''s","There are","It''s"],"correct":0},{"question":"___ there any chairs in the kitchen?","options":["Is","Do","Are"],"correct":2},{"question":"There aren''t ___ plants in my flat.","options":["some","any","a"],"correct":1},{"question":"Is there a garden? — No, there ___.","options":["isn''t","aren''t","is"],"correct":0},{"question":"My sister ___ play the guitar very well.","options":["cans","can to","can"],"correct":2},{"question":"Can your father drive? — Yes, he ___.","options":["does","can","is"],"correct":1},{"question":"I can''t ___ because I''m afraid of water.","options":["to swim","swimming","swim"],"correct":2},{"question":"___ your shoes here, please.","options":["Leaving","Leave","To leave"],"correct":1},{"question":"Please ___ use your phone in the lesson.","options":["don''t","not","doesn''t"],"correct":0},{"question":"Please ___ quiet. The baby is asleep.","options":["is","be","are"],"correct":1}],"report":true}'::jsonb, '00000000-0000-4000-8000-000000303051', '00000000-0000-4000-8000-000000003305', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Vocabulary and useful phrases', 'Vocabulary and useful phrases', 'Vocabulary and useful phrases', 'Choose the correct answer.', 'Choose the correct answer.', 'Choose the correct answer.', '{"questions":[{"question":"We usually cook dinner on the ___.","options":["sofa","shower","cooker"],"correct":2},{"question":"The clean cups are in the ___ above the sink.","options":["fridge","cupboard","armchair"],"correct":1},{"question":"Put your dirty clothes in the ___.","options":["cooker","washing machine","fridge"],"correct":1},{"question":"The bathroom is ___ the bedroom, on the other side of the hall.","options":["opposite","under","on"],"correct":0},{"question":"The cat is ___ the sofa. I can only see its tail!","options":["between","behind","opposite"],"correct":1},{"question":"You can borrow books at the ___.","options":["gym","market","library"],"correct":2},{"question":"I go to the ___ to do exercise after work.","options":["gym","hospital","library"],"correct":0},{"question":"This restaurant is very ___. There are always a lot of people.","options":["ugly","popular","boring"],"correct":1},{"question":"I don''t like that building. It''s ___.","options":["amazing","beautiful","ugly"],"correct":2},{"question":"You''re at a friend''s flat. Choose the polite question.","options":["Give me your shower.","Can I use your shower, please?","Can you use my shower?"],"correct":1}],"report":true}'::jsonb, '00000000-0000-4000-8000-000000303052', '00000000-0000-4000-8000-000000003305', 2) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003021', '00000000-0000-4000-8000-000000000500', 29, 45, '6.1 A night out', '6.1 A night out', '6.1 A night out', 'Talk about places of entertainment and say what you like doing with like, love and hate + -ing.', 'Talk about places of entertainment and say what you like doing with like, love and hate + -ing.', 'Talk about places of entertainment and say what you like doing with like, love and hate + -ing.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003021', '', '## Warm-up

Answer the questions with a partner or think about them.

- What do you like doing in the evening and at the weekend?
- When did you last go to the cinema, a concert or a festival? Was it good?

## Прочитайте пример

- Do you like going to the cinema? — Yes, I love watching films on a big screen.
- My brother enjoys going to rock concerts, but I hate standing for three hours.
- I don''t mind going to exhibitions, but I don''t like looking at old paintings.

## Языковая подсказка

To talk about likes and dislikes, use love, like, enjoy, don''t mind, don''t like or hate + verb-ing: I love going to concerts. She doesn''t like watching horror films. We enjoy dancing. I don''t mind waiting. He hates queuing. You can also use a noun: I love jazz. Questions: Do you like going to the theatre? — Yes, I do. / No, I don''t. Spelling: dance → dancing, swim → swimming, watch → watching.

## Попробуйте сами

Ask a classmate about six places: a cinema, a theatre, a concert, a comedy show, an exhibition and a festival. Do they like going there? Then tell the class one thing you both love doing and one thing you both hate doing.', '## Warm-up

Answer the questions with a partner or think about them.

- What do you like doing in the evening and at the weekend?
- When did you last go to the cinema, a concert or a festival? Was it good?

## Үлгіні оқыңыз

- Do you like going to the cinema? — Yes, I love watching films on a big screen.
- My brother enjoys going to rock concerts, but I hate standing for three hours.
- I don''t mind going to exhibitions, but I don''t like looking at old paintings.

## Қолданатын тілдік үлгі

To talk about likes and dislikes, use love, like, enjoy, don''t mind, don''t like or hate + verb-ing: I love going to concerts. She doesn''t like watching horror films. We enjoy dancing. I don''t mind waiting. He hates queuing. You can also use a noun: I love jazz. Questions: Do you like going to the theatre? — Yes, I do. / No, I don''t. Spelling: dance → dancing, swim → swimming, watch → watching.

## Өзіңіз қолданып көріңіз

Ask a classmate about six places: a cinema, a theatre, a concert, a comedy show, an exhibition and a festival. Do they like going there? Then tell the class one thing you both love doing and one thing you both hate doing.', '## Warm-up

Answer the questions with a partner or think about them.

- What do you like doing in the evening and at the weekend?
- When did you last go to the cinema, a concert or a festival? Was it good?

## Read the example

- Do you like going to the cinema? — Yes, I love watching films on a big screen.
- My brother enjoys going to rock concerts, but I hate standing for three hours.
- I don''t mind going to exhibitions, but I don''t like looking at old paintings.

## Language to use

To talk about likes and dislikes, use love, like, enjoy, don''t mind, don''t like or hate + verb-ing: I love going to concerts. She doesn''t like watching horror films. We enjoy dancing. I don''t mind waiting. He hates queuing. You can also use a noun: I love jazz. Questions: Do you like going to the theatre? — Yes, I do. / No, I don''t. Spelling: dance → dancing, swim → swimming, watch → watching.

## Try it yourself

Ask a classmate about six places: a cinema, a theatre, a concert, a comedy show, an exhibition and a festival. Do they like going there? Then tell the class one thing you both love doing and one thing you both hate doing.') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('vocabulary', 'Ключевые слова', 'Негізгі сөздер', 'Key words', 'Послушайте слова и проверьте их значения.', 'Сөздерді тыңдап, мағынасын тексеріңіз.', 'Listen to the words and check their meanings.', '{"words":[{"term":"cinema","kk":"кинотеатр","ru":"кинотеатр","example":"We went to the cinema on Friday."},{"term":"theatre","kk":"театр","ru":"театр","example":"There''s a new play at the theatre."},{"term":"concert","kk":"концерт","ru":"концерт","example":"The concert starts at eight."},{"term":"comedy show","kk":"комедиялық шоу","ru":"комедийное шоу","example":"The comedy show was very funny."},{"term":"exhibition","kk":"көрме","ru":"выставка","example":"There''s an exhibition of photos at the museum."},{"term":"festival","kk":"фестиваль","ru":"фестиваль","example":"Thousands of people go to the music festival every summer."},{"term":"art gallery","kk":"сурет галереясы","ru":"художественная галерея","example":"The art gallery is free on Sundays."},{"term":"enjoy","kk":"ұнату, рахаттану","ru":"получать удовольствие, любить","example":"I really enjoy dancing."},{"term":"don''t mind","kk":"қарсы емеспін, маған бәрібір","ru":"не против","example":"I don''t mind sitting at the back."}]}'::jsonb, '00000000-0000-4000-8000-000000300211', '00000000-0000-4000-8000-000000003021', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('pronunciation', 'Послушайте и произнесите', 'Тыңдаңыз және айтыңыз', 'Listen and speak', 'Послушайте, повторите каждую фразу и запишите свой голос.', 'Тыңдаңыз, әр сөйлемді қайталаңыз да, даусыңызды жазыңыз.', 'Listen, repeat each phrase, and record yourself.', '{"phrases":[{"text":"Do you like going to the cinema?"},{"text":"I love watching films on a big screen."},{"text":"He hates standing for three hours."}]}'::jsonb, '00000000-0000-4000-8000-000000300212', '00000000-0000-4000-8000-000000003021', 2) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Быстрая проверка', 'Қысқа тексеру', 'Quick check', 'Выберите ответ, подходящий к ситуации.', 'Жағдайға сай жауапты таңдаңыз.', 'Choose the answer that fits the situation.', '{"questions":[{"question":"I love ___ to concerts.","options":["go","going","goes"],"correct":1},{"question":"She ___ like comedy shows. She thinks they''re silly.","options":["doesn''t","don''t","isn''t"],"correct":0},{"question":"Do you enjoy ___ films at home?","options":["watch","watches","watching"],"correct":2},{"question":"You can see paintings and photos at an ___.","options":["concert","exhibition","festival"],"correct":1},{"question":"Choose the correct sentence.","options":["He hate dancing.","He hates dance.","He hates dancing."],"correct":2}]}'::jsonb, '00000000-0000-4000-8000-000000300213', '00000000-0000-4000-8000-000000003021', 3) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003022', '00000000-0000-4000-8000-000000000500', 30, 25, '6.2 Where were you last night?', '6.2 Where were you last night?', '6.2 Where were you last night?', 'Ask and answer about the past with was and were and past time expressions.', 'Ask and answer about the past with was and were and past time expressions.', 'Ask and answer about the past with was and were and past time expressions.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003022', '', '## Прочитайте пример

- Where were you last night? — I was at the theatre with my sister.
- Was the play good? — No, it wasn''t. The actors were great, but the story was boring.
- My parents weren''t at home yesterday. They were at a festival in the mountains.

## Языковая подсказка

The past of be is was (I, he, she, it) and were (you, we, they): The film was great. We were at a concert. Negative: wasn''t / weren''t: The tickets weren''t expensive. Question: Were you at home? — Yes, I was. / No, I wasn''t. Where was the festival? Past time expressions: yesterday, last night, last week, last year, three days ago, two years ago, on Saturday, in 2019, in July. Ago comes after the time: ten minutes ago. For a birthday, say: I was born in 2001. I was born on 5 May.

## Попробуйте сами

Ask a classmate where they were at four different times: last night, yesterday afternoon, last Saturday and two years ago. Then tell the class about one of their answers. Finish with: Where were you born? — I was born in …', '## Үлгіні оқыңыз

- Where were you last night? — I was at the theatre with my sister.
- Was the play good? — No, it wasn''t. The actors were great, but the story was boring.
- My parents weren''t at home yesterday. They were at a festival in the mountains.

## Қолданатын тілдік үлгі

The past of be is was (I, he, she, it) and were (you, we, they): The film was great. We were at a concert. Negative: wasn''t / weren''t: The tickets weren''t expensive. Question: Were you at home? — Yes, I was. / No, I wasn''t. Where was the festival? Past time expressions: yesterday, last night, last week, last year, three days ago, two years ago, on Saturday, in 2019, in July. Ago comes after the time: ten minutes ago. For a birthday, say: I was born in 2001. I was born on 5 May.

## Өзіңіз қолданып көріңіз

Ask a classmate where they were at four different times: last night, yesterday afternoon, last Saturday and two years ago. Then tell the class about one of their answers. Finish with: Where were you born? — I was born in …', '## Read the example

- Where were you last night? — I was at the theatre with my sister.
- Was the play good? — No, it wasn''t. The actors were great, but the story was boring.
- My parents weren''t at home yesterday. They were at a festival in the mountains.

## Language to use

The past of be is was (I, he, she, it) and were (you, we, they): The film was great. We were at a concert. Negative: wasn''t / weren''t: The tickets weren''t expensive. Question: Were you at home? — Yes, I was. / No, I wasn''t. Where was the festival? Past time expressions: yesterday, last night, last week, last year, three days ago, two years ago, on Saturday, in 2019, in July. Ago comes after the time: ten minutes ago. For a birthday, say: I was born in 2001. I was born on 5 May.

## Try it yourself

Ask a classmate where they were at four different times: last night, yesterday afternoon, last Saturday and two years ago. Then tell the class about one of their answers. Finish with: Where were you born? — I was born in …') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('vocabulary', 'Ключевые слова', 'Негізгі сөздер', 'Key words', 'Послушайте слова и проверьте их значения.', 'Сөздерді тыңдап, мағынасын тексеріңіз.', 'Listen to the words and check their meanings.', '{"words":[{"term":"yesterday","kk":"кеше","ru":"вчера","example":"I was at work yesterday."},{"term":"last night","kk":"кеше кешке","ru":"вчера вечером","example":"Where were you last night?"},{"term":"last week","kk":"өткен аптада","ru":"на прошлой неделе","example":"The exhibition was last week."},{"term":"ago","kk":"бұрын (уақыттан кейін)","ru":"назад","example":"I saw her two days ago."},{"term":"in 2019","kk":"2019 жылы","ru":"в 2019 году","example":"We were in London in 2019."},{"term":"on Saturday","kk":"сенбіде","ru":"в субботу","example":"The concert was on Saturday."},{"term":"the day before yesterday","kk":"алдыңғы күні","ru":"позавчера","example":"I was ill the day before yesterday."},{"term":"be born","kk":"дүниеге келу, туылу","ru":"родиться","example":"I was born in Shymkent."}]}'::jsonb, '00000000-0000-4000-8000-000000300221', '00000000-0000-4000-8000-000000003022', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('pronunciation', 'Послушайте и произнесите', 'Тыңдаңыз және айтыңыз', 'Listen and speak', 'Послушайте, повторите каждую фразу и запишите свой голос.', 'Тыңдаңыз, әр сөйлемді қайталаңыз да, даусыңызды жазыңыз.', 'Listen, repeat each phrase, and record yourself.', '{"phrases":[{"text":"Where were you last night?"},{"text":"I was at the theatre with my sister."},{"text":"Was the play good? — No, it wasn''t."}]}'::jsonb, '00000000-0000-4000-8000-000000300222', '00000000-0000-4000-8000-000000003022', 2) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Быстрая проверка', 'Қысқа тексеру', 'Quick check', 'Выберите ответ, подходящий к ситуации.', 'Жағдайға сай жауапты таңдаңыз.', 'Choose the answer that fits the situation.', '{"questions":[{"question":"I ___ at the cinema last night.","options":["were","was","did"],"correct":1},{"question":"___ you at home yesterday? — No, I wasn''t.","options":["Was","Did","Were"],"correct":2},{"question":"The concert ___ very good, so we left early.","options":["wasn''t","weren''t","didn''t"],"correct":0},{"question":"My grandfather was born ___ 1952.","options":["on","in","at"],"correct":1},{"question":"I saw that film three weeks ___.","options":["ago","last","in"],"correct":0}]}'::jsonb, '00000000-0000-4000-8000-000000300223', '00000000-0000-4000-8000-000000003022', 3) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003023', '00000000-0000-4000-8000-000000000500', 31, 45, '6.3 Life stories', '6.3 Life stories', '6.3 Life stories', 'Talk about life events with the past simple, including common irregular verbs.', 'Talk about life events with the past simple, including common irregular verbs.', 'Talk about life events with the past simple, including common irregular verbs.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003023', '', '## A life in music

Read about Madina, a singer from Taraz. What was the big change in her life?

> **The early years.** Madina was born in 1985 in Taraz. Her parents were teachers, and there was always music in their small house. She went to school near the river, and she sang in the school choir every week.

> **A safe job.** After school, Madina went to university in Almaty and studied economics. Her parents were happy, but Madina wasn''t. She started work in a bank in 2007. The job was boring, so in the evenings she sang in small cafés.

> **The big change.** One evening in 2010, a TV producer heard her in a café and invited her to a talent show. She didn''t win, but people loved her voice. A month later she left the bank and became a professional singer.

> **Today.** Madina got married in 2014, and she has two children. Last year she moved to a different city, Astana, and opened a music school for children.

## Прочитайте пример

- My mother was born in Kostanay in 1970. She went to university in Almaty and studied medicine.
- She started work in a hospital in 1993. She met my father there, and they got married two years later.
- When did they move to Astana? — They moved to a different city in 2005, when I was three.

## Языковая подсказка

Use the past simple for finished events in the past. Regular verbs add -ed: start → started, study → studied, move → moved. Many common verbs are irregular: go → went, get → got, have → had, become → became, leave → left, meet → met. Negative: didn''t + base verb: She didn''t win. Question: did + base verb: When did you start work? Where did they get married? Remember: be born uses was or were, not did: Where were you born?

## Попробуйте сами

Tell a classmate the life story of someone in your family. Use at least five life events and a time for each one: in 1990, ten years ago, when he was 25. Your classmate asks two questions with When did …? or Where did …?', '## A life in music

Read about Madina, a singer from Taraz. What was the big change in her life?

> **The early years.** Madina was born in 1985 in Taraz. Her parents were teachers, and there was always music in their small house. She went to school near the river, and she sang in the school choir every week.

> **A safe job.** After school, Madina went to university in Almaty and studied economics. Her parents were happy, but Madina wasn''t. She started work in a bank in 2007. The job was boring, so in the evenings she sang in small cafés.

> **The big change.** One evening in 2010, a TV producer heard her in a café and invited her to a talent show. She didn''t win, but people loved her voice. A month later she left the bank and became a professional singer.

> **Today.** Madina got married in 2014, and she has two children. Last year she moved to a different city, Astana, and opened a music school for children.

## Үлгіні оқыңыз

- My mother was born in Kostanay in 1970. She went to university in Almaty and studied medicine.
- She started work in a hospital in 1993. She met my father there, and they got married two years later.
- When did they move to Astana? — They moved to a different city in 2005, when I was three.

## Қолданатын тілдік үлгі

Use the past simple for finished events in the past. Regular verbs add -ed: start → started, study → studied, move → moved. Many common verbs are irregular: go → went, get → got, have → had, become → became, leave → left, meet → met. Negative: didn''t + base verb: She didn''t win. Question: did + base verb: When did you start work? Where did they get married? Remember: be born uses was or were, not did: Where were you born?

## Өзіңіз қолданып көріңіз

Tell a classmate the life story of someone in your family. Use at least five life events and a time for each one: in 1990, ten years ago, when he was 25. Your classmate asks two questions with When did …? or Where did …?', '## A life in music

Read about Madina, a singer from Taraz. What was the big change in her life?

> **The early years.** Madina was born in 1985 in Taraz. Her parents were teachers, and there was always music in their small house. She went to school near the river, and she sang in the school choir every week.

> **A safe job.** After school, Madina went to university in Almaty and studied economics. Her parents were happy, but Madina wasn''t. She started work in a bank in 2007. The job was boring, so in the evenings she sang in small cafés.

> **The big change.** One evening in 2010, a TV producer heard her in a café and invited her to a talent show. She didn''t win, but people loved her voice. A month later she left the bank and became a professional singer.

> **Today.** Madina got married in 2014, and she has two children. Last year she moved to a different city, Astana, and opened a music school for children.

## Read the example

- My mother was born in Kostanay in 1970. She went to university in Almaty and studied medicine.
- She started work in a hospital in 1993. She met my father there, and they got married two years later.
- When did they move to Astana? — They moved to a different city in 2005, when I was three.

## Language to use

Use the past simple for finished events in the past. Regular verbs add -ed: start → started, study → studied, move → moved. Many common verbs are irregular: go → went, get → got, have → had, become → became, leave → left, meet → met. Negative: didn''t + base verb: She didn''t win. Question: did + base verb: When did you start work? Where did they get married? Remember: be born uses was or were, not did: Where were you born?

## Try it yourself

Tell a classmate the life story of someone in your family. Use at least five life events and a time for each one: in 1990, ten years ago, when he was 25. Your classmate asks two questions with When did …? or Where did …?') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('vocabulary', 'Ключевые слова', 'Негізгі сөздер', 'Key words', 'Послушайте слова и проверьте их значения.', 'Сөздерді тыңдап, мағынасын тексеріңіз.', 'Listen to the words and check their meanings.', '{"words":[{"term":"go to school","kk":"мектепке бару","ru":"ходить в школу","example":"I went to school in a small village."},{"term":"go to university","kk":"университетте оқу","ru":"учиться в университете","example":"She went to university in Almaty."},{"term":"study","kk":"оқу, үйрену","ru":"изучать, учиться","example":"He studied economics."},{"term":"start work","kk":"жұмысқа кірісу","ru":"начать работать","example":"I started work when I was 22."},{"term":"move house","kk":"үй ауыстырып көшу","ru":"переехать (в другой дом)","example":"We moved house last year."},{"term":"move to a different city","kk":"басқа қалаға көшу","ru":"переехать в другой город","example":"They moved to a different city for work."},{"term":"get married","kk":"үйлену, тұрмысқа шығу","ru":"пожениться, выйти замуж","example":"My parents got married in 1995."},{"term":"have children","kk":"балалы болу","ru":"иметь детей, родить детей","example":"They had two children."},{"term":"become","kk":"болу (біреу болып шығу)","ru":"стать","example":"She became a professional singer."}]}'::jsonb, '00000000-0000-4000-8000-000000300231', '00000000-0000-4000-8000-000000003023', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Проверка понимания', 'Мәтінді түсіну', 'Reading check', 'Ответьте на вопросы по статье.', 'Мақала бойынша сұрақтарға жауап беріңіз.', 'Answer the questions about the article.', '{"questions":[{"question":"Where was Madina born?","options":["In Almaty","In Taraz","In Astana"],"correct":1},{"question":"What did she study at university?","options":["Economics","Music","Teaching"],"correct":0},{"question":"Why did she sing in cafés in the evenings?","options":["Her parents asked her to.","She needed money for university.","Her job in the bank was boring."],"correct":2},{"question":"What happened in 2010?","options":["A TV producer heard her sing.","She won a talent show.","She got married."],"correct":0},{"question":"What did she do last year?","options":["She left the bank.","She opened a music school in Astana.","She went back to Taraz."],"correct":1}]}'::jsonb, '00000000-0000-4000-8000-000000300232', '00000000-0000-4000-8000-000000003023', 2) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Быстрая проверка', 'Қысқа тексеру', 'Quick check', 'Выберите ответ, подходящий к ситуации.', 'Жағдайға сай жауапты таңдаңыз.', 'Choose the answer that fits the situation.', '{"questions":[{"question":"She ___ to university in Almaty.","options":["goed","went","go"],"correct":1},{"question":"They ___ married in 2010.","options":["got","get","getted"],"correct":0},{"question":"When ___ you start work?","options":["was","do","did"],"correct":2},{"question":"He didn''t ___ in a big city when he was a child.","options":["lived","lives","live"],"correct":2},{"question":"Where were you ___? — In Taraz, in 1985.","options":["bear","born","birth"],"correct":1}]}'::jsonb, '00000000-0000-4000-8000-000000300233', '00000000-0000-4000-8000-000000003023', 3) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('pronunciation', 'Послушайте и произнесите', 'Тыңдаңыз және айтыңыз', 'Listen and speak', 'Послушайте, повторите каждую фразу и запишите свой голос.', 'Тыңдаңыз, әр сөйлемді қайталаңыз да, даусыңызды жазыңыз.', 'Listen, repeat each phrase, and record yourself.', '{"phrases":[{"text":"She went to university and studied medicine."},{"text":"They got married two years later."},{"text":"When did they move to Astana?"}]}'::jsonb, '00000000-0000-4000-8000-000000300234', '00000000-0000-4000-8000-000000003023', 4) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('writing', 'Письменное задание', 'Жазып көріңіз', 'Put it into writing', 'Write 4–5 sentences about the life of someone in your family or a person you admire. Use at least four life events and a time for each one.', 'Write 4–5 sentences about the life of someone in your family or a person you admire. Use at least four life events and a time for each one.', 'Write 4–5 sentences about the life of someone in your family or a person you admire. Use at least four life events and a time for each one.', '{"min_words":30,"max_words":90,"checklist":["Use the past simple.","Use at least four life events, such as get married or start work.","Give a time for each event: in 1998, two years ago."]}'::jsonb, '00000000-0000-4000-8000-000000300235', '00000000-0000-4000-8000-000000003023', 5) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003054', '00000000-0000-4000-8000-000000000500', 32, 25, '6.4 What''s on tonight?', '6.4 What''s on tonight?', '6.4 What''s on tonight?', 'Make suggestions for a night out, and accept or refuse them politely.', 'Make suggestions for a night out, and accept or refuse them politely.', 'Make suggestions for a night out, and accept or refuse them politely.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003054', '', '## Прочитайте пример

- Why don''t we go out tonight? — Good idea! What''s on at the cinema?
- How about the new action film? — I''m not sure. I don''t really like action films. How about the comedy show?
- That sounds great. What time does it start? — At eight. Let''s meet outside at half past seven.

## Языковая подсказка

To make a suggestion, say: Why don''t we + base verb …? Why don''t we go to the cinema? / How about + verb-ing or a noun …? How about going to the festival? How about a film? / Let''s + base verb: Let''s see the comedy show. / Do you want to + base verb …? To accept: Good idea! That sounds great. Why not? To refuse politely, give a reason: I''m not sure. I don''t really like jazz. Sorry, I''m busy on Friday. To ask about films and shows: What''s on at the cinema? What time does it start?

## Попробуйте сами

Plan a night out with a classmate. Make three suggestions with Why don''t we …?, How about …? and Let''s …. Refuse one of them politely with a reason, then agree on a place and a time.', '## Үлгіні оқыңыз

- Why don''t we go out tonight? — Good idea! What''s on at the cinema?
- How about the new action film? — I''m not sure. I don''t really like action films. How about the comedy show?
- That sounds great. What time does it start? — At eight. Let''s meet outside at half past seven.

## Қолданатын тілдік үлгі

To make a suggestion, say: Why don''t we + base verb …? Why don''t we go to the cinema? / How about + verb-ing or a noun …? How about going to the festival? How about a film? / Let''s + base verb: Let''s see the comedy show. / Do you want to + base verb …? To accept: Good idea! That sounds great. Why not? To refuse politely, give a reason: I''m not sure. I don''t really like jazz. Sorry, I''m busy on Friday. To ask about films and shows: What''s on at the cinema? What time does it start?

## Өзіңіз қолданып көріңіз

Plan a night out with a classmate. Make three suggestions with Why don''t we …?, How about …? and Let''s …. Refuse one of them politely with a reason, then agree on a place and a time.', '## Read the example

- Why don''t we go out tonight? — Good idea! What''s on at the cinema?
- How about the new action film? — I''m not sure. I don''t really like action films. How about the comedy show?
- That sounds great. What time does it start? — At eight. Let''s meet outside at half past seven.

## Language to use

To make a suggestion, say: Why don''t we + base verb …? Why don''t we go to the cinema? / How about + verb-ing or a noun …? How about going to the festival? How about a film? / Let''s + base verb: Let''s see the comedy show. / Do you want to + base verb …? To accept: Good idea! That sounds great. Why not? To refuse politely, give a reason: I''m not sure. I don''t really like jazz. Sorry, I''m busy on Friday. To ask about films and shows: What''s on at the cinema? What time does it start?

## Try it yourself

Plan a night out with a classmate. Make three suggestions with Why don''t we …?, How about …? and Let''s …. Refuse one of them politely with a reason, then agree on a place and a time.') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('vocabulary', 'Ключевые слова', 'Негізгі сөздер', 'Key words', 'Послушайте слова и проверьте их значения.', 'Сөздерді тыңдап, мағынасын тексеріңіз.', 'Listen to the words and check their meanings.', '{"words":[{"term":"What''s on?","kk":"Не көрсетіліп жатыр?","ru":"Что идёт?","example":"What''s on at the theatre this week?"},{"term":"ticket","kk":"билет","ru":"билет","example":"How much is a ticket?"},{"term":"book","kk":"алдын ала тапсырыс беру, брондау","ru":"бронировать","example":"Let''s book the tickets online."},{"term":"sold out","kk":"(билет) сатылып бітті","ru":"распроданы","example":"Sorry, the concert is sold out."},{"term":"Why don''t we …?","kk":"Неге … жасамасқа?","ru":"Почему бы нам не …?","example":"Why don''t we go to the exhibition?"},{"term":"How about …?","kk":"… қалай қарайсың?","ru":"Как насчёт …?","example":"How about going to a concert?"},{"term":"Good idea!","kk":"Жақсы ой!","ru":"Хорошая идея!","example":"A festival? Good idea!"},{"term":"I''m not sure.","kk":"Білмеймін, күмәнім бар.","ru":"Не уверен(а).","example":"I''m not sure. I''m tired tonight."}]}'::jsonb, '00000000-0000-4000-8000-000000300541', '00000000-0000-4000-8000-000000003054', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('pronunciation', 'Послушайте и произнесите', 'Тыңдаңыз және айтыңыз', 'Listen and speak', 'Послушайте, повторите каждую фразу и запишите свой голос.', 'Тыңдаңыз, әр сөйлемді қайталаңыз да, даусыңызды жазыңыз.', 'Listen, repeat each phrase, and record yourself.', '{"phrases":[{"text":"Why don''t we go out tonight?"},{"text":"How about going to the comedy show?"},{"text":"That sounds great. What time does it start?"}]}'::jsonb, '00000000-0000-4000-8000-000000300542', '00000000-0000-4000-8000-000000003054', 2) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Быстрая проверка', 'Қысқа тексеру', 'Quick check', 'Выберите ответ, подходящий к ситуации.', 'Жағдайға сай жауапты таңдаңыз.', 'Choose the answer that fits the situation.', '{"questions":[{"question":"___ don''t we go to the theatre tonight?","options":["What","Why","How"],"correct":1},{"question":"How about ___ to the festival?","options":["go","to go","going"],"correct":2},{"question":"Let''s ___ the new comedy show.","options":["see","seeing","to see"],"correct":0},{"question":"There are no tickets left. The concert is ___.","options":["booked","on","sold out"],"correct":2}]}'::jsonb, '00000000-0000-4000-8000-000000300543', '00000000-0000-4000-8000-000000003054', 3) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003024', '00000000-0000-4000-8000-000000000500', 33, 30, '6.5 Повторение и практика', '6.5 Қайталау және қолдану', '6.5 Review and use it', 'Talk about entertainment and what you like doing, talk about the past with was and were, tell a life story, and suggest a night out.', 'Talk about entertainment and what you like doing, talk about the past with was and were, tell a life story, and suggest a night out.', 'Talk about entertainment and what you like doing, talk about the past with was and were, tell a life story, and suggest a night out.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003024', '', '## Языковая подсказка

- To talk about likes and dislikes, use love, like, enjoy, don''t mind, don''t like or hate + verb-ing: I love going to concerts. She doesn''t like watching horror films. We enjoy dancing. I don''t mind waiting. He hates queuing. You can also use a noun: I love jazz. Questions: Do you like going to the theatre? — Yes, I do. / No, I don''t. Spelling: dance → dancing, swim → swimming, watch → watching.
- The past of be is was (I, he, she, it) and were (you, we, they): The film was great. We were at a concert. Negative: wasn''t / weren''t: The tickets weren''t expensive. Question: Were you at home? — Yes, I was. / No, I wasn''t. Where was the festival? Past time expressions: yesterday, last night, last week, last year, three days ago, two years ago, on Saturday, in 2019, in July. Ago comes after the time: ten minutes ago. For a birthday, say: I was born in 2001. I was born on 5 May.
- Use the past simple for finished events in the past. Regular verbs add -ed: start → started, study → studied, move → moved. Many common verbs are irregular: go → went, get → got, have → had, become → became, leave → left, meet → met. Negative: didn''t + base verb: She didn''t win. Question: did + base verb: When did you start work? Where did they get married? Remember: be born uses was or were, not did: Where were you born?
- To make a suggestion, say: Why don''t we + base verb …? Why don''t we go to the cinema? / How about + verb-ing or a noun …? How about going to the festival? How about a film? / Let''s + base verb: Let''s see the comedy show. / Do you want to + base verb …? To accept: Good idea! That sounds great. Why not? To refuse politely, give a reason: I''m not sure. I don''t really like jazz. Sorry, I''m busy on Friday. To ask about films and shows: What''s on at the cinema? What time does it start?

## Прочитайте пример

Hi Dana! Last Saturday I went to a comedy show at the city theatre with my brother. It was really funny, and the tickets weren''t expensive. I don''t usually like going out on Saturdays because I''m tired after work, but I loved it! There''s a jazz festival in the park next month. Why don''t we go together? Write soon, Aigerim

## Попробуйте сами

Write a message to a friend about a night out last weekend. Say where you went, who you were with and what it was like. Say what you love or don''t like doing at the weekend, and suggest a plan for next time with How about …? or Why don''t we …?', '## Қолданатын тілдік үлгі

- To talk about likes and dislikes, use love, like, enjoy, don''t mind, don''t like or hate + verb-ing: I love going to concerts. She doesn''t like watching horror films. We enjoy dancing. I don''t mind waiting. He hates queuing. You can also use a noun: I love jazz. Questions: Do you like going to the theatre? — Yes, I do. / No, I don''t. Spelling: dance → dancing, swim → swimming, watch → watching.
- The past of be is was (I, he, she, it) and were (you, we, they): The film was great. We were at a concert. Negative: wasn''t / weren''t: The tickets weren''t expensive. Question: Were you at home? — Yes, I was. / No, I wasn''t. Where was the festival? Past time expressions: yesterday, last night, last week, last year, three days ago, two years ago, on Saturday, in 2019, in July. Ago comes after the time: ten minutes ago. For a birthday, say: I was born in 2001. I was born on 5 May.
- Use the past simple for finished events in the past. Regular verbs add -ed: start → started, study → studied, move → moved. Many common verbs are irregular: go → went, get → got, have → had, become → became, leave → left, meet → met. Negative: didn''t + base verb: She didn''t win. Question: did + base verb: When did you start work? Where did they get married? Remember: be born uses was or were, not did: Where were you born?
- To make a suggestion, say: Why don''t we + base verb …? Why don''t we go to the cinema? / How about + verb-ing or a noun …? How about going to the festival? How about a film? / Let''s + base verb: Let''s see the comedy show. / Do you want to + base verb …? To accept: Good idea! That sounds great. Why not? To refuse politely, give a reason: I''m not sure. I don''t really like jazz. Sorry, I''m busy on Friday. To ask about films and shows: What''s on at the cinema? What time does it start?

## Үлгіні оқыңыз

Hi Dana! Last Saturday I went to a comedy show at the city theatre with my brother. It was really funny, and the tickets weren''t expensive. I don''t usually like going out on Saturdays because I''m tired after work, but I loved it! There''s a jazz festival in the park next month. Why don''t we go together? Write soon, Aigerim

## Өзіңіз қолданып көріңіз

Write a message to a friend about a night out last weekend. Say where you went, who you were with and what it was like. Say what you love or don''t like doing at the weekend, and suggest a plan for next time with How about …? or Why don''t we …?', '## Language to use

- To talk about likes and dislikes, use love, like, enjoy, don''t mind, don''t like or hate + verb-ing: I love going to concerts. She doesn''t like watching horror films. We enjoy dancing. I don''t mind waiting. He hates queuing. You can also use a noun: I love jazz. Questions: Do you like going to the theatre? — Yes, I do. / No, I don''t. Spelling: dance → dancing, swim → swimming, watch → watching.
- The past of be is was (I, he, she, it) and were (you, we, they): The film was great. We were at a concert. Negative: wasn''t / weren''t: The tickets weren''t expensive. Question: Were you at home? — Yes, I was. / No, I wasn''t. Where was the festival? Past time expressions: yesterday, last night, last week, last year, three days ago, two years ago, on Saturday, in 2019, in July. Ago comes after the time: ten minutes ago. For a birthday, say: I was born in 2001. I was born on 5 May.
- Use the past simple for finished events in the past. Regular verbs add -ed: start → started, study → studied, move → moved. Many common verbs are irregular: go → went, get → got, have → had, become → became, leave → left, meet → met. Negative: didn''t + base verb: She didn''t win. Question: did + base verb: When did you start work? Where did they get married? Remember: be born uses was or were, not did: Where were you born?
- To make a suggestion, say: Why don''t we + base verb …? Why don''t we go to the cinema? / How about + verb-ing or a noun …? How about going to the festival? How about a film? / Let''s + base verb: Let''s see the comedy show. / Do you want to + base verb …? To accept: Good idea! That sounds great. Why not? To refuse politely, give a reason: I''m not sure. I don''t really like jazz. Sorry, I''m busy on Friday. To ask about films and shows: What''s on at the cinema? What time does it start?

## Read the example

Hi Dana! Last Saturday I went to a comedy show at the city theatre with my brother. It was really funny, and the tickets weren''t expensive. I don''t usually like going out on Saturdays because I''m tired after work, but I loved it! There''s a jazz festival in the park next month. Why don''t we go together? Write soon, Aigerim

## Try it yourself

Write a message to a friend about a night out last weekend. Say where you went, who you were with and what it was like. Say what you love or don''t like doing at the weekend, and suggest a plan for next time with How about …? or Why don''t we …?') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Тест по разделу', 'Бөлім бойынша тест', 'Unit check', 'Выберите ответ, подходящий к ситуации.', 'Жағдайға сай жауапты таңдаңыз.', 'Choose the answer that fits the situation.', '{"questions":[{"question":"My sister loves ___ to the theatre.","options":["going","go","goes"],"correct":0},{"question":"Where ___ you last Saturday?","options":["was","were","did"],"correct":1},{"question":"I started work two years ___.","options":["last","in","ago"],"correct":2},{"question":"She ___ a doctor in 2018.","options":["became","become","becomed"],"correct":0},{"question":"You can see a lot of bands at a music ___.","options":["exhibition","festival","gallery"],"correct":1},{"question":"Your friend says: \"How about going to the cinema?\" You agree. What do you say?","options":["Good idea! What''s on?","I was at home.","Yes, I went."],"correct":0}]}'::jsonb, '00000000-0000-4000-8000-000000300241', '00000000-0000-4000-8000-000000003024', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('writing', 'Письменное задание', 'Жазып көріңіз', 'Put it into writing', 'Write a message to a friend about a night out last weekend. Say where you went, who you were with and what it was like. Say what you love or don''t like doing at the weekend, and suggest a plan for next time with How about …? or Why don''t we …?', 'Write a message to a friend about a night out last weekend. Say where you went, who you were with and what it was like. Say what you love or don''t like doing at the weekend, and suggest a plan for next time with How about …? or Why don''t we …?', 'Write a message to a friend about a night out last weekend. Say where you went, who you were with and what it was like. Say what you love or don''t like doing at the weekend, and suggest a plan for next time with How about …? or Why don''t we …?', '{"min_words":20,"max_words":60,"checklist":["Use the past simple and was or were.","Use a past time expression, such as last Saturday.","Use love, like or hate + -ing.","Make a suggestion with How about …? or Why don''t we …?"]}'::jsonb, '00000000-0000-4000-8000-000000300242', '00000000-0000-4000-8000-000000003024', 2) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003306', '00000000-0000-4000-8000-000000000500', 34, 20, 'Progress test 6', 'Progress test 6', 'Progress test 6', 'Check the grammar and vocabulary of Unit 6: That''s entertainment.', 'Check the grammar and vocabulary of Unit 6: That''s entertainment.', 'Check the grammar and vocabulary of Unit 6: That''s entertainment.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003306', '', '## О тесте

This test checks the grammar and vocabulary of Unit 6 (That''s entertainment). There are two parts with 10 questions each.

- Do the test without looking at the lessons.
- Answer every question, then press Check.
- Send your score to your teacher after each part.', '## Тест туралы

This test checks the grammar and vocabulary of Unit 6 (That''s entertainment). There are two parts with 10 questions each.

- Do the test without looking at the lessons.
- Answer every question, then press Check.
- Send your score to your teacher after each part.', '## About this test

This test checks the grammar and vocabulary of Unit 6 (That''s entertainment). There are two parts with 10 questions each.

- Do the test without looking at the lessons.
- Answer every question, then press Check.
- Send your score to your teacher after each part.') on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Grammar', 'Grammar', 'Grammar', 'Choose the correct answer.', 'Choose the correct answer.', 'Choose the correct answer.', '{"questions":[{"question":"My brother loves ___ comedy shows.","options":["watch","watching","watches"],"correct":1},{"question":"I don''t like ___ in the rain.","options":["walk","walking","walks"],"correct":1},{"question":"Anna ___ like festivals. She hates the noise.","options":["don''t","isn''t","doesn''t"],"correct":2},{"question":"Where ___ you on Friday evening?","options":["was","did","were"],"correct":2},{"question":"The film ___ very interesting. I nearly fell asleep.","options":["weren''t","wasn''t","didn''t"],"correct":1},{"question":"___ the exhibition good? — Yes, it was.","options":["Were","Was","Did"],"correct":1},{"question":"We ___ to the theatre last week.","options":["go","goed","went"],"correct":2},{"question":"She ___ English at university from 2010 to 2014.","options":["studyed","studied","studies"],"correct":1},{"question":"When did you ___ work?","options":["start","started","starting"],"correct":0},{"question":"They didn''t ___ married in the summer. They got married in May.","options":["get","got","gets"],"correct":0}],"report":true}'::jsonb, '00000000-0000-4000-8000-000000303061', '00000000-0000-4000-8000-000000003306', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Vocabulary and useful phrases', 'Vocabulary and useful phrases', 'Vocabulary and useful phrases', 'Choose the correct answer.', 'Choose the correct answer.', 'Choose the correct answer.', '{"questions":[{"question":"We watched the new film on a big screen at the ___.","options":["cinema","exhibition","concert"],"correct":0},{"question":"We saw a play about Abai at the ___ last night.","options":["theatre","gallery","festival"],"correct":0},{"question":"There is an ___ of old photos at the museum.","options":["concert","exhibition","comedy show"],"correct":1},{"question":"I went to a rock ___ and the band was great.","options":["exhibition","concert","theatre"],"correct":1},{"question":"My cousin was born ___ 1998.","options":["on","ago","in"],"correct":2},{"question":"I saw her two days ___.","options":["last","ago","yesterday"],"correct":1},{"question":"My parents ___ married in 1990.","options":["got","became","had"],"correct":0},{"question":"After university, she ___ work in a bank.","options":["started","became","moved"],"correct":0},{"question":"He wanted to ___ a doctor, so he studied medicine.","options":["start","get","become"],"correct":2},{"question":"Your friend says: “Why don''t we go to the cinema?” Choose the best answer.","options":["Good idea! What''s on?","Yes, I went.","It was yesterday."],"correct":0}],"report":true}'::jsonb, '00000000-0000-4000-8000-000000303062', '00000000-0000-4000-8000-000000003306', 2) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003322', '00000000-0000-4000-8000-000000000500', 35, 45, 'Skills test · Units 4–6', 'Skills test · Units 4–6', 'Skills test · Units 4–6', 'Reading, listening and writing practice for Units 4–6.', 'Reading, listening and writing practice for Units 4–6.', 'Reading, listening and writing practice for Units 4–6.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003322', '', '## О тесте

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
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Reading', 'Reading', 'Reading', 'Read the travel story and choose the correct answers.', 'Read the travel story and choose the correct answers.', 'Read the travel story and choose the correct answers.', '{"questions":[{"question":"How did they travel to Turkistan?","options":["By plane","By bus","By night train"],"correct":2},{"question":"Where was the hotel?","options":["Next to the market","Opposite a park","Near the station"],"correct":1},{"question":"What did they have for breakfast?","options":["Bread, cheese and tea","Plov and lagman","Eggs and coffee"],"correct":0},{"question":"Why did they go back to the hotel in the afternoon?","options":["It was very hot.","It was raining.","The mausoleum was closed."],"correct":0},{"question":"What did the writer order in the restaurant?","options":["Lagman","Soup","Plov"],"correct":2},{"question":"How did they feel on Sunday?","options":["They didn’t want to leave.","They wanted to go home.","They didn’t like the food."],"correct":0}],"passage":"## A weekend in Turkistan\nLast month my friend Aliya and I went to Turkistan for the weekend. We took the night train from Almaty. It was crowded, but we had beds, so we slept a little.\n\nWe arrived at seven in the morning. Our hotel was in the old part of the city, opposite a small park. There was a café next to the hotel, so we had breakfast there: hot bread, cheese and some very sweet tea.\n\nAfter breakfast we visited the famous mausoleum of Khoja Ahmed Yasawi. It was beautiful, but there were a lot of tourists. In the afternoon it was very hot, so we went back to the hotel and slept for two hours!\n\nIn the evening we found a small restaurant near the market. I ordered plov and Aliya had lagman. The food was delicious and it wasn’t expensive. We didn’t want to leave on Sunday!","report":true}'::jsonb, '00000000-0000-4000-8000-000000303221', '00000000-0000-4000-8000-000000003322', 1) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('quiz', 'Listening', 'Listening', 'Listening', 'Listen to two friends planning a night out and choose the correct answers.', 'Listen to two friends planning a night out and choose the correct answers.', 'Listen to two friends planning a night out and choose the correct answers.', '{"questions":[{"question":"When do they want to go out?","options":["On Saturday evening","On Friday evening","On Sunday afternoon"],"correct":0},{"question":"Why doesn’t Aidar want to see the comedy show?","options":["The tickets are expensive.","He’s busy on Saturday.","The last one wasn’t funny."],"correct":2},{"question":"What is the new film about?","options":["A football team","A famous singer","A famous painter"],"correct":1},{"question":"When did Zhanna go to the exhibition?","options":["Last month","Yesterday","On Wednesday"],"correct":2},{"question":"How much is the jazz concert?","options":["It’s free.","2,000 tenge","It doesn’t say."],"correct":0},{"question":"What time do they meet at the park gate?","options":["At seven","At half past seven","At eight"],"correct":0}],"audio":"/audio/tests/skills-4-6.mp3","script":"Zhanna: Hi, Aidar! Are you free on Saturday evening?\nAidar: Yes, I am. Why?\nZhanna: Why don’t we go out? There’s a comedy show at the city theatre.\nAidar: Hmm, I’m not sure. I saw a comedy show last month and it wasn’t very funny.\nZhanna: OK. How about the cinema, then? There’s a new film about a famous singer.\nAidar: I don’t really like films about music. What about the art exhibition at the museum?\nZhanna: I was there on Wednesday with my sister. It was great, but I don’t want to see it again.\nAidar: Fair enough. Oh, I know! There’s a jazz concert in the park, and it’s free!\nZhanna: I love listening to jazz! What time does it start?\nAidar: At half past seven. Let’s meet at the park gate at seven.\nZhanna: Perfect. I can bring some sandwiches.\nAidar: Good idea. See you on Saturday!","report":true}'::jsonb, '00000000-0000-4000-8000-000000303222', '00000000-0000-4000-8000-000000003322', 2) on conflict do nothing;
insert into public.tasks (kind, title, title_kk, title_en, prompt, prompt_kk, prompt_en, data, id, lesson_id, sort) values ('writing', 'Письмо', 'Жазылым', 'Writing', 'Write a short story about a trip you took. Say where you went and how you travelled, describe the place where you stayed, and say what you ate. Use because or so at least once. Write 60–100 words.', 'Write a short story about a trip you took. Say where you went and how you travelled, describe the place where you stayed, and say what you ate. Use because or so at least once. Write 60–100 words.', 'Write a short story about a trip you took. Say where you went and how you travelled, describe the place where you stayed, and say what you ate. Use because or so at least once. Write 60–100 words.', '{"min_words":60,"max_words":100,"checklist":["Say where and how you travelled.","Use there was or there were.","Use the past simple.","Use because or so."]}'::jsonb, '00000000-0000-4000-8000-000000303223', '00000000-0000-4000-8000-000000003322', 3) on conflict do nothing;
insert into public.lessons (id, course_id, sort, minutes, title, title_kk, title_en, summary, summary_kk, summary_en, is_free, is_published) values ('00000000-0000-4000-8000-000000003340', '00000000-0000-4000-8000-000000000500', 36, 60, 'Mid-course test · Units 1–6', 'Mid-course test · Units 1–6', 'Mid-course test · Units 1–6', 'Grammar, vocabulary, reading, listening and writing from Units 1–6.', 'Grammar, vocabulary, reading, listening and writing from Units 1–6.', 'Grammar, vocabulary, reading, listening and writing from Units 1–6.', false, true) on conflict do nothing;
insert into public.lesson_materials (lesson_id, video_url, body, body_kk, body_en) values ('00000000-0000-4000-8000-000000003340', '', '## О тесте

This test covers Units 1–6. It has six parts: grammar, vocabulary, reading, two listening parts and writing.

- Do the test without looking at the lessons.
- You can play each recording more than once.
- Send your score to your teacher after each part, and send your writing at the end.', '## Тест туралы

This test covers Units 1–6. It has six parts: grammar, vocabulary, reading, two listening parts and writing.

- Do the test without looking at the lessons.
- You can play each recording more than once.
- Send your score to your teacher after each part, and send your writing at the end.', '## About this test

This test covers Units 1–6. It has six parts: grammar, vocabulary, reading, two listening parts and writing.

- Do the test without looking at the lessons.
- You can play each recording more than once.
- Send your score to your teacher after each part, and send your writing at the end.') on conflict do nothing;
commit;
