// io16.spaces.js  -  convolution: put sounds into a space, and make a space (an impulse response) of any room
//   use        what goes in (inputs, library players, QUAD rooms) sounds as if it were in that space.
//              The result is column S1 or S2 of the mixer, or the dot S1 or S2 on the map.
//   make       a sweep is played in the room and recorded; the recording is convolved with the sweep turned around
//              (folder "sweep"), which leaves only what the room did: its impulse response. Saved in the folder "spaces".
//              The sweep file can also be played and recorded anywhere else; the recording may start at any time before it.
// out 1: sounds -> spaces (mcs.matrix~ 24 2)     out 2: <1-2> <command> for io16.space
// out 3: <command> for io16.measure              out 4: messages for the whole patch [s io16]

inlets = 1; outlets = 4;
include("io16.look.js");
include("io16.controls.js");
mgraphics.init(); mgraphics.relative_coords = 0; mgraphics.autofill = 0;

var W = 1200, H = 574, ROWH = 22, LONG = 23, SHAPE = 100, RATE = 48000, LEAD = 1, LONGEST = 12;      // RATE: of everything that is made; LEAD: s of silence in a sweep file
var self = this, all = [], extra = [], top_ = 0, chosenFile = "", sent = {}, deviceRate = 48000, live = { audio: 0, outputs: 0, mute: 0 }, slots = [], job = null, last = null, report = "", s_;
for (s_ = 0; s_ < 2; s_++) slots.push({ path: "", shape: [], ms: 0, edge: null, power: 0, busy: 0, rooms: "" });

// ---- the list -----------------------------------------------------------------------------------------------------
function fileOf(path) { return path.substring(path.lastIndexOf("/") + 1); }
function nice(path) { var n = fileOf(path).replace(/\.[^.]*$/, ""), m = /^\d{8}-\d{6}_(.*)$/.exec(n); return (m ? m[1] : n).replace(/_/g, "  "); }
function rescan() {
    var dir = folderOf("spaces", self.patcher.filepath), f, n;
    all = [];
    if (dir) try {
        f = new Folder(dir);
        while (!f.end) { n = String(f.filename || ""); if (/\.(wav|aif|aiff|flac)$/i.test(n)) all.push(dir + n); f.next(); }
        f.close();
    } catch (e) { outlet(3, "status", "cannot read the folder spaces"); }
    all.sort(function (a, b) { return fileOf(a) < fileOf(b) ? 1 : -1; });
    all = extra.concat(all); scroll(0); mgraphics.redraw();
}
function scroll(by) { top_ = Math.max(0, Math.min(all.length - LONG, top_ + by)); }
function onwheel(x, y, dx, dy) { if (x / zoom(this.box, W, H) < 440) { scroll(dy > 0 ? -2 : dy < 0 ? 2 : 0); mgraphics.redraw(); } }
function drawList(q) {
    var i, p, y, h = LONG * ROWH;
    for (i = 0; i < LONG && i + top_ < all.length; i++) {
        p = all[i + top_]; y = q.y + i * ROWH;
        if (p === chosenFile) block(q.x, y, 404, ROWH, P.ink); else block(q.x, y + ROWH - 1, 404, 1, P.faint);
        say(fit(nice(p), 388, 12), q.x + 8, y + 15, 12, p === chosenFile ? P.paper : P.ink);
    }
    if (!all.length) { say("no spaces yet: make one at the right,", q.x + 8, q.y + 15, 12, P.soft); say("or drop an impulse response below", q.x + 8, q.y + 33, 12, P.soft); }
    if (all.length > LONG) { block(q.x + 410, q.y, 6, h, P.faint); block(q.x + 410, q.y + h * top_ / all.length, 6, Math.max(14, h * LONG / all.length), P.ink); }
}
function clickList(x, y) { var p = all[top_ + Math.floor(y / ROWH)]; if (p && x <= 404) chosenFile = p; }

// ---- the controls -----------------------------------------------------------------------------------------------------
function zone(text) { return function (q) { frame(q.x, q.y, q.w, q.h, P.faint); say(text, q.x + q.w / 2, q.y + q.h / 2 + 4, 12, P.soft, "center"); }; }
function nothing() { }
var IT = [
    { is: "label", x: 24, y: 22, text: "Spaces", size: 19 }, { is: "label", x: 94, y: 21, text: "click one, then load it at the right", size: 12, soft: 1 },
    { is: "area", name: "list", x: 24, y: 34, w: 418, h: LONG * ROWH, draw: drawList, down: clickList },
    { is: "area", name: "irzone", x: 24, y: 546, w: 404, h: 24, draw: zone("drop an impulse response, a clap or a balloon pop here"), down: nothing }];
[0, 1].forEach(function (i) {
    var x = 464 + i * 368;
    IT.push({ is: "area", x: x, y: 2, draw: function () { block(x, 2, 344, 1, P.ink); } }, { is: "label", x: x, y: 28, text: "Space " + (i + 1), size: 19 },
        { is: "button", name: "on" + i, x: x + 188, y: 10, w: 44, text: "off", lit: "on", strong: 1 }, { is: "button", name: "load" + i, x: x + 240, y: 10, w: 46, text: "load", tap: 1 }, { is: "button", name: "hear" + i, x: x + 294, y: 10, w: 50, text: "listen" },
        { is: "text", x: x, y: 54, w: 344, size: 12, text: function () { return title(i); } }, { is: "area", name: "wave" + i, x: x, y: 60, w: 344, h: 46, draw: function (q) { drawSpace(q, i); }, down: nothing },
        { is: "label", x: x, y: 126, text: "These inputs go in", size: 12 }, { is: "chips", name: "ins" + i, x: x, y: 132, w: 344, count: function () { return ni; }, on: [] },
        { is: "label", x: x, y: 172, text: "library", size: 12 }, { is: "chips", name: "players" + i, x: x + 86, y: 158, w: 88, count: 4, on: [] },
        { is: "label", x: x + 186, y: 172, text: "QUAD", size: 12 }, { is: "chips", name: "quads" + i, x: x + 256, y: 158, w: 88, count: 4, on: [], names: ["A", "B", "C", "D"] },
        { is: "label", x: x, y: 205, text: "length" }, { is: "slider", name: "length" + i, x: x + 86, y: 188, w: 258, lo: 5, hi: 100, value: 100, first: 100, unit: " %" },
        { is: "label", x: x, y: 237, text: "level" }, { is: "slider", name: "level" + i, x: x + 86, y: 220, w: 258, value: 0 },
        { is: "label", x: x, y: 264, size: 12, soft: 1, text: "Send it on with column S" + (i + 1) + " in the MIXER or S" + (i + 1) + " on the MAP." });
});
IT.push({ is: "area", x: 464, y: 282, draw: function () { block(464, 282, 712, 1, P.ink); } }, { is: "label", x: 464, y: 308, text: "Make a space", size: 19 },
    { is: "label", x: 618, y: 307, text: "length of sweep", size: 12 }, { is: "choice", name: "sweep", x: 720, y: 290, w: 60, of: ["5 s", "10 s", "20 s"], value: 1 },
    { is: "label", x: 790, y: 307, text: "longer: better in a noisy room. The same for both ways.", size: 12, soft: 1 },
    { is: "label", x: 464, y: 344, text: "In a room here", size: 15 }, { is: "label", x: 464, y: 374, text: "speaker" }, { is: "box", name: "speaker", x: 548, y: 356, w: 40, lo: 1, hi: MAXCH, value: 5 }, { is: "text", x: 596, y: 374, w: 212, size: 12, soft: 1, text: function () { return nameOut[get("speaker") - 1] || ""; } },
    { is: "label", x: 464, y: 406, text: "mic input" }, { is: "box", name: "mic", x: 548, y: 388, w: 40, lo: 1, hi: MAXCH, value: 6 }, { is: "text", x: 596, y: 406, w: 212, size: 12, soft: 1, text: function () { return nameIn[get("mic") - 1] || ""; } },
    { is: "label", x: 464, y: 438, text: "loudness" }, { is: "box", name: "loud", x: 548, y: 420, w: 64, lo: -60, hi: 0, value: -30, unit: " dB" }, { is: "label", x: 628, y: 438, text: "ringing" }, { is: "box", name: "tail", x: 724, y: 420, w: 52, lo: 1, hi: LONGEST, value: 4, unit: " s" },
    { is: "button", name: "measure", x: 464, y: 456, w: 124, h: 32, text: "MEASURE", lit: "STOP", strong: 1, red: 1 }, { is: "label", x: 600, y: 469, text: "It passes the output gains.", size: 12, soft: 1 }, { is: "label", x: 600, y: 485, text: "Start quiet, all else silent.", size: 12, soft: 1 },
    { is: "label", x: 832, y: 344, text: "Anywhere else", size: 15 }, { is: "label", x: 832, y: 374, text: "1", size: 15 }, { is: "button", name: "showsweep", x: 852, y: 356, w: 152, text: "show the sweep file", tap: 1 },
    { is: "label", x: 832, y: 402, text: "2", size: 15 }, { is: "label", x: 852, y: 402, text: "Play it on a speaker in the space and record it there" , size: 12 }, { is: "label", x: 852, y: 418, text: "with any recorder, all of it and the ringing after it.", size: 12 },
    { is: "label", x: 832, y: 448, text: "3", size: 15 }, { is: "area", name: "reczone", x: 852, y: 430, w: 324, h: 58, draw: zone("drop the recording here"), down: nothing },
    { is: "area", name: "result", x: 464, y: 498, w: 712, h: 72, draw: drawResult },
    { is: "button", name: "take0", x: 1022, y: 544, w: 74, text: "to space 1", size: 12, tap: 1, when: function () { return !!last; } }, { is: "button", name: "take1", x: 1102, y: 544, w: 74, text: "to space 2", size: 12, tap: 1, when: function () { return !!last; } });
find("ins0").on[0] = find("ins1").on[4] = 1;
function get(n) { return find(n).value; }

function changed(q) {
    var m = /^([a-z]+)([01])$/.exec(q.name), i;
    if (q.name === "measure") { if (q.value) begin(); else quit("stopped"); }
    else if (q.name === "sweep") files();
    else if (q.name === "showsweep") outlet(2, "show", "file://" + encodeURI(folderOf("sweep", self.patcher.filepath).replace(/^[^\/]*:/, "")));
    if (m) {
        i = Number(m[2]);
        if (m[1] === "on") { sources(); loudness(i); }
        else if (m[1] === "load") { if (chosenFile) load(i, chosenFile); else outlet(3, "status", "click a space in the list first"); }
        else if (m[1] === "take") { if (last) load(i, last.path); }
        else if (m[1] === "hear") outlet(3, "listen", MAXCH + 4 + i, q.value);
        else if (m[1] === "level") outlet(3, "ingain", MAXCH + 4 + i, q.value);
        else if (m[1] === "length") { slots[i].wait = slots[i].wait || new Task(function () { cut(i); }, self); slots[i].wait.cancel(); slots[i].wait.schedule(200); }
        else sources();
    }
    notifyclients();
}

var beds = [0, 1].map(function (i) { return sleeper(function (v) { outlet(1, i + 1, "asleep", v, 1); }); }), maker = sleeper(function (v) { outlet(2, "asleep", v, 1); });      // a space sleeps when it is off and has rung out
// ---- use: what goes in, and which space ------------------------------------------------------------------------------------
function sources() {
    var i, k, g, key, r, rooms;
    for (i = 0; i < 2; i++) {
        beds[i].be(get("on" + i), slots[i].ms + 600);
        for (k = 0; k < MAXCH + 8; k++) {
            g = get("on" + i) && (k < MAXCH ? k < ni && find("ins" + i).on[k] : k < MAXCH + 4 ? find("players" + i).on[k - MAXCH] : find("quads" + i).on[k - MAXCH - 4]) ? 1 : 0;
            key = k * 10 + i; if (!g && !sent[key]) continue;
            sent[key] = g; outlet(0, k, i, g || SILENT, 50);          // 1-16 inputs, 17-20 players, 21-24 QUAD
        }
        rooms = [0, 0, 0, 0];                                      // a mic in here and its own room at the other end: feedback
        for (k = 0; k < ni; k++) { r = roomOf(nameIn[k]); if (r >= 0 && get("on" + i) && find("ins" + i).on[k]) rooms[r] = 1; }
        if (rooms.join("") !== slots[i].rooms) { slots[i].rooms = rooms.join(""); outlet(3, ["spacerooms", i + 1].concat(rooms)); }
    }
}
function to(i, a) { outlet(1, [i + 1].concat(a)); }
function loudness(i) { var s = slots[i]; to(i, ["amp", s.busy || !s.power ? 0 : 1 / Math.sqrt(s.power)]); }          // every space sounds equally loud
function title(i) { var s = slots[i]; return !s.path ? "empty: click a space in the list, then load" : nice(s.path) + (s.ms ? ", " + Math.round(s.ms / 100) / 10 + " s" : ""); }
function drawSpace(q, i) { if (slots[i].shape.length) drawSound(q.x, q.y, q.w, q.h, slots[i].shape, 0, 1, -1); else frame(q.x, q.y, q.w, q.h, P.faint); }
// fade out, read the file, make it the sample rate of the audio device, cut it, put it into the convolver, fade in
function load(i, path) {
    var s = slots[i]; s.path = path; s.busy = 1; s.edge = null; loudness(i);
    s.task = s.task || new Task(function () { to(i, ["file", s.path]); }, self);
    s.task.cancel(); s.task.schedule(60); notifyclients(); mgraphics.redraw();
}
function cut(i) {
    var s = slots[i], e = s.edge, n, part = get("length" + i) / 100;
    if (!e) return;
    s.busy = 1; loudness(i); n = Math.max(64, Math.round((e.end - e.on) * part));
    s.cutter = s.cutter || new Task(function () { to(i, s.cut); }, self);
    s.cut = ["crop", e.on, e.on + n, Math.min(16, e.lead), Math.round(n * (part < 1 ? 0.7 : 0.05))];
    s.cutter.cancel(); s.cutter.schedule(60);
}
function slotSays(i, what) {
    var s = slots[i], l;
    if (what === "loaded") {
        l = look("space" + (i + 1) + ".file", 4);
        if (!(l.ms > 0)) { outlet(3, "status", "space " + (i + 1) + " cannot read its file"); s.path = ""; s.shape = []; s.power = 0; mgraphics.redraw(); return; }
        to(i, ["resample", deviceRate]);
    }
    else if (what === "resampled") { s.edge = edges("space" + (i + 1) + ".work", 0, LONGEST * deviceRate, deviceRate); if (s.edge) cut(i); }
    else if (what === "cropped") {
        l = look("space" + (i + 1) + ".ir", SHAPE); s.shape = l.shape; s.ms = l.ms; s.power = energy("space" + (i + 1) + ".ir");
        to(i, ["use"]); s.busy = 0; loudness(i); mgraphics.redraw();
    }
}

// ---- reading a buffer -------------------------------------------------------------------------------------------------------
function chunks(name, from, to_, size, f) { var b = new Buffer(name), i, d; for (i = from; i < to_; i += size) { d = b.peek(1, i, Math.min(size, to_ - i)); f(typeof d === "number" ? [d] : d, i); } }
function frames(name) { var n; try { n = new Buffer(name).framecount(); } catch (e) { n = 0; } return n > 0 ? n : 0; }
function energy(name) { var sum = 0; chunks(name, 0, frames(name), 4096, function (d) { for (var i = 0; i < d.length; i++) sum += d[i] * d[i]; }); return sum; }
// where an impulse response begins and ends. near: 1 = only just before its loudest point (a measurement), 0 = the first loud place (a file)
function edges(name, near, most, rate) {
    var size = Math.round(rate / 100), n = frames(name), tops = [], top = 0, at_ = 0, on = -1, end, floor, i, tail, stop;
    if (near && near.until) n = Math.min(n, near.until);
    chunks(name, 0, n, size, function (d, start) { var m = 0, k, a; for (k = 0; k < d.length; k++) { a = Math.abs(d[k]); if (a > m) { m = a; if (a > top) { top = a; at_ = start + k; } } } tops.push(m); });
    if (!(top > 0)) return null;
    i = near ? Math.max(0, at_ - size * 3) : 0;
    for (; on < 0 && i <= at_; i += size) chunks(name, i, Math.min(i + size, at_ + 1), size, function (d, start) { for (var k = 0; k < d.length && on < 0; k++) if (Math.abs(d[k]) >= top * 0.1) on = start + k; });
    stop = Math.min(tops.length, Math.ceil((on + most) / size));
    tail = tops.slice(Math.floor(on / size + (stop - on / size) * 0.85), stop).sort(function (a, b) { return a - b; });
    floor = tail.length ? tail[Math.floor(tail.length / 2)] : 0;                     // what is left when the room is quiet again
    end = stop;
    if (floor < top * 0.1) while (end > on / size + 5 && tops[end - 1] < Math.max(floor * 2, top * 0.0003)) end--;
    i = Math.max(0, on - Math.round(rate / 1000));                                    // one millisecond before the first sound
    return { on: i, lead: on - i, end: Math.min(n, end * size), clear: top / (floor || top * 0.0001) };
}

// ---- make --------------------------------------------------------------------------------------------------------------------
function seconds() { return [5, 10, 20][get("sweep")]; }
function files() { var d = folderOf("sweep", self.patcher.filepath); if (d) { outlet(2, "sweep", d + "sweep_" + seconds() + "s.wav"); outlet(2, "inverse", d + "inverse_" + seconds() + "s.wav"); } }
function two(n) { return (n < 10 ? "0" : "") + n; }
function nowStamp() { var d = new Date(); return d.getFullYear() + two(d.getMonth() + 1) + two(d.getDate()) + "-" + two(d.getHours()) + two(d.getMinutes()) + two(d.getSeconds()); }
function plain(t) { return String(t).replace(/[^A-Za-z0-9]+/g, "-").replace(/^-|-$/g, ""); }
var ticker = new Task(tick, this), writer = new Task(written, this);
function begin() {
    var o = get("speaker"), i = get("mic"), why = job ? "wait until this one is ready" : !self.patcher.filepath ? "save the patch first" : !live.audio ? "switch the audio on first" : !live.outputs || live.mute ? "switch the outputs on (and MUTE off) first" : o > no ? "there is no output " + o : i > ni ? "there is no input " + i : "";
    if (why) { tell(why); if (!job || job.step === "calc") find("measure").value = 0; return; }
    job = { step: "count", left: 5, T: seconds() + LEAD, tail: get("tail"), o: o - 1, i: i - 1, name: plain(nameOut[o - 1] || "out " + o) + "_to_" + plain(nameIn[i - 1] || "in " + i), inv: seconds() };
    maker.be(1); outlet(2, "rec", (job.T + job.tail) * 1000); outlet(2, "mic", job.i, 1, 20); outlet(2, "to", job.o, 1, 20); outlet(2, "amp", gainOf(get("loud")));
    ticker.interval = 100; job.t0 = new Date().getTime() + 5000; ticker.repeat(); tick();
}
function tick() {
    if (!job) { ticker.cancel(); return; }
    var t = (new Date().getTime() - job.t0) / 1000;
    if (job.step === "count") { if (t >= 0) { job.step = "sweep"; job.t0 = new Date().getTime(); t = 0; outlet(2, "go"); } else tell("quiet please: the sweep begins in " + Math.ceil(-t)); }
    if (job.step === "sweep") {
        job.part = Math.min(1, t / (job.T + job.tail)); tell(t < job.T ? "sweep to output " + (job.o + 1) : "the room rings");
        if (t > job.T + job.tail + 0.15) { ticker.cancel(); release(); job.step = "calc"; find("measure").value = 0; checkTake(); }
    }
    if (visible) mgraphics.redraw();
}
function release() { maker.be(0, 300); outlet(2, "halt"); outlet(2, "mic", job.i, SILENT, 20); outlet(2, "to", job.o, SILENT, 20); }
function quit(text) { ticker.cancel(); if (job && job.step !== "calc") release(); job = null; find("measure").value = 0; tell(text); }
function tell(t) { if (t !== report) outlet(3, "status", "SPACES: " + t); report = t; mgraphics.redraw(); }
function checkTake() {
    var pk = 0; chunks("make.rec", 0, frames("make.rec"), 4096, function (d) { for (var k = 0; k < d.length; k++) pk = Math.max(pk, Math.abs(d[k])); });
    if (pk < 0.002) { quit("the mic heard almost nothing: turn the sweep or the mic up"); return; }
    if (pk > 0.985) { quit("the mic was too loud (clipped): turn the sweep or the mic down"); return; }
    tell("calculating"); outlet(2, "resample", RATE);
}
function fromOutside(path) {
    if (job) { tell("wait until this one is ready"); return; }
    if (!self.patcher.filepath) { tell("save the patch first"); return; }
    job = { step: "calc", name: plain(fileOf(path).replace(/\.[^.]*$/, "")), inv: seconds(), part: 1 }; tell("reading the recording"); outlet(2, "file", path);
}
function makeSays(what) {
    var e, n;
    if (!job) return;
    if (what === "loaded") { if (job.o !== undefined) return; if (!frames("make.rec")) quit("cannot read that recording"); else { tell("calculating"); outlet(2, "resample", RATE); } }
    else if (what === "resampled") outlet(2, "convolve");
    else if (what === "convolved") {
        n = frames("make.long"); e = n ? edges("make.long", { until: n - job.inv * RATE }, (job.tail || LONGEST) * RATE, RATE) : null;
        if (!e || e.clear < 10) { quit("no clear " + job.inv + " s sweep in that recording: wrong sweep, too quiet or too noisy"); return; }
        outlet(2, "crop", e.on, e.end, Math.min(16, e.lead), Math.round((e.end - e.on) * 0.1));
    }
    else if (what === "cropped") {
        n = folderOf("spaces", self.patcher.filepath) + nowStamp() + "_" + job.name + ".wav";
        last = { path: n, shape: look("make.ir", 160).shape, ms: new Buffer("make.ir").length() };
        outlet(2, "write", n); writer.schedule(700);
    }
}
function written() { job = null; chosenFile = last.path; tell("ready, saved as " + nice(last.path) + ", " + Math.round(last.ms / 100) / 10 + " s"); rescan(); }
function drawResult(q) {
    say(fit(report || "what you make appears here", last ? 540 : 700, 13), q.x, q.y + 12, 13, report ? P.ink : P.soft);
    if (job) { frame(q.x, q.y + 22, 540, 46, P.hair); block(q.x, q.y + 22, 540 * (job.part || 0), 46, P.hair); }
    else if (last) drawSound(q.x, q.y + 22, 540, 46, last.shape, 0, 1, -1); else frame(q.x, q.y + 22, 540, 46, P.faint);
}
function paint() { drawAll(this.box); }

// ---- to and from the rest of the patch -----------------------------------------------------------------------------------------
function bang() { var k; for (k in sent) if (sent[k]) sent[k] = -1; slots[0].rooms = slots[1].rooms = ""; beds.forEach(function (b) { b.again(); }); maker.again(); sources(); loudness(0); loudness(1); mgraphics.redraw(); }
function loadbang() { maker.be(0, 0); rescan(); files(); bang(); }
function anything() {
    var a = arrayfromargs(arguments), m = messagename, i, was;
    if (m === "from") { slotSays(a[0] - 1, a[1]); return; }
    if (m === "made") { makeSays(a[0]); return; }
    if (m === "status" || m === "clock") return;
    shared(m, a);
    if (live[m] !== undefined && a.length) { live[m] = a[0]; if (job && job.step !== "calc" && (!live.audio || !live.outputs || live.mute)) quit("stopped"); }
    else if (m === "devicerate") { was = deviceRate; if (a[0] > 8000) deviceRate = a[0]; if (was !== deviceRate) for (i = 0; i < 2; i++) if (slots[i].path) load(i, slots[i].path); }
    else if (m === "count" || m === "names") sources();
    else if (m === "gainis") { if (a[0] > MAXCH + 3) find("level" + (a[0] - MAXCH - 4)).value = a[1]; }
    else if (m === "listen") { if (a[0] > MAXCH + 3 && a[0] <= MAXCH + 5) find("hear" + (a[0] - MAXCH - 4)).value = a[1]; }
    else if (m === "droppedspace") { m = a.join(" "); if (extra.indexOf(m) < 0) extra.unshift(m); extra.length = Math.min(extra.length, 12); chosenFile = m; rescan(); top_ = 0; notifyclients(); }
    else if (m === "droppedrecording") fromOutside(a.join(" "));
    else if (m === "space") { if (a[0] === 1 || a[0] === 2) { find("on" + (a[0] - 1)).value = a[1] ? 1 : 0; sources(); loudness(a[0] - 1); } }
    else if (m === "tab") { visible = a[0] === 5; if (visible) rescan(); }
    else if (m === "resend") bang();
    mgraphics.redraw();
}
// saved: everything but "on"
var KEEP = ["sweep", "speaker", "mic", "loud", "tail"];
function getvalueof() {
    return KEEP.map(get).concat([].concat.apply([], slots.map(function (s, i) { return [s.path || "-", get("length" + i), numbers(find("ins" + i).on), numbers(find("players" + i).on), numbers(find("quads" + i).on)]; })), extra);
}
function setvalueof() {
    var a = arrayfromargs(arguments), n = KEEP.length;
    if (a.length < n + 10) return;
    KEEP.forEach(function (k, i) { find(k).value = Number(a[i]); });
    slots.forEach(function (s, i) {
        var path = String(a[n]); find("length" + i).value = Number(a[n + 1]); ["ins", "players", "quads"].forEach(function (k, j) { find(k + i).on = fromNumbers(a[n + 2 + j]); }); n += 5;
        if (path !== "-" && path !== s.path) load(i, path);
    });
    extra = a.slice(n).map(String); files(); rescan(); bang();
}
function notifydeleted() { beds.concat(maker).forEach(function (b) { b.task.cancel(); }); ticker.cancel(); writer.cancel(); slots.forEach(function (s) { ["task", "cutter", "wait"].forEach(function (k) { if (s[k]) s[k].cancel(); }); }); }
