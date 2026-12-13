# ESP32 Relay X8 sliding enclosure

Parametric, screwless enclosure for a 148 × 80 mm ESP32 8-relay board. The
tray, cable gate and lid slide together; screws are only used to hang the
tray on a wall via keyholes. Prints without supports.

- `box.scad` — parametric source (OpenSCAD customizer; see header for
  assembly order and export example)
- `relaybox-body-gate.3mf` — Orca project: tray body + side gate
- `relaybox-lid.3mf` — Orca project: top lid
- `previews/` — rendered views

Prototype only: openings do not provide touch protection. Not mains rated.

## Design history

Designed in a pi agent session on 2026-12-12
(session `01a269ac-f268-7142-ac2d-8fefed3abbed`, stored on b550 at
`~/.pi/agent/sessions/--home-taras-Documents-reverse-bin-detector--/2026-12-12T09-54-31-656Z_01a269ac-f268-7142-ac2d-8fefed3abbed.jsonl`;
resume with `pi --resume`).

1. Surveyed parametric screwless enclosures; chose a sliding/dovetail
   design over snap-fit so board, side gate and lid all slide in.
2. First version (`d33930a`): support-free print, cable holes per bay.
3. After test prints on the K1C in Orca's stock CR-PETG preset (smooth PEI
   plate, 80 °C first-layer bed):
   - one wide cable opening per bay instead of many small holes
   - keyhole wall mounts instead of plain screw holes
   - resized for the measured 148 × 80 mm board
   - taller cable openings on the side gate; no opening on the main body's
     left side, wider one on the right near power input
   - removed the squares on the smallest cover
   - lighter body to use less plastic (`ab855b4`)
4. Side gate printed with gaps between lines from printer vibration: ran
   input-shaping calibration remotely and sliced v2 with acceleration
   5,000 mm/s², top surface 100 mm/s, outer walls 120 mm/s.
