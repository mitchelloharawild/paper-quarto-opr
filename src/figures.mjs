// Print the HTML mock-up figures to PDF, for the PDF of the paper.
//
// The figures in index.qmd are raw HTML, which Typst cannot draw, so the PDF
// includes Chrome's print of each one instead. Printing keeps the text and SVG
// as vectors, so the figures stay sharp and their text can be selected.
// Render the HTML first, then run
//
//   node src/figures.mjs
//
// which writes figures/<id>.pdf for each figure below, one page cut to the
// figure's size. It needs only Node 18+
// and a Chrome or Chromium (set CHROME to its path if it is not found).

import { spawn } from "node:child_process";
import { existsSync, mkdirSync, writeFileSync } from "node:fs";
import { resolve } from "node:path";
import { pathToFileURL } from "node:url";

const FIGURES = ["fig-banner", "fig-states", "fig-sidebar", "fig-form", "fig-journal", "fig-architecture"];
const PAGE = resolve("_site/index.html");
const OUT = resolve("figures");
const WIDTH = 1200; // wide enough that the page sets the figures at full column width
const SCALE = 1;

const chrome = process.env.CHROME ||
  ["google-chrome", "chromium", "chromium-browser", "/snap/bin/chromium"]
    .find((c) => c.startsWith("/") ? existsSync(c) : true);
if (!existsSync(PAGE)) throw new Error(`${PAGE} not found: run quarto render --to html first`);
mkdirSync(OUT, { recursive: true });

const proc = spawn(chrome, [
  "--headless=new", "--remote-debugging-port=0", "--no-first-run",
  "--user-data-dir=" + resolve(".quarto/figures-chrome"),
  `--window-size=${WIDTH},900`, "about:blank",
], { stdio: ["ignore", "ignore", "pipe"] });

// Chrome prints its DevTools address on stderr once it is listening.
const browserWs = await new Promise((ok, fail) => {
  let err = "";
  proc.stderr.on("data", (d) => {
    err += d;
    const m = err.match(/DevTools listening on (ws:\/\/\S+)/);
    if (m) ok(m[1]);
  });
  proc.on("exit", () => fail(new Error("Chrome exited:\n" + err)));
});

const port = new URL(browserWs).port;
const targets = await (await fetch(`http://127.0.0.1:${port}/json/list`)).json();
const ws = new WebSocket(targets.find((t) => t.type === "page").webSocketDebuggerUrl);
await new Promise((ok) => ws.addEventListener("open", ok, { once: true }));

let next = 0;
const pending = new Map();
const events = [];
ws.addEventListener("message", (e) => {
  const msg = JSON.parse(e.data);
  if (msg.id && pending.has(msg.id)) {
    const { ok, fail } = pending.get(msg.id);
    pending.delete(msg.id);
    msg.error ? fail(new Error(msg.error.message)) : ok(msg.result);
  } else if (msg.method) {
    events.forEach((f) => f(msg));
  }
});
const send = (method, params = {}) => new Promise((ok, fail) => {
  const id = ++next;
  pending.set(id, { ok, fail });
  ws.send(JSON.stringify({ id, method, params }));
});
const once = (method) => new Promise((ok) => events.push((m) => m.method === method && ok(m)));
const evaluate = async (expression) =>
  (await send("Runtime.evaluate", { expression, returnByValue: true, awaitPromise: true })).result.value;

await send("Page.enable");
// Print the figures as they look on screen in light mode, not with the
// page's print styles or the dark theme.
await send("Emulation.setEmulatedMedia", { media: "screen", features: [{ name: "prefers-color-scheme", value: "light" }] });
await send("Emulation.setDeviceMetricsOverride", {
  width: WIDTH, height: 900, deviceScaleFactor: SCALE, mobile: false,
});
const loaded = once("Page.loadEventFired");
await send("Page.navigate", { url: pathToFileURL(PAGE).href });
await loaded;
await evaluate("document.fonts.ready.then(() => true)");
// The live review banner loads after the page and moves everything below it,
// so let it settle, then make the viewport as tall as the page, so that no
// scrolling or resizing moves a figure between measuring it and taking it.
const settle = (ms) => evaluate(`new Promise((ok) => setTimeout(() => ok(true), ${ms}))`);
await settle(3000);
// A wide figure scrolls sideways on a narrow screen; a picture shows all of it.
await evaluate(`(() => {
  const s = document.createElement("style");
  s.textContent = ".opr-tree-scroll, .opr-arch-scroll { overflow: visible !important; width: max-content; }" +
    " ::-webkit-scrollbar { display: none; } * { scrollbar-width: none; }";
  document.head.append(s);
  return true;
})()`);
await send("Emulation.setDeviceMetricsOverride", {
  width: WIDTH, height: await evaluate("document.documentElement.scrollHeight"),
  deviceScaleFactor: SCALE, mobile: false,
});
await settle(500);

// Measure every figure first, as moving one out to print it moves the rest.
const boxes = {};
for (const id of FIGURES) {
  // The figure's content, without its caption, which LaTeX sets itself.
  // A wide figure is measured whole, past the edge of the column.
  boxes[id] = await evaluate(`(() => {
    const el = document.querySelector("#${id} figure > div");
    if (!el) return null;
    const r = el.getBoundingClientRect();
    return { width: Math.ceil(Math.max(r.width, el.scrollWidth)), height: Math.ceil(r.height) };
  })()`);
  if (!boxes[id]) throw new Error(`#${id} not found in ${PAGE}`);
}

for (const id of FIGURES) {
  const box = boxes[id];
  // Make the figure the only thing on a page of its own size. Hiding the rest
  // is not enough: Chrome shrinks a page whose layout is wider than the paper.
  await evaluate(`(() => {
    const el = document.querySelector("#${id} figure > div");
    document.querySelector(".opr-print-target")?.remove();
    el.classList.add("opr-print-target");
    el.style.width = "${box.width}px";
    document.body.prepend(el);
    let s = document.getElementById("opr-print-style");
    if (!s) {
      s = document.createElement("style");
      s.id = "opr-print-style";
      s.textContent = "body > :not(.opr-print-target) { display: none !important; }" +
        " html, body { margin: 0 !important; padding: 0 !important; min-width: 0 !important; }";
      document.head.append(s);
    }
    return true;
  })()`);
  const { data } = await send("Page.printToPDF", {
    paperWidth: box.width / 96, paperHeight: box.height / 96,
    marginTop: 0, marginBottom: 0, marginLeft: 0, marginRight: 0,
    printBackground: true, pageRanges: "1", preferCSSPageSize: false,
  });
  writeFileSync(`${OUT}/${id}.pdf`, Buffer.from(data, "base64"));
  console.log(`figures/${id}.pdf`);
}

ws.close();
proc.kill();
