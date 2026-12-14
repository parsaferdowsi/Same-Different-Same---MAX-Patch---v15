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
     "text": "PROCESS",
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
     "text": "Three processes. Their sound goes to the columns P1, P2 and P3 of the mixer; the grains go to their outputs by themselves.",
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
     "numoutlets": 5,
     "outlettype": [
      "",
      "",
      "",
      "",
      ""
     ],
     "filename": "io16.process.js",
     "parameter_enable": 0,
     "border": 0,
     "varname": "process",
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
     "text": "saves the three processes (not if they are on) with the settings",
     "patching_rect": [
      764,
      106,
      318,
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
     "text": "sel process",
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
     "text": "s process.ins",
     "patching_rect": [
      20,
      672,
      100,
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
     "text": "s process.rooms",
     "patching_rect": [
      158,
      633,
      102,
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
     "text": "s process.freeze",
     "patching_rect": [
      296,
      594,
      102,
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
     "text": "s process.grains",
     "patching_rect": [
      434,
      555,
      101,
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
     "id": "obj-16"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r process.screen",
     "patching_rect": [
      212,
      132,
      110,
      22.0
     ],
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-17"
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
     "id": "obj-18"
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
     "id": "obj-19"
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
     "id": "obj-20"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r process.ins",
     "patching_rect": [
      908,
      225,
      90,
      22.0
     ],
     "numinlets": 0,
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
     "text": "mcs.matrix~ 16 4 1.",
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
     "id": "obj-22"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "mc.unpack~ 4",
     "patching_rect": [
      668,
      345,
      700,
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
     "id": "obj-23"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "a process that is off is asleep. Double-click one to see how it works",
     "patching_rect": [
      908,
      294,
      341,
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
     "text": "io16.rooms",
     "patching_rect": [
      668,
      585,
      110,
      22.0
     ],
     "numinlets": 3,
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
     "text": "r process.rooms",
     "patching_rect": [
      812,
      405,
      100,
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
     "text": "route asleep",
     "patching_rect": [
      812,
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
     "id": "obj-27"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "mute~",
     "patching_rect": [
      812,
      502,
      50,
      22.0
     ],
     "numinlets": 1,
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
     "text": "io16.freeze",
     "patching_rect": [
      1028,
      585,
      110,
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
     "text": "r process.freeze",
     "patching_rect": [
      1148,
      405,
      110,
      22.0
     ],
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-30"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "route asleep",
     "patching_rect": [
      1148,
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
     "id": "obj-31"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "mute~",
     "patching_rect": [
      1148,
      502,
      50,
      22.0
     ],
     "numinlets": 1,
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
     "text": "io16.cloud",
     "patching_rect": [
      1496,
      585,
      110,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-33"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r process.grains",
     "patching_rect": [
      1580,
      405,
      110,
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
      1580,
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
      1580,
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
     "text": "expr 1 - $i1",
     "patching_rect": [
      1676,
      502,
      85,
      22.0
     ],
     "numinlets": 1,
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
     "text": "mc.pack~ 3",
     "patching_rect": [
      668,
      660,
      709,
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
     "maxclass": "outlet",
     "patching_rect": [
      668,
      735,
      28,
      28
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "index": 1,
     "comment": "the three processes",
     "id": "obj-39"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "to the columns P1, P2, P3 of the MIXER",
     "patching_rect": [
      710,
      742,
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
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "mc.*~ 0. @chans 16",
     "patching_rect": [
      1605,
      660,
      130,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-41"
    }
   },
   {
    "box": {
     "maxclass": "outlet",
     "patching_rect": [
      1605,
      735,
      28,
      28
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "index": 2,
     "comment": "the grains on 16 outputs",
     "id": "obj-42"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "the grains: to OUTPUTS",
     "patching_rect": [
      1647,
      742,
      135,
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
     "id": "obj-43"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "peakamp~ 50",
     "patching_rect": [
      1316,
      458,
      90,
      22.0
     ],
     "numinlets": 2,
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
     "text": "prepend heard",
     "patching_rect": [
      1316,
      510,
      100,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-45"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s process.screen",
     "patching_rect": [
      1316,
      562,
      110,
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
     "text": "how loud, for \"by itself\"",
     "patching_rect": [
      1304,
      618,
      127,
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
      "obj-4",
      1
     ],
     "destination": [
      "obj-13",
      0
     ],
     "midpoints": [
      144.75,
      400,
      144.75,
      625,
      167.5,
      625,
      167.5,
      630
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
      "obj-14",
      0
     ],
     "midpoints": [
      260.0,
      400,
      260.0,
      585,
      305.5,
      585,
      305.5,
      590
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
      "obj-15",
      0
     ],
     "midpoints": [
      375.25,
      400,
      375.25,
      545,
      443.5,
      545,
      443.5,
      550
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
      "obj-25",
      0
     ],
     "midpoints": [
      821.5,
      525,
      821.5,
      575,
      677.5,
      575,
      677.5,
      580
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
      "obj-25",
      2
     ],
     "midpoints": [
      887.5,
      485,
      887.5,
      565,
      768.5,
      565,
      768.5,
      580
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
      "obj-32",
      0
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
      "obj-29",
      0
     ],
     "midpoints": [
      1157.5,
      525,
      1157.5,
      575,
      1037.5,
      575,
      1037.5,
      580
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-31",
      1
     ],
     "destination": [
      "obj-29",
      1
     ],
     "midpoints": [
      1223.5,
      485,
      1223.5,
      565,
      1128.5,
      565,
      1128.5,
      580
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
      1589.5,
      525,
      1589.5,
      575,
      1505.5,
      575,
      1505.5,
      580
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
      1655.5,
      485,
      1655.5,
      575,
      1596.5,
      575,
      1596.5,
      580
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
      "obj-17",
      0
     ],
     "destination": [
      "obj-4",
      0
     ],
     "midpoints": [
      221.5,
      155,
      221.5,
      160,
      40,
      160,
      40,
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
      "obj-4",
      4
     ],
     "destination": [
      "obj-16",
      0
     ],
     "midpoints": [
      490.5,
      400,
      490.5,
      545,
      594.5,
      545,
      594.5,
      550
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
      "obj-23",
      0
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
      "obj-23",
      1
     ],
     "destination": [
      "obj-25",
      1
     ],
     "midpoints": [
      904.5,
      370,
      904.5,
      400,
      723.0,
      400,
      723.0,
      580
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-23",
      2
     ],
     "destination": [
      "obj-29",
      0
     ],
     "midpoints": [
      1131.5,
      370,
      1131.5,
      560,
      1037.5,
      560,
      1037.5,
      580
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-23",
      2
     ],
     "destination": [
      "obj-44",
      0
     ],
     "midpoints": [
      1131.5,
      370,
      1131.5,
      400,
      1325.5,
      400,
      1325.5,
      455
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
      "obj-23",
      3
     ],
     "destination": [
      "obj-33",
      0
     ],
     "midpoints": [
      1358.5,
      370,
      1358.5,
      455,
      1505.5,
      455,
      1505.5,
      580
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
      "obj-38",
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
      "obj-38",
      1
     ],
     "midpoints": [
      1037.5,
      610,
      1037.5,
      650,
      1022.5,
      650,
      1022.5,
      655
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
      "obj-38",
      2
     ],
     "midpoints": [
      1505.5,
      610,
      1505.5,
      650,
      1367.5,
      650,
      1367.5,
      655
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-33",
      1
     ],
     "destination": [
      "obj-41",
      0
     ],
     "midpoints": [
      1596.5,
      610,
      1596.5,
      650,
      1614.5,
      650,
      1614.5,
      655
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
      "obj-42",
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
      "obj-37",
      0
     ],
     "midpoints": [
      1589.5,
      485,
      1589.5,
      495,
      1685.5,
      495,
      1685.5,
      500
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
      "obj-41",
      1
     ],
     "midpoints": [
      1685.5,
      525,
      1685.5,
      650,
      1725.5,
      650,
      1725.5,
      655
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
      "obj-39",
      0
     ]
    }
   }
  ]
 }
}