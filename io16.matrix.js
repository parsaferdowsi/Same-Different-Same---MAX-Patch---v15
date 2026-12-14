// io16.matrix.js  -  the routing matrix: inputs across, outputs down, a small slider in every cell
//   drag in a cell    how much of that input goes to that output       click    off, and on again at the same level
//   double-click      0 dB                                             click an output's name    change it
// A red corner: this mic plays in its own room (its name and the output's name begin with the same letter A-D).
// It also keeps the names and the number of inputs and outputs, and tells them to the rest of the patch.
// out 1: <input> <output> <gain> <ms> for mcs.matrix~      out 2: to the name field      out 3: [s io16]

inlets = 1; outlets = 3;
include("io16.look.js");
mgraphics.init(); mgraphics.relative_coords = 0; mgraphics.autofill = 0;

var W = 940, H = 358;
var ni = 10, no = 12, cells = {}, sent = {}, held = null, target = null, over = "";
var nameIn = ["A instr", "A room", "B instr", "B room", "C instr", "C room", "D instr", "D room", "Synth L", "Synth R"];
var nameOut = ["A west door", "A east door", "B west door", "B east door", "C north balcony", "C floor", "C south balcony",
               "D east overhang", "D balcony", "D west overhang", "D floor east", "D floor west"];
for (var k = nameIn.length; k < MAXCH; k++) nameIn.push("In " + (k + 1));
for (k = nameOut.length; k < MAXCH; k++) nameOut.push("Out " + (k + 1));

// columns on the screen: the inputs, then the processes and spaces (17-21 for the matrix)
function used(i) { return i < ni || i >= MAXCH; }
function chan(c) { return c < ni ? c : MAXCH + c - ni; }
function label(i) { return i < MAXCH ? (i + 1) + " " + nameIn[i] : PROC[i - MAXCH]; }

// ---- the cells ------------------------------------------------------------------------------
function key(i, o) { return i * 100 + o; }
function get(i, o) { return cells[key(i, o)] || { db: 0, on: 0 }; }
function level(i, o) { var c = get(i, o); return c.on ? c.db : OFF; }
function send(i, o) {
    var g = used(i) && o < no ? gainOf(level(i, o)) : 0, q = key(i, o);
    if (!g && !sent[q]) return;                                    // it was never open
    sent[q] = 1;
    if (i === MAXCH + 2) outlet(2, "cloud", o + 1, g);             // the grains find their own way: each one goes to one of these outputs
    else outlet(0, i, o, g || SILENT, 30);
}
function put(i, o, db, on) { cells[key(i, o)] = { db: db, on: on }; send(i, o); notifyclients(); }
function sendAll() { for (var q in cells) send(Math.floor(q / 100), q % 100); }

// ---- to and from the rest of the patch ------------------------------------------------------
function tell() {
    outlet(2, ["names", "in"].concat(nameIn)); outlet(2, ["names", "out"].concat(nameOut));
    outlet(2, "count", ni, no); countWarnings();
}
function bang() { tell(); sendAll(); mgraphics.redraw(); }
function loadbang() { bang(); }
function countWarnings() {
    var n = 0, q, i, o;
    for (q in cells) { i = Math.floor(q / 100); o = q % 100; if (used(i) && o < no && level(i, o) > -60 && ownRoom(i, o)) n++; }
    outlet(2, "warn", n);
}
var spaceHas = [[], []];                                            // for each space: which rooms have a mic in it
function ownRoom(i, o) {
    var r = roomOf(nameOut[o]);
    if (r < 0) return false;
    return i < MAXCH ? roomOf(nameIn[i]) === r : i >= MAXCH + 3 && !!spaceHas[i - MAXCH - 3][r];
}

function anything() {
    var a = arrayfromargs(arguments), m = messagename;
    if (m === "ins") { ni = inRange(a[0]); changed(); }
    else if (m === "outs") { no = inRange(a[0]); changed(); }
    else if (m === "cell") { if (a[0] >= 1 && a[0] <= MAXCH + EXTRA && a[1] >= 1 && a[1] <= MAXCH) { put(a[0] - 1, a[1] - 1, Math.max(OFF, Math.min(6, a[2])), a[2] > -60 ? 1 : 0); countWarnings(); mgraphics.redraw(); } }
    else if (m === "clearcells") { var q; for (q in cells) cells[q].on = 0; sendAll(); notifyclients(); countWarnings(); mgraphics.redraw(); }
    else if (m === "pick") choose(a[0], a[1] - 1);
    else if (m === "rename") setName(a.join(" "));
    else if (m === "dark") { P = a[0] ? DARK : LIGHT; mgraphics.redraw(); }
    else if (m === "spacerooms") { spaceHas[a[0] - 1] = a.slice(1); countWarnings(); mgraphics.redraw(); }
    else if (m === "resend") bang();
}
function inRange(n) { return Math.max(1, Math.min(MAXCH, Math.round(n) || 1)); }
function changed() {
    for (var q in sent) send(Math.floor(q / 100), q % 100);       // what lies outside the new size goes silent
    sendAll(); tell(); notifyclients(); mgraphics.redraw();
}
function choose(which, n) {
    var t = which === "in" ? nameIn : nameOut;
    if (n < 0 || n >= t.length) return;
    target = { t: t, n: n, in_: which === "in" };
    outlet(2, "picked", which === "in" ? "input" : "output", n + 1);
    outlet(1, ["set"].concat(t[n].split(" "))); outlet(1, "select");
    mgraphics.redraw();
}
function setName(text) {
    text = text.replace(/[\r\n,;]/g, " ").replace(/ +/g, " ").replace(/^ | $/g, "");
    if (!target) return;
    target.t[target.n] = text || (target.in_ ? "In " : "Out ") + (target.n + 1);
    target = null; outlet(2, "picked", "done"); outlet(1, "clear"); tell(); notifyclients(); mgraphics.redraw();
}

// saved with the settings: the size, the names, then one short text per output, "input:dB:on/input:dB:on"
function getvalueof() {
    var rows = [], q, o;
    for (o = 0; o < MAXCH; o++) rows.push([]);
    for (q in cells) rows[q % 100].push(Math.floor(q / 100) + ":" + cells[q].db + ":" + cells[q].on);
    return [ni, no].concat(nameIn, nameOut, rows.map(function (r) { return r.join("/") || "-"; }));
}
function setvalueof() {
    var a = arrayfromargs(arguments), i, q;
    if (a.length < 2 + 3 * MAXCH) return;
    ni = inRange(a[0]); no = inRange(a[1]);
    for (q in cells) cells[q].on = 0;
    for (i = 0; i < MAXCH; i++) { nameIn[i] = String(a[2 + i]); nameOut[i] = String(a[2 + MAXCH + i]); readRow(i, String(a[2 + 2 * MAXCH + i])); }
    bang();
}
function readRow(o, text) {
    text.split("/").forEach(function (t) { var n = t.split(":"); if (n.length === 3) cells[key(Number(n[0]), o)] = { db: Number(n[1]), on: Number(n[2]) }; });
}

// ---- the mouse ------------------------------------------------------------------------------
function at(b, x, y) {
    var z = zoom(b, W, H), cw = colW(ni + EXTRA), rh = rowH(no); x /= z; y /= z;
    var i = Math.floor((x - GRID.x) / cw), o = Math.floor((y - GRID.top) / rh);
    if (o < 0 || o >= no || y < GRID.top) return null;
    if (x < GRID.x - 4) return { name: 1, o: o };
    return i >= 0 && i < ni + EXTRA ? { i: chan(i), c: i, o: o, v: (x - GRID.x - i * cw) / (cw - 4), x: x } : null;
}
function onclick(x, y) {
    var c = at(this.box, x, y); held = null;
    if (!c) return;
    if (c.name) outlet(2, "pick", "out", c.o + 1);
    else held = { i: c.i, c: c.c, o: c.o, x: x, moved: 0 };
}
function ondrag(x, y, but) {
    if (!held) return;
    var h = held, z = zoom(this.box, W, H), cw = colW(ni + EXTRA), c = get(h.i, h.o), db;
    if (Math.abs(x - h.x) > 3) h.moved = 1;
    if (!but) {                                                    // let go: a click if the mouse stood still
        held = null;
        if (!h.moved) put(h.i, h.o, c.db <= -60 ? 0 : c.db, c.on ? 0 : 1);
        countWarnings(); mgraphics.redraw(); return;
    }
    if (!h.moved) return;
    db = dbOf(Math.max(0, Math.min(1, (x / z - GRID.x - h.c * cw) / (cw - 4))));
    put(h.i, h.o, db > -60 ? db : c.db, db > -60 ? 1 : 0);
    show(h.i, h.o); mgraphics.redraw();
}
function ondblclick(x, y) {
    var c = at(this.box, x, y); held = null;
    if (c && !c.name) { put(c.i, c.o, 0, 1); countWarnings(); show(c.i, c.o); mgraphics.redraw(); }
}
function show(i, o) {
    var t = label(i) + "  to  " + (o + 1) + " " + nameOut[o] + ":  " + (level(i, o) > -60 ? dbText(level(i, o)) + " dB" : "off");
    if (t !== over) { over = t; outlet(2, "status", t); }
}
function onidle(x, y) { var c = at(this.box, x, y); if (c && !c.name) show(c.i, c.o); else onidleout(); }
function onidleout() { if (over) { over = ""; outlet(2, "status", ""); } }
function onresize() { mgraphics.redraw(); }

// ---- the picture ----------------------------------------------------------------------------
function paint() {
    var z = zoom(this.box, W, H), cw = colW(ni + EXTRA), rh = rowH(no), n, i, o, x, y, db, r, h = rh - Math.min(4, rh * 0.15), s = Math.min(12, rh * 0.62);
    mgraphics.scale(z, z); wipe(W, H);
    for (o = 0; o < no; o++) {
        y = GRID.top + o * rh; r = roomOf(nameOut[o]);
        block(24, y + h * 0.14, 3, h * 0.72, r < 0 ? P.hair : P.room[r]);
        say(o + 1, 45, y + h / 2 + s * 0.34, s, P.soft, "right");
        sayIn(nameOut[o], 94, 49, y + h / 2 + s * 0.34, s, P.ink);
        if (target && !target.in_ && target.n === o) frame(22, y, 120, h, P.ink);
        for (n = 0; n < ni + EXTRA; n++) {
            i = chan(n); x = GRID.x + n * cw; db = level(i, o);
            if (db <= -60) { frame(x, y, cw - 4, h, P.faint); continue; }
            drawSlider(x, y, cw - 4, h, db, i < MAXCH ? roomColor(roomOf(nameIn[i])) : P.ink, Math.min(11, s));
            if (ownRoom(i, o)) {
                ink(P.room[0]); mgraphics.move_to(x + cw - 4 - Math.min(10, h * 0.6), y); mgraphics.line_to(x + cw - 4, y); mgraphics.line_to(x + cw - 4, y + Math.min(10, h * 0.6)); mgraphics.close_path(); mgraphics.fill();
            }
        }
    }
    block(24, 342, W - 24, 1, P.hair);
}
