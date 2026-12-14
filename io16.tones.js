// io16.tones.js  -  where the test tone goes: one output, all of them, or one after the other
// out 1: 0 <output> <gain> <ms> for mcs.matrix~      out 2: 1 or 0 for the metro that steps      out 3: asleep or not

inlets = 1; outlets = 3;
include("io16.look.js");
var to = 1, no = 12, playing = 0, step = 0, open = {};

var bed = sleeper(function (v) { outlet(2, v, 1); });
function loadbang() { bed.be(0, 0); }
function anything() {
    var a = arrayfromargs(arguments);
    if (messagename === "toneto") { to = a[0]; step = 0; update(); }
    else if (messagename === "toneplay") { playing = a[0]; step = 0; bed.be(playing, 300); update(); }
    else if (messagename === "count") { no = a[1]; update(); }
}
function bang() { step = (step + 1) % no; update(); }              // from the metro
function update() {
    var o, on;
    for (o = 0; o < MAXCH; o++) {
        on = o < no && (to === -1 || (to === 0 ? o === step % no : o === to - 1));
        if (on || open[o]) outlet(0, 0, o, on ? 1 : SILENT, 50);
        open[o] = on;
    }
    outlet(1, playing && to === 0 ? 1 : 0);
}
function notifydeleted() { bed.task.cancel(); }
