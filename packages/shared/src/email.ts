/** Same rule used by web-pencil login/signup and share-viewer OTP. */
export function isValidEmailAddress(email: string): boolean {
  return /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email);
}
