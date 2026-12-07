// @vitest-environment node
// Runs in Node, like the Vercel function.
import { describe, expect, it, vi } from "vitest";
import { RELAY_LIMITS, relayToTelegram } from "../lib/telegramRelay";

describe("Telegram relay (server side)", () => {
  const config = { token: "TEST", chatId: "42" };
  const post = (form: FormData) => new Request("https://site.test/api/telegram", { method: "POST", body: form });
  const form = (entries: Record<string, string>) => {
    const data = new FormData();
    for (const [key, value] of Object.entries(entries)) data.set(key, value);
    return data;
  };

  it("answers 503 until the bot is set up", async () => {
    const send = vi.fn();
    const response = await relayToTelegram(post(form({ student: "A", text: "Hi" })), {}, send);
    expect(response.status).toBe(503);
    expect(send).not.toHaveBeenCalled();
  });

  it("refuses work without a name, empty work and oversized work", async () => {
    const send = vi.fn();
    expect((await relayToTelegram(post(form({ text: "Hi" })), config, send)).status).toBe(400);
    expect((await relayToTelegram(post(form({ student: "A" })), config, send)).status).toBe(400);
    const long = "a".repeat(RELAY_LIMITS.text + 1);
    expect((await relayToTelegram(post(form({ student: "A", text: long })), config, send)).status).toBe(413);
    expect(send).not.toHaveBeenCalled();
  });

  it("sends the header, then each recording with its caption", async () => {
    const send = vi.fn(async (_url: string | URL | Request, _init?: { body?: unknown }) => new Response("{}", { status: 200 }));
    const data = form({ student: "Aigerim", course: "Elementary", lesson: "7.2", task: "Say it", text: "Notes" });
    data.append("label", "1. I didn't fly.");
    data.append("audio", new File(["x"], "recording-1.webm", { type: "audio/webm" }));
    data.append("label", "2. We didn't stay.");
    data.append("audio", new File(["y"], "recording-2.m4a", { type: "audio/mp4" }));

    const response = await relayToTelegram(post(data), config, send as unknown as typeof fetch);
    expect(response.status).toBe(200);
    expect(send.mock.calls.map(([url]) => String(url).split("/").pop())).toEqual(["sendMessage", "sendDocument", "sendAudio"]);
    const header = JSON.parse(send.mock.calls[0][1]!.body as string);
    expect(header).toMatchObject({ chat_id: "42" });
    expect(header.text).toContain("Student: Aigerim");
    expect(header.text).toContain("Notes");
    const second = send.mock.calls[1][1]!.body as FormData;
    expect(second.get("caption")).toBe("Aigerim · 1. I didn't fly.");
    expect(second.get("document")).toBeInstanceOf(File);
  });

  it("reports a Telegram failure as 502", async () => {
    const send = vi.fn(async () => new Response("{}", { status: 401 }));
    const response = await relayToTelegram(post(form({ student: "A", text: "Hi" })), config, send as unknown as typeof fetch);
    expect(response.status).toBe(502);
  });
});
