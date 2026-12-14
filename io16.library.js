// io16.library.js  -  the sounds in the folder "library" and four players
//   click a sound      choose it, then "load" on a player        double-click    load it into the next free player
//   drag in a wave     play only that part                        click in it     the whole sound again
// out 1: <player> <command> to the players     out 2: <player> <output> <gain> <ms> for mcs.matrix~     out 3: [s io16]      out 4: for the map

inlets = 1; outlets = 4;
include("io16.look.js");
include("io16.controls.js");
mgraphics.init(); mgraphics.relative_coords = 0; mgraphics.autofill = 0;

var W = 1200, H = 574, ROWH = 22, LONG = 23, SHAPE = 180;
var self = this, ROOMNAME = ["Youth Stage", "Coffee Room", "Sanctuary", "Theatre"];
var all = [], list = [], extra = [], top_ = 0, chosenFile = "", even = { on: 1, want: -20, boost: 24 }, sent = {}, players = [], p_;
for (p_ = 0; p_ < 4; p_++) players.push({ path: "", shape: [], ms: 0, chans: 1, trim: 1, from: 0, to: 1, pos: 0, onmap: 0, map: [], loading: 0, jump: null });

var beds = [0, 1, 2, 3].map(function (i) { return sleeper(function (v) { outlet(0, i + 1, "asleep", v, 1); }); }), told = [];

// ---- the list -----------------------------------------------------------------------------------------
var NAMES = /^(\d{8}-\d{6})_(?:c(\d+)m(\d+)|hand)_([A-D])-[A-Za-z]+(?:_in(\d+))?(?:_s(\d))?_(inst|room)\./;
function describe(path) {
    var file = path.substring(path.lastIndexOf("/") + 1), m = NAMES.exec(file);
    if (!m) return { path: path, file: file, a: file.replace(/\.[^.]*$/, ""), r: -1, b: "", c: "", d: "" };
    return { path: path, file: file, a: m[2] ? "c" + m[2] + " m" + m[3] : "by hand", r: "ABCD".indexOf(m[4]), b: m[4] + " " + ROOMNAME["ABCD".indexOf(m[4])], c: m[7] === "inst" ? "instrument" : "room mic", d: m[6] ? "sound " + m[6] : "", hand: !m[2] };
}
function seconds(path) {                                           // from the first bytes of a WAV file
    var f, b, i, n = 0;
    try {
        f = new File(path, "read");
        if (f.isopen) {
            b = f.readbytes(160);
            for (i = 12; b && i < b.length - 20; i++) if (b[i] === 102 && b[i + 1] === 109 && b[i + 2] === 116) { n = (f.eof - 44) / (b[i + 16] + 256 * (b[i + 17] + 256 * (b[i + 18] + 256 * b[i + 19]))); break; }       // "fmt": bytes per second
            f.close();
        }
    } catch (e) { n = 0; }
    return n > 0 ? Math.floor(n / 60) + ":" + ("0" + Math.floor(n % 60)).slice(-2) : "";
}
function rescan() {
    var dir = folderOf("library", self.patcher.filepath), f, n, known = {};
    all.forEach(function (s) { known[s.path] = s; }); all = [];
    if (dir) try {
        f = new Folder(dir);
        while (!f.end) { n = String(f.filename || ""); if (/\.(wav|aif|aiff|flac|mp3|m4a)$/i.test(n)) all.push(known[dir + n] || describe(dir + n)); f.next(); }
        f.close();
    } catch (e) { outlet(2, "status", "cannot read the folder library"); }
    all.sort(function (a, b) { return a.file < b.file ? 1 : -1; });                              // the newest first
    all = extra.map(describe).concat(all); filter();
}
function filter() {
    var t = find("show").value;
    list = all.filter(function (s) { return t === 0 || (t < 5 && s.r === t - 1) || (t === 5 && s.hand) || (t === 6 && s.c === "instrument") || (t === 7 && s.c === "room mic"); });
    scroll(0); mgraphics.redraw();
}
function scroll(by) { top_ = Math.max(0, Math.min(list.length - LONG, top_ + by)); }
function onwheel(x, y, dx, dy) { if (x / zoom(this.box, W, H) < 440) { scroll(dy > 0 ? -2 : dy < 0 ? 2 : 0); mgraphics.redraw(); } }
function drawList(q) {
    var i, s, y, c, h = LONG * ROWH;
    for (i = 0; i < LONG && i + top_ < list.length; i++) {
        s = list[i + top_]; y = q.y + i * ROWH; c = s.path === chosenFile ? P.paper : P.ink;
        if (s.time === undefined) s.time = seconds(s.path);
        if (s.path === chosenFile) block(q.x, y, 404, ROWH, P.ink); else block(q.x, y + ROWH - 1, 404, 1, P.faint);
        if (s.r >= 0) block(q.x, y + 5, 4, 12, P.room[s.r]);
        say(fit(s.a, s.r < 0 ? 340 : 66, 12), q.x + 12, y + 15, 12, c); say(s.b, q.x + 82, y + 15, 12, c); say(s.c, q.x + 196, y + 15, 12, c); say(s.d, q.x + 280, y + 15, 12, c); say(s.time, q.x + 396, y + 15, 12, c, "right");
    }
    if (!list.length) say("no sounds here yet", q.x + 12, q.y + 15, 12, P.soft);
    if (list.length > LONG) { block(q.x + 410, q.y, 6, h, P.faint); block(q.x + 410, q.y + h * top_ / list.length, 6, Math.max(14, h * LONG / list.length), P.ink); }
}
function clickList(x, y) { if (x > 404) { dragList(x, y); return; } var s = list[top_ + Math.floor(y / ROWH)]; if (s) chosenFile = s.path; }
function dragList(x, y) { if (held && held.x - 24 > 404) { top_ = Math.round(y / (LONG * ROWH) * list.length - LONG / 2); scroll(0); } }
function dblList(x, y) {
    var s = list[top_ + Math.floor(y / ROWH)], i;
    if (!s || x > 404) return;
    chosenFile = s.path;
    for (i = 0; i < 4; i++) if (!players[i].path) { load(i, s.path); return; }
    for (i = 0; i < 4; i++) if (!get("play", i)) { load(i, s.path); return; }
    outlet(2, "status", "all four players are playing: use load on one of them");
}

// ---- the controls ---------------------------------------------------------------------------------------
var IT = [
    { is: "area", name: "show", x: 24, y: 2, w: 416, h: 26, value: 0, draw: drawShow, down: clickShow }, { is: "area", name: "list", x: 24, y: 34, w: 418, h: LONG * ROWH, draw: drawList, down: clickList, drag: dragList, dbl: dblList },
    { is: "area", name: "dropzone", x: 24, y: 546, w: 404, h: 24, draw: function (q) { frame(q.x, q.y, q.w, q.h, P.faint); say("drop any other sound file here", q.x + 202, q.y + 16, 12, P.soft, "center"); }, down: function () { } },
    { is: "button", name: "randomall", x: 456, y: 2, w: 206, text: "RANDOM sounds and outputs", strong: 1, tap: 1 }, { is: "button", name: "randomouts", x: 670, y: 2, w: 150, text: "random outputs only", tap: 1 },
    { is: "button", name: "playall", x: 828, y: 2, w: 72, text: "PLAY all", tap: 1 }, { is: "button", name: "stopall", x: 908, y: 2, w: 74, text: "STOP all", tap: 1 },
    { is: "button", name: "even", x: 1046, y: 2, w: 130, text: "equally loud", value: 1 }];
[0, 1, 2, 3].forEach(function (i) {
    var y = 36 + i * 134;
    IT.push({ is: "area", name: "title" + i, x: 456, y: y, w: 720, h: 5, draw: function (q) { drawTitle(q, i); } },
        { is: "button", name: "play" + i, x: 480, y: y + 7, w: 56, text: "PLAY", lit: "STOP" }, { is: "button", name: "load" + i, x: 542, y: y + 7, w: 46, text: "load", tap: 1 }, { is: "button", name: "loop" + i, x: 594, y: y + 7, w: 46, text: "loop", value: 1 },
        { is: "button", name: "jump" + i, x: 646, y: y + 7, w: 86, text: "jump about" }, { is: "box", name: "every" + i, x: 738, y: y + 7, w: 64, lo: 30, hi: 10000, value: 250, ratio: 1, unit: " ms" },
        { is: "area", name: "wave" + i, x: 456, y: y + 39, w: 720, h: 46, draw: function (q) { drawWave(q, i); }, down: function () { }, drag: function (x) { select(i, held.x - 456, x); }, up: function (moved) { if (!moved) select(i, 0, 720); } },
        { is: "label", x: 456, y: y + 109, text: "gain", size: 12 }, { is: "slider", name: "gain" + i, x: 486, y: y + 92, w: 84, h: 24, value: 0 },
        { is: "label", x: 580, y: y + 109, text: "stretch", size: 12 }, { is: "box", name: "stretch" + i, x: 624, y: y + 92, w: 46, h: 24, lo: 0.25, hi: 32, dec: 2, value: 1, ratio: 1, before: "×" },
        { is: "label", x: 680, y: y + 109, text: "pitch", size: 12 }, { is: "box", name: "pitch" + i, x: 712, y: y + 92, w: 38, h: 24, lo: -36, hi: 36, value: 0 },
        { is: "label", x: 762, y: y + 109, text: "out", size: 12 }, { is: "chips", name: "outs" + i, x: 786, y: y + 93, w: 264, h: 22, count: function () { return no; }, on: [], when: function () { return !players[i].onmap; } },
        { is: "label", x: 786, y: y + 109, text: "its place on the map decides", size: 12, soft: 1, when: function () { return players[i].onmap; } },
        { is: "button", name: "map" + i, x: 1058, y: y + 92, w: 74, h: 24, size: 12, text: "on the map" }, { is: "button", name: "hear" + i, x: 1136, y: y + 92, w: 40, h: 24, size: 12, text: "listen" });
});
function ctl(n, i) { return find(n + i); }
function get(n, i) { return ctl(n, i).value; }
var SHOW = [["all", 34], ["A", 34], ["B", 34], ["C", 34], ["D", 34], ["by hand", 66], ["instrument", 84], ["room mic", 72]];
function drawShow(q) { var x = q.x; SHOW.forEach(function (s, i) { drawButton(x, q.y, s[1] + 1, 26, s[0], 0, i === q.value, 13); x += s[1]; }); }
function clickShow(x) { for (var i = 0; i < SHOW.length; i++) { if (x < SHOW[i][1]) { find("show").value = i; filter(); return; } x -= SHOW[i][1]; } }

function changed(q) {
    var m = /^([a-z]+)([0-3])$/.exec(q.name), i;
    if (!m) {
        if (q.name === "randomall") random(1);
        else if (q.name === "randomouts") random(0);
        else if (q.name === "playall") for (i = 0; i < 4; i++) play(i, 1);
        else if (q.name === "stopall") for (i = 0; i < 4; i++) play(i, 0);
        else if (q.name === "even") { even.on = q.value; for (i = 0; i < 4; i++) trim(i); }
        notifyclients(); return;
    }
    i = Number(m[2]);
    if (m[1] === "play") play(i, q.value);
    else if (m[1] === "load") { if (chosenFile) load(i, chosenFile); else outlet(2, "status", "click a sound in the list first"); }
    else if (m[1] === "outs") route(i);
    else if (m[1] === "map") outlet(2, "mapplayer", i + 1, q.value);
    else if (m[1] === "hear") outlet(2, "listen", HEAR_LIB + i + 1, q.value);
    else settings(i);
    notifyclients();
}

// ---- the players ------------------------------------------------------------------------------------------
function to(i, a) { outlet(0, [i + 1].concat(a)); }
function settings(i) {
    to(i, ["pitch", Math.pow(2, get("pitch", i) / 12)]); to(i, ["loop", get("loop", i)]); to(i, ["amp", loud(i)]); to(i, ["rate", get("play", i) ? 1 / get("stretch", i) : 0]);
    jumping(i);
}
function loud(i) { var p = players[i]; return get("play", i) && !p.loading ? gainOf(get("gain", i)) * p.trim * (p.chans > 1 ? 0.5 : 1) : 0; }
function play(i, v) {
    var p = players[i], q = ctl("play", i);
    q.value = v && p.path ? 1 : 0; p.pos = 0; beds[i].be(q.value, 400);
    if (q.value && !p.loading) { to(i, ["rate", 1 / get("stretch", i)]); to(i, ["start"]); }
    to(i, ["amp", loud(i)]); jumping(i); mgraphics.redraw();
}
function load(i, path) {                                           // fade out, read the file, and go on as before
    var p = players[i]; p.path = path; p.loading = 1; to(i, ["amp", 0]);
    if (!p.task) p.task = new Task(function () { to(i, ["file", p.path]); }, self);
    p.task.cancel(); p.task.schedule(40); notifyclients(); mgraphics.redraw();
}
function loaded(i) {
    var p = players[i], l = look("p" + (i + 1) + ".sound", SHAPE);
    p.loading = 0; p.shape = l.shape; p.ms = l.ms; p.chans = l.chans; p.rms = l.rms; p.peak = l.peak; p.pos = 0;
    if (!(l.ms > 0)) { outlet(2, "status", "player " + (i + 1) + " cannot read its file"); p.path = ""; ctl("play", i).value = 0; jumping(i); return; }
    trim(i); part(i); if (get("play", i)) play(i, 1);
    mgraphics.redraw();
}
function trim(i) { var p = players[i]; p.trim = even.on && p.rms ? evenGain(p, even.want, even.boost) : 1; to(i, ["amp", loud(i)]); }
function part(i) { var p = players[i]; to(i, ["from", p.from * p.ms]); to(i, ["to", p.to * p.ms]); }
function select(i, a, b) {
    var p = players[i], lo = Math.max(0, Math.min(a, b) / 720), hi = Math.min(1, Math.max(a, b) / 720);
    if (hi - lo < 0.005) return;
    p.from = lo; p.to = hi; part(i); notifyclients();
}
function jumping(i) {                                              // a new place inside the selection, again and again
    var p = players[i], on = get("jump", i) && get("play", i);
    if (!p.jump) p.jump = new Task(function () { if (p.ms && !p.loading) to(i, ["jump", (p.from + Math.random() * (p.to - p.from) * 0.95) * p.ms]); p.jump.schedule(get("every", i)); }, self);
    beds[i].be(get("play", i), 400); tellMap(i);
    p.jump.cancel(); if (on) p.jump.schedule(get("every", i));
}
function route(i) {
    var p = players[i], outs = get2(i), o, g, k;
    for (o = 0; o < MAXCH; o++) {
        k = i * 100 + o; g = o >= no ? 0 : p.onmap ? p.map[o] || 0 : outs[o] ? 1 : 0;
        if (g < 0.001 && !sent[k]) continue;
        sent[k] = g >= 0.001; outlet(1, i, o, sent[k] ? g : SILENT, 40);
    }
    tellMap(i);
}
function tellMap(i) {                                              // the map shows the players that sound, and where
    var outs = [], o, t;
    for (o = 0; o < no; o++) if (get2(i)[o]) outs.push(o);
    t = [i, get("play", i), players[i].onmap].concat(outs); if (t.join() !== told[i]) { told[i] = t.join(); outlet(3, ["playerat"].concat(t)); }
}
function get2(i) { return ctl("outs", i).on; }
function random(sounds) {
    for (var i = 0; i < 4; i++) {
        if (sounds && list.length) { players[i].from = 0; players[i].to = 1; load(i, list[anyOf(list.length)].path); }
        if (players[i].onmap) outlet(2, "mapplayer", i + 1, 0);
        ctl("outs", i).on = []; ctl("outs", i).on[anyOf(no)] = 1; route(i);
    }
}

// ---- to and from the rest of the patch -----------------------------------------------------------------------
function anything() {
    var a = arrayfromargs(arguments), m = messagename, i = a[0] - 1;
    if (m === "from") {                                            // from a player: <player> loaded, or <player> pos <0-1>
        if (a[1] === "loaded") loaded(i);
        else if (a[1] === "pos" && get("play", i) && !players[i].loading) { players[i].pos = a[2]; if (a[2] > 0.997 && !get("loop", i)) play(i, 0); if (visible) mgraphics.redraw(); }
        return;
    }
    if (m === "status" || m === "gainis" || m === "clock") return;
    shared(m, a);
    if (m === "listen" && i >= HEAR_LIB && i < HEAR_LIB + 4) ctl("hear", i - HEAR_LIB).value = a[1];
    else if (m === "count") for (i = 0; i < 4; i++) route(i);
    else if (m === "placed") { players[i].onmap = a[1]; players[i].map = a.slice(2); ctl("map", i).value = a[1]; route(i); }
    else if (m === "dropped") { m = a.join(" "); if (extra.indexOf(m) < 0) extra.unshift(m); extra.length = Math.min(extra.length, 12); chosenFile = m; find("show").value = 0; rescan(); top_ = 0; notifyclients(); }
    else if (m === "evenness") { even.want = a[1]; even.boost = a[2]; for (i = 0; i < 4; i++) trim(i); }
    else if (m === "libraryplay") play(i, a[1]);
    else if (m === "libraryrandom") { random(1); notifyclients(); }
    else if (m === "newfile") rescan();
    else if (m === "tab") { visible = a[0] === 2; if (visible) { rescan(); outlet(2, "status", all.length + " sounds"); } }
    else if (m === "resend") { rescan(); told = []; for (i = 0; i < 4; i++) { beds[i].again(); settings(i); sent = sent || {}; route(i); } }
    mgraphics.redraw();
}
function loadbang() { rescan(); for (var i = 0; i < 4; i++) settings(i); }
function getvalueof() {
    var a = [even.on];
    players.forEach(function (p, i) { a.push(p.path || "-", get("gain", i), get("stretch", i), get("pitch", i), get("loop", i), get("jump", i), get("every", i), p.from, p.to, numbers(get2(i))); });
    return a.concat(extra);
}
function setvalueof() {
    var a = arrayfromargs(arguments), n = 1;
    if (a.length < 41) return;
    even.on = find("even").value = Number(a[0]);
    players.forEach(function (p, i) {
        p.path = String(a[n]) === "-" ? "" : String(a[n]); ["gain", "stretch", "pitch", "loop", "jump", "every"].forEach(function (k, j) { ctl(k, i).value = Number(a[n + 1 + j]); });
        p.from = Number(a[n + 7]); p.to = Number(a[n + 8]); ctl("outs", i).on = fromNumbers(a[n + 9]); n += 10;
        settings(i); route(i); if (p.path) load(i, p.path);
    });
    extra = a.slice(41).map(String); rescan();
}

// ---- the picture ------------------------------------------------------------------------------------------------
function drawTitle(q, i) {
    var p = players[i], d = p.path ? describe(p.path) : null;
    block(q.x, q.y, q.w, 1, P.ink); say(i + 1, q.x + 2, q.y + 27, 19);
    say(fit(!d ? "empty: click a sound in the list, then load" : d.r < 0 ? d.a : d.a + "   " + d.b + ", " + d.c, 360, 13), q.x + 358, q.y + 24, 13, d ? P.ink : P.soft);
}
function drawWave(q, i) {
    var p = players[i];
    if (!p.shape.length) { frame(q.x, q.y, q.w, q.h, P.faint); return; }
    drawSound(q.x, q.y, q.w, q.h, p.shape, p.from, p.to, get("play", i) ? p.from + p.pos * (p.to - p.from) : -1);
}
function paint() { drawAll(this.box); }
function notifydeleted() { beds.forEach(function (b) { b.task.cancel(); }); players.forEach(function (p) { if (p.task) p.task.cancel(); if (p.jump) p.jump.cancel(); }); }
