// io16.record.js  -  names the files, opens them, starts them together, and shows the time
// One mono 24-bit WAV for every input in use (raw, before any gain) and every output in use (as it leaves).
// out 1: to the 32 recorders (io16.recfile)      out 2: messages for the whole patch [s io16]

inlets = 1; outlets = 2;
var self = this, ni = 10, no = 12, nameIn = [], nameOut = [], on = 0, began = 0;
var timer = new Task(tick, this), go = new Task(startFiles, this), rest = new Task(sleep, this);
function sleep() { outlet(0, "mute", 0, 1); }                    // the recorders only work while recording
function loadbang() { sleep(); }

function two(n) { return (n < 10 ? "0" : "") + n; }
function word(s) { return String(s).replace(/[^A-Za-z0-9_-]+/g, "-").replace(/^-+|-+$/g, "") || "x"; }
function folder() { var f = self.patcher.filepath; return f ? f.substring(0, f.lastIndexOf("/") + 1) + "recordings/" : ""; }

function anything() {
    var a = arrayfromargs(arguments), i;
    if (messagename === "count" && !on) { ni = a[0]; no = a[1]; }
    else if (messagename === "names") { if (a[0] === "in") nameIn = a.slice(1); else nameOut = a.slice(1); }
    else if (messagename === "record") { if (a[0] && !on) openFiles(); else if (!a[0] && on) stopFiles(); }
}
function openFiles() {
    var d = new Date(), i, f = folder();
    rest.cancel();
    if (!f) { outlet(1, "status", "Save the patch first: RECORD needs its folder"); outlet(1, "record", 0); return; }
    f += d.getFullYear() + two(d.getMonth() + 1) + two(d.getDate()) + "-" + two(d.getHours()) + two(d.getMinutes()) + two(d.getSeconds());
    on = 1; outlet(0, "mute", 0, 0); outlet(0, "reset");
    for (i = 0; i < ni; i++) outlet(0, "open", i + 1, f + "_in" + two(i + 1) + "_" + word(nameIn[i]) + ".wav");
    for (i = 0; i < no; i++) outlet(0, "open", 16 + i + 1, f + "_out" + two(i + 1) + "_" + word(nameOut[i]) + ".wav");
    go.schedule(300);                                              // all files are open: start them together
}
openFiles.local = 1;
function startFiles() { outlet(0, "run", 1); began = new Date().getTime(); timer.interval = 500; timer.repeat(); outlet(1, "status", (ni + no) + " files, " + Math.round((ni + no) * 5.18) / 10 + " GB an hour at 48 kHz"); }
startFiles.local = 1;
function stopFiles() { go.cancel(); timer.cancel(); outlet(0, "run", 0); on = 0; rest.schedule(1000); outlet(1, "clock", "0:00"); outlet(1, "status", ""); }
stopFiles.local = 1;
function tick() { var s = Math.floor((new Date().getTime() - began) / 1000), h = Math.floor(s / 3600), m = Math.floor(s / 60) % 60; outlet(1, "clock", (h ? h + ":" + two(m) : m) + ":" + two(s % 60)); }
tick.local = 1;
function notifydeleted() { rest.cancel(); go.cancel(); timer.cancel(); }
