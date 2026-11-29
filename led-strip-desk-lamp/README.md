# LED Strip Desk Lamp (parametric, OpenSCAD)

> [!WARNING]
> **Not print-tested yet.** This model has only been checked in OpenSCAD.
> Fit, clearances and tolerances may need adjusting. Feedback welcome.

| Assembled | Print plate |
|---|---|
| ![Preview](preview.png) | ![Print plate](preview_plate.png) |

A 3D printable LED strip desk lamp, modeled parametrically in OpenSCAD.

A minimalist design: a 150 mm weighted circular base with a front rotary
encoder knob, a slender 16 mm vertical stand at the rear, a cantilevered
horizontal LED arm with a recessed diffuser, and an exposed cable loop under
the top hinge.

Both the 400 mm vertical stand and the 420 mm horizontal arm split into two
interlocking segments (`<= 220 mm` each) so every part fits on a standard
220 × 220 mm or 256 × 256 mm build plate and prints without supports. Unsplit
one-piece options (`post_one_piece`, `arm_one_piece`) are also included for
large-format printers.

## Parts

| Part | Count | Filament | Notes |
|---|---|---|---|
| `base` | 1 | Matte white PLA/PETG | Prints upside down (flat top face on bed), no supports |
| `base_cover` | 1 | Matte white / grey | Prints flat; 4× M3 countersunk screws + 14 mm rubber foot recesses |
| `knob` | 1 | Matte white | Prints upside down (top face on bed); fits 6 mm D-shaft EC11 encoder |
| `post_lower` | 1 | Matte white | Lower half of vertical stand (216 mm); prints flat on its rear face |
| `post_upper` | 1 | Matte white | Upper half of vertical stand (220 mm) with hinge fork & wire slot |
| `arm_rear` | 1 | Matte white | Rear half of horizontal arm (222 mm) with hinge tongue & wire slot |
| `arm_front` | 1 | Matte white | Front half of horizontal arm (222 mm) with LED channel & rounded tip |
| `diffuser` | 2 | White / translucent | Snap-in / slide-in LED diffuser segments (172.7 mm each, 0.8 mm floor) |
| `cable_sleeve` | 1 | Orange PLA/PETG/TPU | Optional curved clip-on sleeve for the exposed wire loop |

### Hardware & Electronics

- **LED strip**: up to 345 mm of 10 mm wide COB or SMD LED strip (customizable via
  `led_strip_w`: set `8.4` for 8 mm strips, `10.4` for 10 mm, or `12.4` for
  12 mm addressable WS2812B/SK6812 strips).
- **Rotary encoder**: 1× standard EC11 rotary encoder with push button (M7
  threaded bushing, 6 mm D-shaft).
- **Controller / Dimmer**: fits a small PWM MOSFET dimmer module or an ESP32-C3 /
  Wemos D1 Mini / Arduino Nano inside the central electronics bay of the base.
- **Fasteners**:
  - 1× M3 × 16 mm screw + 1× M3 hex nut for the top friction hinge
  - 4× M3 × 8–10 mm countersunk screws for `base_cover`
- **Ballast weight**: fill the two side crescent pockets inside the base with
  M8/M10 steel nuts, washers, coins, or sand before screwing `base_cover` shut.
- **Feet**: 4× 12–14 mm self-adhesive silicone/rubber bumper pads (stick into
  the 4 recesses over the bottom cover screws).

## Assembly

1. **Vertical stand & arm halves**: Push the keyed spigot of `post_lower` into
   `post_upper` and the keyed spigot of `arm_rear` into `arm_front` (add a drop
   of CA glue for a permanent bond).
2. **Hinge**: Insert an M3 hex nut into the hex pocket on the right cheek of
   `post_upper`, place the rear tongue of `arm_rear` into the fork, and thread
   an M3 × 16 mm screw through from the left side. Tighten until the arm holds
   its tilt angle by friction.
3. **Wiring & cable loop**:
   - Press `post_lower` into the keyed socket on top of `base`.
   - Route the 2- or 3-conductor LED wire from the central electronics bay in
     `base` up through the internal teardrop bore of the vertical stand and out
     the front slot near the top of `post_upper`.
   - Clip the optional orange `cable_sleeve` around the exposed wire loop (or
     use flat orange ribbon cable) and feed the wire into the underside slot on
     `arm_rear`, which leads straight into the LED strip channel.
4. **LED strip & diffuser**: Stick the LED strip along the recessed bed inside
   the arm (`346 mm` long) and solder the power wires at the rear end. Snap or
   slide the two `diffuser` segments into the V-grooves to cover the channel.
5. **Base electronics & ballast**: Mount the EC11 encoder in the front ceiling
   bore of `base` and push `knob` onto the shaft. Route the power cable through
   the rear slot, wire the dimmer/controller, fill the two side pockets with
   ballast weight, and fasten `base_cover` with 4× M3 countersunk screws.

## Usage & Customizer Parameters

Open [`led_strip_desk_lamp.scad`](led_strip_desk_lamp.scad) in
[OpenSCAD](https://openscad.org/) and adjust parameters in the Customizer:

| Parameter | Default | Meaning |
|---|---|---|
| `part` | `"assembly"` | Part to render (`assembly`, `print_plate`, or individual part) |
| `arm_tilt` | `0` | Arm angle in `assembly` view (`0` = horizontal, `-90` = folded, `+45` = raised) |
| `explode` | `0` | Exploded view distance (`0`–`40` mm) |
| `base_d`, `base_h` | `150`, `20` | Base diameter and height (mm) |
| `post_h`, `post_d` | `400`, `16` | Vertical stand height above base and diameter (mm) |
| `arm_len`, `arm_w`, `arm_h` | `420`, `16`, `15` | Horizontal arm length, width, and height (mm) |
| `led_strip_w` | `10.4` | LED strip channel width (`8.4` for 8 mm, `10.4` for 10 mm, `12.4` for 12 mm) |
| `led_cavity_depth` | `6.2` | Depth between diffuser and LED strip bed (mm) |
| `diffuser_thick` | `0.8` | Light-transmitting floor thickness of the diffuser (mm) |
| `clearance` | `0.2` | General mating clearance between printed parts (mm) |

### Exporting STLs

Export all parts on a single plate, or each part separately:

```sh
openscad --backend=manifold -D 'part="print_plate"' -o print_plate.stl led_strip_desk_lamp.scad

openscad --backend=manifold -D 'part="base"'         -o base.stl         led_strip_desk_lamp.scad
openscad --backend=manifold -D 'part="base_cover"'   -o base_cover.stl   led_strip_desk_lamp.scad
openscad --backend=manifold -D 'part="knob"'         -o knob.stl         led_strip_desk_lamp.scad
openscad --backend=manifold -D 'part="post_lower"'   -o post_lower.stl   led_strip_desk_lamp.scad
openscad --backend=manifold -D 'part="post_upper"'   -o post_upper.stl   led_strip_desk_lamp.scad
openscad --backend=manifold -D 'part="arm_rear"'     -o arm_rear.stl     led_strip_desk_lamp.scad
openscad --backend=manifold -D 'part="arm_front"'    -o arm_front.stl    led_strip_desk_lamp.scad
openscad --backend=manifold -D 'part="diffuser"'     -o diffuser.stl     led_strip_desk_lamp.scad
openscad --backend=manifold -D 'part="cable_sleeve"' -o cable_sleeve.stl led_strip_desk_lamp.scad
```
