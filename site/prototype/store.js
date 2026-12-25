// Cart and pricing rules, ported line by line from CartStore.swift and
// CheckoutPricing.swift. site/tests runs the same cases as the Swift tests.

export const MAX_QUANTITY = 99;

export const DELIVERY = {
  standard: { title: "Standard", detail: "3 - 5 days", cost: 0, icon: "Truck" },
  express: { title: "Express", detail: "1 - 2 days", cost: 8, icon: "Shipping" },
  sameDay: { title: "Same Day", detail: "Today, before 9 PM", cost: 15, icon: "DoorToDoor" },
};

const PROMO_RATES = { OPEN10: 0.1 };

export function parsePromo(text) {
  const code = text.trim().toUpperCase();
  return Object.hasOwn(PROMO_RATES, code) ? code : null;
}

export function price({ subtotal, delivery, promo = null }) {
  const deliveryCost = DELIVERY[delivery].cost;
  const discount = promo ? Math.round(subtotal * PROMO_RATES[promo] * 100) / 100 : 0;
  return { subtotal, deliveryCost, discount, total: subtotal - discount + deliveryCost };
}

export class Cart {
  constructor(items = []) {
    this.items = items;
  }
  get count() {
    return this.items.reduce((n, i) => n + i.quantity, 0);
  }
  get subtotal() {
    return this.items.reduce((n, i) => n + i.product.price * i.quantity, 0);
  }
  add(product, { size, color = null, quantity = 1 }) {
    if (quantity <= 0) return;
    const key = [product.id, size, color].join("|");
    const line = this.items.find((i) => i.key === key);
    if (line) line.quantity = Math.min(line.quantity + quantity, MAX_QUANTITY);
    else this.items.push({ key, product, size, color, quantity: Math.min(quantity, MAX_QUANTITY) });
  }
  setQuantity(key, quantity) {
    const line = this.items.find((i) => i.key === key);
    if (!line) return;
    line.quantity = Math.min(Math.max(quantity, 0), MAX_QUANTITY);
    if (line.quantity === 0) this.remove(key);
  }
  remove(key) {
    this.items = this.items.filter((i) => i.key !== key);
  }
  clear() {
    this.items = [];
  }
}

export function search(products, query, gender = null) {
  const words = query.toLowerCase().split(/\s+/).filter(Boolean);
  if (!words.length) return [];
  return products.filter((p) => {
    if (gender && p.gender !== gender) return false;
    const text = [p.name, p.brand, p.categoryId, p.gender].filter(Boolean).join(" ").toLowerCase();
    return words.every((w) => text.includes(w));
  });
}
