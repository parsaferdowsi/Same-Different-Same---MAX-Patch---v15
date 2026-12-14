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
   1200.0,
   760.0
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
     "text": "MATRIX",
     "patching_rect": [
      20,
      10,
      620,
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
     "text": "Every cell sends one input to one output, at its own level. The last five columns are the processes and the spaces.",
     "patching_rect": [
      20,
      36,
      620,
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
      470,
      179
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      ""
     ],
     "filename": "io16.matrix.js",
     "parameter_enable": 0,
     "border": 0,
     "varname": "matrix",
     "id": "obj-4",
     "presentation": 1,
     "presentation_rect": [
      0.0,
      0.0,
      1015.2,
      386.64
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "sliders, names, number of inputs and outputs",
     "patching_rect": [
      116,
      106,
      235,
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
     "text": "s io16",
     "patching_rect": [
      572,
      488,
      60,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-6"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "autopattr",
     "patching_rect": [
      740,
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
     "id": "obj-7"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "saves the matrix, its size and the names with the settings",
     "patching_rect": [
      836,
      106,
      293,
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
     "id": "obj-8"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "THE NAME FIELD",
     "patching_rect": [
      740,
      180,
      118,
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
     "id": "obj-9"
    }
   },
   {
    "box": {
     "maxclass": "textedit",
     "patching_rect": [
      740,
      225,
      150,
      26
     ],
     "numinlets": 1,
     "numoutlets": 4,
     "outlettype": [
      "",
      "int",
      "",
      ""
     ],
     "fontname": "Rockwell",
     "fontsize": 14.0,
     "keymode": 1,
     "lines": 1,
     "wordwrap": 0,
     "bgcolor": [
      1.0,
      1.0,
      1.0,
      1.0
     ],
     "textcolor": [
      0.075,
      0.075,
      0.075,
      1.0
     ],
     "bordercolor": [
      0.74,
      0.74,
      0.74,
      1.0
     ],
     "rounded": 0.0,
     "parameter_enable": 0,
     "id": "obj-10",
     "presentation": 1,
     "presentation_rect": [
      453.6,
      386.64,
      162.0,
      28.08
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "click a name, type, Return",
     "patching_rect": [
      944,
      226,
      143,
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
     "id": "obj-11"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r io16",
     "patching_rect": [
      1016,
      270,
      60,
      22.0
     ],
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-12"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "route dark",
     "patching_rect": [
      1016,
      308,
      80,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-13"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "sel 1 0",
     "patching_rect": [
      1016,
      345,
      70,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      ""
     ],
     "id": "obj-14"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "bgcolor 0.05 0.05 0.05 1., textcolor 0.925 0.925 0.917 1., bordercolor 0.29 0.29 0.29 1.",
     "patching_rect": [
      1016,
      398,
      473,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-15"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "bgcolor 1. 1. 1. 1., textcolor 0.075 0.075 0.075 1., bordercolor 0.74 0.74 0.74 1.",
     "patching_rect": [
      1208,
      345,
      433,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-16"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s io16.name-field",
     "patching_rect": [
      1016,
      450,
      120,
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
     "text": "r io16.name-field",
     "patching_rect": [
      932,
      180,
      120,
      22.0
     ],
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-18"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "route text",
     "patching_rect": [
      740,
      292,
      80,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-19"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend rename",
     "patching_rect": [
      740,
      345,
      110,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-20"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "THE ROW UNDER THE MATRIX",
     "patching_rect": [
      740,
      420,
      194,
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
     "id": "obj-21"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r io16",
     "patching_rect": [
      740,
      465,
      60,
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
     "maxclass": "jsui",
     "patching_rect": [
      740,
      518,
      210,
      13
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "filename": "io16.strip.js",
     "parameter_enable": 0,
     "border": 0,
     "jsarguments": [
      "size"
     ],
     "id": "obj-23",
     "presentation": 1,
     "presentation_rect": [
      0.0,
      386.64,
      453.6,
      28.08
     ]
    }
   },
   {
    "box": {
     "maxclass": "jsui",
     "patching_rect": [
      1016,
      518,
      185,
      13
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "filename": "io16.strip.js",
     "parameter_enable": 0,
     "border": 0,
     "jsarguments": [
      "naming"
     ],
     "id": "obj-24",
     "presentation": 1,
     "presentation_rect": [
      615.6,
      386.64,
      399.6,
      28.08
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s io16",
     "patching_rect": [
      740,
      570,
      60,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-25"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "THE SOUND",
     "patching_rect": [
      34,
      532,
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
     "id": "obj-26"
    }
   },
   {
    "box": {
     "maxclass": "inlet",
     "patching_rect": [
      20,
      570,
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
     "id": "obj-27"
    }
   },
   {
    "box": {
     "maxclass": "inlet",
     "patching_rect": [
      392,
      570,
      28,
      28
     ],
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "index": 2,
     "comment": "3 processes",
     "id": "obj-28"
    }
   },
   {
    "box": {
     "maxclass": "inlet",
     "patching_rect": [
      525,
      570,
      28,
      28
     ],
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "index": 3,
     "comment": "2 spaces",
     "id": "obj-29"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "mc.combine~ 2",
     "patching_rect": [
      392,
      638,
      130,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-30"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "inputs",
     "patching_rect": [
      62,
      578,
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
     "id": "obj-31"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "processes",
     "patching_rect": [
      434,
      578,
      66,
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
     "id": "obj-32"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "spaces",
     "patching_rect": [
      567,
      578,
      50,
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
     "id": "obj-33"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r io16.strip-gains",
     "patching_rect": [
      620,
      638,
      130,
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
     "text": "mc.line~ @chans 5",
     "patching_rect": [
      620,
      690,
      130,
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
     "text": "mc.*~ @chans 5",
     "patching_rect": [
      392,
      742,
      120,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-36"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "their own gain",
     "patching_rect": [
      548,
      744,
      84,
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
     "id": "obj-37"
    }
   },
   {
    "box": {
     "maxclass": "outlet",
     "patching_rect": [
      392,
      990,
      28,
      28
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "index": 2,
     "comment": "processes and spaces after their gain",
     "id": "obj-38"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "to MAP",
     "patching_rect": [
      434,
      998,
      52,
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
     "id": "obj-39"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "mc.combine~ 2",
     "patching_rect": [
      20,
      802,
      220,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-40"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "16 inputs + 3 processes + 2 spaces = 21",
     "patching_rect": [
      34,
      765,
      213,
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
     "id": "obj-41"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "mcs.matrix~ 21 16 1.",
     "patching_rect": [
      20,
      870,
      160,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-42"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "the gain of every cell arrives from the sliders",
     "patching_rect": [
      236,
      872,
      120,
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
     "id": "obj-43"
    }
   },
   {
    "box": {
     "maxclass": "outlet",
     "patching_rect": [
      20,
      990,
      28,
      28
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "index": 1,
     "comment": "16 outputs",
     "id": "obj-44"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "to OUTPUTS",
     "patching_rect": [
      62,
      998,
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
     "id": "obj-45"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "mc.send~ strip.listen 5",
     "patching_rect": [
      572,
      870,
      160,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-46"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "for the headphones",
     "patching_rect": [
      776,
      872,
      110,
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
     "id": "obj-47"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "mc.peakamp~ 80 @chans 5",
     "patching_rect": [
      836,
      690,
      170,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-48"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "mc.makelist 5 @voices 5 @mode hitrig",
     "patching_rect": [
      836,
      742,
      250,
      22.0
     ],
     "numinlets": 3,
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
     "text": "prepend striplevels",
     "patching_rect": [
      836,
      795,
      130,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-50"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s io16.strip-levels",
     "patching_rect": [
      836,
      848,
      130,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "id": "obj-51"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r io16.open",
     "patching_rect": [
      1268,
      690,
      80,
      22.0
     ],
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-52"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "sel matrix",
     "patching_rect": [
      1268,
      735,
      80,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-53"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "front",
     "patching_rect": [
      1268,
      780,
      50,
      22.0
     ],
     "numinlets": 2,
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
     "text": "thispatcher",
     "patching_rect": [
      1268,
      825,
      90,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-55"
    }
   }
  ],
  "lines": [
   {
    "patchline": {
     "source": [
      "obj-12",
      0
     ],
     "destination": [
      "obj-13",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-13",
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
      "obj-14",
      0
     ],
     "destination": [
      "obj-15",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-14",
      1
     ],
     "destination": [
      "obj-16",
      0
     ],
     "midpoints": [
      1051.0,
      370,
      1051.0,
      375,
      1205,
      375,
      1205,
      335,
      1217.5,
      335,
      1217.5,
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
      "obj-17",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-16",
      0
     ],
     "destination": [
      "obj-17",
      0
     ],
     "midpoints": [
      1217.5,
      370,
      1217.5,
      395,
      1010,
      395,
      1010,
      440,
      1025.5,
      440,
      1025.5,
      445
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-18",
      0
     ],
     "destination": [
      "obj-10",
      0
     ],
     "midpoints": [
      941.5,
      205,
      941.5,
      215,
      749.5,
      215,
      749.5,
      220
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
      "obj-48",
      0
     ],
     "midpoints": [
      401.5,
      765,
      401.5,
      770,
      830,
      770,
      830,
      680,
      845.5,
      680,
      845.5,
      685
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-48",
      1
     ],
     "destination": [
      "obj-49",
      2
     ],
     "midpoints": [
      996.5,
      715,
      996.5,
      735,
      1076.5,
      735,
      1076.5,
      740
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
      "obj-49",
      1
     ],
     "midpoints": [
      845.5,
      715,
      845.5,
      735,
      961.0,
      735,
      961.0,
      740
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
      "obj-52",
      0
     ],
     "destination": [
      "obj-53",
      0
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
      "obj-54",
      0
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
      2
     ],
     "destination": [
      "obj-6",
      0
     ],
     "midpoints": [
      480.5,
      345,
      480.5,
      480,
      581.5,
      480,
      581.5,
      485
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
      "obj-10",
      0
     ],
     "midpoints": [
      255.0,
      345,
      255.0,
      350,
      735,
      350,
      735,
      215,
      749.5,
      215,
      749.5,
      220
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
      "obj-19",
      0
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
      "obj-20",
      0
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
      "obj-4",
      0
     ],
     "midpoints": [
      749.5,
      370,
      749.5,
      375,
      495,
      375,
      495,
      155,
      29.5,
      155,
      29.5,
      160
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
      "obj-24",
      0
     ],
     "midpoints": [
      749.5,
      490,
      749.5,
      510,
      1025.5,
      510,
      1025.5,
      515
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
      "obj-40",
      0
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
      "obj-30",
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
      1
     ],
     "midpoints": [
      534.5,
      600,
      534.5,
      630,
      512.5,
      630,
      512.5,
      635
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
      "obj-40",
      1
     ],
     "midpoints": [
      401.5,
      765,
      401.5,
      795,
      230.5,
      795,
      230.5,
      800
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
      "obj-38",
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
      "obj-46",
      0
     ],
     "midpoints": [
      401.5,
      765,
      401.5,
      860,
      581.5,
      860,
      581.5,
      865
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
      1
     ],
     "midpoints": [
      629.5,
      715,
      629.5,
      735,
      502.5,
      735,
      502.5,
      740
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
      "obj-42",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-42",
      0
     ],
     "destination": [
      "obj-44",
      0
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
      "obj-42",
      0
     ],
     "midpoints": [
      29.5,
      345,
      29.5,
      565,
      15,
      565,
      15,
      860,
      29.5,
      860,
      29.5,
      865
     ]
    }
   }
  ]
 }
}