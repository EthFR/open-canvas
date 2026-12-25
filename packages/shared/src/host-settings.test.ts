import { expect, it } from "vitest";
import { parseHostSettingsUpdate } from "./host-settings";

it("takes known host settings with values of the right type", () => {
  expect(parseHostSettingsUpdate({ autoSaveFiles: true })).toEqual({
    autoSaveFiles: true,
  });
  expect(parseHostSettingsUpdate({})).toEqual({});
});

it("rejects unknown host settings and wrong values", () => {
  expect(() => parseHostSettingsUpdate({ theme: "dark" })).toThrow(
    "Invalid host setting: theme",
  );
  expect(() => parseHostSettingsUpdate({ toString: true })).toThrow(
    "Invalid host setting: toString",
  );
  expect(() => parseHostSettingsUpdate({ autoSaveFiles: "yes" })).toThrow(
    "Invalid host setting: autoSaveFiles",
  );
  expect(() => parseHostSettingsUpdate({ autoSaveFiles: null })).toThrow(
    "Invalid host setting: autoSaveFiles",
  );
  expect(() => parseHostSettingsUpdate(undefined)).toThrow();
  expect(() => parseHostSettingsUpdate([true])).toThrow();
});
