// io16.tabs.js  -  shows the units of one tab and parks the others, hidden, to the right of the window    out: thispatcher
// So units never lie on top of each other, also when the patch is unlocked. Arguments: the size of the window.

inlets = 1; outlets = 1;
var TABS = [["inputs", "matrix", "outputs", "tones", "phones"], ["quad"], ["library"], ["delay"], ["process"], ["spaces"], ["map"]];
var WIDE = jsarguments.length > 1 ? jsarguments[1] : 1296, K = WIDE / 1200;
var HOME = { inputs: [0, 92], matrix: [0, 222], outputs: [940, 92], tones: [0, 606], phones: [700, 606], quad: [0, 92], library: [0, 92], delay: [0, 92], process: [0, 92], spaces: [0, 92], map: [0, 92] };

function anything() {
    if (messagename === "tab") go(arrayfromargs(arguments)[0]);
}
function go(n) {
    TABS.forEach(function (units, t) { if (t !== n) units.forEach(function (u) { outlet(0, "script", "hide", u); put(u, (t + 1) * (WIDE + 60)); }); });
    (TABS[n] || []).forEach(function (u) { put(u, 0); outlet(0, "script", "show", u); });
}
function put(u, dx) { outlet(0, "script", "sendbox", u, "presentation_position", dx + HOME[u][0] * K, HOME[u][1] * K); }
