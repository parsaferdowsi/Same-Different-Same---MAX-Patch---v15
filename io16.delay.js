// io16.delay.js  -  four voices of echoes. Every echo is a block: which output it goes to, and when it comes
//   drag a block       up or down: another output      left or right: another time
// out 1: inputs -> voices (mcs.matrix~ 21 4)          out 2: <voice> <command> for io16.voice
// out 3: 48 echoes -> outputs (mcs.matrix~ 48 16)     out 4: 48 echoes -> headphones, one per voice (mcs.matrix~ 48 4)
// out 5: messages for the whole patch [s io16]

inlets = 1; outlets = 5;
include("io16.look.js");
include("io16.controls.js");
mgraphics.init(); mgraphics.relative_coords = 0; mgraphics.autofill = 0;

var W = 1200, H = 574, MOST = 12, X1 = 146, WIDE = 1030, TOPY = 54, sent = [{}, {}, {}], echo = [], dirty = [], i_, j_;
for (i_ = 0; i_ < 4; i_++) for (j_ = 0; j_ < MOST; j_++) { echo.push({ v: i_, j: j_, out: (j_ * 5 + i_ * 3) % 12, t: (j_ + 1) * [1.35, 1.8, 1.55, 2.6][i_] % 11.4, was: -1 }); dirty.push(1); }
var moving = new Task(settle, this), round = new Task(newRound, this), wiping = new Task(function () { for (var v = 1; v < 5; v++) outlet(1, v, "clear"); }, this), phase = 0, late = [];
var beds = [0, 1, 2, 3].map(function (v) { return sleeper(function (z) { outlet(1, v + 1, "asleep", z, 1); }, function () { outlet(1, v + 1, "clear"); }); });      // emptied before it sleeps: no old sound when it wakes

var IT = [
    { is: "button", name: "on", x: 24, y: 2, w: 92, text: "DELAY off", lit: "DELAY ON", strong: 1 }, { is: "button", name: "wipe", x: 124, y: 2, w: 116, text: "clear the echoes", tap: 1 },
    { is: "button", name: "randomouts", x: 264, y: 2, w: 130, text: "RANDOM outputs", strong: 1, tap: 1 }, { is: "button", name: "randomtimes", x: 402, y: 2, w: 122, text: "RANDOM times", strong: 1, tap: 1 }, { is: "button", name: "eventimes", x: 532, y: 2, w: 92, text: "even times", tap: 1 },
    { is: "button", name: "rounds", x: 648, y: 2, w: 182, text: "new outputs every round" }, { is: "label", x: 852, y: 20, text: "longest" }, { is: "box", name: "longest", x: 904, y: 2, w: 54, lo: 1, hi: 30, value: 12, unit: " s" },
    { is: "area", name: "echoes", x: 24, y: 34, w: 1160, h: 312, draw: drawEchoes, down: grab, drag: pull, up: drop },
    { is: "label", x: 146, y: 364, text: "Each block is one echo. Drag it up or down to another output, left or right to another time. 1.3 is the third echo of voice 1.", size: 12, soft: 1 }];
[0, 1, 2, 3].forEach(function (v) {
    var x = 24 + v * 292, y = 378, col = function () { return P.room[v]; };
    IT.push({ is: "area", x: x, y: y, draw: function () { block(x, y, 276, 4, P.room[v]); } }, { is: "label", x: x, y: y + 26, text: "Voice " + (v + 1), size: 19 },
        { is: "button", name: "voice" + v, x: x + 170, y: y + 11, w: 40, h: 24, text: "on", value: v === 0 ? 1 : 0 }, { is: "button", name: "hear" + v, x: x + 218, y: y + 11, w: 58, h: 24, text: "listen" },
        { is: "label", x: x, y: y + 52, text: "Listens to inputs", size: 12 }, { is: "chips", name: "ins" + v, x: x, y: y + 58, w: 275, count: function () { return ni; }, on: [], color: col },
        { is: "label", x: x, y: y + 101, text: "echoes", size: 12 }, { is: "slider", name: "echoes" + v, x: x + 92, y: y + 86, w: 184, h: 21, lo: 1, hi: MOST, value: [8, 6, 7, 4][v], first: 8, color: col },
        { is: "label", x: x, y: y + 125, text: "quieter by", size: 12 }, { is: "slider", name: "fall" + v, x: x + 92, y: y + 110, w: 184, h: 21, lo: 0, hi: 12, dec: 1, value: 3, first: 3, unit: " dB each", color: col },
        { is: "label", x: x, y: y + 149, text: "feedback", size: 12 }, { is: "slider", name: "back" + v, x: x + 92, y: y + 134, w: 184, h: 21, lo: 0, hi: 95, value: 0, first: 0, unit: " %", color: col },
        { is: "button", name: "reverse" + v, x: x, y: y + 163, w: 132, h: 24, size: 12, text: "sound backwards" }, { is: "button", name: "random" + v, x: x + 140, y: y + 163, w: 66, h: 24, size: 12, text: "random", tap: 1 });
});
find("ins0").on[0] = find("ins1").on[2] = find("ins2").on[4] = find("ins3").on[6] = 1;
function get(n) { return find(n).value; }

function changed(q) {
    var m = /^([a-z]+)([0-3])$/.exec(q.name), v;
    if (!m) {
        if (q.name === "on") power();
        else if (q.name === "wipe") wipeEchoes();
        else if (q.name === "randomouts") each(function (e) { e.out = anyOf(no); });
        else if (q.name === "randomtimes") each(function (e) { e.t = anyTime(); });
        else if (q.name === "eventimes") each(function (e) { e.t = get("longest") * 0.96 * (e.j + 1) / get("echoes" + e.v); });
        else if (q.name === "longest") each(function (e) { e.t = Math.min(e.t, get("longest")); });
        if (q.name === "rounds" || q.name === "longest") rounds();
    } else {
        v = Number(m[2]);
        if (m[1] === "hear") outlet(4, "listen", HEAR_DELAY + v + 1, q.value);
        else if (m[1] === "ins" || m[1] === "voice") inputs();
        else if (m[1] === "back") feedback(v);
        else if (m[1] === "random") each(function (e) { if (e.v === v) { e.out = anyOf(no); e.t = anyTime(); } });
        if (m[1] === "voice" || m[1] === "echoes" || m[1] === "fall" || m[1] === "reverse") each(function () { }, v);
    }
    notifyclients();
}
function anyTime() { return 0.1 + Math.random() * (get("longest") - 0.1); }
function each(f, v) { echo.forEach(function (e, n) { if (v !== undefined && e.v !== v) return; f(e); dirty[n] = 1; }); soon(); }
function rounds() { round.cancel(); if (get("rounds") && get("on")) round.schedule(get("longest") * 1000); }
function newRound() { each(function (e) { e.out = anyOf(no); }); round.schedule(get("longest") * 1000); mgraphics.redraw(); }
function power() { inputs(); each(function () { }); rounds(); if (!get("on")) wiping.schedule(200); }
function wipeEchoes() { wiping.cancel(); wiping.schedule(10); }

// ---- the sound --------------------------------------------------------------------------------------------------
function setCell(which, i, o, g, ms) { var k = i * 100 + o; if (g < 0.00002 && !sent[which][k]) return; if (sent[which][k] === g) return; sent[which][k] = g < 0.00002 ? 0 : g; outlet([0, 2, 3][which], i, o, g < 0.00002 ? SILENT : g, ms); }
function inputs() { beds.forEach(function (b, n) { b.be(get("on") && get("voice" + n), 400); }); for (var v = 0; v < 4; v++) for (var i = 0; i < MAXCH; i++) setCell(0, i, v, get("on") && get("voice" + v) && i < ni && find("ins" + v).on[i] ? 1 : 0, 40); }
function feedback(v) { outlet(1, v + 1, "feedback", get("back" + v) / 100); }
function loud(e) { return get("on") && get("voice" + e.v) && e.j < get("echoes" + e.v) && e.out < no ? Math.pow(10, -get("fall" + e.v) * e.j / 20) : 0; }

// An echo that moves is first faded out, then gets its new time and output, then fades in: no click, no squeal.
function soon() { if (!phase) { phase = 1; moving.schedule(30); } }
function settle() {
    var n, e, v, times, voices = {}, dragging = held && held.q.name === "echoes" && held.moved;
    if (phase === 1) {
        late = [];
        for (n = 0; n < 48; n++) if (dirty[n] && !(dragging && grabbed === n)) { late.push(n); dirty[n] = 0; if (echo[n].was >= 0) setCell(1, n, echo[n].was, 0, 40); setCell(2, n, echo[n].v, 0, 40); voices[echo[n].v] = 1; }
        for (v in voices) outlet(1, Number(v) + 1, "feedback", 0);
        phase = late.length ? 2 : 0; if (phase) moving.schedule(60);
        return;
    }
    late.forEach(function (n) { e = echo[n]; voices[e.v] = 1; outlet(1, e.v + 1, "time", e.j + 1, e.t * 1000); });
    for (v in voices) {
        v = Number(v); times = echo.filter(function (q) { return q.v === v && q.j < get("echoes" + v); }).map(function (q) { return q.t * 1000; });
        outlet(1, v + 1, "round", Math.max.apply(null, times)); outlet(1, v + 1, "piece", Math.max(50, Math.min(2000, Math.min.apply(null, times) - 5))); outlet(1, v + 1, "reverse", get("reverse" + v)); feedback(v);
    }
    late.forEach(function (n) { e = echo[n]; e.was = e.out; setCell(1, n, e.out, loud(e), 40); setCell(2, n, e.v, loud(e), 40); });
    phase = 0; if (dirty.some(function (d, n) { return d && !(dragging && grabbed === n); })) soon();
}

// ---- the drawing --------------------------------------------------------------------------------------------------
var grabbed = -1;
function rowHigh() { return Math.min(24, 288 / no); }
function timeX(t) { return X1 + t / get("longest") * (WIDE - 40); }
function drawEchoes() {
    var o, s, n, e, x, rh = rowHigh(), L = get("longest"), step = L > 16 ? 5 : L > 8 ? 2 : 1, f = Math.min(12, rh * 0.6), now = get("on");
    for (s = 0; s <= L; s += step) { x = timeX(s); say(s ? s + " s" : "now", x, 49, 12, P.soft); block(x, TOPY, 1, rh * no, P.faint); }
    for (o = 0; o < no; o++) { x = TOPY + o * rh; block(24, x + rh - 1, 1152, 1, P.faint); say(o + 1, 44, x + rh / 2 + f * 0.34, f, P.soft, "right"); sayIn(nameOut[o] || "", 92, 49, x + rh / 2 + f * 0.34, f, P.ink); }
    for (n = 47; n >= 0; n--) {
        e = echo[n]; if (!get("voice" + e.v) || e.j >= get("echoes" + e.v) || e.out >= no) continue;
        x = timeX(e.t); s = Math.max(0.3, 1 - e.j * 0.07); o = P.room[e.v].map(function (c, q) { return c * s + P.paper[q] * (1 - s); });
        block(x, TOPY + e.out * rh + 2, 36, rh - 5, o); if (n === grabbed) frame(x - 1, TOPY + e.out * rh + 1, 38, rh - 3, P.ink);
        if (rh > 12) say((e.v + 1) + "." + (e.j + 1), x + 18, TOPY + e.out * rh + rh / 2 + 3, 11, over(o), "center");
    }
}
function grab(x, y) {
    var n, e, rh = rowHigh(); x += 24; y += 34; grabbed = -1;
    for (n = 0; n < 48; n++) { e = echo[n]; if (get("voice" + e.v) && e.j < get("echoes" + e.v) && x >= timeX(e.t) && x < timeX(e.t) + 36 && Math.floor((y - TOPY) / rh) === e.out) { grabbed = n; return; } }
}
function pull(x, y) {
    var e = echo[grabbed]; if (!e) return; x += 24; y += 34;
    e.t = Math.max(0.05, Math.min(get("longest"), (x - 18 - X1) / (WIDE - 40) * get("longest"))); e.out = Math.max(0, Math.min(no - 1, Math.floor((y - TOPY) / rowHigh())));
    outlet(4, "status", "echo " + (e.v + 1) + "." + (e.j + 1) + ": " + Math.round(e.t * 100) / 100 + " s, output " + (e.out + 1) + " " + (nameOut[e.out] || ""));
}
function drop(moved) { if (moved && grabbed >= 0) { dirty[grabbed] = 1; soon(); notifyclients(); } }
function paint() { drawAll(this.box); }

// ---- to and from the rest of the patch ------------------------------------------------------------------------------
function bang() { sent.forEach(function (c) { for (var k in c) if (c[k]) c[k] = -1; }); beds.forEach(function (b) { b.again(); }); inputs(); each(function () { }); mgraphics.redraw(); }
function loadbang() { bang(); }
function anything() {
    var a = arrayfromargs(arguments), m = messagename;
    if (m === "gainis" || m === "clock" || (m === "status" && !visible)) return;
    shared(m, a);
    if (m === "listen" && a[0] > HEAR_DELAY && a[0] <= HEAR_DELAY + 4) find("hear" + (a[0] - HEAR_DELAY - 1)).value = a[1];
    else if (m === "count") { inputs(); each(function () { }); }
    else if (m === "tab") visible = a[0] === 3;
    else if (m === "delayon") { find("on").value = a[0] ? 1 : 0; power(); }
    else if (m === "delayrandom") { each(function (e) { e.out = anyOf(no); e.t = anyTime(); }); notifyclients(); }
    else if (m === "delayclear") wipeEchoes();
    else if (m === "resend") bang();
    mgraphics.redraw();
}
// saved: everything but DELAY on. An echo is "e<output>:<ms>"
var KEEP = ["voice", "echoes", "fall", "back", "reverse"];
function getvalueof() {
    var a = [get("longest"), get("rounds")], v;
    for (v = 0; v < 4; v++) a = a.concat(KEEP.map(function (k) { return get(k + v); }), numbers(find("ins" + v).on));
    return a.concat(echo.map(function (e) { return "e" + e.out + ":" + Math.round(e.t * 1000); }));
}
function setvalueof() {
    var a = arrayfromargs(arguments), n = 2, v;
    if (a.length < 26 + 48) return;
    find("longest").value = Number(a[0]); find("rounds").value = Number(a[1]);
    for (v = 0; v < 4; v++) { KEEP.forEach(function (k, i) { find(k + v).value = Number(a[n + i]); }); find("ins" + v).on = fromNumbers(a[n + 5]); n += 6; }
    echo.forEach(function (e, i) { var t = String(a[n + i]).substring(1).split(":"); e.out = Number(t[0]); e.t = Number(t[1]) / 1000; });
    bang();
}
function notifydeleted() { moving.cancel(); round.cancel(); wiping.cancel(); beds.forEach(function (b) { b.task.cancel(); }); }
