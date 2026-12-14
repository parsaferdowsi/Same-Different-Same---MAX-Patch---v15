// io16.open.js  -  the button "open" beside a unit in the main patch: shows that unit in its own window
// argument: the name of the unit

inlets = 1; outlets = 0;
include("io16.look.js");
mgraphics.init(); mgraphics.relative_coords = 0; mgraphics.autofill = 0;
var unit = jsarguments.length > 1 ? String(jsarguments[1]) : "", down = 0;

function onclick() { down = 1; mgraphics.redraw(); messnamed("io16.open", unit); }
function ondrag(x, y, but) { if (!but) { down = 0; mgraphics.redraw(); } }
function paint() { wipe(60, 26); drawButton(0, 0, 60, 26, "open", down, false, 13); }
