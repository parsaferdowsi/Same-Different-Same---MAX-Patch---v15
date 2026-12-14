// io16.look.js  -  the look of io16 v15: colours, font, and how buttons, sliders and boxes are drawn.
// Every screen (io16.inputs.js, io16.matrix.js ...) includes this file. Change a colour or the font here.

var FONT = "Rockwell";          // with Shrub activated in Adobe Fonts: "Shrub"
var LIGHT = { paper: [1, 1, 1], ink: [0.075, 0.075, 0.075], soft: [0.42, 0.42, 0.42], hair: [0.74, 0.74, 0.74], faint: [0.925, 0.925, 0.925],
              room: [[0.83, 0.165, 0.125], [0.95, 0.75, 0.04], [0.14, 0.34, 0.77], [0.56, 0.56, 0.56]], tint: 0.42, grey: 0.2 };
var DARK  = { paper: [0.05, 0.05, 0.05], ink: [0.925, 0.925, 0.917], soft: [0.6, 0.6, 0.6], hair: [0.29, 0.29, 0.29], faint: [0.135, 0.135, 0.135],
              room: [[0.91, 0.28, 0.24], [0.95, 0.75, 0.04], [0.36, 0.53, 0.92], [0.64, 0.64, 0.64]], tint: 0.55, grey: 0.25 };
var P = LIGHT;
var MAXCH = 16;                 // the most inputs and the most outputs
var SILENT = 0.00001;           // -100 dB: for a matrix, a 0 would cut the sound off with a click
var PROC = ["Rooms \u00d7", "Freeze", "Grains", "Space 1", "Space 2"], EXTRA = 5;      // three processes and two spaces: columns P1-P3, S1, S2 of the mixer, channels 17-21
function tag(k) { return k < 3 ? "P" + (k + 1) : "S" + (k - 2); }

// numbers of the listen buttons:  1-16 inputs, 17-21 processes and spaces, 22-37 outputs, 38-41 QUAD rooms, 42-45 players, 46-49 delay voices
var HEAR_OUT = MAXCH + EXTRA, HEAR_QUAD = HEAR_OUT + MAXCH, HEAR_LIB = HEAR_QUAD + 4, HEAR_DELAY = HEAR_LIB + 4;

// the matrix and the strips around it share one grid, so they line up
var GRID = { x: 146, w: 786, top: 4, h: 324 };
function colW(n) { return Math.min(78, GRID.w / n); }
function rowH(n) { return Math.min(27, GRID.h / n); }

// loudness: a slider runs from -60 to +6 dB; its left end is off
var OFF = -70;
function dbOf(v) { return v <= 0.005 ? OFF : Math.round((v * 66 - 60) * 2) / 2; }
function vOf(db) { return db <= -60 ? 0 : Math.min(1, (db + 60) / 66); }
function gainOf(db) { return db <= -60 ? 0 : Math.pow(10, db / 20); }
function dbText(db) { return db <= -60 ? "off" : (db > 0 ? "+" : db < 0 ? "−" : "") + String(Math.abs(Math.round(db * 2) / 2)); }

// a name that begins with A, B, C or D and a space belongs to that room (0-3); any other name to none (-1)
function roomOf(name) { var m = /^([A-D])( |$)/.exec(String(name)); return m ? "ABCD".indexOf(m[1]) : -1; }
function roomColor(r) { return r < 0 ? P.ink : P.room[r]; }
function tint(c) { var k = c === P.ink ? P.grey : P.tint; return [0, 1, 2].map(function (q) { return c[q] * k + P.paper[q] * (1 - k); }); }

function ink(c) { mgraphics.set_source_rgba(c[0], c[1], c[2], 1); }
function block(x, y, w, h, c) { if (w <= 0 || h <= 0) return; ink(c); mgraphics.rectangle(x, y, w, h); mgraphics.fill(); }
function frame(x, y, w, h, c) { ink(c); mgraphics.set_line_width(1); mgraphics.rectangle(x + 0.5, y + 0.5, w - 1, h - 1); mgraphics.stroke(); }
function setFont(size, bold) { mgraphics.select_font_face(FONT, "normal", bold ? "bold" : "normal"); mgraphics.set_font_size(size); }
function wide(str, size, bold) { setFont(size, bold); return mgraphics.text_measure(String(str))[0]; }
function say(str, x, y, size, c, align, bold) {          // y = the line the letters stand on
    var w = wide(str, size, bold);
    ink(c || P.ink);
    mgraphics.move_to(align === "center" ? x - w / 2 : align === "right" ? x - w : x, y);
    mgraphics.show_text(String(str));
}
function fit(str, w, size) { str = String(str); while (str.length > 1 && wide(str, size) > w) str = str.substring(0, str.length - 1); return str; }

function sayIn(str, w, x, y, size, c) {                    // a name: smaller letters first, then cut
    while (size > 8.5 && wide(str, size) > w) size -= 0.5;
    say(fit(str, w, size), x, y, size, c);
}

function drawButton(x, y, w, h, text, on, strong, size, onColor) {
    block(x, y, w, h, on ? (onColor || P.ink) : P.paper);
    frame(x, y, w, h, on ? (onColor || P.ink) : strong ? P.ink : P.hair);
    say(text, x + w / 2, y + h / 2 + size * 0.34, size, on ? (onColor ? [1, 1, 1] : P.paper) : P.ink, "center");
}
function drawSlider(x, y, w, h, db, c, size) {
    block(x, y, w * vOf(db), h, tint(c));
    frame(x, y, w, h, P.hair);
    if (w >= 30 && h >= 11) say(dbText(db), x + w / 2, y + h / 2 + size * 0.34, size, P.ink, "center");
}

// a screen keeps its proportions at any size; the mouse is measured the same way
function zoom(b, w, h) { return Math.min((b.rect[2] - b.rect[0]) / w, (b.rect[3] - b.rect[1]) / h); }
function wipe(w, h) { block(-9, -9, w + 99, h + 99, P.paper); }

// A part that is off sleeps: Max calculates nothing in it (mute~). It wakes at once, and goes to sleep when its sound has faded.
// tell(1) = sleep, tell(0) = wake up.   be(on, ms): on or off; ms = how long its sound still needs.   last: done just before it sleeps
function sleeper(tell, last) {
    var s = { asleep: -1, on: -1, done: 0 };
    s.say = function (v) { if (s.asleep === v) return; s.asleep = v; tell(v); };
    s.task = new Task(function () { if (last && !s.done) { s.done = 1; last(); s.task.schedule(100); } else s.say(1); }, this);
    s.be = function (on, ms) {
        on = on ? 1 : 0; if (s.on === on) return;
        s.on = on; s.done = 0; s.task.cancel();
        if (on) s.say(0); else if (s.asleep !== 0) s.say(1); else s.task.schedule(ms);
    };
    s.again = function () { if (s.asleep >= 0) tell(s.asleep); };
    return s;
}
