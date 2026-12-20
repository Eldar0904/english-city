// Writes supabase/setup/*.sql: everything a new Supabase project needs, as a few files small enough
// to paste into the SQL Editor. Run with `npm run setup:sql`,
// which refreshes seed.sql first.
import { mkdirSync, readFileSync, readdirSync, rmSync, writeFileSync } from "node:fs";

const root = new URL("../supabase/", import.meta.url);
const setup = new URL("setup/", root);
// Only the migrations that create tables, rules and access. The course content comes from seed.sql.
const schema = [
  "202611010001_school_platform.sql",
  "202611020001_plan_prices.sql",
  "202611020002_english_content.sql",
  "202611040001_kaspi_qr.sql",
  "20261122024416_whatsapp_referrals.sql",
  "20261220100000_data_api_grants.sql",
];
const MAX_CHARS = 200_000;

const read = (path: string) => readFileSync(new URL(path, root), "utf8").replaceAll("\r\n", "\n");
mkdirSync(setup, { recursive: true });
for (const file of readdirSync(setup)) if (/^\d.*\.sql$/.test(file)) rmSync(new URL(file, setup));

const body = schema.map((file) => `-- ===== ${file} =====\n${read(`migrations/${file}`).replace(/^(begin|commit);$/gm, "")}`).join("\n");
writeFileSync(new URL("1-tables-and-rules.sql", setup), `-- Step 1. Run once in a new project.\nbegin;\n${body}\ncommit;\n`);

// Statements in the seed start at the beginning of a line; lesson text inside a statement never starts like one.
const statements = read("seed.sql")
  .split(/^(?=insert into public\.|update public\.)/m)
  .slice(1)
  .map((statement) => statement.replace(/^commit;\s*$/m, "").replace(/\n-- [^\n]*\n$/, "\n").trimEnd());
const parts: string[][] = [[]];
let size = 0;
for (const statement of statements) {
  if (size + statement.length > MAX_CHARS) {
    parts.push([]);
    size = 0;
  }
  parts.at(-1)!.push(statement);
  size += statement.length;
}
parts.forEach((part, index) => {
  const step = index + 2;
  writeFileSync(
    new URL(`${step}-content-${index + 1}-of-${parts.length}.sql`, setup),
    `-- Step ${step}. Plans, payment details and courses, part ${index + 1} of ${parts.length}.\nbegin;\n${part.join("\n")}\ncommit;\n`,
  );
});
console.log(`supabase/setup: 1 schema file and ${parts.length} content files, ${statements.length} statements`);
