/** Server side of class-mode sending: checks a student's form and forwards it to the teacher's Telegram chat.
 * Runs in the Vercel function api/telegram.ts; kept here so it is type-checked and tested with the app. */

export const RELAY_LIMITS = { text: 4000, field: 200, files: 8, fileBytes: 8 * 1024 * 1024 };

export type RelayConfig = { token?: string; chatId?: string };

const reply = (status: number, error?: string) =>
  new Response(JSON.stringify(error ? { ok: false, error } : { ok: true }), {
    status,
    headers: { "content-type": "application/json" },
  });

const field = (form: FormData, name: string, max = RELAY_LIMITS.field) => {
  const value = form.get(name);
  return typeof value === "string" ? value.trim().slice(0, max) : "";
};

/** Handles one POST from the site. `send` is fetch, swapped out in tests. */
export async function relayToTelegram(request: Request, config: RelayConfig, send: typeof fetch = fetch): Promise<Response> {
  const { token, chatId } = config;
  if (!token || !chatId) return reply(503, "not-configured");
  if (request.method !== "POST") return reply(405, "method");

  const length = Number(request.headers.get("content-length") ?? 0);
  if (length > RELAY_LIMITS.files * RELAY_LIMITS.fileBytes + 64 * 1024) return reply(413, "too-large");

  let form: FormData;
  try {
    form = await request.formData();
  } catch {
    return reply(400, "bad-form");
  }

  const student = field(form, "student", 80);
  const rawText = form.get("text");
  const text = typeof rawText === "string" ? rawText.trim() : "";
  const files = form.getAll("audio").filter((item): item is File => typeof item !== "string");
  const labels = form.getAll("label").map((item) => (typeof item === "string" ? item.slice(0, RELAY_LIMITS.field) : ""));

  if (!student) return reply(400, "no-name");
  if (!text && files.length === 0) return reply(400, "empty");
  if (text.length > RELAY_LIMITS.text) return reply(413, "too-large");
  if (files.length > RELAY_LIMITS.files || files.some((file) => file.size > RELAY_LIMITS.fileBytes)) return reply(413, "too-large");

  const header = [
    `Student: ${student}`,
    `Course: ${field(form, "course")}`,
    `Lesson: ${field(form, "lesson")}`,
    `Task: ${field(form, "task")}`,
    ...(text ? ["", text] : []),
    ...(files.length ? ["", `Recordings: ${files.length}`] : []),
  ]
    .join("\n")
    .slice(0, 4096);

  const api = `https://api.telegram.org/bot${token}`;
  const call = async (method: string, body: FormData | string) => {
    const response = await send(`${api}/${method}`, {
      method: "POST",
      body,
      ...(typeof body === "string" ? { headers: { "content-type": "application/json" } } : {}),
    });
    return response.ok;
  };

  try {
    if (!(await call("sendMessage", JSON.stringify({ chat_id: chatId, text: header })))) return reply(502, "telegram");
    for (const [index, file] of files.entries()) {
      const audio = /mp4|mpeg|m4a|mp3/.test(file.type);
      const body = new FormData();
      body.set("chat_id", chatId);
      body.set("caption", `${student} · ${labels[index] || `Recording ${index + 1}`}`.slice(0, 1024));
      body.set(audio ? "audio" : "document", file, file.name || `recording-${index + 1}`);
      if (!(await call(audio ? "sendAudio" : "sendDocument", body))) return reply(502, "telegram");
    }
  } catch {
    return reply(502, "telegram");
  }
  return reply(200);
}
