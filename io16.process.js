// io16.process.js  -  three live processes: rooms multiplied, freeze, grain cloud. They are columns P1-P3 of the mixer.
// out 1: inputs -> this, times this, freeze, grains (mcs.matrix~ 21 4)     out 2: rooms <command>     out 3: freeze <command>
// out 4: settings for io16.grains.js                                        out 5: messages for the whole patch [s io16]

inlets = 1; outlets = 5;
include("io16.look.js");
include("io16.controls.js");
mgraphics.init(); mgraphics.relative_coords = 0; mgraphics.autofill = 0;

var W = 1200, H = 574, sent = {}, slot = 0, frozen = 0, busy = 0, slow = 0, wasLoud = 0, seen = [], redrawn = 0;
var after = new Task(settled, this), capture = new Task(take, this);
var red = function () { return P.room[0]; }, blue = function () { return P.room[2]; };

var beds = [1, 2, 3].map(function (n) { return sleeper(function (v) { outlet(n, "asleep", v, 1); }); });

var IT = [];
[["Rooms multiply", "Two rooms ring modulate each other.", "You hear it only when both of them sound."], ["Freeze", "Holds one instant of a sound and", "lets it change slowly."], ["Grain cloud", "Breaks a sound into tiny pieces.", "Each piece goes to a random output."]].forEach(function (t, k) {
    var x = 24 + k * 392;
    IT.push({ is: "area", x: x, y: 2, draw: function () { block(x, 2, 368, 1, P.ink); } }, { is: "label", x: x, y: 34, text: t[0], size: 24 }, { is: "button", name: "on" + k, x: x + 320, y: 12, w: 48, text: "off", lit: "on", strong: 1 },
        { is: "label", x: x, y: 56, text: t[1], soft: 1 }, { is: "label", x: x, y: 73, text: t[2], soft: 1 }, { is: "area", name: "picture" + k, x: x, y: 84, w: 368, h: 150, draw: [drawRooms, drawFreeze, drawGrains][k] });
});
function chipsAt(name, x, y, text, color) { IT.push({ is: "label", x: x, y: y, text: text, size: 12 }, { is: "chips", name: name, x: x, y: y + 6, w: 366, count: function () { return ni; }, on: [], color: color }); }
chipsAt("this", 24, 254, "This sound", red); chipsAt("times", 24, 300, "times this sound", blue); chipsAt("hold", 416, 254, "Listens to inputs"); chipsAt("grain", 808, 254, "Listens to inputs");
find("this").on[0] = find("times").on[4] = find("hold").on[8] = find("grain").on[2] = 1;
IT.push({ is: "button", name: "freeze", x: 416, y: 296, w: 130, h: 32, text: "FREEZE now", strong: 1, tap: 1 }, { is: "button", name: "auto", x: 554, y: 296, w: 182, h: 32, text: "by itself, when it gets loud" },
    { is: "button", name: "reverse", x: 808, y: 296, w: 86, h: 32, text: "backwards" }, { is: "button", name: "stoptime", x: 902, y: 296, w: 86, h: 32, text: "stop time" });
[[["amount", { lo: 0, hi: 100, value: 100, first: 100, unit: " %" }], ["smoothness", { lo: 0, hi: 100, value: 30, first: 30, unit: " %" }], ["shift", { lo: -200, hi: 200, value: 0, first: 0, unit: " Hz", dec: 1 }, "shift up or down"], ["level1", {}, "level"]],
 [["size", { lo: 20, hi: 1000, value: 400, first: 400, unit: " ms", bend: 2 }, "size of the instant"], ["drift", { lo: 0, hi: 100, value: 35, first: 35, unit: " %" }], ["fade", { lo: 0.1, hi: 20, value: 4, first: 4, dec: 1, unit: " s", bend: 2 }, "fade to a new one"], ["level2", {}, "level"]],
 [["rate", { lo: 1, hi: 100, value: 24, first: 24, bend: 2 }, "grains per second"], ["length", { lo: 10, hi: 500, value: 120, first: 120, unit: " ms", bend: 2 }], ["pitch", { lo: 0, hi: 24, value: 7, first: 7, before: "± " }, "pitch spread"], ["far", { lo: 0.1, hi: 10, value: 4, first: 4, dec: 1, unit: " s", bend: 2 }, "how far back"], ["level3", {}, "level"]]].forEach(function (list, k) {
    list.forEach(function (d, n) {
        var q = d[1], x = 24 + k * 392, y = 352 + n * 34;
        q.is = "slider"; q.name = d[0]; q.x = x + 130; q.y = y; q.w = 238; if (q.value === undefined) q.value = 0;
        IT.push({ is: "label", x: x, y: y + 18, text: d[2] || d[0] }, q);
    });
});
IT.push({ is: "label", x: 24, y: 552, text: "These are columns P1, P2 and P3 in the mixer: send them anywhere from there. The grains choose among the outputs you open in column P3.", soft: 1 });
function get(n) { return find(n).value; }

// ---- the sound ------------------------------------------------------------------------------------------------------
function inputs() {
    ["this", "times", "hold", "grain"].forEach(function (n, k) {
        for (var i = 0; i < MAXCH; i++) { var on = i < ni && find(n).on[i] ? 1 : 0, key = i * 10 + k; if (!on && !sent[key]) continue; sent[key] = on; outlet(0, i, k, on ? 1 : SILENT, 50); }
    });
}
function rooms() {
    beds[0].be(get("on0"), 300);
    outlet(1, "on", get("on0")); outlet(1, "amount", get("amount") / 100); outlet(1, "cutoff", 18000 * Math.pow(0.02, get("smoothness") / 100)); outlet(1, "shift", get("shift"));
}
function freeze() { beds[1].be(get("on1"), 300); outlet(2, "on", get("on1")); outlet(2, "speed", 1000 / get("size")); outlet(2, "size", get("size")); outlet(2, "drift", get("drift") * 8); }
function grains() {
    if (get("on2") && beds[2].asleep === 1) { var b = new Buffer("cloud.memory"); b.send("clear"); }      // no grains of an old sound
    beds[2].be(get("on2"), 1200);
    ["rate", "length", "pitch", "far", "reverse"].forEach(function (n) { outlet(3, n, get(n)); }); outlet(3, "running", get("on2")); outlet(3, "recording", get("stoptime") ? 0 : 1); }
function changed(q) {
    if (/^level/.test(q.name)) outlet(4, "ingain", MAXCH + Number(q.name.charAt(5)), q.value);
    else if (q.name === "freeze") capture.schedule(1);
    else if (/^(on0|amount|smoothness|shift)$/.test(q.name)) rooms();
    else if (/^(on1|size|drift)$/.test(q.name)) freeze();
    else if (q.is === "chips") inputs(); else grains();
    notifyclients();
}
// Freeze has two memories: one is heard, the other keeps listening. FREEZE stops the listening one and fades over to it;
// when the fade is over the old one starts listening.
function take() {
    if (busy) { outlet(4, "status", "still fading to the last freeze"); return; }
    busy = 1; frozen = 1; outlet(2, "stop", slot + 1); outlet(2, "fade", slot + 1, 1, get("fade") * 1000); outlet(2, "fade", 2 - slot, 0, get("fade") * 1000);
    after.schedule(get("fade") * 1000 + 100);
    seen[1] = []; for (var i = 0; i < 30; i++) seen[1].push(0.15 + 0.85 * Math.random()); mgraphics.redraw();
}
function settled() { slot = 1 - slot; outlet(2, "start", slot + 1); busy = 0; }
function follow(v) {                                                // how loud the sound for FREEZE is, 20 times a second
    var loudNow = v > 0.006 && v > slow * 3;
    slow = slow * 0.96 + v * 0.04;
    if (get("auto") && get("on1") && loudNow && !wasLoud && !busy) capture.schedule(Math.min(400, get("size")));      // let the sound fill the instant first
    wasLoud = loudNow;
}

// ---- to and from the rest of the patch ----------------------------------------------------------------------------------
function bang() { for (var k in sent) sent[k] = 1; beds.forEach(function (b) { b.again(); }); inputs(); rooms(); freeze(); grains(); mgraphics.redraw(); }
function loadbang() { bang(); if (!busy) outlet(2, "start", slot + 1); }
function anything() {
    var a = arrayfromargs(arguments), m = messagename, t;
    if (m === "heard") { follow(a[0]); return; }
    if (m === "grained") { if (!visible) return; seen[2] = seen[2] || []; seen[2].push(a); if (seen[2].length > 90) seen[2].shift(); t = new Date().getTime(); if (t - redrawn > 80) { redrawn = t; mgraphics.redraw(); } return; }
    if (m === "status" || m === "clock") return;
    shared(m, a);
    if (m === "gainis") { if (a[0] > MAXCH && a[0] <= MAXCH + 3) find("level" + (a[0] - MAXCH)).value = a[1]; }
    else if (m === "count") inputs();
    else if (m === "tab") visible = a[0] === 4;
    else if (m === "freezenow") take();
    else if (m === "process") { if (a[0] >= 1 && a[0] <= 3) { find("on" + (a[0] - 1)).value = a[1] ? 1 : 0; rooms(); freeze(); grains(); } }
    else if (m === "resend") bang();
    mgraphics.redraw();
}
var KEEP = ["amount", "smoothness", "shift", "size", "drift", "fade", "rate", "length", "pitch", "far", "auto", "reverse"], KEEPCHIPS = ["this", "times", "hold", "grain"];
function getvalueof() { return KEEP.map(get).concat(KEEPCHIPS.map(function (n) { return numbers(find(n).on); })); }
function setvalueof() {
    var a = arrayfromargs(arguments);
    if (a.length < KEEP.length + 4) return;
    KEEP.forEach(function (n, i) { find(n).value = Number(a[i]); }); KEEPCHIPS.forEach(function (n, i) { find(n).on = fromNumbers(a[KEEP.length + i]); });
    bang();
}

// ---- the pictures -----------------------------------------------------------------------------------------------------------
function curve(q, y, f, h, g, c) {
    ink(c); mgraphics.set_line_width(1.3);
    for (var x = 0; x <= q.w; x += 1.5) { var v = q.y + y + h * Math.sin(x * f) * (g ? Math.sin(x * g) : 1); if (x) mgraphics.line_to(q.x + x, v); else mgraphics.move_to(q.x, v); }
    mgraphics.stroke();
}
function drawRooms(q) { frame(q.x, q.y, q.w, q.h, P.hair); curve(q, 40, 0.07, 28, 0, get("on0") ? P.room[0] : P.hair); curve(q, 40, 0.19, 24, 0, get("on0") ? P.room[2] : P.hair); curve(q, 112, 0.07, 30, 0.19, get("on0") ? P.ink : P.hair); }
function drawFreeze(q) {
    var i, h; frame(q.x, q.y, q.w, q.h, P.hair);
    if (!frozen) { say("nothing frozen yet", q.x + q.w / 2, q.y + q.h / 2 + 4, 13, P.soft, "center"); return; }
    for (i = 0; i < 30; i++) { h = seen[1][i] * 128; block(q.x + 4 + i * 12.1, q.y + q.h - 6 - h, i % 5 ? 2 : 6, h, get("on1") ? P.ink : P.hair); }
}
function drawGrains(q) {                                              // every grain: when (left to right), which output (row), how long
    var l = seen[2] || [], i, n = l.length, g, h = (q.h - 8) / no; frame(q.x, q.y, q.w, q.h, P.hair);
    if (!n) { say(get("on2") ? "open outputs in column P3 of the mixer" : "off", q.x + q.w / 2, q.y + q.h / 2 + 4, 13, P.soft, "center"); return; }
    for (i = 0; i < n; i++) { g = l[i]; block(q.x + 4 + i * 3.8, q.y + 4 + g[0] * h, 3 + g[1] / 25, Math.max(2, h * 0.6), roomColor(roomOf(nameOut[g[0]] || ""))); }
}
function paint() { drawAll(this.box); }
function notifydeleted() { beds.forEach(function (b) { b.task.cancel(); }); after.cancel(); capture.cancel(); }
