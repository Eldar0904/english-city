# Elementary English A2 · Units 1–8

The 32 English City lessons follow the first eight topic and grammar areas of Macmillan Education’s [American Language Hub, Second Edition, Level 1](https://www.macmillanenglish.com/us/catalogue/courses/adults-and-young-adults/american-language-hub-second-edition/levels-samples), print Student’s Book ISBN 9781035197767. The syllabus is the publisher’s **ALH2_SB_L1_Scope_and_Sequence_spread** download on that page. English City wrote its own lessons, dialogues, practice questions and writing tasks.

| Unit | English City content | Writing task |
| --- | --- | --- |
| 1. Meeting people | Introductions, family relationships, appearance and polite requests | An email to a new classmate |
| 2. A day in your life | Routines, frequency, preferences and making suggestions | A post about an ideal Saturday |
| 3. Work and study | Job interviews, requirements, question words and phone messages | A reply recommending an evening course |
| 4. Homes and neighborhoods | Rooms, things to do nearby, landmarks and directions | Directions and a neighborhood description |
| 5. Trips and travel stories | Transport, past questions and answers, hotel check-in | A short travel story |
| 6. Food and meals | Count and noncount nouns, quantities, recipes and ordering | A restaurant review |
| 7. Travel and transport *(British edition)* | Transport and could/couldn't, the past simple negative with a news article about tourism in Norway, hotel check-in and check-out | A message about a trip that didn't go to plan |
| 8. Outdoors and activities | Comparatives, superlatives, weather, verb + infinitive and invitations | A memorable day outdoors |

Each unit has three 25-minute lessons and one 30-minute review with a quiz and a writing assignment. Lesson 1.1 is public. The main explanations and instructions are in Kazakh, Russian and English. Examples and exercises use English. Speaking activities use the platform’s browser audio and recording features.

The demo inserts the new course on upgrade while retaining existing accounts, payments and progress. On a hosted Supabase project, apply the additive `20261122135336_elementary_a2_units_1_6.sql` migration. The existing subscription rules apply. To update the source seed after curriculum edits, run `npm run seed:sql`.

Units 7–8 add eight original lessons (25–32). Use the additive units_7_8 migration for existing hosted databases. Existing lesson IDs, tasks and student work are preserved. This follows the same American Language Hub Level 1 syllabus as Units 1–6; it is not a reproduction of textbook exercises.

## Unit 7: British edition, and the American English course

Elementary Unit 7 now follows the British edition of Language Hub Elementary: **Travel and transport**. Lessons 25–28 keep their ids, so saved work stays attached:

- **7.1 Getting there:** transport, adventure phrases, could/couldn't.
- **7.2 It wasn't a quiet holiday:** past simple negative. It has a warm-up, a link to the News in Levels article “Too many tourists in Norway” (Levels 1–2, April 2026), and an original story, “Dana's trip to Norway”. Tasks: key words, a reading check, a grammar check, recordings, and a writing task sent to the teacher. Students read the article on News in Levels; none of its text is copied here.
- **7.3 Checking in and out:** hotel phrases, Could I …? / Could you …?
- **7.4 Review:** unit check and a message about a trip.

The earlier American-edition Unit 7, **Clothes and shopping**, moved unchanged to a separate course: **American English** (`american-english-a2`, lessons 7.1–7.4). Demo stores upgrade to version 9 automatically. On a hosted Supabase project, apply `20261207120000_british_unit_7_and_american_course.sql`, which `scripts/build-content-upsert.ts` generates.
