const phone = document.querySelector("#phone");
const wide = matchMedia("(min-width: 901px)");
let frame;

// On a wide screen the prototype runs inside the phone. On a small one the
// poster links to it full screen, so there is never a scroll area in a scroll area.
function mount() {
  if (!wide.matches || frame) return;
  frame = document.createElement("iframe");
  frame.title = "Open Fashion web prototype";
  frame.src = "prototype/";
  frame.addEventListener("load", sendTheme);
  phone.querySelector(".poster").replaceWith(frame);
}

const section = document.querySelector("#tokens");
const toggle = document.querySelector("#theme");
let tokens;

function sendTheme() {
  frame?.contentWindow.postMessage({ theme: section.dataset.theme }, location.origin);
}

const ink = (hex) => {
  const [r, g, b] = [1, 3, 5].map((i) => parseInt(hex.slice(i, i + 2), 16) / 255).map((c) => (c <= 0.04045 ? c / 12.92 : ((c + 0.055) / 1.055) ** 2.4));
  return 0.2126 * r + 0.7152 * g + 0.0722 * b > 0.179 ? "#000" : "#fff";
};
const kebab = (s) => s.replace(/([a-z0-9])([A-Z])/g, "$1-$2").toLowerCase();

function paint() {
  const mode = section.dataset.theme;
  document.querySelector("#swatches").innerHTML = tokens.colors
    .map((c) => `<li style="background:${c[mode]};color:${ink(c[mode])}"><span>.${c.name}</span><span>${c[mode]}</span></li>`)
    .join("");
}

toggle.addEventListener("click", () => {
  const dark = section.dataset.theme === "light";
  section.dataset.theme = dark ? "dark" : "light";
  toggle.setAttribute("aria-checked", dark);
  phone.classList.toggle("dark", dark && !!frame);
  if (tokens) paint();
  sendTheme();
});
toggle.setAttribute("aria-label", "Dark mode");

mount();
wide.addEventListener("change", mount);

tokens = await fetch("tokens.json").then((r) => r.json());
paint();
document.querySelector("#type").innerHTML = ["heroAlt", "title", "subTitleLarge", "paragraph", "price"]
  .map((name) => tokens.typography.find((t) => t.name === name))
  .map((t) => `<p class="t-${kebab(t.name)}">${t.name === "price" ? "$120.00" : "New arrival"}</p><small>.${t.name}, ${t.size}/${t.lineHeight} pt${t.tracking ? `, tracking ${t.tracking}` : ""}</small>`)
  .join("");
document.querySelector("#spacing").innerHTML = tokens.spacing.map((s) => `<li><span>.${s.name} ${s.value}</span><i style="width:${s.value}px"></i></li>`).join("");
