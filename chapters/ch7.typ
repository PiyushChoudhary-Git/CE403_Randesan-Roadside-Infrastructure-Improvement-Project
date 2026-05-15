// ============================================================================
// CHAPTER 7: PROJECT SCHEDULE — BAR CHART
// ============================================================================
#pagebreak()
= 7. Project Schedule — Bar Chart

== 7.1 Project Timeline Overview

*Total Project Duration:* 26 weeks (~6 months) \
*Workforce:* 60 persons \
*Total Estimated Person-Days:* ~7,158 PD \
*Workforce Utilization:* ~76.5%

The schedule achieves significant compression compared to a sequential (zone-by-zone) approach by running up to three zone fronts in parallel during Phases 2 and 3.

== 7.2 Construction Bar Chart (Gantt Chart)


The bar chart shows all activities colour-coded by zone. Each bar is annotated with the assigned crew size (workers) and total person-days for that activity.

*Reading the chart:*
- Horizontal axis = Project week (1–26)
- Each bar = One construction activity
- Bar colour = Zone / phase
- Annotation inside bar: "[crew size]w | [person-days] PD"

#rotate(90deg, reflow: true)[
#figure(
  image("../images/gantt_chart.png", width: 96%),
  caption: [Project Gantt Chart — 26-week Construction Schedule with Parallel Zone Execution]
)]

== 7.3 Detailed Activity Timeline

#figure(table(
  columns: (0.4fr, 2.5fr, 0.5fr, 0.65fr, 0.6fr, 0.7fr, 0.4fr),
  align: (center, left, center, center, center, center, right),
  [*\#*], [*Activity*], [*Zone*], [*Start Wk*], [*End Wk*], [*Workers*], [*PD*],

  [1], [Site Mobilization & Preparation], [All], [1], [2], [60], [720],

  table.hline(),
  [], [*--- Phase 2: Batch 1 (Weeks 3–9) ---*], [], [], [], [], [],

  [2], [R1: Sidestones & Earthwork], [AJ-R1], [3], [4.5], [22], [198],
  [3], [R1: Driveway Foundation & Asphalt], [AJ-R1], [4.5], [6], [22], [198],
  [4], [R1: Parking Pavers & Drainage], [AJ-R1], [6], [8], [22], [264],
  [5], [R1: Amenities, Stalls & Finishing], [AJ-R1], [8], [9.5], [22], [198],

  [6], [AB: Sidewalk, Parking & Infrastructure], [AB], [3], [6], [18], [324],
  [7], [AB: Road Markings & Greenery], [AB], [6], [7], [18], [108],

  [8], [BE: Edge Levelling & Earthwork], [BE], [3], [5], [20], [240],
  [9], [BE: Cycling Track Paver Laying], [BE], [5], [7.5], [20], [300],

  [10], [ED: Parking, Sidewalk & Greenery], [ED], [7.5], [9.5], [18], [216],

  table.hline(),
  [], [*--- Phase 3: Batch 2 (Weeks 10–17) ---*], [], [], [], [], [],

  [11], [R2: Sidestones & Earthwork], [AJ-R2], [10], [11.5], [22], [198],
  [12], [R2: Driveway Foundation & Asphalt], [AJ-R2], [11.5], [13], [22], [198],
  [13], [R2: Parking Pavers & Drainage], [AJ-R2], [13], [15], [22], [264],
  [14], [R2: Amenities & Finishing], [AJ-R2], [15], [17], [22], [264],

  [15], [BC: Earthwork & Parking Pavers], [BC], [10], [12], [20], [240],
  [16], [BC: Sidewalk Construction], [BC], [12], [16], [20], [480],
  [17], [BC: Greenery & Finishing], [BC], [16], [17], [20], [120],

  [18], [HIJK: Cycling Track Pavers], [HIJK], [10], [14], [18], [432],
  [19], [HIJK: Grass Strip & Finishing], [HIJK], [14], [16], [18], [216],

  [20], [Part B: Maintenance & Vegetation], [AJ-B], [16], [17.5], [15], [135],

  table.hline(),
  [], [*-- Phase 4: R3 + Finishing (Weeks 18–25) --*], [], [], [], [], [],

  [21], [R3: Sidestones & Earthwork], [AJ-R3], [18], [20], [35], [420],
  [22], [R3: Driveway Foundation & Asphalt], [AJ-R3], [20], [21.5], [35], [315],
  [23], [R3: Parking Pavers & Drainage], [AJ-R3], [21.5], [23.5], [35], [420],
  [24], [R3: Amenities & Finishing], [AJ-R3], [23.5], [25], [35], [315],

  [25], [Landscaping Touch-ups (all zones)], [All], [18], [21], [15], [270],
  [26], [Punch List & Rectification], [All], [21], [24], [15], [270],

  table.hline(),
  [], [*--- Phase 5: Handover (Weeks 25–26) ---*], [], [], [], [], [],
  [27], [Final Inspection & Handover], [All], [25], [26], [10], [60],

  table.hline(),
  [], [*TOTAL*], [], [], [], [], [*~7,158*],
), caption: [Entire Project Activity Timeline])


== 7.4 Critical Path & Milestones

*Critical Path:* \
Mobilization → R1 (Crew Alpha, Wk 3–9) → R2 (Crew Alpha, Wk 10–17) → R3 (Main Force, Wk 18–25) → Handover (Wk 25–26)

The critical path runs through the Zone AJ subsections (R1 → R2 → R3) because they are executed *sequentially* by the same primary crew, and the asphalt paver / roller equipment moves between them. A delay in any R-subsection directly delays the project completion date.

Zones AB, BE, ED, BC, HIJK, and Part B are *non-critical* — they have float because they are executed in parallel on secondary crews. However, a delay in BC sidewalk work (the largest paving task at 3,300 m²) could threaten the Phase 3 deadline if it extends beyond Week 17.

=== Major Milestones

#figure(table(
  columns: (0.35fr, 1fr, 2fr),
  align: (center, left, left),
  [*Week*], [*Milestone*], [*Significance*],

  [2], [Site Mobilization Complete], [All crews inducted; materials for Lot 1 delivered; traffic diversions active],
  [7], [Zone AB Complete], [First zone fully handed over; sidewalk and parking operational],
  [8], [Zone BE Complete], [Cycling track operational along Road BE],
  [9.5], [Zone AJ R1 Complete & Zone ED Complete], [R1 parking + amenities open; ED sidewalk and parking open],
  [17], [Zone AJ R2, BC, HIJK Complete], [All Phase 3 zones handed over; R2 parking + amenities open; BC sidewalk and parking operational; HIJK cycling track + grass strip complete],
  [17.5], [Zone AJ Part B Complete], [Maintenance corridor fully upgraded],
  [25], [Zone AJ R3 Complete], [Largest sub-section finished; all construction activities done],
  [26], [Final Handover & Project Completion], [All zones inspected, defects rectified, as-built documents submitted, formal handover],
), caption: [Major Project Milestones])


== 7.5 Resource Histogram

#figure(
  image("../images/resource_histogram.png", width: 110%),
  caption: [Weekly Manpower Deployment Histogram — 60-worker workforce]
)

The histogram shows the number of workers deployed each week. Key observations:

- *Weeks 1–2 (Mobilization):* Full 60-person workforce engaged in site setup and preparation
- *Weeks 3–9 (Phase 2):* Peak deployment of ~60 workers across three parallel fronts (R1 + AB/ED + BE)
- *Weeks 10–17 (Phase 3):* Sustained ~60 workers on three fronts (R2 + BC + HIJK/Part B)
- *Weeks 18–24 (Phase 4):* ~60 workers — 45 on R3 + 15 on finishing/punch list
- *Weeks 25–26 (Phase 5):* Scaled down to ~10 for inspection and handover

The workforce utilization of ~76.5% is efficient for a multi-zone civil construction project; the ~24% slack accommodates equipment movement between zones, material delivery lead times, weather contingency, and minor rework.

== 7.6 Person-Days Summary by Zone

#figure(
  image("../images/person_days_chart.png", width: 110%),
  caption: [Person-Days Distribution by Zone — Total ~7,158 PD]
)

Zone AJ (R1 + R2 + R3 + Part B) accounts for approximately 53% of the total labour effort, consistent with its share of the project cost (~60% of ₹176.47 Lakhs). Zone BC is the second-largest labour consumer at ~12.8%, driven primarily by the 3,300 m² sidewalk scope.