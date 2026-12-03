import test from "node:test";
import assert from "node:assert/strict";
import { presets } from "./presets.js";

test("names", () => {
  assert.ok(presets.length >= 2);
  for (const name of presets) assert.equal(typeof name, "string");
});
// page-6as5-2ea231
