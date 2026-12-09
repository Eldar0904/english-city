// Records natural-voice MP3s for the site: every vocabulary word and pronunciation phrase in the courses
// (public/audio/clips) and the listening recordings of the tests and lessons (public/audio/tests).
// Usage: node scripts/build-audio.ts   (needs Python with edge-tts installed, and ffmpeg on PATH)
// Set TTS_PYTHON to the Python that has edge-tts. Clips that already exist are kept; a test recording is
// made again when its script changes. Then src/data/audioClips.json lists the clips the site can play.
import { spawnSync } from "node:child_process";
import { existsSync, mkdtempSync, writeFileSync } from "node:fs";
import { tmpdir } from "node:os";
import { join } from "node:path";
import { seedCourses } from "../src/data/seed.ts";
import { testRecordings } from "../src/data/elementaryTests.ts";
import { lessonRecordings } from "../src/data/elementaryA2Units.ts";
import { clipKey } from "../src/lib/clipKey.ts";

const BRITISH = "en-GB-SoniaNeural";
const AMERICAN = "en-US-AvaNeural";
const VOICES = { f: ["en-GB-SoniaNeural", "en-GB-LibbyNeural"], m: ["en-GB-RyanNeural", "en-GB-ThomasNeural"] };

const clips = new Map<string, { text: string; voice: string }>();
for (const course of seedCourses) {
  const voice = course.slug.startsWith("american") ? AMERICAN : BRITISH;
  for (const lesson of course.lessons)
    for (const task of lesson.tasks) {
      const texts = [...(task.data.words ?? []).map((word) => word.term), ...(task.data.phrases ?? []).map((phrase) => phrase.text)];
      for (const text of texts) if (!clips.has(clipKey(text))) clips.set(clipKey(text), { text: text.trim(), voice });
    }
}

const recordings = [...testRecordings, ...lessonRecordings].map((recording) => {
  const used = { f: 0, m: 0 };
  const voiceOf = Object.fromEntries(Object.entries(recording.voices).map(([name, kind]) => [name, VOICES[kind][used[kind]++ % 2]]));
  const turns = recording.script.split("\n").map((line) => {
    const [name, ...rest] = line.split(":");
    if (!voiceOf[name]) throw new Error(`${recording.file}: no voice for "${name}"`);
    return { voice: voiceOf[name], text: rest.join(":").trim() };
  });
  return { file: recording.file, key: clipKey(JSON.stringify(turns)), turns };
});

const work = mkdtempSync(join(tmpdir(), "ec-audio-"));
const jobs = join(work, "jobs.json");
writeFileSync(jobs, JSON.stringify({
  clipsDir: "public/audio/clips",
  testsDir: "public/audio/tests",
  hashes: "scripts/audio-hashes.json",
  clips: [...clips].map(([key, clip]) => ({ key, ...clip })),
  recordings,
}));
const python = process.env.TTS_PYTHON ?? "python";
const run = spawnSync(python, ["scripts/tts.py", jobs], { stdio: "inherit" });
if (run.status !== 0) throw new Error("Recording failed");

const made = [...clips.keys()].filter((key) => existsSync(`public/audio/clips/${key}.mp3`)).sort();
writeFileSync("src/data/audioClips.json", `${JSON.stringify(made)}\n`);
const missing = recordings.filter((recording) => !existsSync(`public/audio/tests/${recording.file}.mp3`));
console.log(`${made.length} of ${clips.size} clips, ${recordings.length - missing.length} of ${recordings.length} recordings.`);
if (missing.length || made.length < clips.size) process.exitCode = 1;
