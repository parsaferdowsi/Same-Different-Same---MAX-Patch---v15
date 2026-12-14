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
   8.0,
   60.0,
   1296.0,
   772.0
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
   1.0,
   1.0,
   1.0,
   1.0
  ],
  "boxes": [
   {
    "box": {
     "maxclass": "comment",
     "text": "io16 v15     this is the whole sound",
     "patching_rect": [
      20,
      10,
      1040,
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
     "text": "Left to right: the inputs, the units, the outputs. Every cord is sound. \"open\" shows the inside of a unit (or: right-click the unit > Object > New View); in its window, click the presentation button at the bottom to see its cords.",
     "patching_rect": [
      20,
      36,
      1040,
      33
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
     "maxclass": "bpatcher",
     "name": "io16.quad.maxpat",
     "args": [],
     "varname": "quad",
     "patching_rect": [
      330,
      150,
      230.0,
      48.0
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "bgmode": 0,
     "border": 0,
     "clickthrough": 0,
     "enablehscroll": 0,
     "enablevscroll": 0,
     "lockeddragscroll": 0,
     "lockedsize": 0,
     "offset": [
      0.0,
      0.0
     ],
     "viewvisibility": 1,
     "id": "obj-3",
     "presentation": 1,
     "presentation_rect": [
      1356.48,
      99.36,
      1296.0,
      619.92
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "QUAD",
     "patching_rect": [
      640,
      139,
      200,
      21
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 13,
     "textcolor": [
      0.76,
      0.13,
      0.1,
      1.0
     ],
     "linecount": 1,
     "fontface": 1,
     "id": "obj-4"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "Four rooms record and play each other, move after move.",
     "patching_rect": [
      640,
      162,
      328,
      19
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 11,
     "textcolor": [
      0.1,
      0.1,
      0.1,
      1.0
     ],
     "linecount": 1,
     "id": "obj-5"
    }
   },
   {
    "box": {
     "maxclass": "jsui",
     "patching_rect": [
      574,
      161,
      60,
      26
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "filename": "io16.open.js",
     "parameter_enable": 0,
     "border": 0,
     "jsarguments": [
      "quad"
     ],
     "id": "obj-6"
    }
   },
   {
    "box": {
     "maxclass": "bpatcher",
     "name": "io16.library.maxpat",
     "args": [],
     "varname": "library",
     "patching_rect": [
      330,
      246,
      230.0,
      48.0
     ],
     "numinlets": 0,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "bgmode": 0,
     "border": 0,
     "clickthrough": 0,
     "enablehscroll": 0,
     "enablevscroll": 0,
     "lockeddragscroll": 0,
     "lockedsize": 0,
     "offset": [
      0.0,
      0.0
     ],
     "viewvisibility": 1,
     "id": "obj-7",
     "presentation": 1,
     "presentation_rect": [
      2712.96,
      99.36,
      1296.0,
      619.92
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "LIBRARY",
     "patching_rect": [
      640,
      240,
      200,
      21
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 13,
     "textcolor": [
      0.76,
      0.13,
      0.1,
      1.0
     ],
     "linecount": 1,
     "fontface": 1,
     "id": "obj-8"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "Four players for recorded sounds.",
     "patching_rect": [
      640,
      263,
      204,
      19
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 11,
     "textcolor": [
      0.1,
      0.1,
      0.1,
      1.0
     ],
     "linecount": 1,
     "id": "obj-9"
    }
   },
   {
    "box": {
     "maxclass": "jsui",
     "patching_rect": [
      574,
      257,
      60,
      26
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "filename": "io16.open.js",
     "parameter_enable": 0,
     "border": 0,
     "jsarguments": [
      "library"
     ],
     "id": "obj-10"
    }
   },
   {
    "box": {
     "maxclass": "bpatcher",
     "name": "io16.spaces.maxpat",
     "args": [],
     "varname": "spaces",
     "patching_rect": [
      330,
      342,
      230.0,
      48.0
     ],
     "numinlets": 4,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "bgmode": 0,
     "border": 0,
     "clickthrough": 0,
     "enablehscroll": 0,
     "enablevscroll": 0,
     "lockeddragscroll": 0,
     "lockedsize": 0,
     "offset": [
      0.0,
      0.0
     ],
     "viewvisibility": 1,
     "id": "obj-11",
     "presentation": 1,
     "presentation_rect": [
      4069.44,
      99.36,
      1296.0,
      619.92
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "SPACES",
     "patching_rect": [
      640,
      331,
      200,
      21
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 13,
     "textcolor": [
      0.76,
      0.13,
      0.1,
      1.0
     ],
     "linecount": 1,
     "fontface": 1,
     "id": "obj-12"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "Puts inputs, QUAD and players into another room (convolution), and measures rooms.",
     "patching_rect": [
      640,
      354,
      330,
      31
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 11,
     "textcolor": [
      0.1,
      0.1,
      0.1,
      1.0
     ],
     "linecount": 1,
     "id": "obj-13"
    }
   },
   {
    "box": {
     "maxclass": "jsui",
     "patching_rect": [
      574,
      353,
      60,
      26
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "filename": "io16.open.js",
     "parameter_enable": 0,
     "border": 0,
     "jsarguments": [
      "spaces"
     ],
     "id": "obj-14"
    }
   },
   {
    "box": {
     "maxclass": "bpatcher",
     "name": "io16.process.maxpat",
     "args": [],
     "varname": "process",
     "patching_rect": [
      330,
      438,
      230.0,
      48.0
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "bgmode": 0,
     "border": 0,
     "clickthrough": 0,
     "enablehscroll": 0,
     "enablevscroll": 0,
     "lockeddragscroll": 0,
     "lockedsize": 0,
     "offset": [
      0.0,
      0.0
     ],
     "viewvisibility": 1,
     "id": "obj-15",
     "presentation": 1,
     "presentation_rect": [
      5425.92,
      99.36,
      1296.0,
      619.92
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "PROCESS",
     "patching_rect": [
      640,
      427,
      200,
      21
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 13,
     "textcolor": [
      0.76,
      0.13,
      0.1,
      1.0
     ],
     "linecount": 1,
     "fontface": 1,
     "id": "obj-16"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "Rooms multiply, freeze, grain cloud. The grains go straight to the outputs.",
     "patching_rect": [
      640,
      450,
      330,
      31
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 11,
     "textcolor": [
      0.1,
      0.1,
      0.1,
      1.0
     ],
     "linecount": 1,
     "id": "obj-17"
    }
   },
   {
    "box": {
     "maxclass": "jsui",
     "patching_rect": [
      574,
      449,
      60,
      26
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "filename": "io16.open.js",
     "parameter_enable": 0,
     "border": 0,
     "jsarguments": [
      "process"
     ],
     "id": "obj-18"
    }
   },
   {
    "box": {
     "maxclass": "bpatcher",
     "name": "io16.matrix.maxpat",
     "args": [],
     "varname": "matrix",
     "patching_rect": [
      330,
      534,
      230.0,
      48.0
     ],
     "numinlets": 3,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "bgmode": 0,
     "border": 0,
     "clickthrough": 0,
     "enablehscroll": 0,
     "enablevscroll": 0,
     "lockeddragscroll": 0,
     "lockedsize": 0,
     "offset": [
      0.0,
      0.0
     ],
     "viewvisibility": 1,
     "id": "obj-19",
     "presentation": 1,
     "presentation_rect": [
      0.0,
      239.76,
      1015.2,
      414.72
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "MIXER MATRIX",
     "patching_rect": [
      640,
      523,
      200,
      21
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 13,
     "textcolor": [
      0.76,
      0.13,
      0.1,
      1.0
     ],
     "linecount": 1,
     "fontface": 1,
     "id": "obj-20"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "Every input, process and space to every output, each at its own level.",
     "patching_rect": [
      640,
      546,
      330,
      31
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 11,
     "textcolor": [
      0.1,
      0.1,
      0.1,
      1.0
     ],
     "linecount": 1,
     "id": "obj-21"
    }
   },
   {
    "box": {
     "maxclass": "jsui",
     "patching_rect": [
      574,
      545,
      60,
      26
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "filename": "io16.open.js",
     "parameter_enable": 0,
     "border": 0,
     "jsarguments": [
      "matrix"
     ],
     "id": "obj-22"
    }
   },
   {
    "box": {
     "maxclass": "bpatcher",
     "name": "io16.map.maxpat",
     "args": [],
     "varname": "map",
     "patching_rect": [
      330,
      630,
      230.0,
      48.0
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "bgmode": 0,
     "border": 0,
     "clickthrough": 0,
     "enablehscroll": 0,
     "enablevscroll": 0,
     "lockeddragscroll": 0,
     "lockedsize": 0,
     "offset": [
      0.0,
      0.0
     ],
     "viewvisibility": 1,
     "id": "obj-23",
     "presentation": 1,
     "presentation_rect": [
      6782.4,
      99.36,
      1296.0,
      619.92
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "MAP",
     "patching_rect": [
      640,
      619,
      200,
      21
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 13,
     "textcolor": [
      0.76,
      0.13,
      0.1,
      1.0
     ],
     "linecount": 1,
     "fontface": 1,
     "id": "obj-24"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "The same sounds, placed by dragging them on the plan of the building.",
     "patching_rect": [
      640,
      642,
      330,
      31
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 11,
     "textcolor": [
      0.1,
      0.1,
      0.1,
      1.0
     ],
     "linecount": 1,
     "id": "obj-25"
    }
   },
   {
    "box": {
     "maxclass": "jsui",
     "patching_rect": [
      574,
      641,
      60,
      26
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "filename": "io16.open.js",
     "parameter_enable": 0,
     "border": 0,
     "jsarguments": [
      "map"
     ],
     "id": "obj-26"
    }
   },
   {
    "box": {
     "maxclass": "bpatcher",
     "name": "io16.delay.maxpat",
     "args": [],
     "varname": "delay",
     "patching_rect": [
      330,
      726,
      230.0,
      48.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "bgmode": 0,
     "border": 0,
     "clickthrough": 0,
     "enablehscroll": 0,
     "enablevscroll": 0,
     "lockeddragscroll": 0,
     "lockedsize": 0,
     "offset": [
      0.0,
      0.0
     ],
     "viewvisibility": 1,
     "id": "obj-27",
     "presentation": 1,
     "presentation_rect": [
      8138.88,
      99.36,
      1296.0,
      619.92
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "DELAY",
     "patching_rect": [
      640,
      715,
      200,
      21
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 13,
     "textcolor": [
      0.76,
      0.13,
      0.1,
      1.0
     ],
     "linecount": 1,
     "fontface": 1,
     "id": "obj-28"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "Four voices of twelve echoes, each echo on its own output.",
     "patching_rect": [
      640,
      738,
      330,
      19
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 11,
     "textcolor": [
      0.1,
      0.1,
      0.1,
      1.0
     ],
     "linecount": 1,
     "id": "obj-29"
    }
   },
   {
    "box": {
     "maxclass": "jsui",
     "patching_rect": [
      574,
      737,
      60,
      26
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "filename": "io16.open.js",
     "parameter_enable": 0,
     "border": 0,
     "jsarguments": [
      "delay"
     ],
     "id": "obj-30"
    }
   },
   {
    "box": {
     "maxclass": "bpatcher",
     "name": "io16.tones.maxpat",
     "args": [],
     "varname": "tones",
     "patching_rect": [
      330,
      822,
      230.0,
      48.0
     ],
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "bgmode": 0,
     "border": 0,
     "clickthrough": 0,
     "enablehscroll": 0,
     "enablevscroll": 0,
     "lockeddragscroll": 0,
     "lockedsize": 0,
     "offset": [
      0.0,
      0.0
     ],
     "viewvisibility": 1,
     "id": "obj-31",
     "presentation": 1,
     "presentation_rect": [
      0.0,
      654.48,
      756.0,
      64.8
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "TEST TONES",
     "patching_rect": [
      640,
      811,
      200,
      21
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 13,
     "textcolor": [
      0.76,
      0.13,
      0.1,
      1.0
     ],
     "linecount": 1,
     "fontface": 1,
     "id": "obj-32"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "Pink noise, bursts, sine and sweep, to check the speakers.",
     "patching_rect": [
      640,
      834,
      330,
      19
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 11,
     "textcolor": [
      0.1,
      0.1,
      0.1,
      1.0
     ],
     "linecount": 1,
     "id": "obj-33"
    }
   },
   {
    "box": {
     "maxclass": "jsui",
     "patching_rect": [
      574,
      833,
      60,
      26
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "filename": "io16.open.js",
     "parameter_enable": 0,
     "border": 0,
     "jsarguments": [
      "tones"
     ],
     "id": "obj-34"
    }
   },
   {
    "box": {
     "maxclass": "bpatcher",
     "name": "io16.inputs.maxpat",
     "args": [],
     "varname": "inputs",
     "patching_rect": [
      30,
      180,
      150.0,
      110.0
     ],
     "numinlets": 0,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "bgmode": 0,
     "border": 0,
     "clickthrough": 0,
     "enablehscroll": 0,
     "enablevscroll": 0,
     "lockeddragscroll": 0,
     "lockedsize": 0,
     "offset": [
      0.0,
      0.0
     ],
     "viewvisibility": 1,
     "id": "obj-35",
     "presentation": 1,
     "presentation_rect": [
      0.0,
      99.36,
      1015.2,
      140.4
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "INPUTS",
     "patching_rect": [
      30,
      131,
      100,
      21
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 13,
     "textcolor": [
      0.76,
      0.13,
      0.1,
      1.0
     ],
     "linecount": 1,
     "fontface": 1,
     "id": "obj-36"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "from the interface, each with its gain",
     "patching_rect": [
      30,
      154,
      220,
      19
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 11,
     "textcolor": [
      0.1,
      0.1,
      0.1,
      1.0
     ],
     "linecount": 1,
     "id": "obj-37"
    }
   },
   {
    "box": {
     "maxclass": "jsui",
     "patching_rect": [
      186,
      180,
      60,
      26
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "filename": "io16.open.js",
     "parameter_enable": 0,
     "border": 0,
     "jsarguments": [
      "inputs"
     ],
     "id": "obj-38"
    }
   },
   {
    "box": {
     "maxclass": "bpatcher",
     "name": "io16.outputs.maxpat",
     "args": [],
     "varname": "outputs",
     "patching_rect": [
      1120,
      438,
      150.0,
      140.0
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "bgmode": 0,
     "border": 0,
     "clickthrough": 0,
     "enablehscroll": 0,
     "enablevscroll": 0,
     "lockeddragscroll": 0,
     "lockedsize": 0,
     "offset": [
      0.0,
      0.0
     ],
     "viewvisibility": 1,
     "id": "obj-39",
     "presentation": 1,
     "presentation_rect": [
      1015.2,
      99.36,
      280.8,
      555.12
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "OUTPUTS",
     "patching_rect": [
      1285,
      434,
      100,
      21
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 13,
     "textcolor": [
      0.76,
      0.13,
      0.1,
      1.0
     ],
     "linecount": 1,
     "fontface": 1,
     "id": "obj-40"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "everything is added here: gain, limiter, MUTE, and out to the speakers",
     "patching_rect": [
      1285,
      454,
      190,
      43
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 11,
     "textcolor": [
      0.1,
      0.1,
      0.1,
      1.0
     ],
     "linecount": 2,
     "id": "obj-41"
    }
   },
   {
    "box": {
     "maxclass": "jsui",
     "patching_rect": [
      1285,
      498,
      60,
      26
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "filename": "io16.open.js",
     "parameter_enable": 0,
     "border": 0,
     "jsarguments": [
      "outputs"
     ],
     "id": "obj-42"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "io16.record",
     "patching_rect": [
      1120,
      668,
      110,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-43"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "RECORD",
     "patching_rect": [
      1285,
      655,
      100,
      21
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 13,
     "textcolor": [
      0.76,
      0.13,
      0.1,
      1.0
     ],
     "linecount": 1,
     "fontface": 1,
     "id": "obj-44"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "one file for every input and output (double-click it)",
     "patching_rect": [
      1285,
      678,
      190,
      31
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 11,
     "textcolor": [
      0.1,
      0.1,
      0.1,
      1.0
     ],
     "linecount": 2,
     "id": "obj-45"
    }
   },
   {
    "box": {
     "maxclass": "bpatcher",
     "name": "io16.phones.maxpat",
     "args": [],
     "varname": "phones",
     "patching_rect": [
      1120,
      758,
      150.0,
      48.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "bgmode": 0,
     "border": 0,
     "clickthrough": 0,
     "enablehscroll": 0,
     "enablevscroll": 0,
     "lockeddragscroll": 0,
     "lockedsize": 0,
     "offset": [
      0.0,
      0.0
     ],
     "viewvisibility": 1,
     "id": "obj-46",
     "presentation": 1,
     "presentation_rect": [
      756.0,
      654.48,
      540.0,
      64.8
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "HEADPHONES",
     "patching_rect": [
      1285,
      745,
      120,
      21
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 13,
     "textcolor": [
      0.76,
      0.13,
      0.1,
      1.0
     ],
     "linecount": 1,
     "fontface": 1,
     "id": "obj-47"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "all outputs, or what you \"listen\" to",
     "patching_rect": [
      1285,
      768,
      220,
      19
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 11,
     "textcolor": [
      0.1,
      0.1,
      0.1,
      1.0
     ],
     "linecount": 1,
     "id": "obj-48"
    }
   },
   {
    "box": {
     "maxclass": "jsui",
     "patching_rect": [
      1285,
      788,
      60,
      26
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "filename": "io16.open.js",
     "parameter_enable": 0,
     "border": 0,
     "jsarguments": [
      "phones"
     ],
     "id": "obj-49"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "Not drawn, so the picture stays readable: the raw inputs to RECORD and the inputs to HEADPHONES go by name (mc.send~ / mc.receive~ io16.raw, io16.in), and so do the single sounds for the \"listen\" buttons (quad.listen, library.listen, delay.listen, strip.listen).",
     "patching_rect": [
      1120,
      838,
      300,
      68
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
     "linecount": 4,
     "id": "obj-50"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "TOP BAR and TABS",
     "patching_rect": [
      30,
      948,
      133,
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
     "id": "obj-51"
    }
   },
   {
    "box": {
     "maxclass": "bpatcher",
     "name": "io16.top.maxpat",
     "args": [],
     "varname": "top",
     "patching_rect": [
      30,
      978,
      230.0,
      48.0
     ],
     "numinlets": 0,
     "numoutlets": 0,
     "outlettype": [],
     "bgmode": 0,
     "border": 0,
     "clickthrough": 0,
     "enablehscroll": 0,
     "enablevscroll": 0,
     "lockeddragscroll": 0,
     "lockedsize": 0,
     "offset": [
      0.0,
      0.0
     ],
     "viewvisibility": 1,
     "id": "obj-52",
     "presentation": 1,
     "presentation_rect": [
      0.0,
      0.0,
      1296.0,
      99.36
     ]
    }
   },
   {
    "box": {
     "maxclass": "jsui",
     "patching_rect": [
      270,
      989,
      60,
      26
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "filename": "io16.open.js",
     "parameter_enable": 0,
     "border": 0,
     "jsarguments": [
      "top"
     ],
     "id": "obj-53"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r io16",
     "patching_rect": [
      30,
      1048,
      60,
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
     "text": "js io16.tabs.js 1296",
     "patching_rect": [
      30,
      1083,
      140,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-55"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "thispatcher",
     "patching_rect": [
      30,
      1118,
      90,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-56"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "shows one tab, hides the others",
     "patching_rect": [
      180,
      1084,
      171,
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
     "id": "obj-57"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadbang",
     "patching_rect": [
      200,
      1138,
      70,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-58"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "; io16 tab 0",
     "patching_rect": [
      200,
      1170,
      90,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-59"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "MESSAGES you can send, from any patch",
     "patching_rect": [
      1050,
      948,
      293,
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
     "id": "obj-60"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "; io16 outputs 1\n; io16 mute 1\n; io16 record 1\n; io16 cell 1 3 -6     input, output, dB (-70 = off)\n; io16 ingain 1 -3\n; io16 outgain 3 -10\n; io16 limit 3 1\n; io16 limitall 0\n; io16 ins 10\n; io16 outs 12\n; io16 listen 1 1\n; io16 toneplay 1\n; io16 dark 1\n; io16 tab 1     0 mixer ... 5 spaces, 6 map\n; io16 quadstart     quadpause 1     quadstop\n; io16 libraryplay 1 1     libraryrandom\n; io16 delayon 1     delayrandom     delayclear\n; io16 process 2 1     freezenow\n; io16 space 1 1\n; io16 mapinput 1 80 40     input, feet east, feet north\n; io16 mapprocess 4 80 40     1-3 processes, 4-5 spaces",
     "patching_rect": [
      1050,
      976,
      360,
      289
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
     "linecount": 18,
     "id": "obj-61"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "SETTINGS  (kept in io16.json, next to this patch)",
     "patching_rect": [
      430,
      948,
      384,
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
     "id": "obj-62"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "On opening: read the file and recall it. After that every change is saved by itself, two seconds later.\nNot saved: outputs, MUTE, RECORD, PLAY, listen, DELAY on, processes on, spaces on.",
     "patching_rect": [
      430,
      974,
      560,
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
     "id": "obj-63"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadbang",
     "patching_rect": [
      430,
      1028,
      70,
      22.0
     ],
     "numinlets": 1,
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
     "text": "delay 500",
     "patching_rect": [
      430,
      1067,
      70,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-65"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t b b b b",
     "patching_rect": [
      430,
      1112,
      240,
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
     "id": "obj-66"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "path",
     "patching_rect": [
      630,
      1158,
      50,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-67"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "thispatcher",
     "patching_rect": [
      630,
      1197,
      90,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-68"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "sprintf symout %sio16.json",
     "patching_rect": [
      711,
      1242,
      180,
      22.0
     ],
     "numinlets": 1,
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
     "text": "zl.reg",
     "patching_rect": [
      570,
      1242,
      70,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-70"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend read",
     "patching_rect": [
      570,
      1282,
      90,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-71"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "recall 1",
     "patching_rect": [
      510,
      1158,
      60,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-72"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "; io16 resend",
     "patching_rect": [
      750,
      1158,
      90,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-73"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pattrstorage io16v15 @savemode 0 @outputmode 1 @changemode 1",
     "patching_rect": [
      430,
      1360,
      400,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "varname": "io16v15",
     "id": "obj-74"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "route read write recall store",
     "patching_rect": [
      430,
      1405,
      240,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 5,
     "outlettype": [
      "",
      "",
      "",
      "",
      ""
     ],
     "id": "obj-75"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "gate 1",
     "patching_rect": [
      620,
      1450,
      60,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-76"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "delay 1000",
     "patching_rect": [
      430,
      1158,
      73,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-77"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "1",
     "patching_rect": [
      430,
      1197,
      30,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-78"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t b",
     "patching_rect": [
      651,
      1490,
      40,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-79"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "delay 2000",
     "patching_rect": [
      651,
      1528,
      73,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-80"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t b b",
     "patching_rect": [
      651,
      1568,
      60,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-81"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "store 1",
     "patching_rect": [
      710,
      1651,
      60,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-82"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "zl.reg",
     "patching_rect": [
      630,
      1651,
      60,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-83"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend write",
     "patching_rect": [
      630,
      1734,
      90,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-84"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "1 find the file   2 read it   3 recall it   4 a second later: watch for changes",
     "patching_rect": [
      680,
      1114,
      363,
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
     "id": "obj-85"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "any other message = something changed",
     "patching_rect": [
      680,
      1406,
      218,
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
     "id": "obj-86"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "two seconds after the last change: store and write",
     "patching_rect": [
      730,
      1530,
      258,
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
     "id": "obj-87"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "every unit sends its values once more",
     "patching_rect": [
      850,
      1159,
      200,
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
     "id": "obj-88"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s io16.settings-file",
     "patching_rect": [
      737,
      1278.0,
      110,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-89"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s io16.settings",
     "patching_rect": [
      710,
      1687.0,
      91,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-90"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s io16.settings",
     "patching_rect": [
      630,
      1770.0,
      91,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-91"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r io16.settings-file",
     "patching_rect": [
      671,
      1613,
      108,
      22.0
     ],
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-92"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r io16.settings",
     "patching_rect": [
      456,
      1322,
      89,
      22.0
     ],
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-93"
    }
   }
  ],
  "lines": [
   {
    "patchline": {
     "source": [
      "obj-35",
      0
     ],
     "destination": [
      "obj-3",
      0
     ],
     "midpoints": [
      39.5,
      295,
      39.5,
      335,
      325,
      335,
      325,
      140,
      339.5,
      140,
      339.5,
      145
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
      "obj-11",
      0
     ],
     "midpoints": [
      39.5,
      295,
      39.5,
      335,
      339.5,
      335,
      339.5,
      340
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
      "obj-15",
      0
     ],
     "midpoints": [
      39.5,
      295,
      39.5,
      335,
      325,
      335,
      325,
      430,
      339.5,
      430,
      339.5,
      435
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
      "obj-19",
      0
     ],
     "midpoints": [
      39.5,
      295,
      39.5,
      335,
      325,
      335,
      325,
      525,
      339.5,
      525,
      339.5,
      530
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
      "obj-23",
      0
     ],
     "midpoints": [
      39.5,
      295,
      39.5,
      335,
      325,
      335,
      325,
      620,
      339.5,
      620,
      339.5,
      625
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
      "obj-27",
      0
     ],
     "midpoints": [
      39.5,
      295,
      39.5,
      335,
      325,
      335,
      325,
      720,
      339.5,
      720,
      339.5,
      725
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
      "obj-11",
      3
     ],
     "midpoints": [
      170.5,
      295,
      170.5,
      315,
      545,
      315,
      545,
      335,
      550.5,
      335,
      550.5,
      340
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-3",
      1
     ],
     "destination": [
      "obj-11",
      2
     ],
     "midpoints": [
      550.5,
      200,
      550.5,
      240,
      565,
      240,
      565,
      325,
      480.16666666666663,
      325,
      480.16666666666663,
      340
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-7",
      1
     ],
     "destination": [
      "obj-11",
      1
     ],
     "midpoints": [
      550.5,
      295,
      550.5,
      335,
      409.8333333333333,
      335,
      409.8333333333333,
      340
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-15",
      0
     ],
     "destination": [
      "obj-19",
      1
     ],
     "midpoints": [
      339.5,
      490,
      339.5,
      525,
      445.0,
      525,
      445.0,
      530
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-11",
      0
     ],
     "destination": [
      "obj-19",
      2
     ],
     "midpoints": [
      339.5,
      395,
      339.5,
      435,
      565,
      435,
      565,
      525,
      550.5,
      525,
      550.5,
      530
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-19",
      1
     ],
     "destination": [
      "obj-23",
      1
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
      "obj-39",
      0
     ],
     "midpoints": [
      339.5,
      212,
      1080,
      212,
      1080,
      422,
      1129.5,
      422
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-7",
      0
     ],
     "destination": [
      "obj-39",
      0
     ],
     "midpoints": [
      339.5,
      308,
      1080,
      308,
      1080,
      422,
      1129.5,
      422
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-11",
      1
     ],
     "destination": [
      "obj-39",
      0
     ],
     "midpoints": [
      550.5,
      404,
      1080,
      404,
      1080,
      422,
      1129.5,
      422
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-15",
      1
     ],
     "destination": [
      "obj-39",
      0
     ],
     "midpoints": [
      550.5,
      500,
      1080,
      500,
      1080,
      422,
      1129.5,
      422
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-19",
      0
     ],
     "destination": [
      "obj-39",
      0
     ],
     "midpoints": [
      339.5,
      596,
      1080,
      596,
      1080,
      422,
      1129.5,
      422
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
      "obj-39",
      0
     ],
     "midpoints": [
      339.5,
      692,
      1080,
      692,
      1080,
      422,
      1129.5,
      422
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
      "obj-39",
      0
     ],
     "midpoints": [
      339.5,
      788,
      1080,
      788,
      1080,
      422,
      1129.5,
      422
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
      "obj-39",
      0
     ],
     "midpoints": [
      339.5,
      884,
      1080,
      884,
      1080,
      422,
      1129.5,
      422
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
      "obj-43",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-39",
      1
     ],
     "destination": [
      "obj-46",
      0
     ],
     "midpoints": [
      1260.5,
      580,
      1260.5,
      750,
      1129.5,
      750,
      1129.5,
      755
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
      "obj-58",
      0
     ],
     "destination": [
      "obj-59",
      0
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
      3
     ],
     "destination": [
      "obj-67",
      0
     ],
     "midpoints": [
      660.5,
      1135,
      660.5,
      1150,
      639.5,
      1150,
      639.5,
      1155
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-67",
      0
     ],
     "destination": [
      "obj-68",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-68",
      1
     ],
     "destination": [
      "obj-69",
      0
     ],
     "midpoints": [
      710.5,
      1220,
      710.5,
      1235,
      720.5,
      1235,
      720.5,
      1240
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
      "obj-70",
      1
     ],
     "midpoints": [
      720.5,
      1265,
      720.5,
      1270,
      645,
      1270,
      645,
      1235,
      630.5,
      1235,
      630.5,
      1240
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-66",
      2
     ],
     "destination": [
      "obj-70",
      0
     ],
     "midpoints": [
      586.8333333333334,
      1135,
      586.8333333333334,
      1235,
      579.5,
      1235,
      579.5,
      1240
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
      "obj-74",
      0
     ],
     "midpoints": [
      579.5,
      1305,
      579.5,
      1315,
      439.5,
      1315,
      439.5,
      1355
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-66",
      1
     ],
     "destination": [
      "obj-72",
      0
     ],
     "midpoints": [
      513.1666666666666,
      1135,
      513.1666666666666,
      1150,
      519.5,
      1150,
      519.5,
      1155
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-72",
      0
     ],
     "destination": [
      "obj-74",
      0
     ],
     "midpoints": [
      519.5,
      1185,
      519.5,
      1305,
      430,
      1305,
      430,
      1350,
      439.5,
      1350,
      439.5,
      1355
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
      "obj-77",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-77",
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
      "obj-78",
      0
     ],
     "destination": [
      "obj-76",
      0
     ],
     "midpoints": [
      439.5,
      1220,
      439.5,
      1295,
      420,
      1295,
      420,
      1440,
      629.5,
      1440,
      629.5,
      1445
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
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-75",
      4
     ],
     "destination": [
      "obj-76",
      1
     ],
     "midpoints": [
      660.5,
      1430,
      660.5,
      1440,
      670.5,
      1440,
      670.5,
      1445
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-76",
      0
     ],
     "destination": [
      "obj-79",
      0
     ],
     "midpoints": [
      629.5,
      1475,
      629.5,
      1480,
      660.5,
      1480,
      660.5,
      1485
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-79",
      0
     ],
     "destination": [
      "obj-80",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-80",
      0
     ],
     "destination": [
      "obj-81",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-81",
      1
     ],
     "destination": [
      "obj-82",
      0
     ],
     "midpoints": [
      701.5,
      1595,
      701.5,
      1610,
      665,
      1610,
      665,
      1645,
      719.5,
      1645,
      719.5,
      1650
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
      "obj-83",
      0
     ],
     "midpoints": [
      660.5,
      1595,
      660.5,
      1605,
      639.5,
      1605,
      639.5,
      1650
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
      "obj-77",
      0
     ],
     "destination": [
      "obj-73",
      0
     ],
     "midpoints": [
      439.5,
      1185,
      745,
      1185,
      745,
      1150,
      759.5,
      1150,
      759.5,
      1155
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
      "obj-89",
      0
     ],
     "midpoints": [
      720.5,
      1265,
      720.5,
      1270,
      746.5,
      1270,
      746.5,
      1275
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
      "obj-90",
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
      "obj-91",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-92",
      0
     ],
     "destination": [
      "obj-83",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-93",
      0
     ],
     "destination": [
      "obj-74",
      0
     ],
     "midpoints": [
      465.5,
      1345,
      465.5,
      1350,
      439.5,
      1350,
      439.5,
      1355
     ]
    }
   }
  ]
 }
}