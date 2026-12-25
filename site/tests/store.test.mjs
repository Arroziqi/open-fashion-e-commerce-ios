import assert from "node:assert/strict";
import { test } from "node:test";
import { Cart, MAX_QUANTITY, parsePromo, price, search } from "../prototype/store.js";

const product = (id = "p1", price = 120) => ({ id, price, name: "Rust cable knit jumper", brand: "OF Atelier", categoryId: "knitwear", gender: "Women" });

test("the same variant raises the quantity; a new size or color is a new line", () => {
  const cart = new Cart();
  cart.add(product(), { size: "M", color: "#000" });
  cart.add(product(), { size: "M", color: "#000", quantity: 2 });
  cart.add(product(), { size: "S", color: "#000" });
  cart.add(product(), { size: "M", color: "#FFF" });
  assert.deepEqual(cart.items.map((i) => i.quantity), [3, 1, 1]);
  assert.equal(cart.count, 5);
  assert.equal(cart.subtotal, 600);
});

test("quantities are capped, and zero removes the line", () => {
  const cart = new Cart();
  cart.add(product(), { size: "M", quantity: 500 });
  assert.equal(cart.count, MAX_QUANTITY);
  cart.setQuantity(cart.items[0].key, 0);
  assert.deepEqual(cart.items, []);
  cart.add(product(), { size: "M", quantity: 0 });
  assert.deepEqual(cart.items, []);
});

test("totals match CheckoutTests.swift", () => {
  assert.equal(price({ subtotal: 240, delivery: "express" }).total, 248);
  const sameDay = price({ subtotal: 200, delivery: "sameDay", promo: "OPEN10" });
  assert.equal(sameDay.discount, 20);
  assert.equal(sameDay.total, 195);
  assert.equal(price({ subtotal: 200, delivery: "express", promo: "OPEN10" }).total, 188);
  assert.equal(price({ subtotal: 35.55, delivery: "standard", promo: "OPEN10" }).discount, 3.56);
});

test("promo codes", () => {
  assert.equal(parsePromo(" open10 "), "OPEN10");
  assert.equal(parsePromo("OPEN50"), null);
  assert.equal(parsePromo("toString"), null);
});

test("search needs every word and respects gender", () => {
  const all = [product("knit"), { ...product("suit"), name: "Navy suit jacket", categoryId: "jackets", gender: "Men" }];
  assert.deepEqual(search(all, "navy JACKET").map((p) => p.id), ["suit"]);
  assert.deepEqual(search(all, "navy knit"), []);
  assert.deepEqual(search(all, "of", "Women").map((p) => p.id), ["knit"]);
  assert.deepEqual(search(all, "  "), []);
});
