// // ============================================================================
// // CHAPTER 4: ENGINEERING PROPOSALS BY ZONE
// // ============================================================================
#pagebreak()
= 4. Engineering Proposals by Zone

This chapter presents detailed engineering design for each zone subsection, including proposed elements, design rationale, quantity calculations, and cost estimates.


== 4.1 Zone Part A: Point A to Overhead Metro Line

Total length: ~780 m | Total area: ~8,752 m² (across subsections R1, R2, R3)

This zone consists of undeveloped barren land between two parallel roads. The land is currently unpaved, used informally for parking, and generates significant dust. The improvement strategy involves organized hardscape paving (using permeable materials), parking, community amenities, tree preservation, and drainage infrastructure.

=== 4.1.1 Subsection R1 (Length ~117 m, Width 17 m, Area 2,034 m²)

==== 4.1.1.1 Description of Existing Conditions

*Current State:*
- Unpaved earth surface, 2,034 m²
- Three groups of existing trees (preserved in design)
- Road edges with partial or missing sidestones
- Informal vehicle parking throughout
- No organized pedestrian pathways

*Existing Tree Details:*

#table(
  columns: (1fr, 1fr, 1.5fr, 1fr),
  [*Group*], [*Count*], [*Approximate Radii*], [*Location (approx)*],
  [A], [3], [0.10 m], [x = 48–52 m],
  [B], [3], [0.20 m], [x = 75–110 m],
  [C], [3], [0.15 m], [x = 82 m],
  [*Total*], [*9 trees*], [*Mixed sizes*], [*Distributed*],
)

==== 4.1.1.2 Plan View — Existing Conditions (R1)
See @r1_exisiting

==== 4.1.1.3 Proposed Elements

===== A. Boundary Sidestones

- *Material:* Precast concrete with yellow & black diagonal marking
- *Width:* 0.1 m (continuous on all four sides, except at vehicle ramps)
- *Purpose:* Delineate parking area from road; prevent edge-drop accidents
- *Ramps:* Two 6 m wide vehicle access ramps
  - Entry ramp (south edge, centered at x = 20 m)
  - Exit ramp (north edge, centered at x = 97 m)
  - *Design rationale:* One-way circulation; separates entry/exit traffic

===== B. Internal Circulation Driveway

- *Width:* 6.0 m
- *Length:* ~117 m (full length of R1)
- *Surface:* Asphalt or cement concrete
- *Position:* Centered longitudinally (y = 5.5 to y = 11.5 m)
- *Purpose:* Enable two-way vehicle circulation; connect entry and exit ramps
- *Design rationale:* Organized parking circulation reduces dust from irregular driving on open ground

===== C. Organized Parking Zones

- *Standard Bay Dimensions:* 2.5 m wide × 5.0 m deep (per IRC:SP:12)
- *Layout:*
  - *North parking strip:* y = 11.5 to y = 16.5 m (inside north sidestone); ~23 bays
  - *South parking strip:* y = 0.5 to y = 5.5 m (inside south sidestone); ~23 bays
  - *Total parking capacity:* ~46 bays

- *Surface:* Permeable interlocking pavers (allows water infiltration)
- *Markings:* White edge lines; yellow directional arrows
- *Purpose:* Eliminate informal parking on open ground; reduce dust; improve safety

===== D. Tree Protection Zones

- *Methodology:* Each existing tree receives a no-pave buffer zone
  - Buffer radius = tree trunk radius + 0.5 m
  - *Example:* Group A (0.10 m radius trees) → buffer zone radius 0.6 m
  - Prevents root compaction and damage from construction

- *Treatment:* Grass, mulch, or light vegetation within buffer zone (no paving)
- *Design rationale:* Preserves existing trees; maintains environmental quality

===== E. Pedestrian & Community Amenity Zones

The remaining space (after accounting for sidestones, driveways, parking, and tree buffers) is allocated as follows:

#table(
  columns: (1.5fr, 1fr, 2fr),
  [*Element*], [*Dimensions*], [*Qty / Location*],
  [*Vendor Stalls*], [3 m × 3 m each], [6 stalls (x = 5–44 m, y = centreline)],
  [*Seating Strips*], [1 m wide, shaded], [2 strips (north & south)],
  [*Cycle Parking*], [4.5 m × 4 m], [1 zone (~10 cycles)],
  [*Public Washroom*], [4 m × 3 m], [1 block (Swachh Bharat norm)],
  [*Shrub / Green Space*], [Variable], [Unused corners; planting zones],
)

*Design Rationale:*
- Vendor stalls generate informal commercial activity, supporting livelihoods
- Seating with shade improves pedestrian experience and dwell time
- Cycle parking reduces informal cycle storage on roadsides
- Washroom facilities improve livability and hygiene
- Planting zones enhance aesthetics and air quality
#grid(columns: 2,
column-gutter: 2em,
[#rotate(90deg, reflow: true)[
#figure(
  image("../images/R1_Existing_Conditions.pdf", width: 100%),
  caption: [R1 Existing Conditions (Scale 1:500)]
)<r1_exisiting>]], [
  #rotate(90deg, reflow: true)[#figure(
  image("../images/R1_Proposed_Development.pdf", width: 100%),
  caption: [R1 Proposed Development Plan View (Scale 1:500)]
)<r1_proposed>]]
)

===== F. Drainage Channels

- *Location:* Along both road edges (y = 0 m and y = 17 m)
- *Type:* Open or semi-enclosed drainage
- *Purpose:* Intercept surface runoff from driveway and parking zones; prevent waterlogging
- *Design rationale:* Permeable paving needs drainage to manage water in rainy season

==== 4.1.1.4 Plan View — Proposed Development (R1)

See @r1_proposed


==== 4.1.1.5 Design Rationale & Technical Justification

1. *Dust Reduction (AQI Improvement):*
   - Hard paving (asphalt/concrete/permeable blocks) vs. earth surface → eliminates loose particles
   - Organized vehicle movement on driveway vs. random driving → reduces dust cloud generation
   - Expected reduction in dust: ~60–80% (based on similar projects)

2. *Pedestrian Safety:*
   - Sidestones define edge clearly → prevent falls and accidents
   - Organized parking and clear driveway → reduce vehicle-pedestrian conflicts
   - Proper drainage → prevents slippery conditions and waterlogging

3. *Environmental Sustainability:*
   - Permeable paving allows water infiltration → supports groundwater recharge
   - Tree preservation → maintains canopy cover and cooling effects
   - Vegetation/shrub zones → support mini-habitat and pollination

4. *Economic Viability:*
   - Vendor stalls generate municipal revenue and support informal vendors
   - Organized parking may include paid system → additional revenue
   - Low-maintenance hardscape reduces long-term upkeep costs

==== 4.1.1.6 Quantity Take-Off (R1)

All quantities calculated based on proposed dimensions and areas.

#table(
  columns: (2.5fr, 0.4fr, 1.5fr, 0.4fr, 1.2fr),
  [*Item Description*], [*Unit*], [*Dimension / Parameter*], [*Qty*], [*Remarks*],
  
  [*BOUNDARY & DELINEATION*], [], [], [], [],
  [Precast concrete sidestones (0.1 m wide)], [LM], [Perimeter 262 m − 2×6 m ramps], [250], [Full perimeter except ramps],
  
  [*PARKING SURFACE*], [], [], [], [],
  [Permeable interlocking pavers (60 mm, M300)], [m²], [2.5 × 5.0 × 46 bays], [575], [North & South parking strips],
  [Paving sand base layer (100 mm)], [m³], [575 × 0.1], [57.5], [Under permeable paving],
  
  [*INTERNAL DRIVEWAY*], [], [], [], [],
  [Asphalt concrete (75 mm thickness)], [m²], [6 × 117], [702], [Internal circulation driveway],
  
  [*DRAINAGE*], [], [], [], [],
  [Concrete drainage channel (0.3 m × 0.3 m)], [LM], [2 × 117], [234], [Along north and south edges],
  [Drainage inlet grate (CI)], [Nos], [Every 25 m], [10], [For sediment control],
  
  [*VENDOR STALLS*], [], [], [], [],
  [Concrete foundation (M15, 150 mm)], [m²], [3 × 3 × 6], [54], [6 stalls],
  [Stall superstructure (pre-fab steel frame)], [Nos], [3 × 3 m frame + roof], [6], [Vendor accommodation],
  
  [*AMENITIES*], [], [], [], [],
  [Concrete seating steps / benches], [Nos], [~50 per strip × 2], [100], [Two shaded strips],
  [Metal shade structure (pergola frame)], [Nos], [~3 m × 3 m section], [4], [Sitting area shade],
  [Cycle parking stand (10 capacity)], [Nos], [Galvanized steel], [1], [4.5 m × 4 m zone],
  
  [*FACILITIES*], [], [], [], [],
  [Public washroom building (complete)], [m²], [4 × 3], [12], [Superstructure + plumbing],
)

==== 4.1.1.7 Cost Estimate (R1)

Rates sourced from SOR 2024-25, Roads & Buildings Department, Gandhinagar (excluding GST). Where exact SOR items are not available, rates are estimated from comparable SOR entries.

#v(0.3cm)

#table(
  columns: (0.3fr, 2.5fr, 0.5fr, 0.5fr, 0.5fr, 0.7fr),
  [*S.No*], [*Description*], [*Unit*], [*Qty*], [*Rate (₹)*], [*Amount (₹)*],
  
  [1], [Precast concrete sidestones (ref. SOR 14033)], [LM], [250], [350], [87,500],
  [2], [Permeable interlocking pavers 60 mm M300 (SOR 14035)], [m²], [575], [700], [4,02,500],
  [3], [Paving sand base layer (100 mm bedding)], [m³], [57.5], [1,200], [69,000],
  [4], [Asphalt concrete 75 mm — internal driveway], [m²], [702], [950], [6,66,900],
  [5], [Concrete drainage channel (0.3 m × 0.3 m)], [LM], [234], [850], [1,98,900],
  [6], [Drainage inlet grate (CI)], [Nos], [10], [2,500], [25,000],
  [7], [Vendor stall foundation (M15 concrete, 150 mm)], [m²], [54], [1,800], [97,200],
  [8], [Vendor stall superstructure (pre-fab frame + roof)], [Nos], [6], [35,000], [2,10,000],
  [9], [Concrete seating steps / benches], [Nos], [100], [650], [65,000],
  [10], [Metal shade structure (MS pergola)], [Nos], [4], [25,000], [1,00,000],
  [11], [Cycle parking stand (galvanized, 10 capacity)], [Nos], [1], [12,000], [12,000],
  [12], [Public washroom building (complete with plumbing)], [m²], [12], [18,000], [2,16,000],
  
  table.hline(),
  [], [*Sub-Total*], [], [], [], [*21,50,000*],
  [13], [Contingency (10%)], [], [], [], [2,15,000],
  
  table.hline(),
  [], [*TOTAL COST — R1*], [], [], [], [*₹23,65,000*],
)

*R1 Total Cost: ₹23.65 Lakhs (excluding GST)*



=== 4.1.2 Subsection R2 (Length ~156 m, Width 17 m, Area 2,635 m²)

==== 4.1.2.1 Cost Estimate (R2) — Extrapolated from R1

Since R2 has an identical cross-section (width = 17 m) and the same design strategy as R1, costs are extrapolated proportionally based on area.

*Extrapolation basis:*
- R1 area = 2,034 m² → Total cost = ₹23,65,000
- R2 area = 2,635 m² → Area ratio = 2,635 / 2,034 = *1.296*
- R2 estimated cost = ₹23,65,000 × 1.296

#table(
  columns: (2.5fr, 1.2fr, 1.5fr),
  [*Parameter*], [*R1 (Base)*], [*R2 (Extrapolated)*],
  
  [Area], [2,034 m²], [2,635 m²],
  [Area ratio], [1.000], [1.296],
  [Sub-total cost], [₹21,50,000], [₹27,86,400],
  [Contingency (10%)], [₹2,15,000], [₹2,78,640],
  
  table.hline(),
  [*Total Cost*], [*₹23,65,000*], [*₹30,65,000*],
)

*R2 Total Cost: ₹30.65 Lakhs (excluding GST)*

=== 4.1.3 Subsection R3 (Length ~321 m, Width 12.72 m, Area 4,083 m²)

==== 4.1.3.1 Cost Estimate (R3) — Extrapolated from R1

R3 uses the same extrapolation approach as R2, scaled by area ratio.

*Extrapolation basis:*
- R1 area = 2,034 m² → Total cost = ₹23,65,000
- R3 area = 4,083 m² → Area ratio = 4,083 / 2,034 = *2.007*
- R3 estimated cost = ₹23,65,000 × 2.007

#table(
  columns: (2.5fr, 1.2fr, 1.5fr),
  [*Parameter*], [*R1 (Base)*], [*R3 (Extrapolated)*],
  
  [Area], [2,034 m²], [4,083 m²],
  [Area ratio], [1.000], [2.007],
  [Sub-total cost], [₹21,50,000], [₹43,15,050],
  [Contingency (10%)], [₹2,15,000], [₹4,31,505],
  
  table.hline(),
  [*Total Cost*], [*₹23,65,000*], [*₹47,47,000*],
)

*R3 Total Cost: ₹47.47 Lakhs (excluding GST)*

#v(0.5cm)

=== 4.1.4 Zone Part A — Consolidated Cost Summary

#table(
  columns: (1.5fr, 1fr, 1fr, 1.2fr),
  [*Subsection*], [*Area (m²)*], [*Area Ratio*], [*Estimated Cost (₹)*],
  
  [R1], [2,034], [1.000 (base)], [₹23,65,000],
  [R2], [2,635], [1.296], [₹30,65,000],
  [R3], [4,083], [2.007], [₹47,47,000],
  
  table.hline(),
  [*Total — Zone Part A*], [*8,752*], [], [*₹1,01,77,000*],
)

*Zone Part A Total Cost: ₹101.77 Lakhs ≈ ₹1.02 Crores (excluding GST)*



== 4.2 Zone Part B: Overhead Metro Line to Point J

=== 4.2.1 Description of Existing Conditions

*Current State:*
- Length: 607 m
- Well-maintained paved surfaces
- Extensive green patches and existing tree cover
- Proper drainage and road furniture already in place
- Good pedestrian accessibility

This zone is already well-developed by the municipality. No major construction is required — only maintenance and targeted upgrades.

=== 4.2.2 Proposed Enhancement Strategy

==== A. Vegetation Management
- Replace or supplement existing trees with drought-resistant native species (e.g., Neem, Karanj, Gulmohar — suited to Gujarat's arid climate)
- Upgrade grass patches with hardy, low-maintenance varieties (e.g., Bermuda grass, Doob grass)
- Expand shrub coverage to minimize bare patches
- Seasonal maintenance schedule for pruning, watering, and fertilization

==== B. Road Shoulder Cleaning & Maintenance
- Remove dust and sediment accumulation from road edges
- Repair or replace missing paving in high-wear areas
- Clear drainage channels to prevent waterlogging

==== C. Minor Drainage Improvements
- Install sediment traps where needed
- Add/upgrade drainage inlets to improve water capture
- Ensure proper cross-slope for runoff management

=== 4.2.3 Cost Estimate — Zone Part B (Maintenance & Upgrades)

*Note: Zone Part B does not require major reconstruction; costs are for maintenance and upgrades only.*

#table(
  columns: (2.5fr, 0.6fr, 0.7fr, 0.7fr),
  [*Item*], [*Qty*], [*Rate (₹)*], [*Amount (₹)*],
  
  [Tree replacement / new planting (drought-resistant species)], [20 nos], [2,000/tree], [40,000],
  [Grass / vegetation upgrade (Hort. BOQ)], [600 m²], [200/m²], [1,20,000],
  [Road shoulder repairs & paving (minor patching)], [607 LM], [150/LM], [91,050],
  [Drainage cleaning & minor works], [Lump sum], [—], [50,000],
  
  table.hline(),
  [], [*Sub-Total*], [], [*3,01,050*],
  [Contingency (10%)], [], [], [30,105],
  
  table.hline(),
  [*TOTAL COST — Zone Part B*], [], [], [*₹3,31,000*],
)

*Zone Part B Total Cost: ₹3.31 Lakhs (excluding GST)*

#v(0.5cm)

=== 4.2.4 Zone AJ — Grand Total

#table(
  columns: (2fr, 1.5fr),
  [*Zone*], [*Estimated Cost (₹)*],
  
  [Zone Part A (R1 + R2 + R3)], [₹1,01,77,000],
  [Zone Part B (Maintenance)], [₹3,31,000],
  
  table.hline(),
  [*Grand Total — Zone AJ*], [*₹1,05,08,000*],
)

*Zone AJ Grand Total: ₹105.08 Lakhs ≈ ₹1.05 Crores (excluding GST)*

Rates sourced from SOR 2024-25, Roads & Buildings Department, Gandhinagar.
// #pagebreak()
== 4.3 Part BE
=== 4.3.1 Description of Existing Conditions
#grid(columns: 2,
column-gutter: 2em,
figure(
  image("../images/be1.jpeg", width: 80%),
  caption: [Road BE under the metro line, showing dust accumulation and edge drop]
),figure(
  image("../images/be2.jpeg", width: 80%),
  caption: [Unpaved shoulder and missing cycling lane on Road BE]
))

=== 4.3.2 Proposed Elements

Based on the site survey and project objectives, the following improvements are proposed for Road BE:

#table(
  columns: 5,
  [\#], [Proposed Element], [Category], [SOR Code], [Priority],

  [1], [Cycling track along the full stretch of Road BE], [Cycling Infrastructure], [14035], [High],
  [2], [Edge levelling – grading and compaction of the edge drop], [Earthwork / Safety], [26001A], [High],
)

=== 4.3.3 Design Rationale

==== Cycling Track

Road BE passes through a zone where non-motorised traffic, particularly cyclists, represents a significant share of road users. The provision of a dedicated cycling track addresses the following design objectives:

- *Dust-free hardscape:* Interlocking paver blocks (M300 grade, 60 mm thick) provide a sealed, dust-free surface replacing the current exposed unpaved shoulder, directly reducing particulate generation and improving AQI.
- *Clear traffic circulation:* Physical separation of cyclists from motorised traffic reduces conflict points and improves road safety in accordance with IRC guidelines.
- *Improved aesthetics:* A well-defined paved cycling lane improves the visual quality of the road corridor.
- *Reduced maintenance:* Interlocking blocks are durable, resistant to edge cracking, and individually replaceable, reducing long-term maintenance costs compared to asphalt shoulders.
- *Better pedestrian safety:* By removing cyclists from the main carriageway, the proposal also benefits pedestrians who currently share the road edge.

==== Edge Levelling

The edge drop constitutes a structural safety hazard. Earthwork levelling and compaction of the road edge is required prior to laying the cycling track base layer. This work:

- Eliminates the sudden elevation change that causes vehicle tyre damage and loss of control.
- Provides a stable, compacted sub-base for the cycling track construction.
- Reduces the loose, dusty material currently exposed at the road edge.

=== 4.3.4 Quantity Take-off

Quantities are calculated based on field measurements of Road BE. The cycling track is assumed to be 1.5 m wide along the full length of the road. Edge levelling depth is assumed to be 150 mm, averaged over the edge drop zone.

#table(
  columns: 6,
  [\#], [Item Description], [Length (m)], [Width (m)], [Qty], [Unit],

  [1], [Cycling track – interlocking paver block 60mm thick (M300)], [620], [2], [1240], [Sqm],
  [2], [Edge levelling – earthwork, grading & compaction], [620], [1.5], [1395], [Cum],
)

=== 4.3.5 Preliminary Cost Estimate

Rates are sourced from the Schedule of Rates (SOR) 2024-25 (Without GST), R&B Department, Gandhinagar District (Office of the Executive Engineer, EE(CP) Dn.-4, Capital Project Circle, Gandhinagar).

#table(
  columns: 7,
  [\#], [Item Description], [SOR Code], [Unit], [Qty], [Rate (₹)], [Amount (₹)],

  [1],
  [Cycling track – pre-cast interlocking concrete block 60mm thick, M300 grade, with 35mm sand levelling layer (as per IS 15658:2006 & IRC: SP 63-2018)],
  [14035],
  [Sqm],
  [1240],
  [699.90],
  [8.68 Lakhs],

  [2],
  [Edge levelling – earthwork for embankment, including breaking clods, dressing with all lead and lift (from borrow pits within land width)],
  [26001A],
  [Cum],
  [1395],
  [26.16],
  [0.37 Lakhs],
)

=== 4.3.6 Construction Crews & Equipment

The following resources are proposed for the construction of Road BE improvements:

#table(
  columns: 5,
  [\#], [Activity], [Crew Required], [Equipment], [Duration (est.)],

  [1], [Edge levelling & earthwork], [1 supervisor + 4 labourers], [Motor grader (H019), plate compactor], [2–3 days],
  [2], [Sand bed preparation (35mm)], [1 supervisor + 3 labourers], [Hand tools, screeding board], [1 day],
  [3], [Interlocking block laying], [1 supervisor + 6 masons], [Rubber mallet, cutting saw, level], [3–5 days],
  [4], [Joint filling with sand & compaction], [2 labourers], [Plate compactor, brooms], [1 day],
  [5], [Quality check & finishing], [1 engineer + 1 supervisor], [Survey level, measuring tape], [0.5 day],
)

*Total estimated construction duration for Road BE:*  
7–10 working days (subject to site conditions and quantity confirmation).

== 4.4 Part ED


=== 4.4.1 Description of Existing Conditions

Road ED runs below the elevated metro line within the Randesan study area. The presence of the metro structure overhead creates distinct challenges not found on other segments. Field observations recorded the following deficiencies:

- Heavy accumulation of dust, loose material, and debris along the road corridor due to metro construction activity and exposed sandy ground beneath the metro line.
- No parking facility exists at the key junction at Point F (below the metro line), leading to haphazard on-street parking that obstructs traffic flow.
- Absence of a footpath/sidewalk between F and D forces pedestrians onto the carriageway, creating safety hazards.
- Exposed sandy soil between the sidewalk zone and the road generates significant dust, contributing adversely to local air quality (AQI).
- The underside of the metro structure produces shade and wind-tunnel effects that further disperse dust particles.

#grid(columns: 2,
column-gutter: 2em,
figure(
  image("../images/ed1.jpeg", width: 71%),
  caption: [Exposed sandy soil and dust accumulation along Road ED under the metro line]
),figure(
  image("../images/ed2.jpeg", width: 71%),
  caption: [Missing footpath and unregulated parking near Point F on Road ED]
))


#figure(
  image("../images/ed3.jpeg", width: 40%),
  caption: [Dust conditions on Road ED corridor]
)

=== 4.4.2 Proposed Elements

Four distinct improvements are proposed for Road ED, addressing dust, traffic management, pedestrian safety, and greenery:

#table(
  columns: 6,
  [\#], [Location], [Proposed Element], [Category], [SOR Code], [Priority],

  [1], [Full stretch], [Cleaning machines – mechanical road sweeping], [Dust Control], [26023B], [Medium],
  [2], [At F – below the metro junction], [Parking space at junction], [Parking], [26096C], [High],
  [3], [F to D], [Sidewalk addition], [Pedestrian Infra], [14032 / 14033], [High],
  [4], [F to D], [Grass / greenery after the sidewalk to reduce exposed sand], [Greenery], [Horticulture BOQ], [Medium],
)

=== 4.4.3 Design Rationale

==== 1. Road Cleaning Machines

The accumulation of dust and loose material along Road ED requires immediate mechanical intervention while permanent treatments are being constructed. Mechanical road sweeping (black-top surface brushing):

- Provides immediate dust suppression and AQI improvement before construction of permanent solutions.
- Removes debris deposited by metro construction and wind action beneath the elevated structure.
- Is a low-cost, rapidly deployable intervention with a rate of just ₹18.20/sqm (SOR 26023B).

==== 2. Parking Space at Point F

The junction at Point F, located directly below the metro line, is a natural convergence point for pedestrians, vehicles, and public transport users. A designated parking area at this location:

- *Dust-free hardscape:* Paved parking bays eliminate the bare-earth surface that is the primary source of dust at this junction.
- *Clear traffic circulation:* Demarcated parking prevents vehicles from blocking the carriageway, improving traffic flow.
- Parking sign boards (SOR 26096C, Micro Prismatic Type-11) provide clear regulatory guidance to users.

The shaded nature of the metro underpass makes this an attractive parking zone, increasing the likelihood of compliance.

==== 3. Sidewalk (F to D)

The F-to-D sub-segment currently has no pedestrian provision. The addition of a sidewalk with pre-cast concrete kerb stones:

- *Better pedestrian safety:* Provides a physically separated walkway, removing pedestrians from the live carriageway.
- *Reduced maintenance:* Pre-cast kerb stones (M250 grade, SOR 14033, ₹371.21/Rmt) are durable and resist vehicle over-run damage.
- *Improved aesthetics:* A defined kerb line gives the road corridor a finished, urban character appropriate to the metro corridor setting.

==== 4. Grass / Greenery Strip

After the sidewalk, the remaining zone between the footpath and the road embankment below the metro line consists of exposed sandy soil — the primary dust source in this segment. A planted grass or low-shrub strip:

- *Dust-free hardscape:* Vegetation binds the sandy soil, preventing wind-blown dust and directly reducing AQI contribution from this segment.
- *Improved aesthetics:* Green planting beneath the metro corridor softens the hard infrastructure and improves the visual quality of the approach to Randesan.
- *Reduced maintenance:* Established ground cover requires less upkeep than bare earth, which requires repeated watering and clearing.

=== 4.4.4 Quantity Take-off

Quantities are derived from field measurements. Road ED length and sub-segment lengths must be confirmed from the site survey. Yellow cells require measured field values.

#table(
  columns: 6,
  [\#], [Item Description], [Length (m)], [Width (m)], [Qty], [Unit],

  [1], [Paved parking bays at Point F – interlocking paver block 60mm (M300)], [-], [-], [428], [Sqm],
  [2], [Sidewalk addition from F to D], [400], [1.5], [600], [Sqm],
  [3], [Grass/greenery strip after sidewalk (F to D) – horticulture works], [400], [1], [400], [Sqm],
)

=== 4.4.5 Preliminary Cost Estimate

All rates are from the Schedule of Rates (SOR) 2024-25 (Without GST), R&B Department, Gandhinagar District – Office of the Executive Engineer, EE(CP) Dn.-4, Capital Project Circle, Gandhinagar.

#table(
  columns: 7,
  [\#], [Item Description], [SOR Code], [Unit], [Qty], [Rate (₹)], [Amount (₹)],

  [1],
  [Paved parking at Point F – pre-cast interlocking concrete block 60mm thick, M300 grade, with 35mm sand layer (IS 15658:2006 & IRC: SP 63-2018)],
  [14035],
  [Sqm],
  [428],
  [699.90],
  [2.98 Lakhs],

  [2],
  [Sidewalk addition from F to D],
  [14033],
  [Rmt],
  [600],
  [393.59],
  [1.46 Lakhs],

  [3],
  [Grass/greenery planting strip after sidewalk (F to D) – as per approved horticulture specification],
  [Hort. BOQ],
  [Sqm],
  [400],
  [200],
  [0.80 Lakhs],
)

=== 4.4.6 Construction Crews & Equipment

The following resources are proposed for the construction of Road ED improvements, sequenced to minimise disruption to traffic and metro operations:

#table(
  columns: 5,
  [\#], [Activity], [Crew Required], [Equipment], [Duration (est.)],

  [1], [Mechanical road sweeping (full ED)], [1 operator + 2 labourers], [Road sweeping machine, brooms, tipper], [1–2 days],
  [2], [Parking bay earthwork & levelling at F], [1 supervisor + 4 labourers], [Motor grader (H019), plate compactor], [1–2 days],
  [3], [Sand bed + interlocking block laying (parking)], [1 supervisor + 6 masons], [Rubber mallet, cutting saw, screeding board], [2–3 days],
  [4], [Parking sign board installation], [1 supervisor + 2 labourers], [Drilling machine, concrete mixer (1:2:4 footing)], [0.5 day],
  [5], [Kerb stone laying (F to D)], [1 supervisor + 4 masons], [Concrete mixer, levels, string lines], [2–4 days],
  [6], [Grass/greenery planting strip], [1 horticulturist + 4 labourers], [Hand tools, watering equipment], [2–3 days],
  [7], [Quality inspection & snagging], [1 engineer + 1 supervisor], [Survey level, measuring tape], [0.5 day],
)

*Total estimated construction duration for Road ED:*  
10–15 working days (subject to site conditions, quantity confirmation, and coordination with the metro authority).

== 4.5 Road AB - Mixed-Use Corridor Upgrade

=== 4.5.1 Description of Existing Conditions

Road AB is a mixed-use corridor within the Randesan study area serving both
residential and commercial traffic. Field observations identified the following
deficiencies:

- No continuous paved sidewalk, forcing pedestrians onto the carriageway.
- Unpaved road shoulders generating significant dust and affecting local AQI.
- Zebra crossings absent or severely degraded at all junctions.
- Manhole and sewer covers deteriorated or missing, creating safety hazards.
- An unpaved parking area between T1 junction and end point B generating dust under vehicular traffic.

#figure(
  image("../images/ab1.jpeg", width: 60%),
  caption: [Missing sidewalk on Road AB]
)

#figure(
  image("../images/ab2.jpeg", width: 60%),
  caption: [Unpaved parking bay (T1 to B), Road AB]
)

#figure(
  image("../images/ab3.jpeg", width: 39%),
  caption: [Unpaved shoulder and dust on Road AB]
)


=== 4.5.2 Proposed Elements


#table(
    columns: (auto, 2.7fr, 1fr, 1fr, 1fr),
    align: (center, left, left, center, center),
    [\#], [Proposed Element], [Category], [SOR Code], [Priority],

    [1], [Zebra crossings at all junctions],              [Road Markings],    [26161],  [High],
    [2], [Continuous sidewalk (full stretch)],            [Pedestrian Infra], [14032],  [High],
    [3], [Bushes after the sidewalk],                     [Greenery],         [Hort.],  [Medium],
    [4], [Dust reduction treatment (sidewalk–road gap)],  [Dust Control],     [26149],  [Medium],
    [5], [Coverings for manhole/sewer openings],          [Infrastructure],   [23039],  [High],
    [6], [Earthwork for parking bay (T1 to B)],           [Parking],          [26001A], [Medium],
    [7], [Interlocking brick paving – parking bay],       [Parking],          [14035],  [Medium],
  )



=== 4.5.3 Design Rationale

==== Continuous Sidewalk

A pre-cast kerb-stone footpath (SOR 14032, M200 grade, 30×30×15 cm) replaces
the bare soil shoulder, eliminating the primary source of fugitive dust, separating
pedestrians from vehicular traffic, and improving corridor aesthetics.

==== Zebra Crossings

Hot-applied thermoplastic markings (SOR 26161, 2.5 mm thick with glass beads)
provide durable, highly visible pedestrian crossings at all junctions.
Thermoplastic is preferred over paint for its superior durability under
Gujarat's temperature extremes.

==== Dust Reduction Treatment

Water-soluble silane nanotechnology spray (SOR 26149, 1.5 lit/sqm, applied
4 times) on the unpaved shoulder gap binds surface particles and prevents
wind-driven dust uplift.

==== Manhole / Sewer Coverings

Cast-iron covers (SOR 23039, 0.60 m × 0.45 m, weight ≥ 35 kg) for all
identified uncovered manholes (3 nos. along Road AB).

==== Parking Bay (T1 to B)

The unpaved parking area is treated with earthwork levelling/compaction
(SOR 26001A, depth 100 mm) followed by interlocking pre-cast concrete blocks,
M300 grade, 60 mm thick (SOR 14035). Interlocking pavers tolerate seasonal
ground movement, allow water percolation, and are individually replaceable.

==== Greenery (Bushes)

Low-maintenance bushes after the sidewalk suppress dust and improve aesthetics.
Priced at ₹200/sqm from the horticulture BOQ.


=== 4.5.4 Quantity Take-Off

#table(
    columns: (auto, 1.4fr, 0.4fr, 0.4fr, 0.3fr, 0.3fr),
    align: (center, left, right, right, right, center),

    [\#], [Item Description], [Length (m)], [Width (m)], [Qty], [Unit],

    [1], [Zebra crossings (thermoplastic, all junctions)], [—],   [—],  [237],  [Sqm],
    [2], [Continuous sidewalk (kerb-stone, full stretch)], [736], [1.5], [1104], [Sqm],
    [3], [Bushes after sidewalk (both sides)],             [649.3], [0.75], [487], [Sqm],
    [4], [Dust reduction – silane treatment],              [372], [1.0], [372], [Sqm],
    [5], [Manhole/sewer CI covers],                        [—], [—], [3], [Each],
    [6], [Earthwork – parking bay (T1–B), depth 100 mm],   [—], [—], [22.9], [Cum],
    [7], [Interlocking brick – parking bay (T1–B)],        [—], [—], [229], [Sqm],
  )


=== 4.5.5 Preliminary Cost Estimate

Rates sourced from SOR 2024–25 (Without GST), R&B Department, Gandhinagar District.

#table(
    columns: (auto, 1fr, 0.4fr, 0.3fr, 0.3fr, 0.3fr, 0.6fr),
    align: (center, left, center, center, right, right, right),

    [\#], [Item Description], [SOR Code], [Unit], [Qty], [Rate (₹)], [Amount (₹ Lakhs)],

    [1], [Zebra crossings – thermoplastic, 2.5 mm with glass beads], [26161],  [Sqm],  [237],   [364.08], [0.86],
    [2], [Continuous sidewalk – pre-cast kerb-stone M200],           [14032],  [Sqm],  [1104], [393.59], [4.34],
    [3], [Bushes after sidewalk (horticulture BOQ)],                  [Hort.],  [Sqm],  [487],   [200], [0.97],
    [4], [Dust reduction – silane nanotechnology spray],             [26149],  [Sqm],  [372],   [22.65],  [0.08],
    [5], [Manhole/sewer CI covers],                                  [23039],  [Each], [3],     [948.68], [0.03],
    [6], [Earthwork – parking bay, grading & compaction],            [26001A], [Cum],  [22.9],  [26.16],  [0.006],
    [7], [Interlocking brick – parking bay, M300, 60 mm thick],      [14035],  [Sqm],  [229],   [699.90], [1.60],
    [], [*Total Estimated Cost – Road AB*], [], [], [], [], [*7.90*],
  )

_Note: GST is not included. Horticulture items to be confirmed during detailed design._


=== 4.5.6 Construction Crews & Equipment

#table(
    columns: (auto, 1fr, 1fr, 1.3fr, 0.8fr),
    align: (center, left, left, left, center),

    [\#], [Activity], [Crew Required], [Equipment], [Duration (est.)],

    [1], [Silane dust treatment],      [1 supervisor + 2 labourers], [Pressure spray unit, PPE],                    [1 day],
    [2], [Manhole cover fixing],       [1 mason + 1 labourer],       [Hand tools, CI cover frames],                 [0.5 day],
    [3], [Kerb-stone sidewalk laying], [1 supervisor + 6 masons],    [Concrete mixer, rubber mallet, level],        [5–7 days],
    [4], [Thermoplastic road marking], [1 supervisor + 4 labourers], [Thermoplastic applicator, pre-heating unit],  [2 days],
    [5], [Earthwork – parking bay],    [1 supervisor + 4 labourers], [Motor grader (H019), plate compactor],        [1–2 days],
    [6], [Interlocking block paving],  [1 supervisor + 6 masons],    [Rubber mallet, cutting saw, plate compactor], [3–4 days],
    [7], [Planting bushes/greenery],   [Horticulture crew (4 nos.)], [Hand tools, watering equipment],              [2 days],
    [8], [Quality check & finishing],  [1 engineer + 1 supervisor],  [Survey level, measuring tape],                [0.5 day],
  )

*Total estimated construction duration for Road AB: 15–19 working days.*




== 4.6 Road BC – Commercial Parking, Sidewalk & Greenery


=== 4.6.1 Description of Existing Conditions

Road BC is a dual-character road within the Randesan study area. The first half
(B to BC/2) is a commercial zone with shops and high pedestrian–vehicle conflict.
The second half (BC/2 to C) is a quieter residential zone. Key deficiencies:

- *Commercial section (B to BC/2):* No designated parking. Vehicles park haphazardly
  on the unpaved shoulder, generating dust and blocking pedestrian movement.

- *Residential section (BC/2 to C):* No paved sidewalk. Pedestrians are forced onto
  the carriageway. Road edge is bare soil, contributing to dust.

- *Entire stretch:* No greenery or soft landscaping present.

#figure(
  image("../images/bc1.jpeg", width: 60%),
  caption: [Unpaved Shoulder and Missing Sidewalk, Road BC ]
)

#figure(
  image("../images/bc2.jpeg", width: 60%),
  caption: [Unpaved Parking Bay, Road BC]
)

=== 4.6.2 Proposed Elements

#table(
  columns: (auto, 1.4fr, 0.5fr, 0.4fr, 0.4fr),
  align: (center, left, left, center, center),

    [\#], [Proposed Element], [Category], [SOR Code], [Priority],

    [1], [Sidewalk provision – residential area (BC/2 to C)],              [Pedestrian Infra], [14032],  [High],
    [2], [Grass / greenery (BC/2 to C, residential section)],               [Greenery],         [Hort.],  [Medium],
    [3], [Earthwork for parking bay – commercial area (B to BC/2)],         [Parking],          [26001A], [High],
    [4], [Interlocking brick – parking bay, commercial area (both sides)],  [Parking],          [14035],  [High],
  )


=== 4.6.3 Design Rationale

==== Parking Bay – Commercial Section (B to BC/2)

Uncontrolled parking is the primary cause of congestion and dust on Road BC.
Earthwork levelling/compaction (SOR 26001A, depth 100 mm) followed by interlocking
pre-cast concrete blocks, M300 grade, 60 mm thick (SOR 14035), on both sides creates
a designated, dust-free parking surface that is permeable at joints, visually distinct
from the carriageway, and durable under heavy vehicle loads.

==== Sidewalk – Residential Section (BC/2 to C)

A continuous pre-cast kerb-stone sidewalk (SOR 14032, M200 grade, 30×30×15 cm,
1.5 m wide) separates pedestrians from traffic and is the highest priority element
for the residential section.

==== Grass / Greenery – Residential Section (BC/2 to C)

A 0.75 m wide soft landscaping strip between the sidewalk and the building/fence
line suppresses wind-driven dust, improves street aesthetics, and reduces the heat
island effect. Priced at ₹200/sqm from the horticulture BOQ.


=== 4.6.4 Quantity Take-Off

#table(
    columns: (auto, 1.6fr, 0.4fr, 0.4fr, 0.3fr, 0.3fr),
    align: (center, left, right, right, right, center),

    [\#], [Item Description], [Length (m)], [Width (m)], [Qty], [Unit],

    [1], [Sidewalk – kerb-stone, residential section (BC/2 to C)],            [2200], [1.5],  [3300], [Sqm],
    [2], [Grass/greenery strip – residential section (BC/2 to C)],            [1933], [0.75], [1450], [Sqm],
    [3], [Earthwork – parking bay, commercial section, depth 100 mm],         [—], [—], [65.2], [Cum],
    [4], [Interlocking brick – parking bay, commercial section (both sides)], [—], [—], [652], [Sqm],
  )


=== 4.6.5 Preliminary Cost Estimate

Rates sourced from SOR 2024–25 (Without GST), R&B Department, Gandhinagar District.

#table(
  columns: (auto, 1.4fr, 0.4fr, 0.4fr, 0.4fr, 0.4fr, 0.4fr),
  align: (center, left, center, center, right, right, right),

    [\#], [Item Description], [SOR Code], [Unit], [Qty], [Rate (₹)], [Amount (₹ Lakhs)],

    [1], [Sidewalk – pre-cast kerb-stone M200],          [14032],  [Sqm], [3300], [393.59], [12.99],
    [2], [Grass / greenery (horticulture BOQ)],          [Hort.],  [Sqm], [1450], [200],    [2.90],
    [3], [Earthwork – parking bay, grading & compaction],[26001A], [Cum], [65.2], [26.16],  [0.02],
    [4], [Interlocking brick – parking bay, M300],       [14035],  [Sqm], [652],  [699.90], [4.56],
    [], [*Total Estimated Cost – Road BC*], [], [], [], [], [*20.47*],
  )

=== 4.6.6 Construction Crews & Equipment

#table(
    columns: (auto, 1fr, 1.2fr, 1.3fr, 0.7fr),
    align: (center, left, left, left, center),

    [\#], [Activity], [Crew Required], [Equipment], [Duration (est.)],

    [1], [Earthwork – parking bay],     [1 supervisor + 4 labourers], [Motor grader (H019), plate compactor],        [2–3 days],
    [2], [Interlocking block – parking],[1 supervisor + 6 masons],    [Rubber mallet, cutting saw, plate compactor],[4–5 days],
    [3], [Kerb-stone sidewalk laying],  [1 supervisor + 6 masons],    [Concrete mixer, rubber mallet, auto level],  [8–10 days],
    [4], [Grass/shrub planting],        [Horticulture crew (4 nos.)], [Hand tools, watering equipment],             [2 days],
    [5], [Quality check & finishing],   [1 engineer + 1 supervisor],  [Survey level, measuring tape],               [0.5 day],
  )

*Total estimated construction duration for Road BC: 18–22 working days.*


== 4.7 Zone HIJK


=== 4.7.1 Proposed Infrastructure Elements

To improve mobility, environmental quality, and road-edge utilization, the following infrastructure elements are proposed along the outer residential loop:

1. *Dedicated Cycling Track (Outer Side of the Road)*  
   A continuous cycling track is proposed along the *outer edge of the road* to encourage safe and accessible cycling within the residential area.

2. *Grass Strip (Inner Side of the Road)*  
   A *landscaped grass strip* is proposed along the inner edge of the road to stabilize exposed soil surfaces and reduce dust generation.

#table(
  columns: 7,
  [Segment / Location], [Element Required], [Category], [SOR Code], [Unit], [Rate (₹)], [Priority],

  [HIJK full loop], [*Cycling track (full HIJK loop – residential)*], [Cycling Infra], [14035], [Sqm], [699.90], [*High*],
  [HIJK full loop], [*Grass/greenery to reduce exposed sand*], [Greenery], [—], [—], [Horticulture BOQ], [*Medium*],
)

#figure(
  image("../images/hijk1.jpeg", width: 50%),
  caption: [Proposed Cycle Lane]
)

#figure(
  image("../images/EG-HIJK.jpeg", width: 60%),
  caption: [Proposed Cycle Lane]
)

=== 4.7.2 Design Rationale

The design proposal is based on the following considerations:

==== 1. Promotion of Sustainable Mobility

The dedicated cycling track supports *non-motorized transport*, providing residents with a safe and comfortable cycling corridor around the residential loop.

==== 2. Dust Reduction Strategy

The introduction of *grass cover on the inner side of the road stabilizes the exposed soil*, reducing wind-driven dust and improving environmental quality.

==== 3. Efficient Use of Available Roadside Space

Currently unused roadside shoulders are transformed into *functional and aesthetically improved infrastructure*.

==== 4. Improved Streetscape and Environmental Quality

The combination of cycling infrastructure and greenery enhances the *visual appeal and usability of the residential street environment*.

==== 4.7.3 Proposed Layout Concept

The typical layout of the proposed road section includes:

- Existing vehicular carriageway
- *2 m wide cycling track along the outer edge*
- *2.5 m wide grass strip along the inner side*

==== 4.7.4 Quantity Take-Off

Based on the design dimensions and total length of the residential loop, the quantities of proposed elements are calculated as follows:

#table(
  columns: 5,
  [Element], [Category], [Length (m)], [Width (m)], [Area (sqm)],

  [Cycling Track (HIJK Loop)], [Cycling Infrastructure], [1176], [2.0], [2352],
  [Grass Strip (Inner Road Edge)], [Greenery], [1156], [2.5], [2890],
)

==== 4.7.5 Cost Estimate (Based on SOR 2024–25)

The cost estimation for the proposed works has been prepared using the *Schedule of Rates (SOR) 2024–25*.

#table(
  columns: 6,
  [Element], [Category], [Area (sqm)], [Rate (₹/sqm)], [Cost (₹)], [Cost (Lakhs)],

  [Cycling Track (HIJK Loop – Residential)], [Cycling Infrastructure], [2352], [699.90], [16,46,165], [16.46],
  [Grass (Inner Side of Roads)], [Greenery], [2890], [200], [5,78,000], [5.78],
  [*Total Estimated Cost*], [], [], [], [*22,24,165*], [*22.24*],
)

The proposed intervention for the HIJK loop results in a total estimated construction cost of approximately *₹22.24 lakhs*, covering cycling infrastructure and landscaping works.


== 4.8 FG – Construction Activity Corridor

=== 4.8.1 Existing Site Conditions

This road segment is currently surrounded by *active construction projects on both sides*, primarily involving foundation excavation and structural works. As a result, large quantities of *loose soil, sand, and construction debris* are present along the roadside.

Field observations indicate that:

- The entire stretch experiences *significant dust accumulation*
- Loose soil from construction sites spills onto the roadway
- Movement of construction vehicles further *agitates and spreads dust*
- Pedestrian movement becomes difficult due to the *sand-covered road edges*
- Temporary stockpiles of soil and construction materials are located close to the road boundary

These conditions create a *desert-like walking environment*, reducing pedestrian comfort and causing environmental concerns such as *airborne particulate matter*.

#figure(
  image("../images/hijk2.jpeg"),
  caption: [FG construction corridor]
)

=== 4.8.2 Key Issue Identified

The primary source of dust generation in this zone is *ongoing construction activity*, rather than the absence of infrastructure or poor road design. Therefore, long-term infrastructure solutions such as cycling tracks or landscaping may not effectively address the immediate issue.

Instead, *temporary construction management measures* are required to control dust and maintain road usability.

#table(
  columns: 7,
  [Segment / Location], [Element Required], [Category], [SOR Code], [Unit], [Rate (₹)], [Priority],

  [Full stretch], [*Construction retainers / hoardings*], [Safety], [—], [—], [Contractor BOQ], [*High*],
)

=== 4.8.3 Recommended Construction Management Measures

To reduce dust generation and improve site conditions, the following measures are recommended for implementation by the respective construction project teams:

=== 1. Temporary Site Barricading / Retaining Panels

Construction sites should install *temporary barricades or retaining panels along the road boundary* to prevent loose soil from spilling onto the roadway.

=== 2. Covered Soil Stockpiles

Excavated soil and sand stockpiles should be *covered with tarpaulin sheets or geotextile covers* to prevent wind-blown dust.

=== 3. Regular Water Sprinkling

Periodic *water sprinkling along the road and exposed soil areas* should be conducted to suppress dust generation during construction activities.

=== 4. Wheel Washing for Construction Vehicles

Construction vehicles exiting the site should pass through *temporary wheel washing stations* to prevent soil and debris from being transported onto the road surface.

=== 5. Temporary Surface Stabilization

Where feasible, *temporary gravel or compacted surface layers* may be placed along the road edge to stabilize loose soil until construction activities are completed.

=== 4.8.4 Implementation Responsibility

The responsibility for implementing these mitigation measures lies primarily with the *respective construction contractors and project management teams*. Coordination with local authorities may also be required to ensure compliance with environmental and safety standards.

These measures are *temporary interventions intended to minimize environmental impact and maintain safe road conditions during the construction phase*.





