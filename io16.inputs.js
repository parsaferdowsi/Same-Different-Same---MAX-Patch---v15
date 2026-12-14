// io16.inputs.js  -  the input strips at the top of the mixer: name, level, gain, listen
//   drag up or down in a box    the gain of that input, before the matrix         double-click    0 dB
//   click a name                change it (type in the name field below the matrix)
// out 1: gains for mc.line~      out 2: messages for the whole patch [s io16]      out 3: gains of the processes and spaces, for the mc.line~ in io16.matrix

inlets = 1; outlets = 3;
include("io16.look.js");
mgraphics.init(); mgraphics.relative_coords = 0; mgraphics.autofill = 0;

var W = 940, H = 130, BOX = { y: 37, h: 56 };
var ni = 10, np = EXTRA, nameOf = [], gain = [], listening = [], level = [], held = null;
for (var k = 0; k < MAXCH + EXTRA; k++) { nameOf.push(""); gain.push(0); listening.push(0); level.push(0); }

// columns on the screen: the inputs, then the processes and spaces (channels 17-21)
function used(i) { return i < ni || i >= MAXCH; }
function chan(c) { return c < ni ? c : MAXCH + c - ni; }
function sendGain(i) { if (i < MAXCH) outlet(0, "setvalue", i + 1, used(i) ? gainOf(gain[i]) : 0, 30); else outlet(2, "setvalue", i - MAXCH + 1, gainOf(gain[i]), 30); }
function bang() { for (var i = 0; i < MAXCH + EXTRA; i++) sendGain(i); for (i = MAXCH; i < MAXCH + EXTRA; i++) outlet(1, "gainis", i + 1, gain[i]); mgraphics.redraw(); }
function loadbang() { bang(); }
function getvalueof() { return gain.slice(0, MAXCH + EXTRA); }
function setvalueof() { var a = arrayfromargs(arguments); for (var i = 0; i < MAXCH && i < a.length; i++) gain[i] = Number(a[i]); for (i = 0; i < EXTRA; i++) gain[MAXCH + i] = Number(a[MAXCH + i]) || 0; bang(); }

var visible = 1;
function newLevels(a, n, first) {                                         // has anything moved that the eye can see?
    var i, v, moved = 0;
    for (i = first; i < first + n; i++) { v = Number(a[i - first]) || 0; if (Math.abs(vOf(20 * Math.log(v + 1e-6) / Math.LN10) - vOf(20 * Math.log(level[i] + 1e-6) / Math.LN10)) > 0.008) { level[i] = v; moved = 1; } }
    return moved;
}
function anything() {
    var a = arrayfromargs(arguments), i;
    if (messagename === "levels") { if (newLevels(a, MAXCH, 0) && visible) mgraphics.redraw(); }
    else if (messagename === "striplevels") { if (newLevels(a, EXTRA, MAXCH) && visible) mgraphics.redraw(); }
    else if (messagename === "tab") { visible = a[0] === 0; if (visible) mgraphics.redraw(); }
    else if (messagename === "count") { ni = a[0]; bang(); }
    else if (messagename === "names" && a[0] === "in") { for (i = 1; i < a.length; i++) nameOf[i - 1] = String(a[i]); mgraphics.redraw(); }
    else if (messagename === "ingain") { setGain(a[0] - 1, a[1]); }
    else if (messagename === "listen") { if (a[0] <= MAXCH + EXTRA) { listening[a[0] - 1] = a[1]; mgraphics.redraw(); } }
    else if (messagename === "dark") { P = a[0] ? DARK : LIGHT; mgraphics.redraw(); }
    else if (messagename === "resend") bang();
}
function setGain(i, db) { if (!(i >= 0 && i < MAXCH + EXTRA && used(i))) return; gain[i] = Math.max(OFF, Math.min(6, db)); sendGain(i); if (i >= MAXCH) outlet(1, "gainis", i + 1, gain[i]); notifyclients(); mgraphics.redraw(); }

function at(x) { var cw = colW(ni + np), i = Math.floor((x - GRID.x) / cw); return i >= 0 && i < ni + np ? chan(i) : -1; }
function onclick(x, y) {
    var z = zoom(this.box, W, H), i; x /= z; y /= z; i = at(x); held = null;
    if (i < 0) return;
    if (y < BOX.y) { if (i < MAXCH) outlet(1, "pick", "in", i + 1); }
    else if (y < BOX.y + BOX.h) held = { i: i, y: y, db: gain[i] };
    else if (y > 98 && y < 121) { listening[i] = listening[i] ? 0 : 1; outlet(1, "listen", i + 1, listening[i]); mgraphics.redraw(); }
}
function ondrag(x, y, but) {
    if (!but) { held = null; return; }
    if (!held) return;
    y /= zoom(this.box, W, H);
    setGain(held.i, dbOf(Math.max(0, Math.min(1, vOf(held.db) + (held.y - y) / BOX.h))));
}
function ondblclick(x, y) {
    var z = zoom(this.box, W, H), i = at(x / z); y /= z; held = null;
    if (i >= 0 && y >= BOX.y && y < BOX.y + BOX.h) setGain(i, 0);
}
function onresize() { mgraphics.redraw(); }

function paint() {
    var z = zoom(this.box, W, H), cw = colW(ni + np), n, i, x, w = cw - 4, c, small = cw < 44, y;
    mgraphics.scale(z, z); wipe(W, H);
    say("input gain", 24, 50, 12, P.soft);
    for (n = 0; n < ni + np; n++) {
        i = chan(n); x = GRID.x + n * cw; c = i < MAXCH ? roomColor(roomOf(nameOf[i])) : P.ink;
        say(i < MAXCH ? i + 1 : tag(i - MAXCH), x, 14, small ? 10 : 12, P.soft);
        sayIn(i < MAXCH ? nameOf[i] : PROC[i - MAXCH], w, x, 29, small ? 9 : 12, P.ink);
        block(x, BOX.y + BOX.h * (1 - vOf(20 * Math.log(level[i] + 1e-6) / Math.LN10)), small ? 4 : 8, BOX.h * vOf(20 * Math.log(level[i] + 1e-6) / Math.LN10), c);
        frame(x, BOX.y, w, BOX.h, P.hair);
        y = BOX.y + (BOX.h - 3) * (1 - vOf(gain[i]));
        block(x + (small ? 6 : 12), y, w - (small ? 6 : 12), 3, P.ink);
        if (cw >= 30) say(dbText(gain[i]), x + w - 4, BOX.y + BOX.h - 6, small ? 9 : 12, P.ink, "right");
        drawButton(x, 100, w, 20, small ? "L" : "listen", listening[i], false, small ? 9 : 12);
    }
}
