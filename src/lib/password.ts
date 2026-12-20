/** Supabase doesn't accept passwords shorter than 6 characters or longer than 72. */
export const MIN_PASSWORD = 6;
export const MAX_PASSWORD = 72;
export const signupPasswordIsValid = (password: string) => password.length >= MIN_PASSWORD && password.length <= MAX_PASSWORD;
