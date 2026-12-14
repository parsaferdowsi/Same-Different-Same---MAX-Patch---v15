// io16.controls.js  -  the buttons, boxes, sliders and number rows of every screen, and how the mouse moves them.
// A screen that includes this file (after io16.look.js) has
//     var W, H      its size           var IT      the list of its controls
//     changed(q)    called when the mouse changed control q (q.value; for chips q.on and q.hit)
// Controls:  label, text     only words (text may be a function)
//            button          click; tap: 1 = does something once, never stays lit
//            box, choice     drag up or down; a choice also: click for the next
//            slider          drag; double-click: back to its first value
//            chips           a row of small numbers to click; one: 1 = only one can be lit; names: letters instead of numbers
//            area            drawn and handled by the screen itself: draw(q), down(x, y), drag(x, y), up(moved), dbl(x, y)

var ni = 10, no = 12, nameIn = [], nameOut = [], listening = [], held = null, visible = 1;

function find(name) { for (var i = 0; i < IT.length; i++) if (IT[i].name === name) { if (IT[i].value === undefined) IT[i].value = 0; return IT[i]; } return null; }
function shown(q) { return !q.when || q.when(); }
function clean(q, v) {
    if (q.is === "slider" && q.lo === undefined) return Math.max(OFF, Math.min(6, v));
    if (q.lo === undefined) return v;
    v = Math.max(q.lo, Math.min(q.hi, v));
    return q.dec ? Math.round(v * Math.pow(10, q.dec)) / Math.pow(10, q.dec) : Math.round(v);
}
function use(q, v) {
    v = clean(q, v); if (v === q.value && !q.tap) return;
    if (!q.tap) q.value = v;
    changed(q); mgraphics.redraw();
}
// messages that every screen understands the same way
function shared(m, a) {
    var i;
    if (m === "dark") P = a[0] ? DARK : LIGHT;
    else if (m === "count") { ni = a[0]; no = a[1]; }
    else if (m === "names") { for (i = 1; i < a.length; i++) (a[0] === "in" ? nameIn : nameOut)[i - 1] = String(a[i]); }
    else if (m === "listen") listening[a[0]] = a[1];
    else return 0;
    mgraphics.redraw(); return 1;
}

// ---- the mouse ------------------------------------------------------------------------------
function many(q) { return typeof q.count === "function" ? q.count() : q.count; }
function place(q) {                                                // chips: one row up to 16, else two
    var n = many(q), rows = n > 16 ? 2 : 1, per = Math.ceil(n / rows);
    return { n: n, per: per, w: Math.min(q.cell || 22, q.w / per), h: (q.h || 20) / rows };
}
function tall(q) { return q.h || (q.is === "chips" ? 20 : 26); }
function at(x, y) {
    for (var i = IT.length - 1; i >= 0; i--) { var q = IT[i]; if (q.w && q.is !== "label" && q.is !== "text" && shown(q) && x >= q.x && x < q.x + q.w && y >= q.y && y < q.y + tall(q)) return q; }
    return null;
}
function onclick(x, y, but, cmd, shift) {
    var z = zoom(this.box, W, H), q, c, i; x /= z; y /= z; q = at(x, y); held = null;
    if (!q) return;
    if (q.is === "button") use(q, q.value ? 0 : 1);
    else if (q.is === "chips") {
        c = place(q); i = Math.floor((x - q.x) / c.w) + c.per * Math.floor((y - q.y) / c.h);
        if (i >= c.n || x - q.x >= c.per * c.w) return;
        if (q.one) { q.on.length = 0; q.on[i] = 1; } else q.on[i] = q.on[i] ? 0 : 1;
        q.hit = i; changed(q); mgraphics.redraw();
    }
    else { held = { q: q, x: x, y: y, v: q.value, moved: 0 }; if (q.is === "area" && q.down) { q.down(x - q.x, y - q.y, shift); mgraphics.redraw(); } }
}
function ondrag(x, y, but) {
    if (!held) return;
    var z = zoom(this.box, W, H), h = held, q = h.q, d; x /= z; y /= z; d = h.y - y;
    if (Math.abs(d) > 3 || Math.abs(x - h.x) > 3) h.moved = 1;
    if (!but) {
        held = null;
        if (q.is === "choice" && !h.moved) use(q, (q.value + 1) % q.of.length);
        if (q.is === "area" && q.up) { q.up(h.moved, x - q.x, y - q.y); mgraphics.redraw(); }
        return;
    }
    if (q.is === "area") { if (h.moved && q.drag) { q.drag(x - q.x, y - q.y); mgraphics.redraw(); } }
    else if (q.is === "slider") { if (h.moved) use(q, valueAt(q, Math.max(0, Math.min(1, partOf(q, h.v) + (x - h.x) / q.w)))); }
    else if (q.is === "choice") use(q, Math.max(0, Math.min(q.of.length - 1, h.v + Math.round(d / 14))));
    else if (q.ratio) use(q, h.v * Math.pow(2, d / 40));
    else if (q.is === "box") use(q, h.v + Math.round(d / 6) * (q.step || 1));
}
function ondblclick(x, y) {
    var z = zoom(this.box, W, H), q; x /= z; y /= z; q = at(x, y); held = null;
    if (q && q.is === "slider") use(q, q.first || 0);
    else if (q && q.dbl) { q.dbl(x - q.x, y - q.y); mgraphics.redraw(); }
}
function onresize() { mgraphics.redraw(); }

// a slider is loudness in dB, or with lo and hi any other amount (bend > 1: finer at the low end)
function partOf(q, v) { return q.lo === undefined ? vOf(v) : Math.pow((v - q.lo) / (q.hi - q.lo), 1 / (q.bend || 1)); }
function valueAt(q, p) { return q.lo === undefined ? dbOf(p) : q.lo + (q.hi - q.lo) * Math.pow(p, q.bend || 1); }

// ---- the picture ----------------------------------------------------------------------------
function valueText(q) {
    if (q.is === "choice") return q.of[q.value];
    if (q.words && q.words[q.value]) return q.words[q.value];
    if (q.is === "slider" && q.lo === undefined) return dbText(q.value);
    return (q.before || "") + String(q.value).replace("-", "−") + (q.unit || "");
}
function words(q) { return typeof q.text === "function" ? q.text() : q.text; }
function tone(q) { return typeof q.color === "function" ? q.color() : P.ink; }
function over(c) { return c[0] + c[1] + c[2] > 1.45 ? [0.075, 0.075, 0.075] : [1, 1, 1]; }       // letters on a colour
function drawChips(q) {
    var c = place(q), i, x, y, t = tone(q), s = Math.min(11, c.h * 0.62, c.w * 0.62);
    for (i = 0; i < c.n; i++) {
        x = q.x + (i % c.per) * c.w; y = q.y + Math.floor(i / c.per) * c.h;
        if (q.on[i]) block(x, y, c.w + 1, c.h + 1, t);
        frame(x, y, c.w + 1, c.h + 1, q.on[i] ? t : P.hair);
        say(q.names ? q.names[i] : i + 1, x + c.w / 2, y + c.h / 2 + s * 0.36, s, q.on[i] ? over(t) : P.ink, "center");
    }
    if (q.now >= 0 && q.now < c.n) { x = q.x + (q.now % c.per) * c.w; y = q.y + Math.floor(q.now / c.per) * c.h; frame(x - 1, y - 1, c.w + 3, c.h + 3, P.ink); frame(x - 2, y - 2, c.w + 5, c.h + 5, P.ink); }
}
function drawControl(q) {
    var s = q.size || 13, h = tall(q);
    if (!shown(q)) return;
    if (q.is === "label" || q.is === "text") say(q.w ? fit(words(q), q.w, s) : words(q), q.x, q.y, s, q.soft ? P.soft : tone(q), q.align, q.bold);
    else if (q.is === "button") drawButton(q.x, q.y, q.w, h, q.value && q.lit ? q.lit : words(q), q.value, q.strong, s, q.red ? P.room[0] : null);
    else if (q.is === "box" || q.is === "choice") { frame(q.x, q.y, q.w, h, P.hair); say(valueText(q), q.x + q.w / 2, q.y + h / 2 + s * 0.36, s, P.ink, "center"); }
    else if (q.is === "slider") { block(q.x, q.y, q.w * partOf(q, q.value), h, tint(tone(q))); frame(q.x, q.y, q.w, h, P.hair); say(valueText(q), q.x + q.w / 2, q.y + h / 2 + 4, 11, P.ink, "center"); }
    else if (q.is === "chips") drawChips(q);
    else if (q.draw) q.draw(q);
}
function drawAll(b) {
    var z = zoom(b, W, H);
    mgraphics.scale(z, z); wipe(W, H);
    IT.forEach(drawControl);
}

// ---- small things several screens need --------------------------------------------------------
function numbers(list) { var a = [], i; for (i = 0; i < MAXCH; i++) if (list[i]) a.push(i + 1); return "n" + a.join("-"); }        // [1,0,1] -> "n1-3"
function fromNumbers(t) { var a = []; String(t).substring(1).split("-").forEach(function (n) { if (Number(n) > 0) a[Number(n) - 1] = 1; }); return a; }
function anyOf(n) { return Math.floor(Math.random() * n); }
function folderOf(name, f) { return f ? f.substring(0, f.lastIndexOf("/") + 1) + name + "/" : ""; }

// what is in a buffer~: its shape in n columns, and how loud it is (the quiet parts are not counted)
function look(name, n) {
    var b, f, i, k, d, sq, pk, shape = [], loud = [], top = 0, high = 0, sum = 0, c = 0;
    try { b = new Buffer(name); f = b.framecount(); } catch (e) { f = 0; }
    if (!(f > 0)) return { shape: [], rms: 0, peak: 0, ms: 0, chans: 1 };
    for (i = 0; i < n; i++) {
        d = b.peek(1, Math.floor(i * f / n), Math.max(1, Math.min(Math.floor(f / n), 256)));
        if (typeof d === "number") d = [d];
        for (sq = 0, pk = 0, k = 0; k < d.length; k++) { sq += d[k] * d[k]; pk = Math.max(pk, Math.abs(d[k])); }
        shape.push(pk); loud.push(sq / d.length); top = Math.max(top, sq / d.length); high = Math.max(high, pk);
    }
    for (i = 0; i < n; i++) if (loud[i] > top * 0.01) { sum += loud[i]; c++; }
    return { shape: shape, rms: c ? Math.sqrt(sum / c) : 0, peak: high, ms: b.length(), chans: b.channelcount() };
}
// the gain that brings it to the wanted loudness: at most `boost` dB up, 24 dB down, and its peaks stay below 0 dB
function evenGain(l, want, boost) {
    if (l.rms < 0.0003) return 1;
    return Math.min(Math.pow(10, Math.max(-24, Math.min(boost, want - 20 * Math.log(l.rms) / Math.LN10)) / 20), l.peak > 0.00001 ? Math.max(1, 0.9 / l.peak) : 1);
}
// a sound as it lies in a player: black, only the chosen part if there is one; a red line where it is now (-1: none)
function drawSound(x, y, w, h, shape, from, to, now) {
    var n = shape.length, i, a, top = 0.02;
    for (i = 0; i < n; i++) top = Math.max(top, shape[i]);
    for (i = 0; i < n; i++) { a = Math.max(1, shape[i] / top * h * 0.48); block(x + i * w / n, y + h / 2 - a, Math.max(1, w / n - 1), 2 * a, (i + 0.5) / n >= from && (i + 0.5) / n <= to ? P.ink : P.hair); }
    if (now >= 0) block(x + w * now - 0.75, y, 1.5, h, P.room[0]);
}
function drawShape(x, y, w, h, shape, part, c) {
    var n = shape.length, i, a, top = 0.02;
    for (i = 0; i < n; i++) top = Math.max(top, shape[i]);
    for (i = 0; i < n; i++) { a = Math.max(1, shape[i] / top * h * 0.48); block(x + i * w / n, y + h / 2 - a, Math.max(1, w / n - 1), 2 * a, i / n < part ? c : P.hair); }
    if (part > 0) block(x + w * part, y, 1.5, h, P.ink);
}
