---
title: Robotics Basics - CAD and 3D Printing
tags: [robotics, theory, cad, 3d-printing]
---
# Robotics Basics - CAD and 3D Printing

[[Robotics Basics - Start Here]] | See also [[Robotics Basics - Underwater Basics]]

## 1. The design loop

```mermaid
flowchart LR
    A[Design in CAD] --> B[Slice: orientation, layer height, supports]
    B --> C[Print]
    C --> D[Measure with calipers]
    D --> E{Fits and works?}
    E -- No --> F[Find cause]
    F --> A
    E -- Yes --> G[Integrate and test]
    G --> A
```

- **CAD:** draw the part as a 3D model, usually with sketches and dimensions.
- **Slicer:** turns the model into printer instructions (G-code).
- Keep a **version log**: part version, settings, measurements, what changed.

## 2. Tolerances and clearances

- **Tolerance:** allowed variation in a size.
- **Clearance:** a planned gap so parts fit together.
- **Interference fit:** the part is slightly bigger than the hole and is pressed in.

FDM prints are often slightly too big on outside sizes and too small on holes. Design clearance in, then test.

**Tiny example.** A 10 mm peg should fit a hole. Print a test piece with holes of 10.1, 10.2 and 10.3 mm, measure them, and pick the one that fits.

A common starting clearance for a sliding fit is a few tenths of a millimetre. The exact value depends on the printer and material.

## 3. Measuring with calipers

- Digital calipers measure outside, inside and depth sizes.
- Close them and zero before measuring.
- Measure at several points and take the average.
- Compare **measured** with **CAD** to find the offset to correct.

**Tiny example.** CAD hole 5.0 mm, measured 4.8 mm. The hole prints 0.2 mm small, so make the CAD hole about 0.2 mm bigger next time.

## 4. Materials

| Material | Strengths | Weaknesses |
|---|---|---|
| **PLA** | Easy to print, good detail, cheap | Brittle, softens at fairly low heat (around 55 to 60 °C) |
| **PETG** | Tougher, better heat and moisture resistance | Can string, a bit harder to print |
| **Resin (SLA/DLP)** | Very fine detail, smooth surfaces | Messy, needs washing and UV curing, can be brittle |

## 5. Print settings

- **Anisotropy:** FDM parts are weaker between layers. Orient the part so loads do not pull layers apart.
- **Layer height:** smaller is smoother but slower. 0.2 mm is a common default on a 0.4 mm nozzle.
- **Supports:** needed for steep overhangs (often beyond about 45°). They leave marks.
- **Infill:** inside fill. More infill is stronger and heavier, which matters for buoyancy.
- **Elephant's foot:** the first layer can spread out and make the base slightly wider.

## 6. Fasteners and assembly

- Screws and nuts, **heat-set inserts** (metal threads pressed into plastic), snap fits, standoffs.
- Do not overtighten plastic threads.
- Leave access to electronics and screws.

## 7. Waterproofing printed parts

- Printed parts can have tiny gaps between layers, so water can seep through.
- More walls (perimeters) and good layer bonding help.
- Sealing options: **O-rings** in grooves, gaskets, epoxy or sealant on seams, coatings, cable glands for wires.
- Test the seal **without electronics inside first**, then check for leaks over time.

## 8. When a part does not fit

1. Do not force it.
2. Measure both parts.
3. Find the mismatch: hole too small, wall too thick, warped base.
4. Check orientation, elephant's foot, shrinkage, slicer settings.
5. Add clearance or change the model.
6. Reprint, measure again, log the change.

> [!tip] In 2 sentences
> Prototyping is a loop: design in CAD, print, measure with calipers, compare with the design, and adjust clearance before reprinting. Recording each version and its settings shows what changed and why.

## Check yourself

- What is the difference between tolerance and clearance?
- Why are FDM parts weaker in one direction?
- Why can printed parts leak?

## Next

- [[Robotics Basics - Underwater Basics]]
