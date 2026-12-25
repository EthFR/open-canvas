import { PencilPageApi, type PencilWindow } from "./page-api.js";

// An existing install wins: replacing it would drop live picker and cursor
// state, and the API dies with the JS world on navigation anyway.
const pencilWindow = window as PencilWindow;
if (!pencilWindow.__pencil) {
  pencilWindow.__pencil = new PencilPageApi();
}
