// io16.outputs.js  -  what leaves for each speaker: level, gain, limiter (your choice, one by one or all), listen
//   drag in a gain    set it       double-click    0 dB
// out 1: gains for mc.line~      out 2: messages for mc.limi~      out 3: messages for the whole patch [s io16]

inlets = 1; outlets = 3;
include("io16.look.js");
mgraphics.init(); mgraphics.relative_coords = 0; mgraphics.autofill = 0;

var W = 260, H = 514, TOP = 130 + GRID.top;
var X = { meter: 6, gain: 66, limit: 148, listen: 192 };
var no = 12, gain = [], lim = [], listening = [], level = [], at_ = -3, held = null;
for (var k = 0; k < MAXCH; k++) { gain.push(0); lim.push(0); listening.push(0); level.push(0); }

function sendGain(o) { outlet(0, "setvalue", o + 1, o < no ? gainOf(gain[o]) : 0, 30); }
function sendLimit(o) { outlet(1, "setvalue", o + 1, "bypass", lim[o] ? 0 : 1); }
function bang() { outlet(1, "threshold", at_); for (var o = 0; o < MAXCH; o++) { sendGain(o); sendLimit(o); } mgraphics.redraw(); }
function loadbang() { bang(); }
function getvalueof() { return [at_].concat(gain, lim); }
function setvalueof() {
    var a = arrayfromargs(arguments), o;
    if (a.length < 1 + 2 * MAXCH) return;
    at_ = Number(a[0]);
    for (o = 0; o < MAXCH; o++) { gain[o] = Number(a[1 + o]); lim[o] = Number(a[1 + MAXCH + o]); }
    bang();
}
var visible = 1;
function newLevels(a, n) {                                         // has anything moved that the eye can see?
    var i, v, moved = 0;
    for (i = 0; i < n; i++) { v = Number(a[i]) || 0; if (Math.abs(vOf(20 * Math.log(v + 1e-6) / Math.LN10) - vOf(20 * Math.log(level[i] + 1e-6) / Math.LN10)) > 0.008) { level[i] = v; moved = 1; } }
    return moved;
}
function anything() {
    var a = arrayfromargs(arguments), o;
    if (messagename === "levels") { if (newLevels(a, MAXCH) && visible) mgraphics.redraw(); }
    else if (messagename === "tab") { visible = a[0] === 0; if (visible) mgraphics.redraw(); }
    else if (messagename === "count") { no = a[1]; bang(); }
    else if (messagename === "outgain") setGain(a[0] - 1, a[1]);
    else if (messagename === "limit") { if (a[0] >= 1 && a[0] <= MAXCH) setLimit(a[0] - 1, a[1] ? 1 : 0); }
    else if (messagename === "limitall") { for (o = 0; o < MAXCH; o++) setLimit(o, a[0] ? 1 : 0); }
    else if (messagename === "listen") { o = a[0] - 1 - HEAR_OUT; if (o >= 0 && o < MAXCH) { listening[o] = a[1]; mgraphics.redraw(); } }
    else if (messagename === "dark") { P = a[0] ? DARK : LIGHT; mgraphics.redraw(); }
    else if (messagename === "resend") bang();
}
function setGain(o, db) { if (!(o >= 0 && o < no)) return; gain[o] = Math.max(OFF, Math.min(6, db)); sendGain(o); notifyclients(); mgraphics.redraw(); }
function setLimit(o, v) { lim[o] = v; sendLimit(o); notifyclients(); mgraphics.redraw(); }

function onclick(x, y) {
    var z = zoom(this.box, W, H), rh = rowH(no), o; x /= z; y /= z; held = null;
    if (y > 486) {                                                 // the line at the bottom: all limiters
        if (x > 60 && x < 94) anythingAll(1); else if (x > 97 && x < 131) anythingAll(0);
        else if (x > 154 && x < 222) held = { at: at_, y: y };
        return;
    }
    o = Math.floor((y - TOP) / rh);
    if (o < 0 || o >= no) return;
    if (x >= X.gain && x < X.gain + 76) held = { o: o, x: x, db: gain[o] };
    else if (x >= X.limit && x < X.limit + 38) setLimit(o, lim[o] ? 0 : 1);
    else if (x >= X.listen && x < X.listen + 44) { listening[o] = listening[o] ? 0 : 1; outlet(2, "listen", HEAR_OUT + o + 1, listening[o]); mgraphics.redraw(); }
}
function anythingAll(v) { for (var o = 0; o < MAXCH; o++) setLimit(o, v); }
function ondrag(x, y, but) {
    if (!but) { held = null; return; }
    if (!held) return;
    var z = zoom(this.box, W, H); x /= z; y /= z;
    if (held.at !== undefined) { at_ = Math.max(-40, Math.min(0, Math.round(held.at + (held.y - y) / 4))); outlet(1, "threshold", at_); notifyclients(); mgraphics.redraw(); }
    else setGain(held.o, dbOf(Math.max(0, Math.min(1, vOf(held.db) + (x - held.x) / 76))));
}
function ondblclick(x, y) {
    var z = zoom(this.box, W, H), o = Math.floor((y / z - TOP) / rowH(no)); held = null;
    if (x / z >= X.gain && x / z < X.gain + 76) setGain(o, 0);
}
function onresize() { mgraphics.redraw(); }

function paint() {
    var z = zoom(this.box, W, H), rh = rowH(no), h = rh - Math.min(4, rh * 0.15), s = Math.min(12, rh * 0.62), o, y;
    mgraphics.scale(z, z); wipe(W, H);
    say("output level and gain", X.meter, 113, 12, P.soft);
    for (o = 0; o < no; o++) {
        y = TOP + o * rh;
        block(X.meter, y + h * 0.36, 52, h * 0.28, P.faint);
        block(X.meter, y + h * 0.36, 52 * vOf(20 * Math.log(level[o] + 1e-6) / Math.LN10), h * 0.28, level[o] >= 1 ? P.room[0] : P.ink);
        drawSlider(X.gain, y, 76, h, gain[o], P.ink, Math.min(11, s));
        drawButton(X.limit, y, 38, h, "limit", lim[o], false, s);
        drawButton(X.listen, y, 44, h, "listen", listening[o], false, s);
    }
    block(0, 472, W - 24, 1, P.hair);
    say("limit all", X.meter, 506, 13); drawButton(60, 488, 34, 26, "on", 0, false, 13); drawButton(97, 488, 34, 26, "off", 0, false, 13);
    say("at", 136, 506, 13); frame(154, 488, 68, 26, P.hair); say(dbText(at_) + " dB", 188, 506, 13, P.ink, "center");
}
