export const minimumLength = 8;

export const passwordRules = {
  minLength: (password) => [...password].length >= minimumLength,
  digit: (password) => /\p{N}/u.test(password),
  uppercase: (password) => /\p{Lu}/u.test(password),
  special: (password) => /[^\p{L}\p{N}\s]/u.test(password),
};

export const allRulesMetBy = (password) => Object.values(passwordRules).every((rule) => rule(password));
