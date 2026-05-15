# Gandhinagar Roads Improvement Project

Engineering enhancement study and technical proposal for roadside infrastructure improvements in Randesan, Gandhinagar, Gujarat. The report is authored in [Typst](https://typst.app/) and compiles into a polished engineering PDF with maps, field observations, zone-wise proposals, cost estimates, and a construction schedule.

[View compiled report](main.pdf)

![Study area map](images/main_map.png)

## Project Snapshot

| Metric | Value |
|---|---:|
| Study location | Randesan, Gandhinagar, Gujarat |
| Study corridor length | ~6.1 km |
| Gross study area | ~1.6 km² |
| Study perimeter | ~5,000 m |
| Proposed project cost | ₹1,76,47,000 excluding GST |
| Construction duration | 26 weeks, approximately 6 months |
| Workforce assumption | 60 workers |
| Estimated labour effort | ~7,158 person-days |
| Planned workforce utilization | ~76.5% |
| Main output | 60-page PDF report |
| Report organization | Abstract + 9 chapters |
| Visual assets | 34 image/drawing assets + 3 chart scripts |

## What This Project Covers

The project studies typical urban roadside problems in Randesan and proposes practical civil engineering interventions that can be replicated across similar Gandhinagar corridors.

Key issues identified:

- Unpaved dusty shoulders and barren roadside land
- Missing or discontinuous sidewalks
- Informal parking on open ground
- Poor road-edge definition and pedestrian safety risks
- Limited landscaping, public seating, vendor space, and community amenities
- Drainage and construction-dust management gaps

Proposed interventions:

- Permeable interlocking pavers and hardscape treatment for dust reduction
- Organized parking bays and internal circulation
- Continuous sidewalks, sidestones, zebra crossings, and safer pedestrian paths
- Cycling tracks, grass strips, shrubs, and tree-preservation measures
- Drainage channels, inlet grates, shoulder cleaning, and minor repair works
- Vendor stalls, benches, shade structures, cycle parking, and public washroom provision

## Visual Highlights

### Zone Index

![Zone index map](images/zone_refered.png)

### Construction Schedule

![Gantt chart](images/gantt_chart.png)

### Manpower Planning

![Resource histogram](images/resource_histogram.png)

![Person-days by zone](images/person_days_chart.png)

## Cost Summary

| Zone / Package | Scope | Estimated Cost |
|---|---|---:|
| Zone AJ | R1, R2, R3, and Part B upgrades | ₹1,05,08,000 |
| Zone BE | Cycling track and edge levelling | ₹9,05,000 |
| Zone ED | Parking, sidewalk, and greenery | ₹5,24,000 |
| Zone AB | Sidewalk, parking bay, and road markings | ₹7,90,000 |
| Zone BC | Commercial parking, sidewalk, and greenery | ₹20,47,000 |
| Zone HIJK | Cycling track and grass strip | ₹22,24,000 |
| Contingency | 10% on BE, ED, AB, BC, HIJK | ₹6,49,000 |
| **Grand Total** | Excluding GST | **₹1,76,47,000** |

Major cost categories:

| Category | Approx. Cost | Share |
|---|---:|---:|
| Hardscape paving and cycling infrastructure | ~₹83 lakh | ~47% |
| Pedestrian infrastructure | ~₹23 lakh | ~13% |
| Community amenities and public facilities | ~₹30 lakh | ~17% |
| Greenery, landscaping, and dust suppression | ~₹12 lakh | ~7% |
| Drainage infrastructure | ~₹10 lakh | ~6% |
| Contingency | ~₹16 lakh | ~9% |

## Construction Plan

The report models construction from a contractor's perspective using a 60-person workforce over 26 weeks.

| Phase | Weeks | Main Work |
|---|---:|---|
| Phase 1 | 1-2 | Mobilization, survey, safety setup, traffic diversion, material procurement |
| Phase 2 | 3-9 | Parallel work on AJ-R1, AB, BE, and ED |
| Phase 3 | 10-17 | Parallel work on AJ-R2, BC, HIJK, and AJ Part B |
| Phase 4 | 18-25 | AJ-R3 construction with all-zone finishing and punch-list work |
| Phase 5 | 25-26 | Final inspection, handover, and as-built documentation |

Critical path:

```text
Mobilization -> AJ-R1 -> AJ-R2 -> AJ-R3 -> Final Handover
```

## Build Instructions

Install Typst, then compile:

```bash
typst compile main.typ main.pdf
```

The project imports the local report template from `template.typ` and includes chapter files from `chapters/`.

## Repository Structure

```text
.
├── main.typ                 # Main Typst entry point; imports template and chapters
├── template.typ             # Reusable report template: cover, layout, typography, TOC/LOF/LOT
├── main.pdf                 # Compiled report output
├── chapters/
│   ├── ch1.typ              # Project background and objectives
│   ├── ch2.typ              # Study area and zone divisions
│   ├── ch3.typ              # Field survey and problem identification
│   ├── ch4.typ              # Engineering proposals by zone
│   ├── ch5.typ              # Consolidated cost summary
│   ├── ch6.typ              # Construction plan
│   ├── ch7.typ              # Project schedule and resource charts
│   ├── ch8.typ              # Reflection and policy recommendations
│   └── ch9.typ              # References
└── images/
    ├── *.jpg, *.jpeg, *.png # Site photos, maps, diagrams, and generated charts
    ├── *.pdf                # Plan-view drawings used in the report
    └── charts/
        └── *.py             # Scripts used to generate planning and allocation charts
```
