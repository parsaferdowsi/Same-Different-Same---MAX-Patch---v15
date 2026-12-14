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
   1347.0,
   860.0
  ],
  "openinpresentation": 0,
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
     "text": "ONE VOICE OF THE DELAY",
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
     "text": "Its sound goes into a delay line and comes out 12 times. Backwards: the time of every echo slides, so each piece is read from its end to its start.",
     "patching_rect": [
      20,
      36,
      620,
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
     "maxclass": "inlet",
     "patching_rect": [
      20,
      105,
      28,
      28
     ],
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "index": 1,
     "comment": "the inputs it listens to",
     "id": "obj-3"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "+~",
     "patching_rect": [
      20,
      195,
      50,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-4"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "limi~ 1 @threshold -1.",
     "patching_rect": [
      20,
      248,
      150,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-5"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "tapin~ 36000",
     "patching_rect": [
      20,
      308,
      100,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-6"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "tapout~ 1000 2000 3000 4000 5000 6000 7000 8000 9000 10000 11000 12000",
     "patching_rect": [
      20,
      600,
      560,
      22.0
     ],
     "numinlets": 12,
     "numoutlets": 12,
     "outlettype": [
      "",
      "",
      "",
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
     "id": "obj-7"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "mc.pack~ 12",
     "patching_rect": [
      20,
      668,
      560,
      22.0
     ],
     "numinlets": 12,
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
     "text": "mc.*~ @chans 12",
     "patching_rect": [
      20,
      750,
      120,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-9"
    }
   },
   {
    "box": {
     "maxclass": "outlet",
     "patching_rect": [
      20,
      825,
      28,
      28
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "index": 1,
     "comment": "12 echoes",
     "id": "obj-10"
    }
   },
   {
    "box": {
     "maxclass": "inlet",
     "patching_rect": [
      764,
      105,
      28,
      28
     ],
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "index": 2,
     "comment": "time <echo> <ms>, piece <ms>, reverse <0/1>, round <ms>, feedback <0-1>, clear",
     "id": "obj-11"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "route time piece reverse round feedback clear",
     "patching_rect": [
      764,
      165,
      420,
      22.0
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
     "id": "obj-12"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "THE TIMES",
     "patching_rect": [
      308,
      315,
      80,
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
     "id": "obj-13"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "setvalue $1 $2",
     "patching_rect": [
      308,
      352,
      100,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-14"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "mc.sig~ @chans 12",
     "patching_rect": [
      308,
      405,
      120,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-15"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "mc.+~ @chans 12",
     "patching_rect": [
      308,
      458,
      120,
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
     "text": "mc.unpack~ 12",
     "patching_rect": [
      20,
      518,
      560,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 12,
     "outlettype": [
      "",
      "",
      "",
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
     "id": "obj-17"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "AGAIN: feedback",
     "patching_rect": [
      716,
      660,
      126,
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
     "id": "obj-18"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "tapout~ 12000",
     "patching_rect": [
      716,
      705,
      100,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-19"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "*~",
     "patching_rect": [
      716,
      780,
      50,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-20"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "$1 40",
     "patching_rect": [
      908,
      705,
      50,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-21"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "line~",
     "patching_rect": [
      908,
      750,
      50,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-22"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "clear",
     "patching_rect": [
      1172,
      255,
      50,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-23"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "BACKWARDS",
     "patching_rect": [
      764,
      240,
      94,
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
     "id": "obj-24"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "!/ 1000.",
     "patching_rect": [
      764,
      285,
      70,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-25"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "phasor~ 0.",
     "patching_rect": [
      764,
      338,
      80,
      22.0
     ],
     "numinlets": 2,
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
     "text": "*~ 2.",
     "patching_rect": [
      764,
      405,
      50,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-27"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "-~ 1.",
     "patching_rect": [
      764,
      450,
      50,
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
     "text": "*~ 500.",
     "patching_rect": [
      764,
      495,
      60,
      22.0
     ],
     "numinlets": 2,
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
     "text": "*~ 0.",
     "patching_rect": [
      764,
      548,
      60,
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
     "text": "from - one piece to + one piece",
     "patching_rect": [
      848,
      549,
      167,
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
     "maxclass": "newobj",
     "text": "!-~ 1.",
     "patching_rect": [
      980,
      405,
      50,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-32"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "minimum~",
     "patching_rect": [
      908,
      450,
      79,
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
     "text": "*~ 500.",
     "patching_rect": [
      908,
      495,
      60,
      22.0
     ],
     "numinlets": 2,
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
     "text": "/~ 20.",
     "patching_rect": [
      992,
      495,
      60,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-35"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "minimum~ 1.",
     "patching_rect": [
      1076,
      495,
      83,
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
     "maxclass": "newobj",
     "text": "+ 1",
     "patching_rect": [
      1076,
      338,
      40,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-37"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "selector~ 2 1",
     "patching_rect": [
      1076,
      600,
      110,
      22.0
     ],
     "numinlets": 3,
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
     "text": "sig~ 1.",
     "patching_rect": [
      1148,
      548,
      50,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-39"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "20 ms fades at the edges of every piece",
     "patching_rect": [
      1090,
      450,
      211,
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
     "id": "obj-40"
    }
   }
  ],
  "lines": [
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
      0
     ],
     "destination": [
      "obj-5",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-5",
      0
     ],
     "destination": [
      "obj-6",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-6",
      0
     ],
     "destination": [
      "obj-7",
      0
     ],
     "midpoints": [
      29.5,
      335,
      29.5,
      515,
      15,
      515,
      15,
      590,
      29.5,
      590,
      29.5,
      595
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-6",
      0
     ],
     "destination": [
      "obj-19",
      0
     ],
     "midpoints": [
      29.5,
      335,
      29.5,
      500,
      700,
      500,
      700,
      685,
      725.5,
      685,
      725.5,
      700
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
      1
     ],
     "midpoints": [
      725.5,
      805,
      725.5,
      810,
      595,
      810,
      595,
      185,
      60.5,
      185,
      60.5,
      190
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
      "obj-12",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-12",
      0
     ],
     "destination": [
      "obj-14",
      0
     ],
     "midpoints": [
      773.5,
      190,
      773.5,
      225,
      395,
      225,
      395,
      345,
      317.5,
      345,
      317.5,
      350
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
      "obj-15",
      0
     ],
     "destination": [
      "obj-16",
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
      317.5,
      485,
      317.5,
      510,
      29.5,
      510,
      29.5,
      515
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-17",
      0
     ],
     "destination": [
      "obj-7",
      0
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
      "obj-8",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-17",
      1
     ],
     "destination": [
      "obj-7",
      1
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
      "obj-8",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-17",
      2
     ],
     "destination": [
      "obj-7",
      2
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-7",
      2
     ],
     "destination": [
      "obj-8",
      2
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-17",
      3
     ],
     "destination": [
      "obj-7",
      3
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-7",
      3
     ],
     "destination": [
      "obj-8",
      3
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-17",
      4
     ],
     "destination": [
      "obj-7",
      4
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-7",
      4
     ],
     "destination": [
      "obj-8",
      4
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-17",
      5
     ],
     "destination": [
      "obj-7",
      5
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-7",
      5
     ],
     "destination": [
      "obj-8",
      5
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-17",
      6
     ],
     "destination": [
      "obj-7",
      6
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-7",
      6
     ],
     "destination": [
      "obj-8",
      6
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-17",
      7
     ],
     "destination": [
      "obj-7",
      7
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-7",
      7
     ],
     "destination": [
      "obj-8",
      7
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-17",
      8
     ],
     "destination": [
      "obj-7",
      8
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-7",
      8
     ],
     "destination": [
      "obj-8",
      8
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-17",
      9
     ],
     "destination": [
      "obj-7",
      9
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-7",
      9
     ],
     "destination": [
      "obj-8",
      9
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-17",
      10
     ],
     "destination": [
      "obj-7",
      10
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-7",
      10
     ],
     "destination": [
      "obj-8",
      10
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-17",
      11
     ],
     "destination": [
      "obj-7",
      11
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-7",
      11
     ],
     "destination": [
      "obj-8",
      11
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-8",
      0
     ],
     "destination": [
      "obj-9",
      0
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
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-12",
      1
     ],
     "destination": [
      "obj-25",
      0
     ],
     "midpoints": [
      840.3333333333334,
      190,
      840.3333333333334,
      235,
      760,
      235,
      760,
      275,
      773.5,
      275,
      773.5,
      280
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
      "obj-26",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-12",
      1
     ],
     "destination": [
      "obj-29",
      1
     ],
     "midpoints": [
      840.3333333333334,
      190,
      840.3333333333334,
      235,
      760,
      235,
      760,
      485,
      814.5,
      485,
      814.5,
      490
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-12",
      1
     ],
     "destination": [
      "obj-34",
      1
     ],
     "midpoints": [
      840.3333333333334,
      190,
      840.3333333333334,
      235,
      760,
      235,
      760,
      485,
      958.5,
      485,
      958.5,
      490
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
      "obj-27",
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
      "obj-28",
      0
     ],
     "destination": [
      "obj-29",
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
      "obj-16",
      1
     ],
     "midpoints": [
      773.5,
      575,
      585,
      575,
      585,
      450,
      418.5,
      450,
      418.5,
      455
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-12",
      2
     ],
     "destination": [
      "obj-30",
      1
     ],
     "midpoints": [
      907.1666666666666,
      190,
      907.1666666666666,
      540,
      814.5,
      540,
      814.5,
      545
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-12",
      2
     ],
     "destination": [
      "obj-37",
      0
     ],
     "midpoints": [
      907.1666666666666,
      190,
      907.1666666666666,
      330,
      1085.5,
      330,
      1085.5,
      335
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-37",
      0
     ],
     "destination": [
      "obj-38",
      0
     ],
     "midpoints": [
      1085.5,
      365,
      1085.5,
      475,
      1060,
      475,
      1060,
      590,
      1085.5,
      590,
      1085.5,
      595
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
      "obj-33",
      0
     ],
     "midpoints": [
      773.5,
      365,
      773.5,
      400,
      917.5,
      400,
      917.5,
      445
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
      "obj-32",
      0
     ],
     "midpoints": [
      773.5,
      365,
      773.5,
      395,
      989.5,
      395,
      989.5,
      400
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-32",
      0
     ],
     "destination": [
      "obj-33",
      1
     ],
     "midpoints": [
      989.5,
      430,
      989.5,
      440,
      977.5,
      440,
      977.5,
      445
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
      "obj-34",
      0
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
     ],
     "midpoints": [
      917.5,
      520,
      917.5,
      525,
      985,
      525,
      985,
      485,
      1001.5,
      485,
      1001.5,
      490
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
     ],
     "midpoints": [
      1001.5,
      520,
      1001.5,
      525,
      1070,
      525,
      1070,
      485,
      1085.5,
      485,
      1085.5,
      490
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
      2
     ],
     "midpoints": [
      1085.5,
      520,
      1085.5,
      580,
      1176.5,
      580,
      1176.5,
      595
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
      "obj-38",
      1
     ],
     "midpoints": [
      1157.5,
      575,
      1157.5,
      590,
      1131.0,
      590,
      1131.0,
      595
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
      "obj-9",
      1
     ],
     "midpoints": [
      1085.5,
      625,
      1085.5,
      740,
      130.5,
      740,
      130.5,
      745
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-12",
      3
     ],
     "destination": [
      "obj-19",
      0
     ],
     "midpoints": [
      974.0,
      190,
      974.0,
      265,
      710,
      265,
      710,
      695,
      725.5,
      695,
      725.5,
      700
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-12",
      4
     ],
     "destination": [
      "obj-21",
      0
     ],
     "midpoints": [
      1040.8333333333333,
      190,
      1040.8333333333333,
      480,
      975,
      480,
      975,
      545,
      1020,
      545,
      1020,
      695,
      917.5,
      695,
      917.5,
      700
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-21",
      0
     ],
     "destination": [
      "obj-22",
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
      "obj-20",
      1
     ],
     "midpoints": [
      917.5,
      775,
      917.5,
      780,
      770,
      780,
      770,
      770,
      756.5,
      770,
      756.5,
      775
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-12",
      5
     ],
     "destination": [
      "obj-23",
      0
     ],
     "midpoints": [
      1107.6666666666667,
      190,
      1107.6666666666667,
      245,
      1181.5,
      245,
      1181.5,
      250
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
      "obj-6",
      0
     ],
     "midpoints": [
      1181.5,
      280,
      1181.5,
      315,
      405,
      315,
      405,
      300,
      29.5,
      300,
      29.5,
      305
     ]
    }
   }
  ]
 }
}