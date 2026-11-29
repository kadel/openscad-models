# Countersink Bits (Gridfinity, OpenSCAD)

![Preview](preview.png)

A 4x3, 3U Gridfinity bin for seven countersink drill bits (3 to 6 mm in
0.5 mm steps), re-created in OpenSCAD from the "Countersink Bits 6 V2" STL.
Each bit lies flat. Its countersink collar sits in a 15 mm deep trough and its
shank rests in a U-shaped slot. There are two rows of bits, and each slot has a
raised size label.

## Change from the original

All shank slots have the same depth, `slot_depth`, measured from the top
surface to the bottom of the slot (13 mm by default). In the original, a slot
was only as deep as it was wide (4 to 7 mm). That held the bit so high that the
collar stuck out above the top surface, and the bins could not be stacked.
With 13 mm deep slots, a bit sits with its shank 3 mm above the bin's base.
The troughs keep a 1 mm floor, so the troughs themselves cannot get deeper.

A slot is never shallower than its own width, so the smallest `slot_depth`
(7 mm) gives the original slots back. The rest of the model matches the
original STL to within about 0.1 % of its volume. The remaining difference
comes from the label font.

## Usage

Open [`countersink_bits.scad`](countersink_bits.scad) in
[OpenSCAD](https://openscad.org/) and adjust the Customizer parameters:

| Parameter | Meaning |
|---|---|
| `drill_sizes` | Bit diameters, from +X to -X (also used for the labels) |
| `slot_clearance` | Slot width = diameter + clearance |
| `slot_depth` | Slot depth from the top surface to the slot bottom, same for all slots |
| `show_labels` | Raised size labels |

[`countersink_bits.stl`](countersink_bits.stl) is exported with the default
parameters. It prints as is, without supports.
