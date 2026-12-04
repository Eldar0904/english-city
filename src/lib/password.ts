export const PASSWORD_MIN_LENGTH = 8;
// Supabase Auth hashes passwords with bcrypt, which rejects anything longer than 72 bytes.
export const PASSWORD_MAX_BYTES = 72;

export const signupPasswordIsValid = (password: string) =>
  password.length >= PASSWORD_MIN_LENGTH && new TextEncoder().encode(password).length <= PASSWORD_MAX_BYTES;
