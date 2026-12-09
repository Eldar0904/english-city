# Elementary English A2 · Units 1–10

The 32 English City lessons follow the first eight topic and grammar areas of Macmillan Education’s [American Language Hub, Second Edition, Level 1](https://www.macmillanenglish.com/us/catalogue/courses/adults-and-young-adults/american-language-hub-second-edition/levels-samples), print Student’s Book ISBN 9781035197767. The syllabus is the publisher’s **ALH2_SB_L1_Scope_and_Sequence_spread** download on that page. English City wrote its own lessons, dialogues, practice questions and writing tasks.

| Unit | English City content | Writing task |
| --- | --- | --- |
| 1. Meeting people | Introductions, family relationships, appearance and polite requests | An email to a new classmate |
| 2. A day in your life | Routines, frequency, preferences and making suggestions | A post about an ideal Saturday |
| 3. Work and study | Job interviews, requirements, question words and phone messages | A reply recommending an evening course |
| 4. Work and study *(British edition)* | Jobs and the present simple, have to and work routines, question words and education collocations with an original reading, meeting new colleagues | A profile of a person with an interesting job |
| 5. Places *(British edition)* | Rooms and furniture with there is/are and prepositions, places in a town and can for ability, imperatives and adjectives with an original host's note, asking for permission | A message to a friend who is coming to stay |
| 6. That's entertainment *(British edition)* | Entertainment and like/love/hate + -ing, was/were with past time expressions, life events and the past simple with an original biography, suggestions for a night out | A message about a night out |
| 7. Travel and transport *(British edition)* | Transport and could/couldn't, the past simple negative with a news article about tourism in Norway, hotel check-in and check-out | A message about a trip that didn't go to plan |
| 8. Food and drink *(British edition)* | Countable and uncountable nouns with some/any, much/many/a lot of and containers, articles in recipes, ordering in a restaurant | An online restaurant review |
| 9. Shopping *(British edition)* | Clothes and the present continuous, present simple vs present continuous, object pronouns with shops and services, shopping for clothes | A social media post |
| 10. The great outdoors *(British edition)* | Landscapes and comparatives, weather and superlatives, verb + to + infinitive and phrasal verbs, invitations | A review of outdoor gear |

Each unit has three 25-minute lessons and one 30-minute review with a quiz and a writing assignment. Lesson 1.1 is public. The main explanations and instructions are in Kazakh, Russian and English. Examples and exercises use English. Speaking activities use the platform’s browser audio and recording features.

The demo inserts the new course on upgrade while retaining existing accounts, payments and progress. On a hosted Supabase project, apply the additive `20261122135336_elementary_a2_units_1_6.sql` migration. The existing subscription rules apply. To update the source seed after curriculum edits, run `npm run seed:sql`.

Units 7–8 add eight original lessons (25–32). Use the additive units_7_8 migration for existing hosted databases. Existing lesson IDs, tasks and student work are preserved. This follows the same American Language Hub Level 1 syllabus as Units 1–6; it is not a reproduction of textbook exercises.

## Unit 4: British edition

Elementary Unit 4 now follows the British edition's **Work and study** instead of Homes and neighborhoods, whose topics are now in British Unit 5 (Places). It has four lessons and a review. Lessons 13–16 keep their ids; lesson 4.4 is new and has key 56 (see `extraKeys` on the unit). It uses only grammar taught so far: no *can* or *there is/are* (Unit 5) and no past simple (Unit 6). The grammar (do/does, have to, question words) repeats Unit 3, so this unit puts the British job, time and study vocabulary first. Every sentence and question is original.

- **4.1 What do you do?:** jobs, present simple with *he/she*, *do/does* questions and negatives.
- **4.2 A day at work:** job phrases (*wear a uniform, work long hours, travel a lot*), *have to / don't have to*, *midday, midnight, nine to five*.
- **4.3 Back to school:** question words and education collocations (*do a course, take an exam, get a degree*). It has an original reading ("Back to school", three adults who study), a reading check and a writing task.
- **4.4 First day at work:** introducing people, *Nice to meet you*, small talk with a new colleague.
- **4.5 Review:** unit check and a profile of a person with an interesting job.

Progress test 4 and one mid-course question were rewritten to match. Demo stores upgrade to version 18. On a hosted database, apply `20261208235800_british_unit_4.sql`.

## Unit 5: British edition

Elementary Unit 5 now follows the British edition's **Places** instead of Trips and travel stories, whose past simple and hotel topics are now taught in British Units 6 and 7. It has four lessons and a review. Lessons 17–20 keep their ids; lesson 5.4 is new and has key 55 (see `extraKeys` on the unit). The unit uses no past tense, because the past simple starts in Unit 6. Unit 4 (Homes and neighborhoods) is kept, so Unit 5 uses the British room vocabulary, *can* for ability, and instructions as house rules to avoid repeating it. Every sentence and question is original.

- **5.1 Home sweet home:** rooms and furniture, *there is / there are* with *some* and *any*, prepositions of place.
- **5.2 Around town:** places in a town, *can / can't* for ability.
- **5.3 Make yourself at home:** imperatives for instructions and house rules, adjectives for places. It has an original reading ("Welcome to our flat", a host's note), a reading check and a writing task.
- **5.4 Can I use your Wi-Fi?:** asking for permission and making requests with *Can I …? / Can you …?*.
- **5.5 Review:** unit check and a message to a friend who is coming to stay.

Progress test 5 and two mid-course questions were rewritten to match. Demo stores upgrade to version 17. On a hosted database, apply `20261208235500_british_unit_5.sql`.

## Unit 6: British edition

Elementary Unit 6 now follows the British edition's **That's Entertainment** instead of the old Food and meals unit, which repeated British Unit 8 (Food and drink). It has four lessons and a review. Lessons 21–24 keep their ids, so saved work stays attached; lesson 6.4 is new and has key 54 (see `extraKeys` on the unit), so the ids of Units 7–12 don't move. The grammar and vocabulary match the book's Unit 6 wordlist and Progress Test, but every sentence and question is original.

- **6.1 A night out:** places of entertainment, *love, like, enjoy, don't mind, hate* + -ing.
- **6.2 Where were you last night?:** *was/were*, past time expressions (*yesterday, last, ago, in, on*), *be born*.
- **6.3 Life stories:** life events and the past simple with common irregular verbs. It has an original reading ("A life in music", about an invented singer), a reading check and a writing task.
- **6.4 What's on tonight?:** suggestions with *Why don't we …?, How about …?, Let's …*, accepting and refusing.
- **6.5 Review:** unit check and a message about a night out.

Progress test 6, the Units 4–6 skills test (a new listening, "planning a night out") and two mid-course questions were rewritten to match. Demo stores upgrade to version 16. On a hosted database, apply `20261208235000_british_unit_6.sql`.

## Unit 7: British edition, and the American English course

Elementary Unit 7 now follows the British edition of Language Hub Elementary: **Travel and transport**. Lessons 25–28 keep their ids, so saved work stays attached:

- **7.1 Getting there:** transport, adventure phrases, could/couldn't.
- **7.2 It wasn't a quiet holiday:** past simple negative. It has a warm-up, a link to the News in Levels article “Too many tourists in Norway” (Levels 1–2, April 2026), and an original story, “Dana's trip to Norway”. Tasks: key words, a reading check, a grammar check, recordings, and a writing task sent to the teacher. Students read the article on News in Levels; none of its text is copied here.
- **7.3 Checking in and out:** hotel phrases, Could I …? / Could you …?
- **7.4 Review:** unit check and a message about a trip.

The earlier American-edition Unit 7, **Clothes and shopping**, moved unchanged to a separate course: **American English** (`american-english-a2`, lessons 7.1–7.4). Demo stores upgrade to version 9 automatically. On a hosted Supabase project, apply `20261207120000_british_unit_7_and_american_course.sql`, which `scripts/build-content-upsert.ts` generates.

## Unit 8: British edition

Elementary Unit 8 follows the British edition's **Food and drink**, with four lessons and a review (lessons 29–33). Its grammar and vocabulary match the book's Unit 8 wordlist and Progress Test, but every sentence and question is original.

- **8.1 I'm hungry!:** countable and uncountable nouns, *some/any*, food words.
- **8.2 What we eat:** *much, many, a lot of* and containers. It has an original reading, "Breakfast around the world", with a reading check and a writing task.
- **8.3 Yes, chef!:** *a/an, the* and no article, recipe verbs.
- **8.4 Ordering in a restaurant:** ordering, asking about the menu, asking for the bill.
- **8.5 Review:** unit check and an online restaurant review.

The unit is written in English only, because course content is shown in English in every interface language. The earlier American-edition Unit 8, **Outdoor places and plans**, moved unchanged to the American English course as its Unit 8. Demo stores upgrade to version 10. On a hosted database, apply `20261208120000_british_unit_8_and_american_unit_8.sql`.

**Listening (added later):** lessons 8.1, 8.3 and 8.4 end with a **Listen and answer** task: an original recorded conversation (two flatmates checking the fridge, two friends cooking potato soup, two friends ordering in a restaurant) with 5–6 questions and a transcript after checking. Each lesson can take a `listening` field; it becomes the last task, so earlier task ids stay the same. The recordings are `public/audio/tests/lesson-8-*.mp3`, made by `npm run audio`. Demo stores upgrade to version 19. On a hosted database, apply `20261209100000_unit_8_listening.sql`.

## Unit 9: British edition

Elementary Unit 9 follows the British edition's **Shopping**, with four lessons and a review (lessons 34–38). It is a new unit, so nothing moved and no existing lessons changed. The grammar and vocabulary match the book's Unit 9 wordlist and Progress Test, but every sentence and question is original.

- **9.1 People watching:** present continuous, clothes.
- **9.2 Job swap:** present simple vs present continuous, present time expressions. It has original social media posts ("Job Swap Week"), a reading check and a writing task.
- **9.3 Shop till you drop:** object pronouns, shops and services.
- **9.4 Shopping for clothes:** sizes, trying on, paying.
- **9.5 Review:** unit check and a social media post.

Demo stores upgrade to version 11. On a hosted database, apply `20261208150000_british_unit_9.sql`.

## Unit 10: British edition

Elementary Unit 10 follows the British edition's **The Great Outdoors**, with four lessons and a review (lessons 39–43). It is a new unit, so no existing lessons changed. The grammar and vocabulary match the book's Unit 10 wordlist and Progress Test, but every sentence and question is original.

- **10.1 The right location:** comparatives, landscape words.
- **10.2 Where on Earth?:** superlatives, seasons and weather. It has an original reading ("Three extreme places": the Atacama Desert, Oymyakon, Mawsynram), a reading check and a writing task.
- **10.3 Survival:** verb + to + infinitive, phrasal verbs (set off, put on, take off, look for, find out, give up).
- **10.4 Invitations:** inviting, accepting, saying no politely.
- **10.5 Review:** unit check and a review of outdoor gear using adverbs of manner.

The American English course's Unit 8, "Outdoor places and plans", covers similar topics; the two courses stay separate. Demo stores upgrade to version 12. On a hosted database, apply `20261208180000_british_unit_10.sql`.

## Unit 11: British edition

Elementary Unit 11 follows the British edition's **The Body**, with four lessons and a review, then Progress test 11. The grammar and vocabulary match the book's Unit 11 wordlist and Progress Test, but every sentence and question is original.

- **11.1 Healthy body, healthy mind:** parts of the body, *should* and *shouldn't* for advice.
- **11.2 Have you ever …?:** the present perfect for experiences with *ever* and *never*, and irregular past participles. It has an original reading ("Never too late": three people who tried a new sport), a reading check and a writing task.
- **11.3 Sporting life:** sports with *play*, *go* and *do*, and the present perfect vs the past simple (*ago*, *last year*, *in 2019*).
- **11.4 At the doctor's:** explaining a health problem, the doctor's advice, making an appointment.
- **11.5 Review:** unit check and a reply giving a friend advice about getting fit.

Demo stores upgrade to version 14. On a hosted database, apply `20261208230000_british_unit_11.sql`.

## Unit 12: British edition

Elementary Unit 12 follows the British edition's **Modern Lives**, with four lessons and a review. After it come Progress test 12, the Units 10–12 skills test and the end-of-course test. The grammar and vocabulary match the book's Unit 12 wordlist and Progress Test, but every sentence and question is original.

- **12.1 Plans for the future:** *be going to* for plans, future time expressions.
- **12.2 The world in 2050:** *will* and *won't* for predictions. It has an original reading ("Life in 2050": cars, work, school, food), a reading check and a writing task.
- **12.3 Life online:** *might* and *might not*, internet and social media verbs (*post, share, follow, tag, upload, trend*).
- **12.4 Let's meet up:** arranging to meet, *running late*, collocations with *get*.
- **12.5 Review:** unit check and a message to a friend about summer plans.

With Unit 12 the course has all its tests. Demo stores upgrade to version 15. On a hosted database, apply `20261208233000_british_unit_12.sql`.

## Tests

Tests sit between the units at the same points as the Language Hub Elementary tests. Every text, recording script and question is original. The published tests may only be photocopied for class use, so they are not on the site. The content is in `src/data/elementaryTests.ts`.

- **Progress test** after every unit: 10 grammar and 10 vocabulary questions.
- **Skills test** after Units 3, 6, 9 and 12: an original reading text, a recorded conversation and a writing task.
- **Mid-course test** after Unit 6: grammar, vocabulary, reading, two recordings and writing.
- **End-of-course test** after Unit 12: grammar, vocabulary, reading, two recordings and writing.

Questions are marked automatically. After checking, a student can send the score and their mistakes to the teacher (Telegram in class mode). Writing goes to the teacher as in the lessons. The recording transcript appears after the student checks the answers.

Lessons are numbered in the order students meet them, so the unit lessons moved to new places. Their ids did not change, so progress and saved work stay attached. A test's id comes from its fixed `key` (lesson id = 3000 + key, from 301). Demo stores upgrade to version 13. On a hosted database, apply `20261208210000_elementary_tests.sql`.

## Audio

All words, phrases and test recordings play from MP3 files in `public/audio`, so they work on phones and browsers without an English voice. A text with no recording falls back to the browser voice. To record new or changed content, install Python with `edge-tts` and ffmpeg, then run `npm run audio`. It records only what is missing or changed, and updates `src/data/audioClips.json`. British voices are used, and American voices for the American English course.
