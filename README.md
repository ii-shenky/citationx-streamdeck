# FlightFX Citation X — Stream Deck + / + XL Profiles (PilotsDeck)

**Pilot's Operating Handbook — Supplement.** Two [PilotsDeck](https://github.com/Fragtality/PilotsDeck) profiles for
the **FlightFX Cessna Citation X V2**, **MSFS 2024**: Stream Deck **+ XL** (5 tabs, 7 pages) and Stream Deck **+**
(menu-driven, 11 pages). Autopilot panel laid out as in the cockpit, radios, CDU, weather radar, electrical, engine start,
anti-ice, lights, ground equipment, and checklists that turn green from actual aircraft state.

![Stream Deck + XL, FLIGHT page in the climb](docs/img/xl_flight.jpg)

**Download:** [GitHub Releases](https://github.com/ii-shenky/citationx-streamdeck/releases/latest) · [flightsim.to](https://flightsim.to/addon/122075/flightfx-citation-x-stream-deck-xl-and-profiles-pilotsdeck)

## Section 1 — Required Equipment

| Item | Status |
|---|---|
| MSFS 2024 + FlightFX Cessna Citation X V2 | REQUIRED |
| Stream Deck + XL and/or Stream Deck + | REQUIRED (at least one) |
| [PilotsDeck](https://github.com/Fragtality/PilotsDeck/releases) 0.9.8.0 or later | REQUIRED |
| [MobiFlight WASM module](https://github.com/MobiFlight/MobiFlight-WASM-Module/releases) | REQUIRED — installed by the PilotsDeck installer; manual install into the Community folder only if missing |
| [FSUIPC7](https://www.fsuipc.com/), free (unregistered) version | OPTIONAL — PAUSE key only. May be inoperative for all other functions |

## Section 2 — Installation (Normal Procedures)

**2.1 Installer — recommended.** Release asset `CitationX-StreamDeck-<version>.zip`.
```
RELEASE ZIP .................................. DOWNLOADED, EXTRACTED
STREAM DECK .................................. QUIT (tray icon → Quit Stream Deck)
Install.cmd .................................. RUN
  Fonts, artwork, script ..................... INSTALLED (current user, no admin rights)
  Profile for each + / + XL known to PilotsDeck  INSTALLED
  Parts library (Stream Deck +) ............... INSTALLED (optional, see Section 5)
  Profile mapping msfsffx-c750 ............... SET
STREAM DECK .................................. START
CITATION X ................................... LOAD — deck switches automatically
```
Anything replaced is moved to `%APPDATA%\Elgato\StreamDeck\_backup\<date>`. On update, existing profile mappings
keep their own settings (switch back, further aircraft strings).

**2.2 PilotsDeck Profile Manager — alternate.** Release asset `CitationX-StreamDeck-<version>.ppp`.
```
PROFILE MANAGER .............................. OPEN (PilotsDeck tray icon)
.ppp FILE .................................... DROP ON, INSTALL
PROFILE LINKS ................................ CLICK for each device, CONFIRM in Stream Deck
  Profiles for a deck you do not own ......... CLICK, then CANCEL in Stream Deck
Install Fonts.cmd (desktop folder) ........... RUN
STREAM DECK .................................. RESTART
PROFILE MAPPING .............................. msfsffx-c750 → Citation X XL / Citation X +
```

**2.3 Manual — if the above are inoperative.** From the extracted zip, Stream Deck quit:
```
PilotsDeck folder contents ... COPY to %APPDATA%\Elgato\StreamDeck\Plugins\com.extension.pilotsdeck.sdPlugin\
Fonts ........................ INSTALL (right click → Install)
STREAM DECK .................. START
Profiles\*.streamDeckProfile . DOUBLE-CLICK to import
PROFILE MAPPING .............. msfsffx-c750 → profile (Profile Manager)
```

**2.4 Update.** Same procedure. Do not rename the profiles (*Citation X XL*, *Citation X +*): old profiles are then
replaced and the mapping is retained.

## Section 3 — Panel Description: Stream Deck + XL

Pictures are live captures of the Stream Deck app with the sim running.

**Top row, every page**

| Key | Function |
|---|---|
| ATC / INFO | ATC altitude, QNH and flight data at a glance · PARK BRK on CONFIG and GROUND |
| FLIGHT · NAV/COM · SYSTEMS · CONFIG · CDU | Page tabs, active tab amber. `»` = second page: press the active tab again (CONFIG → GROUND, CDU → A-Z) |
| MASTER CAUTION · MASTER WARNING | As in the cockpit, press to reset |
| PAUSE | Sim pause (FSUIPC7) |

### 3.1 FLIGHT

Picture at the top. Autopilot panel laid out as in the cockpit, with CDI, BRG selectors and RA/BARO on the right.

| Dial | Turn | Push | Tap strip |
|---|---|---|---|
| VS | V/S | SYNC to actual V/S | V/S 0 |
| SPD | speed | FMS / MAN | SPD / MACH |
| HDG | heading | SYNC | — |
| ALT | altitude | 100 / 1000 ft step | — |
| CRS1 | course | SYNC | — |
| BARO | baro | STD | transition altitude (TA) for the checklists |

Grey figures under VS: actual V/S and time to ALT SEL.

### 3.2 NAV/COM

![NAV/COM](docs/img/xl_navcom.jpg)

| Dial | Turn | Push | Tap strip |
|---|---|---|---|
| COM1 · COM2 · NAV | frequency | MHz / kHz | SWAP |
| XPDR | code | next digit | mode |
| WX RADAR | mode | WX / SBY | — |
| WX TILT | tilt | AUTO | — |

IRS L / R: OFF → ALIGN → NAV (→ ATT on the ground), READY when aligned.

### 3.3 SYSTEMS

![SYSTEMS](docs/img/xl_systems.jpg)

Left engine on the left, right engine on the right: electrical row, start row, APU and gauges row.
**ENG START** (right) is the start checklist: BEACON, BOOST, IGN, APU BLEED, BUS > 21 V, BLEED > 10 PSI.
Strip: APU, fuel and engine table, XFEED, cabin altitude.

### 3.4 CONFIG and GROUND

![CONFIG](docs/img/xl_config.jpg)

Twelve checklists in flight sequence (row 2 and the start of row 3), T/O CONFIG, anti-ice (rest of row 3), lights (row 4).

| Dial | Turn | Push | Tap strip |
|---|---|---|---|
| FLAPS | flaps or speed brake | switch flaps ↔ speed brake | — |
| TRIM | trim | pitch / aileron / rudder | aileron and rudder trim 0 |
| MINIMUMS | minimums | RA / BARO | — |
| SIM RATE | rate | pause | — |

![GROUND](docs/img/xl_ground.jpg)

Doors, GPU, chocks, pitot / engine / instrument covers, yoke hide, fuel, weight, air data.

### 3.5 CDU and A-Z

<img src="docs/img/xl_cdu.jpg" width="49%" alt="CDU"> <img src="docs/img/xl_a-z.jpg" width="49%" alt="A-Z">

As the cockpit CDU: line select keys L1–L4 and R1–R4 at the edges, keypad, PERF NAV PREV NEXT FPL PROG DIR.
Dials as on NAV/COM, plus MFD RANGE L · R.

## Section 4 — Panel Description: Stream Deck +

Last flight-tested October 2026; not actively maintained since. Keys and dials function as on the + XL.

| Page | Contents |
|---|---|
| MENU | Page 1: AUTOPILOT, NAV/PFD, RADIO, INFO, LIGHTS, FLAPS/ICE, START, CHECKLISTS · dials VS · SPD · HDG · ALT |
| AP · AP+ | Autopilot panel |
| INFO · NAV/PFD · RADIO | Flight data, navigation, radios |
| LIGHTS · FLAPS/ICE · ELEC · ENG | Systems |
| CHECK | Checklists |

Swipe through the pages in this order. The bottom-right **MENU** key returns to the menu (AP, CHECK and ENG are one
swipe away from it). The strip shows the adjacent pages in its top corners (`« PREV`, `NEXT »`).

## Section 5 — Custom Pages (Parts Library)

Every key and dial works on its own: copy it into any profile (right-click → **Copy**, then **Paste**). Page tabs are
the only exception.

| Deck | How |
|---|---|
| Stream Deck + XL | Copy straight from *Citation X XL* |
| Stream Deck + | The XL profile does not show on a +: use **Citation X + Parts 1–3** |

Parts 1: FLIGHT, NAV/COM, SYSTEMS · Parts 2: CONFIG, GROUND, CDU · Parts 3: A-Z — every XL key and dial,
8 keys and 4 dials per page. The installer offers the library when it finds a Stream Deck +; the `.ppp` contains it.

## Section 6 — Annunciations and Conventions

- Encoders: **TURN** — set · **PUSH** — mode / select · **TAP** strip — secondary function (labelled).
- **Cyan** — pilot-selected value. **Grey** — measured or computed value.
- Checklist keys: **amber** — not complete · **green** — complete (read from the aircraft) · **grey** — no data
  (never shown as complete). Cyan **•** — item set by pressing the key; all others are check only.
  Gear, flaps and engines are never moved by a checklist; BEFORE START switches the batteries ON.
- Rotary selectors (XFEED, APU, BRG, IRS) are drawn as the cockpit knob; the selected position is lit.
- Paired switches (ENG AI, STAB, PITOT, WSHLD) annunciate **MIXED** when L and R differ; a press sets both sides alike.

## Section 7 — Limitations

- MINIMUMS uses sim variables DECISION HEIGHT / DECISION ALTITUDE MSL; `--` if FlightFX does not set them.
- ATC ALT — built-in MSFS ATC only.
- FUEL @DEST ≈ — estimate: fuel on board minus current fuel flow × ETE of the sim flight plan; `--` without a route.

## Section 8 — Open Items

- Not yet confirmed in flight: CABIN ALT SEL dial; VS push / tap and SPD push (FMS/MAN) on all FlightFX versions.
- Parts library and the + profile not yet checked on a Stream Deck + with this release.
- Squawks welcome via Issues.

## Credits
- Profiles, script and artwork: **shiiden** (Iurii Boreev) — MIT License (see `LICENSE`)
- [PilotsDeck](https://github.com/Fragtality/PilotsDeck): **[Fragtality](https://github.com/Fragtality)**
- Built on ideas from the [Longitude profile by **aimoii**](https://flightsim.to/addon/89328/msfs-2024-cessna-citation-longitude-stream-deck-profile):
  the engine keys (N1 / ITT gauges), START / RUN, korry and single buttons, toggles, knobs and MASTER CAUTION / WARNING
  follow his designs; the artwork in this package is redrawn
- Fonts: Barlow Semi Condensed, Share Tech — SIL Open Font License (see `Fonts`)
- Unofficial community profile; not affiliated with FlightFX, Textron Aviation, Elgato or Microsoft.

## Maintenance Manual — repository layout
- `PilotsDeck/Scripts/citx.lua` — Lua functions used by the profiles (display logic, checklists, APU start).
- `PilotsDeck/Images/C750` — the artwork; `tools/cdu_keys.py` draws the CDU key caps and knobs.
- `Profile/…sdProfile/` — the Stream Deck + profile, stored indented for readable diffs
  (after copying it back from Stream Deck run `python3 tools/format_profile.py`).
- `ProfileXL/…sdProfile/` — the + XL profile, **generated** from `Profile/` by `python3 tools/build_xl.py`
  (layout table `LAYOUT` in the script; `tools/xl_lib.py` and `tools/xl_keys.py` hold the shared machinery).
- `ProfileParts/` — the Stream Deck + parts library, **generated** from `ProfileXL/` by `python3 tools/build_parts.py`.
- `python3 tools/build_package.py --version X.Y.Z` — builds the release package in `dist/`;
  `tools/preview_render.py` — rough page preview.

| + page folder | Page |
|---|---|
| `26F12B10-…` | MENU |
| `7236B526-…` | AP |
| `BB434090-…` | AP+ |
| `7583E4EE-…` | INFO |
| `CDB410A9-…` | NAV/PFD |
| `E0CF1A53-…` | RADIO |
| `E894BDDE-…` | LIGHTS |
| `429405E6-…` | FLAPS/ICE |
| `28B8346E-…` | ELEC |
| `A5C77AA2-…` | ENG |
| `BA0FA051-…` | CHECK |
| `D2FE5929-…` | default page (Stream Deck) |
