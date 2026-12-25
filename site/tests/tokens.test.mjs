import assert from "node:assert/strict";
import { test } from "node:test";
import { readTokens } from "../build.mjs";

test("tokens are read from the Swift source", async () => {
  const { colors, spacing, radius, typography } = await readTokens();
  assert.equal(colors.length, 16);
  for (const c of colors) {
    assert.match(c.light, /^#[0-9A-F]{6}$/, c.name);
    assert.match(c.dark, /^#[0-9A-F]{6}$/, c.name);
  }
  assert.equal(colors.find((c) => c.name === "primary").light, "#DD8560");
  assert.equal(spacing.find((s) => s.name === "screenInset").value, 20);
  assert.equal(radius.find((r) => r.name === "tagPill").value, 30);

  assert.equal(typography.length, 14);
  for (const t of typography) assert.ok(t.size > 0 && t.lineHeight > 0, t.name);
  const title = typography.find((t) => t.name === "title");
  assert.deepEqual([title.size, title.lineHeight, title.tracking, title.uppercase], [18, 40, 4, true]);
  assert.equal(typography.find((t) => t.name === "bodySmall").uppercase, false);
});
