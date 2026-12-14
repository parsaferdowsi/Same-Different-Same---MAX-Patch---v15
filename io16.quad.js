// io16.quad.js  -  Beckett's Quad with sounds: four sounds walk through four rooms
// In every move each sound is recorded in the room it has reached, while the recording of its last move plays there,
// on ONE speaker of the room, chosen by chance for every move (shown in the course before it happens), or, if the room
// is set to "map", from the place of that room's letter on the map. The first move of a course records the instrument
// microphone (the performer plays), the other seven the room microphone.
//   Plan               click: which sounds take part in a course        a number: open that course below
//   Course             click: another room for that sound (the sound that was there takes its place)
// out 1: microphones -> sounds 1-4, by hand A-D (mcs.matrix~ 21 8)      out 2: those 8 -> outputs (mcs.matrix~ 8 16)
// out 3: those 8 -> headphones, one per room (mcs.matrix~ 8 4)          out 4: <1-8> <command> for io16.sound and io16.hand
// out 5: fade, reset                                                    out 6: messages for the whole patch [s io16]
// out 7: for the map: which sound is where, and where it goes next

inlets = 1; outlets = 7;
include("io16.look.js");
include("io16.controls.js");
mgraphics.init(); mgraphics.relative_coords = 0; mgraphics.autofill = 0;

var W = 1200, H = 574, self = this, MOST = 40, MOVES = 8, FADE = 60, SHAPE = 92;
var ROOMNAME = ["Youth Stage", "Coffee Room", "Sanctuary", "Theatre"], FILENAME = ["A-YouthStage", "B-CoffeeRoom", "C-Sanctuary", "D-Theatre"];
var BECKETT = "1,13,134,1342,342,42,2,21,214,2143,143,43,3,32,321,3214,214,14,4,43,432,4321,321,21,1".split(",");
var WALK = ["ACBADBCD", "BADBCDAC", "CDACBADB", "DBCDACBA"];                    // the rooms of sounds 1-4 in the 8 moves of a course
var plan = [], walk = [], opened = 0, run = null, sound = [], hand = [], sent = [{}, {}, {}], stamp = "", picks = {}, mapped = [null, null, null, null], c_;

// plan[course][sound] 0/1       walk[course][move][sound] room 0-3: in every move each sound has a room of its own
function beckett() { plan = []; walk = []; for (c_ = 0; c_ < MOST; c_++) { plan.push([1, 2, 3, 4].map(function (s) { return (BECKETT[c_] || "").indexOf(String(s)) >= 0 ? 1 : 0; })); walk.push(firstWalk()); } }
function firstWalk() { var k, w = []; for (k = 0; k < MOVES; k++) w.push(WALK.map(function (t) { return "ABCD".indexOf(t.charAt(k)); })); return w; }
beckett();
for (c_ = 0; c_ < 4; c_++) { sound.push({ even: 1, shape: [], plays: 0, records: 0, room: 0, out: -1 }); hand.push({ rec: 0, file: "" }); }

// ---- the controls ------------------------------------------------------------------------------------------------
var IT = [
    { is: "button", name: "start", x: 24, y: 2, w: 66, text: "START", strong: 1, tap: 1 }, { is: "button", name: "pause", x: 98, y: 2, w: 66, text: "PAUSE", lit: "PAUSED" }, { is: "button", name: "stop", x: 172, y: 2, w: 60, text: "STOP", tap: 1 },
    { is: "box", name: "seconds", x: 240, y: 2, w: 52, lo: 2, hi: 60, value: 24, unit: " s" }, { is: "label", x: 300, y: 20, text: "per move", soft: 1 },
    { is: "label", x: 396, y: 20, text: "Recordings equally loud" }, { is: "button", name: "even", x: 578, y: 2, w: 40, text: "on", value: 1 }, { is: "box", name: "want", x: 626, y: 2, w: 66, lo: -40, hi: -6, value: -20, unit: " dB" },
    { is: "label", x: 702, y: 20, text: "boost at most", soft: 1 }, { is: "box", name: "boost", x: 792, y: 2, w: 58, lo: 0, hi: 40, value: 24, unit: " dB" },
    { is: "text", x: 1176, y: 20, text: where, align: "right" },
    { is: "label", x: 24, y: 54, text: "Plan", size: 19 }, { is: "label", x: 74, y: 53, text: "click to add or take out a sound; click a number to open that course", size: 12, soft: 1 },
    { is: "label", x: 916, y: 53, text: "Courses" }, { is: "box", name: "courses", x: 972, y: 36, w: 40, lo: 1, hi: MOST, value: 25 }, { is: "button", name: "clearplan", x: 1020, y: 36, w: 50, text: "clear", tap: 1 }, { is: "button", name: "beckettplan", x: 1078, y: 36, w: 98, text: "Beckett's plan", tap: 1 },
    { is: "area", name: "plan", x: 104, y: 66, w: 1072, h: 94, draw: drawPlan, down: clickPlan }, { is: "area", name: "walk", x: 104, y: 186, w: 1072, h: 104, draw: drawWalk, down: clickWalk }];
[1, 2, 3, 4].forEach(function (s, i) { IT.push({ is: "label", x: 24, y: 98 + i * 18, text: "Sound " + s, size: 12 }, { is: "label", x: 24, y: 223 + i * 21, text: "Sound " + s, size: 12 }); });
IT.push({ is: "text", x: 24, y: 183, size: 15, text: function () { return "Where each sound goes in course " + (opened + 1); } }, { is: "label", x: 318, y: 183, size: 12, soft: 1, text: "click a room to change it; the number at its right is the speaker that plays the sound there" },
    { is: "area", x: 24, y: 296, draw: function () { block(24, 298, 1152, 1, P.hair); } });
[0, 1, 2, 3].forEach(function (r) {
    var x = 24 + r * 292, y = 306, col = function () { return P.room[r]; };
    IT.push({ is: "area", name: "room" + r, x: x, y: y, w: 276, h: 106, draw: function (q) { drawRoom(q, r); } });
    ["instrument", "room mic", "playback"].forEach(function (t, k) {
        IT.push({ is: "label", x: x, y: y + 127 + k * 25, text: t, size: 12 });
        if (k < 2) IT.push({ is: "box", name: "mic" + k + r, x: x + 66, y: y + 112 + k * 25, w: 46, h: 22, size: 12, lo: 1, hi: MAXCH, value: r * 2 + k + 1, before: "in " });
        IT.push({ is: "slider", name: "gain" + k + r, x: x + 118, y: y + 112 + k * 25, w: 106, h: 22, value: 0, color: col }, { is: "button", name: "hear" + k + r, x: x + 230, y: y + 112 + k * 25, w: 46, h: 22, size: 12, text: "listen" });
    });
    IT.push({ is: "button", name: "mapped" + r, x: x + 58, y: y + 162, w: 54, h: 22, size: 12, text: "random", lit: "map" },
        { is: "label", x: x, y: y + 204, text: "out", size: 12 }, { is: "chips", name: "outs" + r, x: x + 24, y: y + 189, w: 252, h: 22, count: function () { return no; }, on: [], color: col, when: function () { return !mapped[r]; } },
        { is: "label", x: x + 24, y: y + 204, text: "drag " + "ABCD".charAt(r) + " on the map", size: 12, soft: 1, when: function () { return !!mapped[r]; } },
        { is: "label", x: x, y: y + 240, text: "by hand", size: 12 }, { is: "choice", name: "handmic" + r, x: x + 52, y: y + 224, w: 76, h: 24, size: 12, of: ["instrument", "room mic"], value: 0 },
        { is: "button", name: "handrec" + r, x: x + 134, y: y + 224, w: 70, h: 24, size: 12, text: "record", lit: "recording", red: 1 }, { is: "button", name: "handplay" + r, x: x + 210, y: y + 224, w: 66, h: 24, size: 12, text: "play", lit: "playing" });
});
[[0, 1], [2, 3], [4, 5, 6], [7, 8, 9, 10, 11]].forEach(function (list, r) { list.forEach(function (o) { find("outs" + r).on[o] = 1; }); });
function get(n) { return find(n).value; }

function changed(q) {
    var m = /^([a-z]+)([0-2])?([0-3])$/.exec(q.name), r;
    if (q.name === "start") begin();
    else if (q.name === "pause") pause(q.value);
    else if (q.name === "stop") stopAll();
    else if (q.name === "clearplan") plan.forEach(function (p) { p[0] = p[1] = p[2] = p[3] = 0; }), repick();
    else if (q.name === "beckettplan") { beckett(); find("courses").value = 25; repick(); }
    else if (q.name === "courses") { opened = Math.min(opened, q.value - 1); repick(); }
    else if (q.name === "even" || q.name === "want" || q.name === "boost") { tellEven(); levels(); }
    if (m && q.name !== "plan") {
        r = Number(m[3]);
        if (m[1] === "gain" || m[1] === "mic") { levels(); hands(r); }
        else if (m[1] === "hear" && m[2] === "2") outlet(5, "listen", HEAR_QUAD + r + 1, q.value);
        else if (m[1] === "hear") outlet(5, "listen", get("mic" + m[2] + r), q.value);
        else if (m[1] === "handmic") hands(r);
        else if (m[1] === "mapped") outlet(5, "mapquad", r + 1, q.value);
        else if (m[1] === "outs") repick();
        else if (m[1] === "handrec") handRecord(r, q.value);
        else if (m[1] === "handplay") { if (q.value && !hand[r].file) { q.value = 0; outlet(5, "status", "record something by hand first"); } outlet(3, r + 5, "play", q.value); hands(r); }
    }
    hearing(); notifyclients();
}
function tellEven() { outlet(5, "evenness", get("even"), get("want"), get("boost")); }
function hearing() { for (var r = 0; r < 4; r++) { find("hear0" + r).value = listening[get("mic0" + r)] ? 1 : 0; find("hear1" + r).value = listening[get("mic1" + r)] ? 1 : 0; find("hear2" + r).value = listening[HEAR_QUAD + r + 1] ? 1 : 0; } }

// ---- plan and course: the drawings you click ------------------------------------------------------------------------
function wide_() { return 1072 / get("courses"); }
function drawPlan(q) {
    var n = get("courses"), w = wide_(), c, s, x, now = run ? run.c : -1, size = Math.min(12, w * 0.45);
    for (c = 0; c < n; c++) {
        x = q.x + c * w;
        if (c === opened) frame(x, q.y, w - 3, 17, P.ink);
        say(c + 1, x + w / 2 - 1, q.y + 13, size, P.ink, "center", c === now);
        for (s = 0; s < 4; s++) block(x, q.y + 20 + s * 18, w - 3, 15, !plan[c][s] ? P.faint : c < now ? tint(P.room[s]) : P.room[s]);
        if (c === now) block(x, q.y + 91, w - 3, 3, P.ink);
    }
}
function clickPlan(x, y) {
    var c = Math.floor(x / wide_()), s = Math.floor((y - 20) / 18);
    if (c >= get("courses")) return;
    if (y < 18) opened = c; else if (s >= 0 && s < 4) { plan[c][s] = plan[c][s] ? 0 : 1; opened = c; repick(); notifyclients(); }
}
function drawWalk(q) {
    var k, s, x, y, on, now, w = 134, r, o, h;
    for (k = 0; k < MOVES; k++) {
        x = q.x + k * w; now = run && run.c === opened && run.k === k; h = happens(opened * MOVES + k); o = picksOf(opened * MOVES + k);
        say("move " + (k + 1) + (now ? ", now" : ""), x, q.y + 16, 12, now ? P.ink : P.soft, "left", now);
        for (s = 0; s < 4; s++) {
            y = q.y + 22 + s * 21; on = plan[opened][s];
            frame(x, y, w - 3, 19, on ? (now ? P.ink : P.hair) : P.faint);
            r = walk[opened][k][s];
            if (on) { block(x, y, 4, 19, P.room[s]); sayIn("ABCD".charAt(r) + " " + ROOMNAME[r], 88, x + 9, y + 14, 12, P.ink); }
            if (on && h[s].plays) { if (mapped[r]) say("map", x + w - 8, y + 14, 11, P.soft, "right"); else say(o[s] < 0 ? "\u2212" : o[s] + 1, x + w - 8, y + 14, 13, P.ink, "right", 1); }
        }
    }
}
function clickWalk(x, y) {
    var k = Math.floor(x / 134), s = Math.floor((y - 22) / 21), w, from, other;
    if (k < 0 || k >= MOVES || s < 0 || s > 3 || !plan[opened][s]) return;
    w = walk[opened][k]; from = w[s]; other = w.indexOf((from + 1) % 4); w[s] = w[other]; w[other] = from; repick(); notifyclients();
}

// ---- what happens in move m: for each sound its room, if it plays (what move m-1 recorded) and if it is recorded ----------
function happens(m) {
    var n = get("courses"), c = Math.floor(m / MOVES), k = m % MOVES, w = walk[Math.min(c, n - 1)][k], before = m > 0 ? Math.floor((m - 1) / MOVES) : -1;
    return [0, 1, 2, 3].map(function (s) { return { room: w[s], plays: before >= 0 && before < n && plan[before][s] ? 1 : 0, records: c < n && plan[c][s] ? (k === 0 ? 1 : 2) : 0 }; });
}
// the speaker of every playback, by chance but decided ahead, so the course can show it: never twice the same in a room
function picksOf(m) {
    var h, b, last, back;
    if (picks[m]) return picks[m];
    h = happens(m);
    picks[m] = h.map(function (q) {
        if (!q.plays) return -1;
        var list = outsOf(q.room); last = -1;
        for (b = m - 1; b >= 0 && b > m - 9 && last < 0; b--) if (picks[b]) { back = happens(b); back.forEach(function (p, s) { if (p.plays && p.room === q.room) last = picks[b][s]; }); }
        if (list.length > 1) list = list.filter(function (o) { return o !== last; });
        return list.length ? list[anyOf(list.length)] : -1;
    });
    return picks[m];
}
function repick() { for (var m in picks) if (!run || Number(m) > run.m) delete picks[m]; mgraphics.redraw(); }       // what sounds now stays where it is
function over_(m) { return m >= get("courses") * MOVES && !happens(m).some(function (h) { return h.plays; }); }

// the four sounds and the four "by hand" sleep when nothing is recorded or played in them
var beds = [0, 1, 2, 3, 4, 5, 6, 7].map(function (i) { return sleeper(function (v) { outlet(3, i + 1, "asleep", v, 1); }); });
function sounding() { for (var s = 0; s < 4; s++) beds[s].be(run && (sound[s].plays || sound[s].records), 200); }
function tellMap() {                                                 // quadwalk <sound> <plays> <records> <room> <speaker>  then the same for the next move;  -1: none
    var s, n = happens(run.m + 1), o = picksOf(run.m + 1), q;
    for (s = 0; s < 4; s++) { q = sound[s]; outlet(6, "quadwalk", s, q.plays, q.records, q.plays || q.records ? q.room : -1, q.out, n[s].plays || n[s].records ? n[s].room : -1, o[s]); }
    outlet(6, "quadmove", run.T);
}

// ---- the clock -------------------------------------------------------------------------------------------------------------
var endTask = new Task(endMove, this), fadeTask = new Task(function () { outlet(4, "fade", 0); }, this), tickTask = new Task(tick, this), stopTask = new Task(stopped, this);
function two(n) { return (n < 10 ? "0" : "") + n; }
function nowStamp() { var d = new Date(); return d.getFullYear() + two(d.getMonth() + 1) + two(d.getDate()) + "-" + two(d.getHours()) + two(d.getMinutes()) + two(d.getSeconds()); }
function buffer(s, m) { return "s" + (s + 1) + (m % 2 ? ".B" : ".A"); }
function toBuffer(name, a) { var b = new Buffer(name); b.send.apply(b, a); }

function begin() {
    if (run) { outlet(5, "status", "QUAD is already running: STOP first"); return; }
    if (!plan.slice(0, get("courses")).some(function (p) { return p[0] + p[1] + p[2] + p[3]; })) { outlet(5, "status", "the plan is empty"); return; }
    stopTask.cancel(); stamp = nowStamp();
    run = { m: 0, c: 0, k: 0, T: get("seconds") * 1000, t0: 0, left: 0 };
    for (var s = 0; s < 4; s++) { toBuffer(buffer(s, 0), ["setsize", run.T]); toBuffer(buffer(s, 1), ["setsize", run.T]); sound[s].even = 1; sound[s].shape = []; }
    outlet(4, "fade", 0); opened = 0; find("pause").value = 0;
    move(0); tickTask.interval = 300; tickTask.repeat();
}
function move(m) {
    var h = happens(m), s, q, r, o = picksOf(m);
    run.m = m; run.c = Math.floor(m / MOVES); run.k = m % MOVES;
    if (run.k === 0 && run.c < get("courses")) opened = run.c;
    for (s = 0; s < 4; s++) {
        q = sound[s]; q.plays = h[s].plays; q.records = h[s].records; q.room = r = h[s].room; q.out = -1;
        toBuffer(buffer(s, m), ["clear"]); outlet(3, s + 1, "record", buffer(s, m)); outlet(3, s + 1, "play", buffer(s, m + 1));
        q.out = o[s];
        q.file = q.records ? stamp + "_c" + two(run.c + 1) + "m" + (run.k + 1) + "_" + FILENAME[r] + "_in" + get((q.records === 1 ? "mic0" : "mic1") + r) + "_s" + (s + 1) + "_" + (q.records === 1 ? "inst" : "room") + ".wav" : "";
    }
    sounding(); levels(); outlet(4, "reset"); outlet(4, "fade", 1); tellMap();
    run.t0 = new Date().getTime(); clocks(run.T); tick();
}
function clocks(ms) { fadeTask.schedule(Math.max(1, ms - FADE)); endTask.schedule(Math.max(FADE, ms)); }
function endMove() {
    if (!run) return;
    keep(0);
    if (over_(run.m + 1)) { finish("the piece is over"); return; }
    move(run.m + 1);
}
function keep(ms) {                                                // what this move recorded: how loud is it, and into the library
    var s, q, l, name, dir = folderOf("library", self.patcher.filepath);
    for (s = 0; s < 4; s++) {
        q = sound[s]; if (!q.records) { q.shape = []; continue; }
        name = buffer(s, run.m); if (ms) toBuffer(name, ["crop", 0, ms]);
        l = look(name, SHAPE); q.level = l; q.even = 1; q.shape = l.shape;
        if (dir && q.file) toBuffer(name, ["writewave", dir + q.file]);
    }
}
function pause(v) {
    if (!run) { find("pause").value = 0; return; }
    var t = new Date().getTime();
    if (v) { run.left = Math.max(200, run.T - (t - run.t0)); run.paused = 1; fadeTask.cancel(); endTask.cancel(); outlet(4, "fade", 0); outlet(6, "quadheld", 1); }
    else if (run.paused) { run.paused = 0; run.t0 = t - (run.T - run.left); outlet(4, "fade", 1); clocks(run.left); outlet(6, "quadheld", 0); }
    tick();
}
function stopAll() {
    if (!run || run.stopping) return;
    run.stopping = 1; run.gone = run.paused ? run.T - run.left : new Date().getTime() - run.t0;
    endTask.cancel(); fadeTask.cancel(); outlet(4, "fade", 0); stopTask.schedule(FADE + 30);
}
function stopped() { if (run) { if (run.gone > 500) keep(Math.min(run.T, run.gone)); finish("QUAD stopped"); } }
function finish(text) {
    run = null; picks = {}; tickTask.cancel(); endTask.cancel(); fadeTask.cancel(); outlet(4, "fade", 0); find("pause").value = 0;
    for (var s = 0; s < 4; s++) { sound[s].plays = sound[s].records = 0; sound[s].shape = []; sound[s].out = -1; }
    sounding(); outlet(6, "quadover"); levels(); outlet(5, "status", text); outlet(5, "newfile"); mgraphics.redraw();
}
function secondsLeft() { return run ? Math.max(0, Math.ceil((run.paused ? run.left : run.T - (new Date().getTime() - run.t0)) / 1000)) : 0; }
function where() { return !run ? "stopped" : run.c >= get("courses") ? "the last sounds come home, " + secondsLeft() + " s" : "course " + (run.c + 1) + " of " + get("courses") + ", move " + (run.k + 1) + " of 8, " + secondsLeft() + " s"; }
function tick() { var t = where(); if (t !== run_) { run_ = t; if (run) outlet(5, "status", "QUAD: " + t); } if (visible) mgraphics.redraw(); }
var run_ = "";

// ---- the sound: which microphone goes where, and how loud ----------------------------------------------------------------------
function setCell(which, i, o, g, ms) { var k = i * 100 + o; if (g < 0.00002 && !sent[which][k]) return; if (sent[which][k] === g) return; sent[which][k] = g < 0.00002 ? 0 : g; outlet(which, i, o, g < 0.00002 ? SILENT : g, ms); }
function outsOf(r) { var a = [], o; for (o = 0; o < no; o++) if (find("outs" + r).on[o]) a.push(o); return a; }
function at_(r, o, out) { return mapped[r] ? mapped[r][o] || 0 : o === out ? 1 : 0; }          // how much of a sound in room r output o gets
function levels(ms) {
    var s, i, o, r, q, g, e;
    for (s = 0; s < 4; s++) {
        q = sound[s]; r = q.room; e = get("even") && q.level && q.plays ? evenGain(q.level, get("want"), get("boost")) : 1;
        for (i = 0; i < MAXCH; i++) setCell(0, i, s, q.records && i === get((q.records === 1 ? "mic0" : "mic1") + r) - 1 ? gainOf(get((q.records === 1 ? "gain0" : "gain1") + r)) : 0, 5);
        g = q.plays ? e * gainOf(get("gain2" + r)) : 0;
        for (o = 0; o < MAXCH; o++) setCell(1, s, o, g * at_(r, o, q.out), ms || 5);
        for (o = 0; o < 4; o++) setCell(2, s, o, o === r ? g : 0, 5);
    }
}
function hands(r) {                                                 // recording a room yourself, and playing it back there
    var i, o, k = get("handmic" + r), on = get("handplay" + r), outs = find("outs" + r).on, g = on ? gainOf(get("gain2" + r)) * (hand[r].even || 1) : 0;
    for (i = 0; i < MAXCH; i++) setCell(0, i, 4 + r, i === get("mic" + k + r) - 1 ? gainOf(get("gain" + k + r)) : 0, 20);
    beds[4 + r].be(on || get("handrec" + r), 1200);
    if (on && hand[r].out === undefined) hand[r].out = outsOf(r)[anyOf(outsOf(r).length)];
    if (!on) hand[r].out = undefined;
    for (o = 0; o < MAXCH; o++) setCell(1, 4 + r, o, g * at_(r, o, hand[r].out), 30);
    setCell(2, 4 + r, r, g, 30);
}
function handRecord(r, on) {
    var dir = folderOf("library", self.patcher.filepath), f;
    beds[4 + r].be(on || get("handplay" + r), 1200);
    if (on) {
        if (!dir) beds[4 + r].be(0, 0);
        if (!dir) { find("handrec" + r).value = 0; outlet(5, "status", "save the patch first"); return; }
        f = dir + nowStamp() + "_hand_" + FILENAME[r] + "_" + (get("handmic" + r) ? "room" : "inst") + ".wav";
        hand[r].next = f; outlet(3, r + 5, "open", f); outlet(3, r + 5, "run", 1);
    } else { outlet(3, r + 5, "run", 0); if (hand[r].next) { hand[r].file = hand[r].next; outlet(3, r + 5, "file", hand[r].file); } }
}

// ---- one room ---------------------------------------------------------------------------------------------------------------------
function drawRoom(q, r) {
    var s, p = null, n = null, next, big, small, x = q.x, y = q.y, part = run ? (run.paused ? run.T - run.left : new Date().getTime() - run.t0) / run.T : 0;
    block(x, y, q.w, 4, P.room[r]); say("ABCD".charAt(r), x, y + 24, 19); say(ROOMNAME[r], x + 22, y + 24, 19);
    if (run) {
        for (s = 0; s < 4; s++) if (sound[s].room === r && (sound[s].plays || sound[s].records)) p = sound[s];
        next = happens(run.m + 1); for (s = 0; s < 4; s++) if (next[s].room === r && (next[s].plays || next[s].records)) n = s;
    }
    s = p ? sound.indexOf(p) + 1 : 0;
    big = !run ? "" : !p ? "Nothing here" : p.records === 1 ? "PERFORMER " + s + ": PLAY NOW" : p.plays ? "Sound " + s + " plays" : "Sound " + s + " begins";
    small = !run ? "" : (p ? (p.records === 1 ? (p.plays ? "over sound " + s + ", recorded" : "recorded") : p.records ? "the room mic records it" : "for the last time") + "; " : "") + (n === null ? "nothing next" : next[n].records === 1 ? "next: performer " + (n + 1) : "next: sound " + (n + 1));
    say(big, x, y + 44, 15, p && p.records === 1 ? P.room[0] : P.ink, "left", p && p.records === 1);
    if (p && p.plays) say(mapped[r] ? "on the map" : p.out < 0 ? "no output" : "out " + (p.out + 1), x + q.w, y + 44, 15, P.ink, "right", 1);
    say(small, x, y + 60, 12, P.soft);
    if (p && p.plays && p.shape.length) drawShape(x, y + 66, q.w, 38, p.shape, part, P.room[sound.indexOf(p)]); else frame(x, y + 66, q.w, 38, P.faint);
    find("outs" + r).now = p && p.plays && !mapped[r] ? p.out : -1;
}
function paint() { drawAll(this.box); }

// ---- to and from the rest of the patch ------------------------------------------------------------------------------------------------
function bang() { sent.forEach(function (c) { for (var k in c) if (c[k]) c[k] = -1; }); beds.forEach(function (b) { b.again(); }); tellEven(); levels(); for (var r = 0; r < 4; r++) hands(r); mgraphics.redraw(); }
function loadbang() { sounding(); bang(); }
function anything() {
    var a = arrayfromargs(arguments), m = messagename, r;
    if (m === "status" || m === "gainis" || m === "clock" || m === "warn") return;
    shared(m, a);
    if (m === "listen") hearing();
    else if (m === "tab") { visible = a[0] === 1; if (!visible) return; }
    else if (m === "count") repick();
    else if (m === "quadplaced") { r = a[0] - 1; mapped[r] = a[1] ? a.slice(2) : null; find("mapped" + r).value = a[1] ? 1 : 0; levels(50); hands(r); }
    else if (m === "quadstart") begin();
    else if (m === "quadpause") { if (run) { find("pause").value = a[0] ? 1 : 0; pause(a[0]); } }
    else if (m === "quadstop") stopAll();
    else if (m === "handloaded") { var l = look("h" + a[0] + ".hand", SHAPE); hand[a[0] - 1].even = get("even") ? evenGain(l, get("want"), get("boost")) : 1; hands(a[0] - 1); outlet(5, "newfile"); }
    else if (m === "resend") bang();
    mgraphics.redraw();
}
// saved: the settings, the rooms, then each course as two short texts ("p1-3" who takes part, "wACBD..." 8 x 4 rooms)
var KEEP = ["seconds", "even", "want", "boost", "courses"], KEEPROOM = ["mic0", "gain0", "mic1", "gain1", "gain2", "handmic"];
function getvalueof() {
    var a = KEEP.map(get), r, c;
    for (r = 0; r < 4; r++) a = a.concat(KEEPROOM.map(function (k) { return get(k + r); }), numbers(find("outs" + r).on));
    for (c = 0; c < MOST; c++) a.push("p" + numbers(plan[c]), "w" + walk[c].map(function (k) { return k.map(function (x) { return "ABCD".charAt(x); }).join(""); }).join(""));
    return a;
}
function setvalueof() {
    var a = arrayfromargs(arguments), n = KEEP.length, r, c, k, t, l;
    if (a.length < n + 28 + 2 * MOST) return;
    KEEP.forEach(function (key, i) { find(key).value = Number(a[i]); });
    for (r = 0; r < 4; r++) { KEEPROOM.forEach(function (key, i) { find(key + r).value = Number(a[n + i]); }); find("outs" + r).on = fromNumbers(a[n + 6]); n += 7; }
    for (c = 0; c < MOST; c++) {
        l = fromNumbers(String(a[n]).substring(1)); t = String(a[n + 1]).substring(1); n += 2;
        for (k = 0; k < 4; k++) plan[c][k] = l[k] ? 1 : 0;
        if (t.length === 32) for (k = 0; k < 32; k++) walk[c][Math.floor(k / 4)][k % 4] = "ABCD".indexOf(t.charAt(k));
    }
    opened = 0; picks = {}; bang();
}
function notifydeleted() { [endTask, fadeTask, tickTask, stopTask].concat(beds.map(function (b) { return b.task; })).forEach(function (t) { t.cancel(); }); }
