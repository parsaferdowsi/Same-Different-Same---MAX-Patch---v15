{
 "patcher": {
  "fileversion": 1,
  "appversion": {
   "major": 9,
   "minor": 2,
   "revision": 0,
   "architecture": "x64",
   "modernui": 1
  },
  "classnamespace": "box",
  "rect": [
   60.0,
   60.0,
   1400.0,
   860.0
  ],
  "openinpresentation": 1,
  "default_fontsize": 12.0,
  "default_fontname": "Arial",
  "gridsize": [
   10.0,
   10.0
  ],
  "editing_bgcolor": [
   0.955,
   0.955,
   0.95,
   1.0
  ],
  "locked_bgcolor": [
   0.955,
   0.955,
   0.95,
   1.0
  ],
  "boxes": [
   {
    "box": {
     "maxclass": "comment",
     "text": "QUAD",
     "patching_rect": [
      20,
      10,
      900,
      23
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 15,
     "textcolor": [
      0.76,
      0.13,
      0.1,
      1.0
     ],
     "linecount": 1,
     "fontface": 1,
     "id": "obj-1"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "The screen is the conductor: it counts the moves, opens the microphones, and chooses a speaker for every sound.",
     "patching_rect": [
      20,
      36,
      900,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 12,
     "textcolor": [
      0.1,
      0.1,
      0.1,
      1.0
     ],
     "linecount": 2,
     "id": "obj-2"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r io16",
     "patching_rect": [
      20,
      105,
      60,
      22.0
     ],
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-3"
    }
   },
   {
    "box": {
     "maxclass": "jsui",
     "patching_rect": [
      20,
      165,
      480,
      230
     ],
     "numinlets": 1,
     "numoutlets": 7,
     "outlettype": [
      "",
      "",
      "",
      "",
      "",
      "",
      ""
     ],
     "filename": "io16.quad.js",
     "parameter_enable": 0,
     "border": 0,
     "varname": "quad",
     "id": "obj-4",
     "presentation": 1,
     "presentation_rect": [
      0.0,
      0.0,
      1296.0,
      619.92
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "the screen: all the buttons, and what they decide",
     "patching_rect": [
      116,
      106,
      252,
      19
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 11,
     "textcolor": [
      0.42,
      0.42,
      0.42,
      1.0
     ],
     "linecount": 1,
     "id": "obj-5"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "autopattr",
     "patching_rect": [
      668,
      105,
      70,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 4,
     "outlettype": [
      "",
      "",
      "",
      ""
     ],
     "varname": "keep",
     "id": "obj-6"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "saves the plan, the courses and the rooms with the settings",
     "patching_rect": [
      764,
      106,
      305,
      19
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 11,
     "textcolor": [
      0.42,
      0.42,
      0.42,
      1.0
     ],
     "linecount": 1,
     "id": "obj-7"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r io16.open",
     "patching_rect": [
      1124,
      105,
      80,
      22.0
     ],
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-8"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "sel quad",
     "patching_rect": [
      1232,
      105,
      80,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-9"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "front",
     "patching_rect": [
      1352,
      105,
      50,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-10"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "thispatcher",
     "patching_rect": [
      1436,
      105,
      90,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-11"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s io16",
     "patching_rect": [
      585,
      555,
      60,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-12"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s io16.map-levels",
     "patching_rect": [
      524,
      720,
      130,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-13"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s quad.mics",
     "patching_rect": [
      20,
      711,
      80,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-14"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s quad.outs",
     "patching_rect": [
      116,
      672,
      80,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-15"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s quad.ears",
     "patching_rect": [
      212,
      633,
      80,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-16"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s quad.tape",
     "patching_rect": [
      308,
      594,
      80,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-17"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s quad.clock",
     "patching_rect": [
      404,
      555,
      81,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-18"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "THE SOUND",
     "patching_rect": [
      668,
      180,
      85,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 12,
     "textcolor": [
      0.76,
      0.13,
      0.1,
      1.0
     ],
     "linecount": 1,
     "fontface": 1,
     "id": "obj-19"
    }
   },
   {
    "box": {
     "maxclass": "inlet",
     "patching_rect": [
      668,
      218,
      28,
      28
     ],
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "index": 1,
     "comment": "16 inputs",
     "id": "obj-20"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "inputs",
     "patching_rect": [
      710,
      225,
      45,
      19
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 11,
     "textcolor": [
      0.42,
      0.42,
      0.42,
      1.0
     ],
     "linecount": 1,
     "id": "obj-21"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r quad.mics",
     "patching_rect": [
      908,
      225,
      80,
      22.0
     ],
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-22"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "mcs.matrix~ 16 8 1.",
     "patching_rect": [
      668,
      292,
      150,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-23"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "1-4 the sounds, 5-8 by hand",
     "patching_rect": [
      860,
      294,
      152,
      19
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 11,
     "textcolor": [
      0.42,
      0.42,
      0.42,
      1.0
     ],
     "linecount": 1,
     "id": "obj-24"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "mc.unpack~ 8",
     "patching_rect": [
      668,
      345,
      1000,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 8,
     "outlettype": [
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      ""
     ],
     "id": "obj-25"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r quad.tape",
     "patching_rect": [
      20,
      870,
      90,
      22.0
     ],
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-26"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "route 1 2 3 4 5 6 7 8",
     "patching_rect": [
      20,
      922,
      700,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 9,
     "outlettype": [
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      ""
     ],
     "id": "obj-27"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "io16.sound s1",
     "patching_rect": [
      668,
      570,
      100,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-28"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r quad.tape-1",
     "patching_rect": [
      698,
      405,
      85,
      22.0
     ],
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-29"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "route asleep",
     "patching_rect": [
      698,
      458,
      85,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-30"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "mute~",
     "patching_rect": [
      698,
      502,
      50,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-31"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s quad.tape-1",
     "patching_rect": [
      20,
      990,
      87,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-32"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "io16.sound s2",
     "patching_rect": [
      836,
      570,
      100,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-33"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r quad.tape-2",
     "patching_rect": [
      866,
      405,
      85,
      22.0
     ],
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-34"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "route asleep",
     "patching_rect": [
      866,
      458,
      85,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-35"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "mute~",
     "patching_rect": [
      866,
      502,
      50,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-36"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s quad.tape-2",
     "patching_rect": [
      128,
      990,
      87,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-37"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "io16.sound s3",
     "patching_rect": [
      1004,
      570,
      100,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-38"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r quad.tape-3",
     "patching_rect": [
      1034,
      405,
      85,
      22.0
     ],
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-39"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "route asleep",
     "patching_rect": [
      1034,
      458,
      85,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-40"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "mute~",
     "patching_rect": [
      1034,
      502,
      50,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-41"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s quad.tape-3",
     "patching_rect": [
      236,
      990,
      87,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-42"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "io16.sound s4",
     "patching_rect": [
      1172,
      570,
      100,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-43"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r quad.tape-4",
     "patching_rect": [
      1202,
      405,
      85,
      22.0
     ],
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-44"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "route asleep",
     "patching_rect": [
      1202,
      458,
      85,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-45"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "mute~",
     "patching_rect": [
      1202,
      502,
      50,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-46"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s quad.tape-4",
     "patching_rect": [
      344,
      990,
      87,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-47"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "io16.hand h1 1",
     "patching_rect": [
      1340,
      570,
      100,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-48"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r quad.tape-5",
     "patching_rect": [
      1370,
      405,
      85,
      22.0
     ],
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-49"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "route asleep",
     "patching_rect": [
      1370,
      458,
      85,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-50"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "mute~",
     "patching_rect": [
      1370,
      502,
      50,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-51"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s quad.tape-5",
     "patching_rect": [
      452,
      990,
      87,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-52"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "io16.hand h2 2",
     "patching_rect": [
      1508,
      570,
      100,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-53"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r quad.tape-6",
     "patching_rect": [
      1538,
      405,
      85,
      22.0
     ],
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-54"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "route asleep",
     "patching_rect": [
      1538,
      458,
      85,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-55"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "mute~",
     "patching_rect": [
      1538,
      502,
      50,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-56"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s quad.tape-6",
     "patching_rect": [
      560,
      990,
      87,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-57"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "io16.hand h3 3",
     "patching_rect": [
      1676,
      570,
      100,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-58"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r quad.tape-7",
     "patching_rect": [
      1706,
      405,
      85,
      22.0
     ],
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-59"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "route asleep",
     "patching_rect": [
      1706,
      458,
      85,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-60"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "mute~",
     "patching_rect": [
      1706,
      502,
      50,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-61"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s quad.tape-7",
     "patching_rect": [
      668,
      990,
      87,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-62"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "io16.hand h4 4",
     "patching_rect": [
      1844,
      570,
      100,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-63"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r quad.tape-8",
     "patching_rect": [
      1874,
      405,
      85,
      22.0
     ],
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-64"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "route asleep",
     "patching_rect": [
      1874,
      458,
      85,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-65"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "mute~",
     "patching_rect": [
      1874,
      502,
      50,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-66"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s quad.tape-8",
     "patching_rect": [
      776,
      990,
      87,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-67"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "each of the eight sleeps when nothing is recorded or played in it",
     "patching_rect": [
      1340,
      226,
      326,
      19
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 11,
     "textcolor": [
      0.42,
      0.42,
      0.42,
      1.0
     ],
     "linecount": 1,
     "id": "obj-68"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "mc.pack~ 8",
     "patching_rect": [
      668,
      638,
      1000,
      22.0
     ],
     "numinlets": 8,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-69"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r quad.outs",
     "patching_rect": [
      860,
      682,
      80,
      22.0
     ],
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-70"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "mcs.matrix~ 8 16 1.",
     "patching_rect": [
      668,
      735,
      150,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-71"
    }
   },
   {
    "box": {
     "maxclass": "outlet",
     "patching_rect": [
      668,
      810,
      28,
      28
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "index": 1,
     "comment": "16, to the outputs",
     "id": "obj-72"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "to OUTPUTS",
     "patching_rect": [
      710,
      818,
      80,
      19
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 11,
     "textcolor": [
      0.42,
      0.42,
      0.42,
      1.0
     ],
     "linecount": 1,
     "id": "obj-73"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r quad.ears",
     "patching_rect": [
      1268,
      682,
      80,
      22.0
     ],
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-74"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "mcs.matrix~ 8 4 1.",
     "patching_rect": [
      1076,
      735,
      150,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-75"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "mc.send~ quad.listen 4",
     "patching_rect": [
      1208,
      810,
      160,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-76"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "to the headphones, one per room",
     "patching_rect": [
      1412,
      812,
      178,
      19
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 11,
     "textcolor": [
      0.42,
      0.42,
      0.42,
      1.0
     ],
     "linecount": 1,
     "id": "obj-77"
    }
   },
   {
    "box": {
     "maxclass": "outlet",
     "patching_rect": [
      1076,
      810,
      28,
      28
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "index": 2,
     "comment": "the four rooms",
     "id": "obj-78"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "to SPACES",
     "patching_rect": [
      1118,
      818,
      70,
      19
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 11,
     "textcolor": [
      0.42,
      0.42,
      0.42,
      1.0
     ],
     "linecount": 1,
     "id": "obj-79"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "THE SHARED POSITION",
     "patching_rect": [
      1028,
      885,
      156,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 12,
     "textcolor": [
      0.76,
      0.13,
      0.1,
      1.0
     ],
     "linecount": 1,
     "fontface": 1,
     "id": "obj-80"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r quad.clock",
     "patching_rect": [
      1028,
      930,
      90,
      22.0
     ],
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-81"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "route fade reset",
     "patching_rect": [
      1028,
      982,
      120,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      ""
     ],
     "id": "obj-82"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "$1 50",
     "patching_rect": [
      1028,
      1035,
      50,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-83"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "line~",
     "patching_rect": [
      1028,
      1088,
      50,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-84"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "send~ quad.fade",
     "patching_rect": [
      1148,
      1088,
      110,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-85"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": ">~ 0.",
     "patching_rect": [
      1028,
      1155,
      50,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-86"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "plusequals~",
     "patching_rect": [
      1028,
      1208,
      90,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-87"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "send~ quad.position",
     "patching_rect": [
      1028,
      1268,
      130,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-88"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "counts samples while the fade is open: a pause stops it, a move starts it again from 0",
     "patching_rect": [
      1196,
      1156,
      260,
      31
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 11,
     "textcolor": [
      0.42,
      0.42,
      0.42,
      1.0
     ],
     "linecount": 2,
     "id": "obj-89"
    }
   }
  ],
  "lines": [
   {
    "patchline": {
     "source": [
      "obj-8",
      0
     ],
     "destination": [
      "obj-9",
      0
     ],
     "midpoints": [
      1133.5,
      130,
      1133.5,
      135,
      1225,
      135,
      1225,
      95,
      1241.5,
      95,
      1241.5,
      100
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-9",
      0
     ],
     "destination": [
      "obj-10",
      0
     ],
     "midpoints": [
      1241.5,
      130,
      1241.5,
      135,
      1345,
      135,
      1345,
      95,
      1361.5,
      95,
      1361.5,
      100
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-10",
      0
     ],
     "destination": [
      "obj-11",
      0
     ],
     "midpoints": [
      1361.5,
      130,
      1361.5,
      135,
      1430,
      135,
      1430,
      95,
      1445.5,
      95,
      1445.5,
      100
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-4",
      6
     ],
     "destination": [
      "obj-13",
      0
     ],
     "midpoints": [
      490.5,
      400,
      490.5,
      710,
      533.5,
      710,
      533.5,
      715
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-4",
      0
     ],
     "destination": [
      "obj-14",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-4",
      1
     ],
     "destination": [
      "obj-15",
      0
     ],
     "midpoints": [
      106.33333333333333,
      400,
      106.33333333333333,
      665,
      125.5,
      665,
      125.5,
      670
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-4",
      2
     ],
     "destination": [
      "obj-16",
      0
     ],
     "midpoints": [
      183.16666666666666,
      400,
      183.16666666666666,
      625,
      221.5,
      625,
      221.5,
      630
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-4",
      3
     ],
     "destination": [
      "obj-17",
      0
     ],
     "midpoints": [
      260.0,
      400,
      260.0,
      585,
      317.5,
      585,
      317.5,
      590
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-4",
      4
     ],
     "destination": [
      "obj-18",
      0
     ],
     "midpoints": [
      336.8333333333333,
      400,
      336.8333333333333,
      545,
      413.5,
      545,
      413.5,
      550
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-25",
      0
     ],
     "destination": [
      "obj-28",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-29",
      0
     ],
     "destination": [
      "obj-30",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-30",
      0
     ],
     "destination": [
      "obj-31",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-31",
      0
     ],
     "destination": [
      "obj-28",
      0
     ],
     "midpoints": [
      707.5,
      525,
      707.5,
      560,
      677.5,
      560,
      677.5,
      565
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-30",
      1
     ],
     "destination": [
      "obj-28",
      1
     ],
     "midpoints": [
      773.5,
      485,
      773.5,
      560,
      758.5,
      560,
      758.5,
      565
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-27",
      0
     ],
     "destination": [
      "obj-32",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-25",
      1
     ],
     "destination": [
      "obj-33",
      0
     ],
     "midpoints": [
      817.6428571428571,
      370,
      817.6428571428571,
      560,
      845.5,
      560,
      845.5,
      565
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-34",
      0
     ],
     "destination": [
      "obj-35",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-35",
      0
     ],
     "destination": [
      "obj-36",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-36",
      0
     ],
     "destination": [
      "obj-33",
      0
     ],
     "midpoints": [
      875.5,
      525,
      875.5,
      560,
      845.5,
      560,
      845.5,
      565
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-35",
      1
     ],
     "destination": [
      "obj-33",
      1
     ],
     "midpoints": [
      941.5,
      485,
      941.5,
      560,
      926.5,
      560,
      926.5,
      565
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-27",
      1
     ],
     "destination": [
      "obj-37",
      0
     ],
     "midpoints": [
      114.625,
      945,
      114.625,
      980,
      137.5,
      980,
      137.5,
      985
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-25",
      2
     ],
     "destination": [
      "obj-38",
      0
     ],
     "midpoints": [
      957.7857142857142,
      370,
      957.7857142857142,
      560,
      1013.5,
      560,
      1013.5,
      565
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-39",
      0
     ],
     "destination": [
      "obj-40",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-40",
      0
     ],
     "destination": [
      "obj-41",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-41",
      0
     ],
     "destination": [
      "obj-38",
      0
     ],
     "midpoints": [
      1043.5,
      525,
      1043.5,
      560,
      1013.5,
      560,
      1013.5,
      565
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-40",
      1
     ],
     "destination": [
      "obj-38",
      1
     ],
     "midpoints": [
      1109.5,
      485,
      1109.5,
      560,
      1094.5,
      560,
      1094.5,
      565
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-27",
      2
     ],
     "destination": [
      "obj-42",
      0
     ],
     "midpoints": [
      199.75,
      945,
      199.75,
      980,
      245.5,
      980,
      245.5,
      985
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-25",
      3
     ],
     "destination": [
      "obj-43",
      0
     ],
     "midpoints": [
      1097.9285714285716,
      370,
      1097.9285714285716,
      400,
      1181.5,
      400,
      1181.5,
      565
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-44",
      0
     ],
     "destination": [
      "obj-45",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-45",
      0
     ],
     "destination": [
      "obj-46",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-46",
      0
     ],
     "destination": [
      "obj-43",
      0
     ],
     "midpoints": [
      1211.5,
      525,
      1211.5,
      560,
      1181.5,
      560,
      1181.5,
      565
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-45",
      1
     ],
     "destination": [
      "obj-43",
      1
     ],
     "midpoints": [
      1277.5,
      485,
      1277.5,
      560,
      1262.5,
      560,
      1262.5,
      565
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-27",
      3
     ],
     "destination": [
      "obj-47",
      0
     ],
     "midpoints": [
      284.875,
      945,
      284.875,
      980,
      353.5,
      980,
      353.5,
      985
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-25",
      4
     ],
     "destination": [
      "obj-48",
      0
     ],
     "midpoints": [
      1238.0714285714284,
      370,
      1238.0714285714284,
      400,
      1349.5,
      400,
      1349.5,
      565
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-49",
      0
     ],
     "destination": [
      "obj-50",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-50",
      0
     ],
     "destination": [
      "obj-51",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-51",
      0
     ],
     "destination": [
      "obj-48",
      0
     ],
     "midpoints": [
      1379.5,
      525,
      1379.5,
      560,
      1349.5,
      560,
      1349.5,
      565
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-50",
      1
     ],
     "destination": [
      "obj-48",
      1
     ],
     "midpoints": [
      1445.5,
      485,
      1445.5,
      560,
      1430.5,
      560,
      1430.5,
      565
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-27",
      4
     ],
     "destination": [
      "obj-52",
      0
     ],
     "midpoints": [
      370.0,
      945,
      370.0,
      980,
      461.5,
      980,
      461.5,
      985
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-25",
      5
     ],
     "destination": [
      "obj-53",
      0
     ],
     "midpoints": [
      1378.2142857142858,
      370,
      1378.2142857142858,
      400,
      1517.5,
      400,
      1517.5,
      565
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-54",
      0
     ],
     "destination": [
      "obj-55",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-55",
      0
     ],
     "destination": [
      "obj-56",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-56",
      0
     ],
     "destination": [
      "obj-53",
      0
     ],
     "midpoints": [
      1547.5,
      525,
      1547.5,
      560,
      1517.5,
      560,
      1517.5,
      565
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-55",
      1
     ],
     "destination": [
      "obj-53",
      1
     ],
     "midpoints": [
      1613.5,
      485,
      1613.5,
      560,
      1598.5,
      560,
      1598.5,
      565
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-27",
      5
     ],
     "destination": [
      "obj-57",
      0
     ],
     "midpoints": [
      455.125,
      945,
      455.125,
      970,
      569.5,
      970,
      569.5,
      985
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-25",
      6
     ],
     "destination": [
      "obj-58",
      0
     ],
     "midpoints": [
      1518.357142857143,
      370,
      1518.357142857143,
      395,
      1685.5,
      395,
      1685.5,
      565
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-59",
      0
     ],
     "destination": [
      "obj-60",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-60",
      0
     ],
     "destination": [
      "obj-61",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-61",
      0
     ],
     "destination": [
      "obj-58",
      0
     ],
     "midpoints": [
      1715.5,
      525,
      1715.5,
      560,
      1685.5,
      560,
      1685.5,
      565
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-60",
      1
     ],
     "destination": [
      "obj-58",
      1
     ],
     "midpoints": [
      1781.5,
      485,
      1781.5,
      560,
      1766.5,
      560,
      1766.5,
      565
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-27",
      6
     ],
     "destination": [
      "obj-62",
      0
     ],
     "midpoints": [
      540.25,
      945,
      540.25,
      960,
      677.5,
      960,
      677.5,
      985
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-25",
      7
     ],
     "destination": [
      "obj-63",
      0
     ],
     "midpoints": [
      1658.5,
      370,
      1658.5,
      385,
      1853.5,
      385,
      1853.5,
      565
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-64",
      0
     ],
     "destination": [
      "obj-65",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-65",
      0
     ],
     "destination": [
      "obj-66",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-66",
      0
     ],
     "destination": [
      "obj-63",
      0
     ],
     "midpoints": [
      1883.5,
      525,
      1883.5,
      560,
      1853.5,
      560,
      1853.5,
      565
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-65",
      1
     ],
     "destination": [
      "obj-63",
      1
     ],
     "midpoints": [
      1949.5,
      485,
      1949.5,
      560,
      1934.5,
      560,
      1934.5,
      565
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-27",
      7
     ],
     "destination": [
      "obj-67",
      0
     ],
     "midpoints": [
      625.375,
      945,
      625.375,
      950,
      785.5,
      950,
      785.5,
      985
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-3",
      0
     ],
     "destination": [
      "obj-4",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-4",
      5
     ],
     "destination": [
      "obj-12",
      0
     ],
     "midpoints": [
      413.6666666666667,
      400,
      413.6666666666667,
      540,
      594.5,
      540,
      594.5,
      550
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-20",
      0
     ],
     "destination": [
      "obj-23",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-23",
      0
     ],
     "destination": [
      "obj-25",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-22",
      0
     ],
     "destination": [
      "obj-23",
      0
     ],
     "midpoints": [
      917.5,
      250,
      917.5,
      285,
      677.5,
      285,
      677.5,
      290
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-69",
      0
     ],
     "destination": [
      "obj-71",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-71",
      0
     ],
     "destination": [
      "obj-72",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-70",
      0
     ],
     "destination": [
      "obj-71",
      0
     ],
     "midpoints": [
      869.5,
      705,
      869.5,
      725,
      677.5,
      725,
      677.5,
      730
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-69",
      0
     ],
     "destination": [
      "obj-75",
      0
     ],
     "midpoints": [
      677.5,
      665,
      677.5,
      715,
      1085.5,
      715,
      1085.5,
      730
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-75",
      0
     ],
     "destination": [
      "obj-76",
      0
     ],
     "midpoints": [
      1085.5,
      760,
      1085.5,
      800,
      1217.5,
      800,
      1217.5,
      805
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-75",
      0
     ],
     "destination": [
      "obj-78",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-74",
      0
     ],
     "destination": [
      "obj-75",
      0
     ],
     "midpoints": [
      1277.5,
      705,
      1277.5,
      725,
      1085.5,
      725,
      1085.5,
      730
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-26",
      0
     ],
     "destination": [
      "obj-27",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-81",
      0
     ],
     "destination": [
      "obj-82",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-82",
      0
     ],
     "destination": [
      "obj-83",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-83",
      0
     ],
     "destination": [
      "obj-84",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-84",
      0
     ],
     "destination": [
      "obj-86",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-86",
      0
     ],
     "destination": [
      "obj-87",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-87",
      0
     ],
     "destination": [
      "obj-88",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-84",
      0
     ],
     "destination": [
      "obj-85",
      0
     ],
     "midpoints": [
      1037.5,
      1115,
      1145,
      1115,
      1145,
      1080,
      1157.5,
      1080,
      1157.5,
      1085
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-82",
      1
     ],
     "destination": [
      "obj-87",
      0
     ],
     "midpoints": [
      1088.0,
      1005,
      1088.0,
      1200,
      1037.5,
      1200,
      1037.5,
      1205
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-28",
      0
     ],
     "destination": [
      "obj-69",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-33",
      0
     ],
     "destination": [
      "obj-69",
      1
     ],
     "midpoints": [
      845.5,
      595,
      845.5,
      630,
      817.6428571428571,
      630,
      817.6428571428571,
      635
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-38",
      0
     ],
     "destination": [
      "obj-69",
      2
     ],
     "midpoints": [
      1013.5,
      595,
      1013.5,
      630,
      957.7857142857142,
      630,
      957.7857142857142,
      635
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-43",
      0
     ],
     "destination": [
      "obj-69",
      3
     ],
     "midpoints": [
      1181.5,
      595,
      1181.5,
      630,
      1097.9285714285716,
      630,
      1097.9285714285716,
      635
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-48",
      0
     ],
     "destination": [
      "obj-69",
      4
     ],
     "midpoints": [
      1349.5,
      595,
      1349.5,
      630,
      1238.0714285714284,
      630,
      1238.0714285714284,
      635
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-53",
      0
     ],
     "destination": [
      "obj-69",
      5
     ],
     "midpoints": [
      1517.5,
      595,
      1517.5,
      630,
      1378.2142857142858,
      630,
      1378.2142857142858,
      635
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-58",
      0
     ],
     "destination": [
      "obj-69",
      6
     ],
     "midpoints": [
      1685.5,
      595,
      1685.5,
      630,
      1518.357142857143,
      630,
      1518.357142857143,
      635
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-63",
      0
     ],
     "destination": [
      "obj-69",
      7
     ],
     "midpoints": [
      1853.5,
      595,
      1853.5,
      620,
      1658.5,
      620,
      1658.5,
      635
     ]
    }
   }
  ]
 }
}