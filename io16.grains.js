// io16.grains.js  -  decides every grain of the cloud: from where in the last 10 seconds, how fast, how long, to which output
// in: settings from io16.process.js; where <0-1> (the recording's place); cloud <output> <gain> (column P3 of the matrix);
// cloudmap <on> <16 gains> (its place on the map: nearer speakers get more grains, all equally loud)
// out 1: <voice> <from ms> <to ms> <length ms> <loudness> for io16.grain     out 2: <voice> <output> <gain> for mcs.matrix~
// out 3: to the recording (1 / 0)                                            out 4: grained <output> <length>, for the picture

inlets = 1; outlets = 4;
include("io16.look.js");
var VOICES = 32, MEMORY = 10000, set = { rate: 24, length: 120, pitch: 7, far: 4, reverse: 0, running: 0 }, head = 0, headAt = 0, rolling = 1, open = [], near = null, strip = 1, free = [], at = [], next = 0, v_;
for (v_ = 0; v_ < VOICES; v_++) { free.push(0); at.push(-1); }
var work = new Task(step, this);

function anything() {
    var a = arrayfromargs(arguments), m = messagename;
    if (m === "where") { if (rolling) { head = a[0] * MEMORY; headAt = new Date().getTime(); } }
    else if (m === "cloud") open[a[0] - 1] = a[1];
    else if (m === "cloudmap") near = a[0] ? a.slice(1) : null;
    else if (m === "gainis") { if (a[0] === MAXCH + 3) strip = gainOf(a[1]); }
    else if (m === "recording") { rolling = a[0]; outlet(2, a[0]); }
    else if (m === "running") { if (a[0] && !set.running) { next = new Date().getTime(); work.interval = 10; work.repeat(); } if (!a[0]) work.cancel(); set.running = a[0]; }
    else if (set[m] !== undefined) set[m] = a[0];
}
function step() {                                                     // every 10 ms: all the grains that are due
    var t = new Date().getTime(), n = 0;
    if (t - next > 200) next = t;
    while (next <= t && n++ < 4) { grain(t); next += 1000 / set.rate * (0.5 + Math.random()); }
}
function grain(t) {
    var v, outs = [], o, speed, from, to, back, loud, len = set.length * (0.7 + 0.6 * Math.random()), play;
    for (v = 0; v < VOICES; v++) if (free[v] <= t) break;
    if (v === VOICES) return;
    for (o = 0; o < MAXCH; o++) if (open[o] > 0.00002) outs.push(o);
    o = outs.length ? outs[Math.floor(Math.random() * outs.length)] : -1; loud = o >= 0 ? open[o] : 0;
    if (near && (o < 0 || Math.random() < 0.5)) { o = nearby(); loud = 1; }            // both chosen: half of the grains each
    speed = Math.pow(2, (Math.random() * 2 - 1) * set.pitch / 12); play = len * speed;
    back = play + 60 + Math.random() * Math.max(0, set.far * 1000 - play - 60);      // never across the place that is being recorded
    from = head + (rolling ? t - headAt : 0) - back; to = from + play;
    if (from < 0) { from += MEMORY; to += MEMORY; } if (to > MEMORY) { from = Math.max(0, MEMORY - play); to = MEMORY; }
    if (set.reverse) { v_ = from; from = to; to = v_; }
    free[v] = t + len + 30;
    if (at[v] >= 0 && at[v] !== o) outlet(1, v, at[v], 0);
    if (o >= 0) outlet(1, v, o, loud * strip);
    at[v] = o;
    outlet(0, v + 1, from, to, len, (0.5 + 0.5 * Math.random()) / Math.sqrt(Math.max(1, set.rate * set.length / 1000)));
    if (o >= 0) outlet(3, "grained", o, len);
}
function nearby() {                                                   // a speaker by chance: the gains squared add up to 1
    var r = Math.random(), o, last = -1;
    for (o = 0; o < MAXCH; o++) if (near[o] > 0.001) { last = o; r -= near[o] * near[o]; if (r <= 0) return o; }
    return last;
}
function notifydeleted() { work.cancel(); }
