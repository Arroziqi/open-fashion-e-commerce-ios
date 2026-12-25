import { Cart, DELIVERY, parsePromo, price, search } from "./store.js";

const $ = (sel, root = document) => root.querySelector(sel);
const screen = $("#screen");
const embedded = window.parent !== window;
document.body.classList.toggle("embedded", embedded);

const esc = (v) => String(v).replace(/[&<>"']/g, (c) => `&#${c.charCodeAt(0)};`);
const money = (n) => (n < 0 ? "-" : "") + "$" + Math.abs(n).toLocaleString("en-US", { minimumFractionDigits: 2, maximumFractionDigits: 2 });
const icon = (name) => `<span class="icon" style="--i:url(../icons/${name}.svg)" aria-hidden="true"></span>`;
const image = (name, alt = "", eager = false) => `<img src="../images/${esc(name)}.jpg" alt="${esc(alt)}" ${eager ? "" : 'loading="lazy"'} decoding="async">`;
const belt = '<div class="belt" aria-hidden="true"><i></i></div>';
const sectionTitle = (text, level = 2) => `<div class="section"><h${level} class="t-title">${text}</h${level}>${belt}</div>`;

// ---- State. The address lives in memory only; the bag survives a reload.

const load = (name) => fetch(`../data/${name}.json`).then((r) => {
  if (!r.ok) throw new Error(`${name}: ${r.status}`);
  return r.json();
});

let products = [], arrivals = [], heroes = [], collections = [], tags = [];
let cart = new Cart();
const favorites = new Set();
const shop = { gender: "All", list: false, page: 1 };
const find = { query: "", gender: null };
const checkout = { address: null, delivery: "standard", promo: null, code: "", promoError: false, payment: "Credit / Debit Card", addressError: false };
let homeTab = "All";
let receipt = null;

function saveCart() {
  try {
    sessionStorage.setItem("bag", JSON.stringify(cart.items.map(({ product, size, color, quantity }) => ({ id: product.id, size, color, quantity }))));
  } catch { /* storage is blocked: the bag just won't survive a reload */ }
}
function restoreCart() {
  try {
    for (const line of JSON.parse(sessionStorage.getItem("bag") ?? "[]")) {
      const product = products.find((p) => p.id === line.id);
      if (product) cart.add(product, line);
    }
  } catch { cart = new Cart(); }
}

// ---- Shared pieces

const heart = (p) => `<button class="heart" data-fav="${p.id}" aria-pressed="${favorites.has(p.id)}" aria-label="Save ${esc(p.name)}">${icon(favorites.has(p.id) ? "HeartFilled" : "Heart")}</button>`;

const card = (p) => `<article class="card"><div class="shot"><a href="#/product/${p.id}" tabindex="-1" aria-hidden="true"><span class="pic">${image(p.image)}</span></a>${heart(p)}</div>
  <a href="#/product/${p.id}"><span class="name t-body-small">${esc(p.name)}</span><span class="price t-price">${money(p.price)}</span></a></article>`;

const listCard = (p) => `<article class="card"><a href="#/product/${p.id}"><span class="pic">${image(p.image)}</span><span class="info"><span class="t-sub-title">${esc(p.brand)}</span><br><span class="muted">${esc(p.name)}</span><br><span class="price t-price">${money(p.price)}</span><br><span class="muted hint">Size ${p.sizes.join(" · ")}</span></span></a>${heart(p)}</article>`;

const lineItem = (i, editable) => `<li class="line-item" data-key="${esc(i.key)}"><div class="pic">${image(i.product.image)}</div><div>
  <p class="t-sub-title">${esc(i.product.brand)}</p><p class="t-body-small muted">${esc(i.product.name)}</p>
  <p class="t-body-small muted variant">Size ${esc(i.size)}${i.color ? `<i style="--c:${esc(i.color)}"></i>` : ""}</p>
  ${editable ? `<div class="stepper"><button data-step="-1" aria-label="One less" ${i.quantity === 1 ? "disabled" : ""}><span>−</span></button><output aria-label="Quantity">${i.quantity}</output><button data-step="1" aria-label="One more" ${i.quantity === 99 ? "disabled" : ""}><span>+</span></button></div>` : `<p class="t-body-small muted">Qty ${i.quantity}</p>`}
  <p class="t-price price">${money(i.product.price)}</p></div>
  ${editable ? `<button class="x" data-remove aria-label="Remove ${esc(i.product.name)}">${icon("Close")}</button>` : "<span></span>"}</li>`;

const totals = (t) => `<div class="row"><span>Subtotal</span><span>${money(t.subtotal)}</span></div><div class="row"><span>Delivery</span><span>${money(t.deliveryCost)}</span></div>
  ${t.discount ? `<div class="row"><span>Discount</span><span>${money(-t.discount)}</span></div>` : ""}<div class="row"><strong class="t-sub-title">Total</strong><span class="t-price" data-total>${money(t.total)}</span></div>`;

const footer = '<footer class="foot">UI kit design by OpenUI · Demo store, nothing is sold or shipped</footer>';

// ---- Screens

const screens = {
  home() {
    const list = (homeTab === "All" ? arrivals : arrivals.filter((p) => p.categoryId === homeTab)).slice(0, 4);
    return { title: "Home", html: `<div class="home">
      <section class="hero" aria-label="Featured">${heroes.map((h, i) => image(h.imageAsset, "", true).replace("<img", `<img class="${i ? "" : "on"}"`)).join("")}
        <div><h1 class="t-hero-alt">${esc(heroes[0].title)}</h1><a class="glass t-button-title" href="#/shop">${esc(heroes[0].cta)}</a>
        <div class="dots">${heroes.map((h, i) => `<button data-hero="${i}" aria-label="Slide ${i + 1}" aria-current="${!i}"><i></i></button>`).join("")}</div></div></section>
      <div style="padding-top:26px">${sectionTitle("New Arrival")}</div>
      <div class="tabs">${["All", "Apparel", "Dress", "Tshirt", "Bag"].map((t) => `<button data-tab="${t}" aria-pressed="${t === homeTab}">${t}</button>`).join("")}</div>
      <div class="grid" id="arrivals">${list.map(card).join("")}</div>
      <a class="more t-body-large" href="#/shop">Explore More ${icon("ForwardArrow")}</a>
      <h2 class="t-title" style="text-align:center">Collections</h2>
      ${collections.map((c) => `<a class="collection ${c.layout}" href="#/shop">${image(c.imageAsset)}<h3 class="t-title">${esc(c.title)}</h3></a>`).join("")}
      <div style="padding-top:30px">${sectionTitle("Just For You")}</div>
      <div class="rail" style="margin-top:14px">${products.slice(0, 6).map(card).join("")}</div>
      <div style="padding-top:20px">${sectionTitle("@Trending")}</div>
      <div class="tags">${tags.map((t) => `<span class="tag">#${esc(t.label)}</span>`).join("")}</div>
      ${footer}</div>` };
  },

  shop() {
    const all = shop.gender === "All" ? products : products.filter((p) => p.gender === shop.gender);
    const pages = Math.max(1, Math.ceil(all.length / 6));
    const shown = all.slice((shop.page - 1) * 6, shop.page * 6);
    return { title: "Category", html: `<div class="pad"><div class="head"><h1 class="t-title">Category</h1><div class="tools">
      <button data-view aria-label="${shop.list ? "Show as grid" : "Show as list"}">${icon(shop.list ? "ListView" : "GridView")}</button></div></div>
      <div class="filters" role="group" aria-label="Filter">${["All", "Women", "Men"].map((g) => `<button class="tag line" data-gender="${g}" aria-pressed="${g === shop.gender}">${g}</button>`).join("")}</div>
      <div class="${shop.list ? "list" : "grid"}">${shown.map(shop.list ? listCard : card).join("")}</div>
      <nav class="pages" aria-label="Pages">${Array.from({ length: pages }, (_, i) => `<button data-page="${i + 1}" ${i + 1 === shop.page ? 'aria-current="page"' : ""} aria-label="Page ${i + 1}">${i + 1}</button>`).join("")}</nav></div>${footer}` };
  },

  product(id) {
    const p = products.find((x) => x.id === id);
    if (!p) return screens.missing();
    const policies = [
      ["Truck", "Free Flat Rate Shipping", "Standard delivery arrives 3 - 5 days after your order is confirmed."],
      ["Tag", "COD Policy", "Pay in cash when your order arrives at your doorstep. Available for orders within the supported service area."],
      ["Refresh", "Return Policy", "Return eligible items within 30 days of delivery in their original condition for a full refund."],
    ];
    return { title: p.name, html: `<form id="buy" data-id="${p.id}">
      <div class="gallery" style="padding-top:${embedded ? 12 : 0}px"><div class="rail" ${p.images.length > 1 ? 'tabindex="0" role="group" aria-label="Product photos"' : ""}>${p.images.map((i, n) => image(i, `${p.name}, photo ${n + 1}`, true)).join("")}</div>
      ${p.images.length > 1 ? `<div class="dots" aria-hidden="true">${p.images.map((_, i) => `<i class="${i ? "" : "on"}"></i>`).join("")}</div>` : ""}</div>
      <div style="padding:16px 20px 24px"><p class="t-sub-title">${esc(p.brand)}</p><h1 class="muted t-body-medium">${esc(p.name)}</h1><p class="t-price price">${money(p.price)}</p>
      <div class="options"><fieldset><legend>Color</legend>${p.colors.map((c, i) => `<label class="swatch"><input type="radio" name="color" value="${c}" aria-label="Color ${i + 1} of ${p.colors.length}" ${i ? "" : "checked"}><span style="--c:${c}"></span></label>`).join("")}</fieldset>
      <fieldset><legend>Size</legend>${p.sizes.map((s, i) => `<label class="${s.length > 3 ? "wide" : ""}"><input type="radio" name="size" value="${esc(s)}" ${i ? "" : "checked"}><span>${esc(s)}</span></label>`).join("")}</fieldset></div></div>
      <div class="add"><button type="submit" class="t-button-title">${icon("Plus")} Add to basket</button>${heart(p)}</div>
      <div class="pad stack"><h2 class="t-title">Description</h2>${p.descriptions.map((d) => `<div><h3 class="t-sub-title">${esc(d.title)}</h3><p class="muted">${esc(d.body)}</p></div>`).join("")}</div>
      <div class="pad" style="padding-top:0"><h2 class="t-title">Policy</h2><div class="policy">${policies.map(([i, t, b], n) => `<details ${n ? "" : "open"}><summary>${icon(i)}${t}${icon("Down")}</summary><p>${b}</p></details>`).join("")}</div></div>
      ${sectionTitle("You may also like")}<div class="grid" style="padding:8px 16px 32px">${products.filter((x) => x !== p).slice(0, 4).map(card).join("")}</div></form>${footer}` };
  },

  bag() {
    if (!cart.items.length) return { title: "Your bag", html: `<div class="empty">${icon("ShoppingBag")}<h1 class="t-title">Your bag is empty</h1><p class="muted">Discover pieces you'll love</p><a class="btn t-button-title" href="#/shop">Start shopping</a></div>` };
    return { title: "Your bag", html: `<div class="pad"><h1 class="t-title">Your bag</h1><ul>${cart.items.map((i) => lineItem(i, true)).join("")}</ul>
      <div class="row total"><span>Subtotal</span><span class="t-price">${money(cart.subtotal)}</span></div><a class="btn t-button-title" href="#/checkout">${icon("ShoppingBag")} Checkout</a></div>` };
  },

  checkout() {
    if (!cart.items.length) return screens.bag();
    const c = checkout, a = c.address, t = price({ subtotal: cart.subtotal, delivery: c.delivery, promo: c.promo });
    return { title: "Checkout", html: `<form id="pay" class="pad" novalidate>${sectionTitle("Checkout", 1)}
      <p class="hint muted" style="text-align:center;padding:8px 0">Simulated checkout. Nothing is charged and nothing leaves this page.</p>
      <section class="block"><h2 class="t-sub-title">Delivery address</h2>${a ? `<div class="address"><p>Home · ${esc(a.name)}</p><p class="t-body-small muted">${esc(a.line)}, ${esc(a.city)}</p></div><a class="btn text" href="#/address">Change address</a>` : `<p class="muted" style="margin-bottom:12px">No address yet. Add one to continue.</p><a class="btn line t-button-title" href="#/address">Add address</a>`}</section>
      <fieldset class="block"><legend class="t-sub-title">Delivery</legend>${Object.entries(DELIVERY).map(([k, d]) => `<label class="choice"><input type="radio" name="delivery" value="${k}" ${k === c.delivery ? "checked" : ""}>${icon(d.icon)}<span>${d.title}<br><span class="t-body-small muted">${d.detail}</span></span><span class="t-price ${d.cost ? "" : "price"}">${money(d.cost)}</span></label>`).join("")}</fieldset>
      <section class="block"><h2 class="t-sub-title">Promo</h2><div class="promo"><label class="field"><span class="sr">Promo code</span><input name="promo" placeholder="Promo code" autocomplete="off" autocapitalize="characters" value="${esc(c.code)}"></label><button type="button" class="btn line t-button-title" data-promo>Apply</button></div>
      <p class="hint ${c.promoError || t.discount ? "error" : "muted"}" style="padding-top:8px" role="status">${t.discount ? `Promo applied: you save ${money(t.discount)}` : c.promoError ? "That code isn't valid. Try OPEN10." : "Demo code: OPEN10"}</p></section>
      <fieldset class="block"><legend class="t-sub-title">Payment method</legend>${["Credit / Debit Card", "Bank Transfer", "Cash on Delivery"].map((m) => `<label class="choice"><input type="radio" name="payment" value="${m}" ${m === c.payment ? "checked" : ""}><span>${m}</span></label>`).join("")}<p class="hint muted">No card details are asked for in this demo.</p></fieldset>
      <section class="block"><h2 class="t-sub-title">Order summary</h2>${cart.items.map((i) => `<div class="row t-body-small"><span class="muted">${esc(i.product.name)} × ${i.quantity}</span><span>${money(i.product.price * i.quantity)}</span></div>`).join("")}<div class="total" style="margin-top:14px">${totals(t)}</div></section>
      <p class="hint error" role="alert" style="text-align:center;padding-bottom:10px">${c.addressError ? "Add a delivery address to continue." : ""}</p>
      <button class="btn t-button-title">${icon("ShoppingBag")} Continue to payment</button></form>` };
  },

  address() {
    const a = checkout.address ?? {};
    const field = (name, label) => `<label class="field"><span class="hint muted">${label}</span><input name="${name}" autocomplete="off" value="${esc(a[name] ?? "")}"></label>`;
    return { title: "Add new address", html: `<form id="address" class="pad stack" novalidate><h1 class="t-title">Add new address</h1>
      <p class="hint muted">Made-up details are fine. They stay in this tab and are gone when you reload.</p>${field("name", "Full name")}${field("line", "Street address")}${field("city", "City")}
      <button type="button" class="btn text" data-sample style="padding:0">Fill in a sample address</button><p class="hint error" role="alert"></p><button class="btn t-button-title">Save address</button></form>` };
  },

  success() {
    if (!receipt) return screens.missing();
    return { title: "Payment successful", html: `<div class="pad" style="text-align:center"><div class="badge-ok"><svg width="30" height="30" viewBox="0 0 24 24" fill="none" stroke="#fff" stroke-width="1.4" stroke-linecap="round" aria-hidden="true"><path d="M5 13l5 6L19 5"/></svg></div>
      <p class="t-hero-alt">${money(receipt.totals.total)}</p><h1 class="t-title">Payment successful</h1><p class="t-body-small muted">Demo order. No payment was taken.</p>
      <div class="receipt" style="text-align:left"><ul>${receipt.items.map((i) => lineItem(i, false)).join("")}</ul><div class="total">${totals(receipt.totals)}</div></div>
      <a class="btn t-button-title" href="#/home">${icon("ShoppingBag")} Continue</a></div>` };
  },

  search() {
    return { title: "Search", html: `<div class="pad"><h1 class="sr">Search</h1><label class="field"><span class="sr">Search products</span><input type="search" id="q" placeholder="Search" value="${esc(find.query)}" autocomplete="off"></label><div id="results" style="padding-top:18px">${results()}</div></div>` };
  },

  profile() {
    const a = checkout.address;
    return { title: "Profile", html: `<div class="pad">${sectionTitle("Profile", 1)}<div class="stack" style="padding-top:24px">
      <h2 class="t-sub-title">Saved addresses</h2>${a ? `<div class="address" style="border-color:transparent"><p>Home · ${esc(a.name)}</p><p class="t-body-small muted">${esc(a.line)}, ${esc(a.city)}</p></div>` : '<p class="muted">No saved address yet.</p>'}
      <h2 class="t-sub-title">Saved pieces</h2>${favorites.size ? `<div class="grid">${products.filter((p) => favorites.has(p.id)).map(card).join("")}</div>` : '<p class="muted">Tap a heart to save a piece.</p>'}
      <p class="hint muted">The iOS app also has a photo picker and personal details here.</p></div></div>` };
  },

  missing: () => ({ title: "Not found", html: `<div class="empty"><h1 class="t-title">Page not found</h1><a class="btn t-button-title" href="#/home">Back to home</a></div>` }),
};

function results() {
  if (!find.query.trim()) return `<h2 class="t-title">Recent searches</h2><div class="tags" style="padding-inline:0">${["Dress", "Jacket", "Bag"].map((t) => `<button class="tag" data-term="${t}">${t}</button>`).join("")}</div>`;
  const found = search(products, find.query, find.gender);
  return `<div class="filters" role="group" aria-label="Filter">${["Women", "Men"].map((g) => `<button class="tag line" data-find="${g}" aria-pressed="${g === find.gender}">${g}</button>`).join("")}</div>
    <p class="hint muted" role="status" style="margin-bottom:12px">${found.length ? `${found.length} ${found.length === 1 ? "piece" : "pieces"}` : `No pieces match “${esc(find.query)}”.`}</p><div class="grid">${found.map(card).join("")}</div>`;
}

// ---- Rendering and navigation

const drawer = $("#drawer");
let current = "";
const scrolls = new Map();

function bar() {
  const n = cart.count, root = current === "#/home" || current === "#/success";
  $("#bar").innerHTML = `<div><button data-menu aria-label="${drawer.hidden ? "Menu" : "Close menu"}" aria-expanded="${!drawer.hidden}" aria-controls="drawer">${icon(drawer.hidden ? "Menu" : "Close")}</button>${root ? "" : `<button data-back aria-label="Back">${icon("Backward")}</button>`}</div>
    <a class="logo" href="#/home" aria-label="Open Fashion home">${icon("Logo")}</a>
    <div><a href="#/search" aria-label="Search">${icon("Search")}</a><a href="#/bag" aria-label="Bag, ${n} ${n === 1 ? "item" : "items"}">${icon("ShoppingBag")}${n ? `<span class="badge" aria-hidden="true">${n}</span>` : ""}</a></div>`;
}

function render({ keepScroll = false, focus = null } = {}) {
  const [, name = "home", id] = location.hash.split("/");
  const known = Object.hasOwn(screens, name) && name !== "missing";
  const view = known ? screens[name](id && decodeURIComponent(id)) : screens.missing();
  const top = screen.scrollTop;
  screen.innerHTML = view.html;
  document.title = `${view.title} · Open Fashion web prototype`;
  bar();
  screen.scrollTop = keepScroll ? top : 0;
  if (focus) $(focus)?.focus({ preventScroll: true });
}

// Each history entry remembers its position, so going back restores the scroll
// offset, and "Back" never walks the page around the phone frame.
let depth = -1;

function navigate() {
  if (current) scrolls.set(depth, screen.scrollTop);
  const first = !current, revisited = history.state?.depth;
  current = location.hash || "#/home";
  depth = revisited ?? depth + 1;
  if (revisited === undefined) { history.replaceState({ depth }, ""); scrolls.delete(depth); }
  drawer.hidden = true;
  screen.inert = false;
  $("#toast").classList.remove("on");
  render();
  if (revisited !== undefined) screen.scrollTop = scrolls.get(depth) ?? 0;
  if (!first) screen.focus({ preventScroll: true });
}
window.addEventListener("hashchange", navigate);

function goBack() {
  if (depth > 0) history.back();
  else location.hash = "#/home";
}

function menu(open) {
  drawer.hidden = !open;
  if (open) {
    const b = $("#bar").getBoundingClientRect();
    drawer.style.setProperty("--drawer-top", `${b.bottom}px`);
    drawer.innerHTML = `<ul>${[["Home", "home"], ["Shop", "shop"], ["New Arrival", "shop"], ["Profile", "profile"]].map(([t, h]) => `<li><a class="t-sub-title-large" href="#/${h}">${t}${icon("ForwardArrow")}</a></li>`).join("")}<li class="note">Blog, Our Story and Contact are in the iOS app only.</li></ul>`;
  }
  screen.inert = open;
  bar();
  (open ? $("a", drawer) : $("[data-menu]"))?.focus();
}

let toastTimer;
function toast(text) {
  const t = $("#toast");
  t.textContent = text;
  t.classList.add("on");
  clearTimeout(toastTimer);
  toastTimer = setTimeout(() => { t.classList.remove("on"); t.textContent = ""; }, 1600);
}

// ---- Events

document.addEventListener("click", (e) => {
  const el = e.target.closest("button, a, #drawer");
  if (!el) return;
  const d = el.dataset;
  if ("menu" in d) return menu(drawer.hidden);
  if (el.id === "drawer") return menu(false);
  if (!drawer.hidden && el.hash === current) return menu(false);
  if ("back" in d) return goBack();
  if (d.fav) {
    favorites.has(d.fav) ? favorites.delete(d.fav) : favorites.add(d.fav);
    const on = favorites.has(d.fav);
    document.querySelectorAll(`[data-fav="${d.fav}"]`).forEach((b) => { b.setAttribute("aria-pressed", on); b.innerHTML = icon(on ? "HeartFilled" : "Heart"); });
    return;
  }
  if (d.tab) { homeTab = d.tab; return render({ keepScroll: true, focus: `[data-tab="${d.tab}"]` }); }
  if (d.hero) return showHero(+d.hero);
  if (d.gender) { Object.assign(shop, { gender: d.gender, page: 1 }); return render({ focus: `[data-gender="${d.gender}"]` }); }
  if ("view" in d) { shop.list = !shop.list; return render({ focus: "[data-view]" }); }
  if (d.page) { shop.page = +d.page; return render({ focus: "h1" }); }
  if (d.term) { find.query = d.term; return render({ focus: "#q" }); }
  if (d.find) { find.gender = find.gender === d.find ? null : d.find; $("#results").innerHTML = results(); return $(`[data-find="${d.find}"]`).focus(); }
  const line = el.closest(".line-item");
  if (line && (d.step || "remove" in d)) {
    const key = line.dataset.key, item = cart.items.find((i) => i.key === key);
    d.step ? cart.setQuantity(key, item.quantity + +d.step) : cart.remove(key);
    saveCart();
    render({ keepScroll: true });
    const again = d.step && $(`[data-key="${CSS.escape(key)}"] [data-step="${d.step}"]:enabled`);
    (again || screen).focus({ preventScroll: true });
    return;
  }
  if ("promo" in d) return applyPromo();
  if ("sample" in d) {
    const f = $("#address");
    f.elements.name.value = "Demo Shopper"; f.elements.line.value = "1 Sample Street"; f.elements.city.value = "Jakarta";
    f.querySelector(".btn:not(.text)").focus();
  }
});

function applyPromo() {
  checkout.code = $("[name=promo]").value;
  if (!checkout.code.trim()) return;
  checkout.promo = parsePromo(checkout.code);
  checkout.promoError = !checkout.promo;
  render({ keepScroll: true, focus: "[name=promo]" });
}

document.addEventListener("change", (e) => {
  const { name, value } = e.target;
  if (name === "delivery") { checkout.code = $("[name=promo]").value; checkout.delivery = value; render({ keepScroll: true, focus: `[value="${value}"]` }); }
  if (name === "payment") checkout.payment = value;
});

document.addEventListener("input", (e) => {
  if (e.target.id !== "q") return;
  find.query = e.target.value;
  $("#results").innerHTML = results();
});

document.addEventListener("keydown", (e) => {
  if (e.key === "Escape" && !drawer.hidden) menu(false);
  if (e.key === "Enter" && e.target.name === "promo") { e.preventDefault(); applyPromo(); }
});

document.addEventListener("submit", (e) => {
  e.preventDefault();
  const form = e.target, data = new FormData(form);
  if (form.id === "buy") {
    cart.add(products.find((p) => p.id === form.dataset.id), { size: data.get("size"), color: data.get("color") });
    saveCart();
    bar();
    toast("Added to basket");
  }
  if (form.id === "address") {
    const a = Object.fromEntries(["name", "line", "city"].map((k) => [k, data.get(k).trim()]));
    if (Object.values(a).includes("")) { $("[role=alert]", form).textContent = "Enter a name, street address and city."; return; }
    Object.assign(checkout, { address: a, addressError: false });
    goBack();
  }
  if (form.id === "pay") {
    if (!checkout.address) { checkout.code = data.get("promo"); checkout.addressError = true; render({ keepScroll: true, focus: "#pay > .btn" }); return; }
    receipt = { items: cart.items, totals: price({ subtotal: cart.subtotal, delivery: checkout.delivery, promo: checkout.promo }) };
    cart = new Cart();
    saveCart();
    Object.assign(checkout, { delivery: "standard", promo: null, code: "", promoError: false });
    location.replace("#/success");
  }
});

screen.addEventListener("scroll", (e) => {
  if (!e.target.closest?.(".gallery")) return;
  const i = Math.round(e.target.scrollLeft / e.target.clientWidth);
  document.querySelectorAll(".gallery .dots i").forEach((dot, n) => dot.classList.toggle("on", n === i));
}, true);

// ---- Hero: advances every 5 seconds, like AppCarousel. Stops for good once
// the visitor picks a slide, and never starts under reduced motion.

let slide = 0, auto = !matchMedia("(prefers-reduced-motion: reduce)").matches;
function showHero(i, manual = true) {
  if (manual) auto = false;
  slide = i;
  const hero = $(".hero");
  if (!hero) return;
  hero.querySelectorAll("img").forEach((el, n) => el.classList.toggle("on", n === i));
  hero.querySelectorAll(".dots button").forEach((el, n) => el.setAttribute("aria-current", n === i));
  $("h1", hero).textContent = heroes[i].title;
  $(".glass", hero).textContent = heroes[i].cta;
}
setInterval(() => {
  const hero = $(".hero");
  if (!auto || document.hidden || !hero) return;
  if (hero.contains(document.activeElement)) return;
  const active = [...hero.querySelectorAll("img")].findIndex((i) => i.classList.contains("on"));
  showHero((active + 1) % heroes.length, false);
}, 5000);

// ---- Theme: the page around the frame can switch it, as iOS would.

addEventListener("message", (e) => {
  if (e.origin === location.origin && ["light", "dark"].includes(e.data?.theme)) document.documentElement.dataset.theme = e.data.theme;
});

try {
  const [p, n, h, c, t] = await Promise.all(["products", "newArrivals", "hero", "homeCollections", "trendingTags"].map(load));
  products = p.products; arrivals = n.products; heroes = h.heroes; tags = t.trendingTags;
  collections = c.homeCollections.sort((a, b) => a.order - b.order);
  restoreCart();
  navigate();
} catch (error) {
  console.error(error);
  screen.innerHTML = '<div class="empty"><h1 class="t-title">Could not load</h1><p class="muted">Check your connection and reload the page.</p></div>';
}
