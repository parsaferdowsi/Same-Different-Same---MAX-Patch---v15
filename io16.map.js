// io16.map.js  -  the floor plan: put any sound in the rooms, and move the speakers
// A sound is heard from the speakers in its room; the nearer a speaker, the louder. Outside the rooms it is silent.
//   drag             move a sound or a speaker         double-click a sound    take it off the map
// The sounds move: the sounds of QUAD walk from room to room and stand beside the speaker that plays them; library
// players pulse while they play; a ring grows around a speaker when an echo of the DELAY comes out of it; every
// speaker fills with its real level. "In front" shows one kind of sound clearly and the others faintly.
// in: the bus [r io16]; levels (the outputs); echoes (the DELAY's outputs); quadwalk, quadmove, quadheld, quadover, playerat
// out 1: <input> <output> <gain> <ms> for mcs.matrix~      out 2: messages for the whole patch [s io16]

inlets = 1; outlets = 2;
include("io16.look.js");
include("io16.controls.js");
mgraphics.init(); mgraphics.relative_coords = 0; mgraphics.autofill = 0;

var W = 1200, H = 574, S = 4.3, X0 = 110, Y0 = 12 + 82 * S;          // S: screen points per foot; north is up
// the plan, in feet. The Youth Stage is one floor up: drawn below the building.
var ROOMS = [
    { name: "Youth Stage", at: [2, -22], poly: [[0, -44], [42, -44], [42, -18], [0, -18]] },
    { name: "Coffee Room", at: [2, 22], poly: [[0, 0], [42, 0], [42, 26], [0, 26]] },
    { name: "Sanctuary", at: [63, 78], poly: [[61, 0], [115, 0], [115, 82], [61, 82]] },
    { name: "Theatre", at: [-9, 60.5], poly: [[-12, 26], [-12, 64.5], [-1.6, 73.8], [9.9, 77.6], [30, 77.6], [41.4, 73.8], [52, 64.5], [52, 30], [42, 30], [42, 26]] }];
// the speakers: x, y, and for two boxes on one output the second x, y
var FIRST = [[2.2, -28], [39.8, -26.5], [2.2, 14], [39.8, 14], [77, 70, 104, 61], [97, 30, 97, 52], [77, 12, 104, 21], [37.5, 31.5], [20, 74.6], [2.5, 31.5], [40.4, 42], [-10, 44]];
var PROCS = MAXCH + 4, QUADS = PROCS + EXTRA;                          // dots: 0-15 inputs, 16-19 players, 20-24 processes and spaces, 25-28 the rooms of QUAD
var CENTRE = [[21, -32], [21, 12], [88, 41], [20, 52]], spaceHas = [[], []];
var speakers = [], dots = [], sent = {}, chosen = null, i_;

function waiting(n) { return [128 + (n % 4) * 7, 78 - Math.floor(n / 4) * 8]; }                  // beside the plan: silent
function firstSpeakers() { speakers = []; for (var o = 0; o < MAXCH; o++) speakers.push(FIRST[o] ? FIRST[o].slice() : [128 + (o % 4) * 7, -2 - Math.floor((o - 12) / 4) * 6]); }
firstSpeakers();
for (i_ = 0; i_ < QUADS + 4; i_++) { var w_ = i_ >= QUADS ? CENTRE[i_ - QUADS] : waiting(i_ < MAXCH ? i_ % 16 : 16 + i_ - MAXCH); dots.push({ x: w_[0], y: w_[1], on: 0 }); }

function px(x) { return X0 + (x + 12) * S; }
function py(y) { return Y0 - y * S; }
function inside(poly, x, y) {
    var c = false, i, j;
    for (i = 0, j = poly.length - 1; i < poly.length; j = i++)
        if (((poly[i][1] > y) !== (poly[j][1] > y)) && (x < (poly[j][0] - poly[i][0]) * (y - poly[i][1]) / (poly[j][1] - poly[i][1]) + poly[i][0])) c = !c;
    return c;
}
function roomAt(x, y) { for (var r = 0; r < 4; r++) if (inside(ROOMS[r].poly, x, y)) return r; return -1; }

// ---- where a sound is -> how loud each speaker plays it (all together always the same power) -------
function gains(d) {
    var g = [], o, k, s, r = d.on ? roomAt(d.x, d.y) : -1, near, sum = 0, sharp = find("spread").value;
    for (o = 0; o < MAXCH; o++) {
        s = speakers[o]; near = 1e9; g.push(0);
        if (r < 0 || o >= no) continue;
        for (k = 0; k < s.length; k += 2) if (roomAt(s[k], s[k + 1]) === r) near = Math.min(near, Math.pow(d.x - s[k], 2) + Math.pow(d.y - s[k + 1], 2));
        if (near < 1e9) { g[o] = Math.pow(near + 9, -sharp / 2); sum += g[o] * g[o]; }          // 9: three feet of softness
    }
    for (o = 0; o < MAXCH; o++) g[o] = sum > 0 ? g[o] / Math.sqrt(sum) : 0;
    return g;
}
function tell(n) {
    var d = dots[n], g, o;
    if (n >= QUADS) { outlet(1, ["quadplaced", n - QUADS + 1, d.on].concat(d.on ? gains(d) : [])); return; }
    if (n === PROCS + 2) { outlet(1, ["cloudmap", d.on && roomAt(d.x, d.y) >= 0 ? 1 : 0].concat(d.on ? gains(d) : [])); return; }          // the grains
    if (n >= PROCS) { n = MAXCH + n - PROCS; g = gains(d); for (o = 0; o < MAXCH; o++) row(n, o, g[o]); return; }
    if (n >= MAXCH) { outlet(1, ["placed", n - MAXCH + 1, d.on].concat(d.on ? gains(d) : [])); return; }
    g = n < ni ? gains(d) : gains({ on: 0 });
    for (o = 0; o < MAXCH; o++) row(n, o, g[o]);
}
function row(i, o, g) { var key = i * 100 + o; if (g < 0.001 && !sent[key]) return; sent[key] = g >= 0.001; outlet(0, i, o, sent[key] ? g : SILENT, 60); }
function tellAll() { for (var n = 0; n < dots.length; n++) tell(n); }
function warning(n) { var d = dots[n], k = n - PROCS - 3; if (k === 0 || k === 1) return d.on && !!spaceHas[k][roomAt(d.x, d.y)]; return n < MAXCH && d.on && roomOf(nameIn[n]) >= 0 && roomOf(nameIn[n]) === roomAt(d.x, d.y); }

// ---- the controls ---------------------------------------------------------------------------------
function lit(from, n) { var a = [], i; for (i = 0; i < n; i++) a.push(dots[from + i].on); return a; }
var IT = [
    { is: "area", name: "plan", x: 20, y: 0, w: 840, h: 574, draw: drawPlan, down: grab, drag: pull, up: drop, dbl: takeOff },
    { is: "label", x: 884, y: 28, text: "Put on the map", size: 19 },
    { is: "label", x: 884, y: 48, text: "Click a number, then drag it into a room. Speakers", size: 12, soft: 1 },
    { is: "label", x: 884, y: 64, text: "near it play it louder. Double-click it to take it off.", size: 12, soft: 1 },
    { is: "label", x: 884, y: 92, text: "Live inputs", size: 12 }, { is: "chips", name: "live", x: 884, y: 100, w: 292, h: 24, count: function () { return ni; }, on: [] },
    { is: "label", x: 884, y: 144, text: "Library players", size: 12 }, { is: "chips", name: "players", x: 884, y: 151, w: 100, count: 4, on: [] },
    { is: "label", x: 1030, y: 144, text: "QUAD rooms", size: 12 }, { is: "chips", name: "quads", x: 1030, y: 151, w: 100, count: 4, on: [], names: ["A", "B", "C", "D"] },
    { is: "label", x: 884, y: 190, text: "Processes and spaces", size: 12 }, { is: "chips", name: "procs", x: 884, y: 197, w: 292, cell: 34, count: EXTRA, on: [], names: ["P1", "P2", "P3", "S1", "S2"] },
    { is: "label", x: 884, y: 250, text: "nearness" }, { is: "slider", name: "spread", x: 954, y: 233, w: 222, lo: 0.5, hi: 4, dec: 1, value: 1.5, first: 1.5 },
    { is: "label", x: 884, y: 275, text: "left: the whole room. Right: the nearest speaker.", size: 11, soft: 1 },
    { is: "label", x: 884, y: 322, text: "Speakers", size: 19 },
    { is: "label", x: 884, y: 342, text: "Drag a numbered square to move that speaker.", size: 12, soft: 1 }, { is: "label", x: 884, y: 358, text: "Lock them before a show.", size: 12, soft: 1 },
    { is: "button", name: "lock", x: 884, y: 372, w: 138, text: "lock the speakers", lit: "speakers locked" }, { is: "button", name: "first", x: 1030, y: 372, w: 110, text: "first positions", tap: 1 },
    { is: "button", name: "pair", x: 884, y: 408, w: 184, text: pairText, tap: 1 }, { is: "box", name: "which", x: 1076, y: 408, w: 44, lo: 1, hi: 16, value: 6 },
    { is: "text", x: 884, y: 472, size: 12, w: 292, text: about },
    { is: "label", x: 424, y: 412, text: "In front", size: 19 }, { is: "area", name: "front", x: 424, y: 424, w: 412, h: 28, value: 1, draw: drawFront, down: clickFront },
    { is: "text", x: 424, y: 474, size: 12, soft: 1, text: function () { return LEGEND[find("front").value][0]; } }, { is: "text", x: 424, y: 490, size: 12, soft: 1, text: function () { return LEGEND[find("front").value][1]; } },
    { is: "text", x: 424, y: 522, size: 13, text: walking },
    { is: "label", x: 424, y: 556, text: "Squares are speakers: they fill with what really leaves. Red ring: a mic plays in its own room.", size: 12, soft: 1 }];
// ---- what is in front: one kind of sound, or all of them
var FRONT = [["all", 40], ["QUAD", 62], ["Library", 72], ["Delay", 60], ["Live", 50], ["Processes, spaces", 128]], LEGEND = [
    ["Everything at once. Disc: QUAD. Diamond: library. Ring: an echo.", "Empty circle: a live input. Black square: a process or a space."],
    ["Discs: the four sounds, beside the speaker that plays them.", "Red dot: it is being recorded. Letter: a room that plays by the map."],
    ["Diamonds: the four players. They are black and pulse while they play.", "A player that is not on the map stands beside its first output."],
    ["A ring grows around a speaker when an echo comes out of it;", "the louder the echo, the stronger the ring."],
    ["Empty circles: the live inputs. They stay where you put them.", ""],
    ["Black squares: the three processes and the two spaces.", "The grains (P3) fall around their square."]];
function drawFront(q) { var x = q.x; FRONT.forEach(function (f, i) { drawButton(x, q.y, f[1] + 1, 28, f[0], i === q.value, 0, 12); x += f[1]; }); }
function clickFront(x) { for (var i = 0; i < FRONT.length; i++) { if (x < FRONT[i][1]) { find("front").value = i; notifyclients(); return; } x -= FRONT[i][1]; } }
function kindOf(n) { return n < MAXCH ? 4 : n < PROCS ? 2 : n < QUADS ? 5 : 1; }
function clear_(kind) { var f = find("front").value; return f === 0 || f === kind; }          // is this kind of sound in front?
function walking() {
    if (!walk) return "QUAD is not running";
    var a = walk.s.map(function (q, s) { return q.room < 0 ? "" : "sound " + (s + 1) + (q.plays ? (q.out >= 0 ? " on " + (q.out + 1) : " on the map") : " begins"); }).filter(function (t) { return t; });
    return (walk.held ? "paused: " : "now: ") + (a.length ? a.join(", ") : "silence");
}
function pairText() { return speakers[find("which").value - 1].length > 2 ? "take the second box off" : "add a second box to speaker"; }
function letter(n) { return "ABCD".charAt(n - QUADS); }
function about() {
    if (!chosen) return "";
    if (chosen.speaker !== undefined) return "Speaker " + (chosen.speaker + 1) + " " + (nameOut[chosen.speaker] || "");
    var n = chosen.dot, d = dots[n], r = roomAt(d.x, d.y);
    if (n === PROCS + 2 && d.on && r >= 0) return "P3 Grains: " + ROOMS[r].name + ", most grains near the dot";
    return (n < MAXCH ? "Input " + (n + 1) + " " + (nameIn[n] || "") : n < PROCS ? "Player " + (n - MAXCH + 1) : n < QUADS ? tag(n - PROCS) + " " + PROC[n - PROCS] : "QUAD room " + letter(n)) + ": " + (!d.on ? "off the map" : r < 0 ? "outside the rooms, silent" : ROOMS[r].name);
}
function changed(q) {
    var s, k;
    if (q.name === "live") show(q.hit, q.on[q.hit]);
    else if (q.name === "players") show(MAXCH + q.hit, q.on[q.hit]);
    else if (q.name === "procs") show(PROCS + q.hit, q.on[q.hit]);
    else if (q.name === "quads") show(QUADS + q.hit, q.on[q.hit]);
    else if (q.name === "first") { if (!find("lock").value) firstSpeakers(); tellAll(); }
    else if (q.name === "pair") {
        k = find("which").value - 1; s = speakers[k];
        if (!find("lock").value) { if (s.length > 2) s.length = 2; else s.push(s[0] + 8, s[1]); tellAll(); }
    }
    else if (q.name === "spread") tellAll();
    notifyclients();
}
function show(n, on) { find("front").value = kindOf(n); put(n, on); }                  // what you place comes to the front
function put(n, on) { dots[n].on = on ? 1 : 0; chosen = { dot: n }; chips(); tell(n); notifyclients(); mgraphics.redraw(); }
function chips() { find("live").on = lit(0, MAXCH); find("players").on = lit(MAXCH, 4); find("procs").on = lit(PROCS, EXTRA); find("quads").on = lit(QUADS, 4); }

// ---- the mouse on the plan ------------------------------------------------------------------------
function feet(x, y) { return [(x + 20 - X0) / S - 12, (Y0 - y) / S]; }
function under(x, y) {                                             // sounds lie on top of the speakers
    var n, k, s; x += 20;
    for (k = 1; k >= 0; k--) for (n = dots.length - 1; n >= 0; n--) if (seen(n) && (clear_(kindOf(n)) ? 1 : 0) === k && Math.abs(px(dots[n].x) - x) < 13 && Math.abs(py(dots[n].y) - y) < 13) return { dot: n };
    for (n = no - 1; n >= 0; n--) for (s = speakers[n], k = 0; k < s.length; k += 2) if (Math.abs(px(s[k]) - x) < 12 && Math.abs(py(s[k + 1]) - y) < 11) return { speaker: n, box: k };
    return null;
}
function grab(x, y) { chosen = under(x, y); }
function pull(x, y) {
    var f = feet(x, y);
    if (!chosen) return;
    f[0] = Math.max(-18, Math.min(170, f[0])); f[1] = Math.max(-46, Math.min(82, f[1]));
    if (chosen.dot !== undefined) { dots[chosen.dot].x = f[0]; dots[chosen.dot].y = f[1]; tell(chosen.dot); }
    else if (!find("lock").value) { speakers[chosen.speaker][chosen.box] = f[0]; speakers[chosen.speaker][chosen.box + 1] = f[1]; }
}
function drop(moved) { if (!moved || !chosen) return; if (chosen.speaker !== undefined) tellAll(); notifyclients(); }
function takeOff(x, y) { var u = under(x, y); if (u && u.dot !== undefined) put(u.dot, 0); }

// ---- to and from the rest of the patch --------------------------------------------------------------
function bang() { chips(); tellAll(); mgraphics.redraw(); }
function loadbang() { bang(); }
function anything() {
    var a = arrayfromargs(arguments), m = messagename;
    if (m === "levels") { if (grown(a, loud, 0.02)) redraw(); return; }
    if (m === "echoes") { heardEchoes(a); return; }
    if (m === "quadwalk") { next = next || []; next[a[0]] = { plays: a[1], records: a[2], room: a[3], out: a[4], toRoom: a[5], toOut: a[6] }; return; }
    if (m === "quadmove") { was = walk && walk.s; walk = { s: next, was: was, t0: now_(), T: a[0], held: 0 }; next = null; moving(); redraw(); return; }
    if (m === "quadheld") { if (walk) { if (a[0]) walk.held = now_(); else if (walk.held) { walk.t0 += now_() - walk.held; walk.held = 0; } } redraw(); return; }
    if (m === "quadover") { walk = null; redraw(); return; }
    if (m === "playerat") { playing[a[0]] = { on: a[1], onmap: a[2], outs: a.slice(3) }; moving(); redraw(); return; }
    if (m === "tab") { visible = a[0] === 6; if (visible) { moving(); redraw(); } return; }
    if (m === "status" || m === "gainis" || m === "clock" || m === "warn" || m === "evenness" || m === "quadplaced" || m === "cloudmap" || m === "placed") return;
    shared(m, a);
    if (m === "count") tellAll();
    else if (m === "mapplayer") put(MAXCH + a[0] - 1, a[1]);
    else if (m === "mapquad") put(QUADS + a[0] - 1, a[1]);
    else if (m === "mapprocess") { if (a[0] >= 1 && a[0] <= EXTRA) { if (a.length > 2) { dots[PROCS + a[0] - 1].x = a[1]; dots[PROCS + a[0] - 1].y = a[2]; } put(PROCS + a[0] - 1, a.length > 2 ? 1 : a[1]); } }
    else if (m === "spacerooms") { spaceHas[a[0] - 1] = a.slice(1); mgraphics.redraw(); }
    else if (m === "mapinput") { if (a[0] >= 1 && a[0] <= MAXCH) { if (a.length > 2) { dots[a[0] - 1].x = a[1]; dots[a[0] - 1].y = a[2]; } put(a[0] - 1, a.length > 2 ? 1 : a[1]); } }
    else if (m === "resend") bang();
}
function one(v) { return Math.round(v * 10) / 10; }
function getvalueof() {
    return [find("spread").value, find("lock").value].concat(speakers.map(function (s) { return "s:" + s.map(one).join(":"); }), dots.map(function (d) { return "d:" + one(d.x) + ":" + one(d.y) + ":" + d.on; }), "f:" + find("front").value);
}
function setvalueof() {
    var a = arrayfromargs(arguments), n, t;
    if (a.length < 2 + MAXCH + MAXCH + 4) return;
    find("spread").value = Number(a[0]); find("lock").value = Number(a[1]);
    for (n = 0; n < MAXCH; n++) speakers[n] = String(a[2 + n]).split(":").slice(1).map(Number);
    n = 2 + MAXCH + dots.length; if (a.length > n) find("front").value = Number(String(a[n]).split(":")[1]) || 0;
    for (n = 0; n < dots.length && 2 + MAXCH + n < a.length; n++) { t = String(a[2 + MAXCH + n]).split(":"); dots[n] = { x: Number(t[1]), y: Number(t[2]), on: Number(t[3]) }; }
    bang();
}

// ---- what moves ---------------------------------------------------------------------------------------
var walk = null, next = null, was = null, playing = [{}, {}, {}, {}], loud = [], echo = [], clockwork = new Task(turn, this), HALF = 800;      // HALF: a sound leaves 0.8 s before the change and arrives 0.8 s after it
function now_() { return new Date().getTime(); }
function redraw() { if (visible) mgraphics.redraw(); }
function grown(a, into, least) { var i, v, yes = 0; for (i = 0; i < MAXCH; i++) { v = vOf(20 * Math.log((Number(a[i]) || 0) + 1e-6) / Math.LN10); if (Math.abs(v - (into[i] || 0)) > least || (v === 0 && into[i])) { into[i] = v; yes = 1; } } return yes; }
function heardEchoes(a) {                                                 // the level of every output of the DELAY: when it jumps up, a ring starts
    var i, v, e;
    for (i = 0; i < MAXCH; i++) {
        v = vOf(20 * Math.log((Number(a[i]) || 0) + 1e-6) / Math.LN10); e = echo[i] = echo[i] || { v: 0, t: 0, big: 0 };
        if (v > 0.15 && (v > e.v + 0.06 || now_() - e.t > 900)) { e.t = now_(); e.big = v; }          // a sound that goes on sends a new ring every 0.9 s
        e.v = v;
    }
    moving();
}
function busy() {                                                    // is there anything that moves at this moment?
    var t = now_(), p;
    if (echo.some(function (e) { return e && t - e.t < 1000; }) || playing.some(function (q) { return q.on; })) return 1;
    if (!walk || walk.held) return 0;
    p = t - walk.t0; return p < HALF + 150 || p > walk.T - HALF - 150 ? 1 : 0;
}
// 12 pictures a second, only while this tab is open and something moves; otherwise it looks 4 times a second if something is about to move
function moving() { if (visible && !clockwork.going) { clockwork.going = 1; turn(); } }
function turn() {
    var b = busy(); if (b || clockwork.drawn) redraw(); clockwork.drawn = b;
    if (visible && (b || walk || echo.some(function (e) { return e && now_() - e.t < 1500; }))) clockwork.schedule(b ? 80 : 250); else clockwork.going = 0;
}
function between(a, b, e) { return [a[0] + (b[0] - a[0]) * e, a[1] + (b[1] - a[1]) * e]; }
function middle(o) { var s = speakers[o]; return s.length > 2 ? [(s[0] + s[2]) / 2, (s[1] + s[3]) / 2] : s; }
function beside(o, far) {                                            // a place next to a speaker, on the side of the middle of its room
    var m = middle(o), r = roomAt(speakers[o][0], speakers[o][1]), c = r < 0 ? m : CENTRE[r], d = Math.sqrt(Math.pow(c[0] - m[0], 2) + Math.pow(c[1] - m[1], 2)) || 1;
    if (speakers[o].length > 2) return [m[0] - far * 0.4, m[1]];
    return between(m, c, Math.min(1, far / d));
}
function stands(room, out, s) {                                      // where a sound of QUAD is heard: at its speaker, at the letter of its room, or (only recorded) in the middle
    var d = room < 0 ? null : dots[QUADS + room];
    return room < 0 ? null : out >= 0 ? beside(out, 8) : d.on && out === -1 && s ? [d.x, d.y] : CENTRE[room];
}
function walkers() {                                                 // the discs: place, how clear, trail
    var t = (walk.held || now_()) - walk.t0, list = [];
    walk.s.forEach(function (q, s) {
        var old = walk.was && walk.was[s], here = stands(q.room, q.out, q.plays), from = old && old.room >= 0 ? stands(old.room, old.out, old.plays) : null, to = stands(q.toRoom, q.toOut, 1), e, f, at_ = here, part = 1, a = null;
        if (t < HALF) { e = 0.5 + t / HALF / 2; if (here && from) a = [from, here]; else if (here) part = e * 2 - 1; else if (from) { at_ = from; part = 2 - 2 * e; } }
        else if (t > walk.T - HALF) { e = (t - walk.T + HALF) / HALF / 2; if (here && to) a = [here, to]; else if (to) { at_ = to; part = 0; } }
        if (a) { e = Math.min(1, e); f = e * e * (3 - 2 * e); e = Math.max(0, e - 0.22); list.push({ s: s, q: q, at: between(a[0], a[1], f), part: 1, tail: between(a[0], a[1], e * e * (3 - 2 * e)) }); }
        else if (at_ && part > 0.02) list.push({ s: s, q: q, at: at_, part: part });
    });
    return list;
}

// ---- the picture --------------------------------------------------------------------------------------
function pale(c, k) { return [0, 1, 2].map(function (i) { return c[i] * k + P.paper[i] * (1 - k); }); }
function ring(x, y, rad, c, w) { ink(c); mgraphics.set_line_width(w); mgraphics.ellipse(x - rad, y - rad, 2 * rad, 2 * rad); mgraphics.stroke(); }
function disc(x, y, rad, c) { ink(c); mgraphics.ellipse(x - rad, y - rad, 2 * rad, 2 * rad); mgraphics.fill(); }
function diamond(x, y, rad, c, full) { ink(c); mgraphics.set_line_width(1.5); mgraphics.move_to(x, y - rad); mgraphics.line_to(x + rad, y); mgraphics.line_to(x, y + rad); mgraphics.line_to(x - rad, y); mgraphics.close_path(); if (full) mgraphics.fill(); else mgraphics.stroke(); }
// silent things disappear, unless their kind is in front or you are placing them
function seen(n) {
    var d = dots[n], k = kindOf(n), mine = chosen && chosen.dot === n;
    if (!d.on || (n < MAXCH && n >= ni)) return false;
    return mine || k === 4 || k === 5 || find("front").value === k || (k === 2 && !!playing[n - MAXCH].on) || (k === 1 && !walk);
}
function drawDot(i) {
    var d = dots[i], x = px(d.x), y = py(d.y), k = kindOf(i), c = clear_(k), f = c ? P.ink : P.hair, col, p;
    if (k === 4) { col = roomColor(roomOf(nameIn[i])); disc(x, y, 12, P.paper); ring(x, y, 12, c ? col : P.hair, c ? 2.5 : 1); say(i + 1, x, y + 4, 12, f, "center"); }
    else if (k === 2) { p = playing[i - MAXCH]; drawPlayer(i - MAXCH, x, y, !!p.on); }
    else if (k === 5) { if (c) block(x - 13, y - 11, 26, 22, P.ink); else { block(x - 13, y - 11, 26, 22, P.paper); frame(x - 13, y - 11, 26, 22, P.hair); } say(tag(i - PROCS), x, y + 4, 11, c ? P.paper : P.hair, "center"); }
    else { col = c ? P.room[i - QUADS] : P.hair; block(x - 10, y - 10, 20, 20, P.paper); frame(x - 10, y - 10, 20, 20, col); frame(x - 9, y - 9, 18, 18, col); say(letter(i), x, y + 5, 13, f, "center"); }
    if (warning(i) || (chosen && chosen.dot === i)) ring(x, y, 18, warning(i) ? P.room[0] : P.ink, 2);
}
function drawPlayer(n, x, y, on) {
    var c = clear_(2), rad = 15 + (on && c ? 2.5 * Math.sin(now_() / 190 + n * 1.7) : 0);
    diamond(x, y, rad, P.paper, 1); diamond(x, y, rad, c ? P.ink : P.hair, c && on); say(n + 1, x, y + 4, 12, c ? (on ? P.paper : P.ink) : P.hair, "center");
}
function drawWalkers() {
    var c = clear_(1);
    walkers().forEach(function (w) {
        var x = px(w.at[0]), y = py(w.at[1]), col = P.room[w.s], rad = 17 * (0.4 + 0.6 * w.part);
        if (w.tail && c) { ink(pale(col, 0.4)); mgraphics.set_line_width(7); mgraphics.move_to(px(w.tail[0]), py(w.tail[1])); mgraphics.line_to(x, y); mgraphics.stroke(); }
        if (!c) { disc(x, y, 12, P.paper); ring(x, y, 12, P.hair, 1); say(w.s + 1, x, y + 4, 12, P.hair, "center"); return; }
        if (w.q.plays || w.tail) disc(x, y, rad, pale(col, w.part)); else { disc(x, y, rad, P.paper); ring(x, y, rad, col, 3); }
        say(w.s + 1, x, y + 5, 15, w.q.plays || w.tail ? over(col) : P.ink, "center", 1);
        if (w.q.records && !w.tail) { disc(x + 14, y - 13, 6.5, P.paper); disc(x + 14, y - 13, 5, P.room[0]); }
    });
}
function drawPlan() {
    var r, i, k, p, x, y, e, t = now_(), placing = held && held.q.name === "plan" && chosen && chosen.dot !== undefined && dots[chosen.dot].on, g = placing ? gains(dots[chosen.dot]) : loud;
    for (r = 0; r < 4; r++) {
        p = ROOMS[r].poly; ink(P.ink); mgraphics.set_line_width(2); mgraphics.move_to(px(p[0][0]), py(p[0][1]));
        for (i = 1; i < p.length; i++) mgraphics.line_to(px(p[i][0]), py(p[i][1]));
        mgraphics.close_path(); mgraphics.stroke();
        block(px(ROOMS[r].at[0]), py(ROOMS[r].at[1]) - 13, 4, 17, P.room[r]); say(ROOMS[r].name, px(ROOMS[r].at[0]) + 10, py(ROOMS[r].at[1]), 15);
    }
    for (i = 0; i < no; i++) for (p = speakers[i], k = 0; k < p.length; k += 2) {
        x = px(p[k]); y = py(p[k + 1]); e = echo[i];
        block(x - 11, y - 10, 22, 20, P.paper); if (g[i] > 0.02) block(x - 11, y + 10 - 20 * Math.min(1, g[i]), 22, 20 * Math.min(1, g[i]), tint(P.ink));
        frame(x - 11, y - 10, 22, 20, P.ink); say(i + 1, x, y + 4, 12, P.ink, "center");
        if (e && t - e.t < 900) ring(x, y, 15 + (t - e.t) / 900 * 15, pale(clear_(3) ? P.ink : P.hair, 1 - (t - e.t) / 900), clear_(3) ? 1 + 3.5 * e.big : 1);
    }
    // first the faint ones, then what is in front
    for (k = 0; k < 2; k++) {
        for (i = 0; i < 4; i++) { e = playing[i]; if (e.on && !e.onmap && e.outs.length && (clear_(2) ? 1 : 0) === k) { p = beside(e.outs[0], 11); drawPlayer(i, px(p[0]), py(p[1]) + (i % 2 ? 12 : -12), true); } }
        for (i = 0; i < dots.length; i++) if (seen(i) && (clear_(kindOf(i)) ? 1 : 0) === k) drawDot(i);
        if (walk && (clear_(1) ? 1 : 0) === k) drawWalkers();
    }
}
function paint() { drawAll(this.box); }
function notifydeleted() { clockwork.cancel(); }
