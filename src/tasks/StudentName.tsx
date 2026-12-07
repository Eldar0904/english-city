import { useState, type FormEvent } from "react";
import { UserRound } from "lucide-react";
import { backend } from "../lib/backend";
import { useAuth } from "../lib/auth";
import { useI18n } from "../lib/i18n";
import { SendError } from "../lib/telegram";
import { errorText } from "../lib/util";
import { Button, useToast } from "../ui";

export const STUDENT_NAME_INPUT = "student-name";

/** Puts the cursor in the name field, for a student who tries to send work before giving a name. */
export function focusStudentName() {
  const input = document.getElementById(STUDENT_NAME_INPUT);
  input?.scrollIntoView({ behavior: "smooth", block: "center" });
  input?.focus();
}

/** The message shown when a class-mode send fails. */
export function useSendErrorText() {
  const { t } = useI18n();
  return (error: unknown) => {
    if (error instanceof SendError) return t(`class.err.${error.code}`);
    return errorText(error);
  };
}

/** Class mode: the student types their name once, so the teacher knows whose work arrives in Telegram. */
export function StudentNameCard() {
  const { t } = useI18n();
  const { profile, refresh } = useAuth();
  const toast = useToast();
  const saved = profile?.full_name ?? "";
  const [name, setName] = useState(saved);
  const [busy, setBusy] = useState(false);
  if (!profile) return null;

  const save = async (event: FormEvent) => {
    event.preventDefault();
    const value = name.trim().replace(/\s+/g, " ").slice(0, 80);
    if (!value) return focusStudentName();
    setBusy(true);
    try {
      await backend.updateProfile(profile.id, { full_name: value, phone: profile.phone ?? "" });
      await refresh();
      setName(value);
      toast(t("class.nameSaved"));
    } catch (error) {
      toast(errorText(error), true);
    } finally {
      setBusy(false);
    }
  };

  return (
    <form className="card stack-sm" onSubmit={save}>
      <label className="h3 row" htmlFor={STUDENT_NAME_INPUT}>
        <UserRound size={20} strokeWidth={1.75} />
        {t("class.nameTitle")}
      </label>
      <p className="muted">{t("class.nameHint")}</p>
      <div className="row">
        <input
          id={STUDENT_NAME_INPUT}
          className="input"
          value={name}
          maxLength={80}
          autoComplete="name"
          placeholder={t("class.namePlaceholder")}
          onChange={(event) => setName(event.target.value)}
          style={{ flex: 1, minWidth: 0 }}
        />
        <Button type="submit" variant={saved ? "secondary" : "primary"} loading={busy} disabled={name.trim() === saved}>
          {t("common.save")}
        </Button>
      </div>
    </form>
  );
}
