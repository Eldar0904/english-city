"""Records the clips and test recordings listed by scripts/build-audio.ts with edge-tts and ffmpeg."""
import asyncio
import json
import os
import subprocess
import sys
import tempfile

import edge_tts

RATE = "-5%"


async def say(text, voice, path, rate=RATE):
    for attempt in range(4):
        try:
            await edge_tts.Communicate(text, voice, rate=rate).save(path)
            if os.path.getsize(path) > 0:
                return
        except Exception as error:  # network hiccups: try again
            if attempt == 3:
                raise RuntimeError(f"Could not record {text!r}: {error}")
        await asyncio.sleep(1 + attempt)


async def make_clips(jobs):
    os.makedirs(jobs["clipsDir"], exist_ok=True)
    todo = [c for c in jobs["clips"] if not os.path.exists(os.path.join(jobs["clipsDir"], c["key"] + ".mp3"))]
    limit = asyncio.Semaphore(6)

    async def one(clip):
        async with limit:
            await say(clip["text"], clip["voice"], os.path.join(jobs["clipsDir"], clip["key"] + ".mp3"))

    await asyncio.gather(*(one(c) for c in todo))
    print(f"Recorded {len(todo)} new clips.")


async def make_recording(recording, out_dir, work):
    parts = []
    for index, turn in enumerate(recording["turns"]):
        path = os.path.join(work, f"{recording['file']}-{index}.mp3")
        await say(turn["text"], turn["voice"], path, rate="-8%")
        parts.append(path)
    # Join the turns with a short pause between speakers, as one mono MP3.
    inputs, filters = [], []
    for index, path in enumerate(parts):
        inputs += ["-i", path]
        filters.append(f"[{index}:a]aresample=24000,apad=pad_dur=0.6[a{index}]")
    chain = "".join(f"[a{i}]" for i in range(len(parts)))
    graph = ";".join(filters) + f";{chain}concat=n={len(parts)}:v=0:a=1[out]"
    target = os.path.join(out_dir, recording["file"] + ".mp3")
    subprocess.run(
        ["ffmpeg", "-y", "-loglevel", "error", *inputs, "-filter_complex", graph, "-map", "[out]", "-ac", "1", "-b:a", "64k", target],
        check=True,
    )


async def make_recordings(jobs):
    os.makedirs(jobs["testsDir"], exist_ok=True)
    hashes = {}
    if os.path.exists(jobs["hashes"]):
        with open(jobs["hashes"], encoding="utf-8") as f:
            hashes = json.load(f)
    with tempfile.TemporaryDirectory() as work:
        for recording in jobs["recordings"]:
            target = os.path.join(jobs["testsDir"], recording["file"] + ".mp3")
            if os.path.exists(target) and hashes.get(recording["file"]) == recording["key"]:
                continue
            await make_recording(recording, jobs["testsDir"], work)
            hashes[recording["file"]] = recording["key"]
            print(f"Recorded {recording['file']}.mp3")
    with open(jobs["hashes"], "w", encoding="utf-8") as f:
        json.dump(dict(sorted(hashes.items())), f, indent=2)
        f.write("\n")


async def main(path):
    with open(path, encoding="utf-8") as f:
        jobs = json.load(f)
    await make_clips(jobs)
    await make_recordings(jobs)


asyncio.run(main(sys.argv[1]))
