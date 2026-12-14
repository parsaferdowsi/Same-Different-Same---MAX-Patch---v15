// io16.listen.js  -  what the headphones play
// Nothing chosen: every output, 1 at the left to the last at the right. Any listen button on: only those.
// The numbers are listed in io16.look.js.    out: <sound> <ear> <gain> <ms> for mcs.matrix~

inlets = 1; outlets = 1;
include("io16.look.js");
var chosen = [], no = 12, now = {};

function anything() {
    var a = arrayfromargs(arguments), p;
    if (messagename === "listen") { p = chosen.indexOf(a[0]); if (a[1] && p < 0) chosen.push(a[0]); if (!a[1] && p >= 0) chosen.splice(p, 1); update(); }
    else if (messagename === "count") { no = a[1]; update(); }
    else if (messagename === "resend") { now = {}; update(); }
}
function loadbang() { update(); }
function update() {
    var list = chosen.slice().sort(function (a, b) { return a - b; }), want = {}, i, where, q;
    if (!list.length) for (i = 0; i < no; i++) list.push(HEAR_OUT + 1 + i);
    for (i = 0; i < list.length; i++) {
        where = list.length > 1 ? i / (list.length - 1) : 0.5;       // 0 left, 1 right
        want[list[i]] = [Math.min(1, 2 - 2 * where), Math.min(1, 2 * where)];
    }
    for (q in now) if (!want[q]) { out(q, [0, 0]); delete now[q]; }
    for (q in want) { out(q, want[q]); now[q] = 1; }
}
function out(n, g) { outlet(0, n - 1, 0, g[0] || SILENT, 50); outlet(0, n - 1, 1, g[1] || SILENT, 50); }
