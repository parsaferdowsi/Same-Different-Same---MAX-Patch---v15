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
     "text": "MAP",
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
     "text": "Inputs, processes and spaces are placed by the matrix here. For the library players, QUAD and the grains this screen only sends the gains: those units place their own sound.",
     "patching_rect": [
      20,
      36,
      900,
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
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "filename": "io16.map.js",
     "parameter_enable": 0,
     "border": 0,
     "varname": "map",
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
     "text": "saves the positions, the dots, the spread with the settings",
     "patching_rect": [
      764,
      106,
      294,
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
     "text": "sel map",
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
     "text": "s io16.map-gains",
     "patching_rect": [
      20,
      555,
      120,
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
     "id": "obj-14"
    }
   },
   {
    "box": {
     "maxclass": "inlet",
     "patching_rect": [
      668,
      225,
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
     "id": "obj-15"
    }
   },
   {
    "box": {
     "maxclass": "inlet",
     "patching_rect": [
      896,
      225,
      28,
      28
     ],
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "index": 2,
     "comment": "processes and spaces",
     "id": "obj-16"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "inputs",
     "patching_rect": [
      710,
      232,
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
     "id": "obj-17"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "processes and spaces",
     "patching_rect": [
      938,
      232,
      125,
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
     "id": "obj-18"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "mc.combine~ 2",
     "patching_rect": [
      668,
      292,
      209,
      22.0
     ],
     "numinlets": 2,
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
     "text": "r io16.map-gains",
     "patching_rect": [
      908,
      338,
      120,
      22.0
     ],
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-20"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "mcs.matrix~ 21 16 1.",
     "patching_rect": [
      668,
      398,
      160,
      22.0
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-21"
    }
   },
   {
    "box": {
     "maxclass": "outlet",
     "patching_rect": [
      668,
      465,
      28,
      28
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "index": 1,
     "comment": "to the outputs",
     "id": "obj-22"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "to OUTPUTS, added to the matrix",
     "patching_rect": [
      710,
      472,
      181,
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
     "id": "obj-23"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "WHAT MOVES",
     "patching_rect": [
      20,
      615,
      97,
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
     "text": "r io16",
     "patching_rect": [
      20,
      660,
      60,
      22.0
     ],
     "numinlets": 0,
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
     "text": "route tab",
     "patching_rect": [
      20,
      705,
      80,
      22.0
     ],
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-26"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "== 6",
     "patching_rect": [
      20,
      750,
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
     "text": "r io16.levels",
     "patching_rect": [
      140,
      660,
      90,
      22.0
     ],
     "numinlets": 0,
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
     "text": "r io16.echoes",
     "patching_rect": [
      296,
      660,
      100,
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
     "text": "gate 1",
     "patching_rect": [
      140,
      795,
      150,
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
     "text": "levels of the outputs and of the echoes: only while the MAP tab is open",
     "patching_rect": [
      344,
      796,
      360,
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
     "text": "s io16.map-levels",
     "patching_rect": [
      140,
      855,
      130,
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
     "text": "r io16.map-levels",
     "patching_rect": [
      212,
      132,
      130,
      22.0
     ],
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "id": "obj-33"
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
      "obj-33",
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
      "obj-4",
      1
     ],
     "destination": [
      "obj-12",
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
      "obj-20",
      0
     ],
     "destination": [
      "obj-21",
      0
     ],
     "midpoints": [
      917.5,
      365,
      917.5,
      390,
      677.5,
      390,
      677.5,
      395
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
      "obj-19",
      1
     ],
     "midpoints": [
      905.5,
      255,
      905.5,
      285,
      867.5,
      285,
      867.5,
      290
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
      "obj-21",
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
      "obj-30",
      0
     ],
     "midpoints": [
      29.5,
      775,
      29.5,
      785,
      149.5,
      785,
      149.5,
      790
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
      1
     ],
     "midpoints": [
      149.5,
      685,
      149.5,
      775,
      280.5,
      775,
      280.5,
      790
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
      305.5,
      685,
      305.5,
      785,
      280.5,
      785,
      280.5,
      790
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
      "obj-32",
      0
     ]
    }
   }
  ]
 }
}