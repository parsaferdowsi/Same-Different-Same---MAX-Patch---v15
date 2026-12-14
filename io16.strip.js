// io16.strip.js  -  rows of buttons, boxes and sliders. The argument says which row (see ROWS).
// Every control has a name. Using it sends   <name> <value>   to the whole patch [s io16]; a message with that name
// coming back from [r io16] only shows the new value.

inlets = 1; outlets = 1;
include("io16.look.js");
include("io16.controls.js");
mgraphics.init(); mgraphics.relative_coords = 0; mgraphics.autofill = 0;

var warnings = 0, hint = "", renaming = "";
// keep: saved with the settings.   lit: its text when it is on.
var ROWS = {
    top: { w: 1200, h: 92, items: [
        { is: "label", x: 24, y: 33, text: "SAME DIFFERENT SAME", size: 25 },
        { is: "button", name: "audio", x: 541, y: 10, w: 78, text: "audio off", lit: "audio on", strong: 1 },
        { is: "button", name: "outputs", x: 627, y: 10, w: 96, text: "outputs off", lit: "OUTPUTS ON", strong: 1 },
        { is: "button", name: "mute", x: 731, y: 10, w: 60, text: "MUTE" },
        { is: "button", name: "record", x: 799, y: 10, w: 78, text: "RECORD", red: 1 },
        { is: "text", name: "clock", x: 885, y: 28, text: "0:00", soft: 1 },
        { is: "label", x: 938, y: 28, text: "headphones", soft: 1 },
        { is: "slider", name: "phones", x: 1024, y: 10, w: 90, value: -14, keep: 1 },
        { is: "button", name: "dark", x: 1124, y: 10, w: 52, text: "dark", keep: 1 },
        { is: "area", name: "tab", x: 24, y: 48, w: 645, h: 32, value: 0, tabs: ["MIXER", "QUAD", "LIBRARY", "DELAY", "PROCESS", "SPACES", "MAP"] },
        { is: "area", name: "state", x: 680, y: 48, h: 32 } ] },
    size: { w: 420, h: 26, items: [
        { is: "label", x: 24, y: 18, text: "Inputs" }, { is: "box", name: "ins", x: 72, y: 0, w: 44, lo: 1, hi: 16, value: 10 },
        { is: "label", x: 126, y: 18, text: "Outputs" }, { is: "box", name: "outs", x: 182, y: 0, w: 44, lo: 1, hi: 16, value: 12 },
        { is: "button", name: "clearcells", x: 240, y: 0, w: 92, text: "clear matrix", tap: 1 },
        { is: "label", x: 372, y: 18, text: "Name" } ] },
    naming: { w: 370, h: 26, items: [ { is: "text", x: 10, y: 18, size: 12, soft: 1, text: function () { return renaming ? "new name for " + renaming + ", then Return" : "click a name to change it"; } } ] },
    tones: { w: 700, h: 60, items: [
        { is: "label", x: 24, y: 24, text: "Test tone" },
        { is: "choice", name: "tonekind", x: 92, y: 6, w: 100, of: ["pink noise", "white noise", "noise bursts", "sine", "sweep"], value: 0, keep: 1 },
        { is: "box", name: "tonehz", x: 200, y: 6, w: 72, lo: 20, hi: 20000, value: 1000, unit: " Hz", keep: 1, ratio: 1 },
        { is: "box", name: "tonelevel", x: 280, y: 6, w: 64, lo: -60, hi: 0, value: -30, unit: " dB", keep: 1 },
        { is: "label", x: 354, y: 24, text: "to" },
        { is: "box", name: "toneto", x: 374, y: 6, w: 122, lo: -1, hi: 16, value: 1, keep: 1, words: { "-1": "all outputs", "0": "step through" }, before: "output " },
        { is: "button", name: "toneplay", x: 504, y: 6, w: 60, text: "PLAY", strong: 1 },
        { is: "label", x: 24, y: 51, text: "Drag up or down in a box to change it.", soft: 1, size: 12 } ] },
    phones: { w: 500, h: 60, items: [
        { is: "label", x: 10, y: 24, text: "Headphones on outputs" },
        { is: "box", name: "phoneL", x: 172, y: 6, w: 44, lo: 1, hi: 16, value: 13, keep: 1 }, { is: "box", name: "phoneR", x: 215, y: 6, w: 44, lo: 1, hi: 16, value: 14, keep: 1 },
        { is: "area", name: "corner", x: 10, y: 41 },
        { is: "label", x: 26, y: 51, text: "this mic plays in its own room: watch for feedback", soft: 1, size: 12 } ] }
};
var ROW = ROWS[jsarguments.length > 1 ? String(jsarguments[1]) : "top"], IT = ROW.items, W = ROW.w, H = ROW.h;
IT.forEach(function (q) { if (q.value === undefined) q.value = 0; });

function changed(q) { outlet(0, q.name, q.tap ? 1 : q.value); if (q.keep) notifyclients(); if (q.name === "dark") P = q.value ? DARK : LIGHT; }
function bang() { IT.forEach(function (q) { if (q.keep) outlet(0, q.name, q.value); }); mgraphics.redraw(); }
function loadbang() { bang(); }
function getvalueof() { var a = []; IT.forEach(function (q) { if (q.keep) a.push(q.value); }); return a.length ? a : [0]; }
function setvalueof() {
    var a = arrayfromargs(arguments), n = 0;
    IT.forEach(function (q) { if (q.keep && n < a.length) q.value = Number(a[n++]); });
    if (find("dark")) P = find("dark").value ? DARK : LIGHT;
    bang();
}
function anything() {
    var a = arrayfromargs(arguments), m = messagename, q = find(m);
    if (m === "resend") { bang(); return; }
    shared(m, a);
    if (m === "warn" || m === "status") {                              // only the top bar shows them
        if (!q_ || (m === "warn" ? warnings === a[0] : hint === a.join(" "))) return;
        if (m === "warn") warnings = a[0]; else hint = a.join(" ");
    }
    else if (m === "picked") renaming = a[0] === "done" ? "" : a.join(" ");
    else if (m === "count" && find("ins")) { find("ins").value = a[0]; find("outs").value = a[1]; }
    else if (q && q.is === "text") q.text = a.join(" ");
    else if (q && !q.tap && a.length) { q.value = clean(q, Number(a[0])); if (q.keep) notifyclients(); }
    else if (m !== "dark") return;
    mgraphics.redraw();
}

// ---- the tabs, the line at the right of them, and the red corner ------------------------------
var q_ = find("tab");
if (q_) {
    q_.down = function (x) { use(this, Math.min(this.tabs.length - 1, Math.floor(x / 92))); };
    q_.draw = function (q) {
        for (var i = 0; i < q.tabs.length; i++) { frame(q.x + i * 92, q.y, 93, 32, P.hair); say(q.tabs[i], q.x + i * 92 + 46, q.y + 21, 14, P.ink, "center", i === q.value); }
        frame(q.x + q.value * 92, q.y, 93, 32, P.ink);
    };
    find("state").draw = function () {
        if (hint) say(fit(hint, 494, 13), 1176, 69, 13, P.soft, "right");
        else if (warnings) say(warnings + (warnings === 1 ? " cell sends" : " cells send") + " a mic to its own room", 1176, 69, 13, P.room[0], "right");
    };
}
if (find("corner")) find("corner").draw = function (q) { ink(P.room[0]); mgraphics.move_to(q.x, q.y); mgraphics.line_to(q.x + 10, q.y); mgraphics.line_to(q.x + 10, q.y + 10); mgraphics.close_path(); mgraphics.fill(); };

function paint() { drawAll(this.box); }
