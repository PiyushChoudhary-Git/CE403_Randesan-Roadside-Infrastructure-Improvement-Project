// #import "@preview/table:0.0.8": table, cellx
#import "@preview/colorful-boxes:1.1.0": *
#import "template.typ": report

// ── Apply the report template ─────────────────────────────────────────────────
// All page layout, typography, and heading styles are defined in template.typ.
// Edit the parameters here to customise the cover page.
#show: report.with(
  title:          "Gandinagar Roads Project",
  subtitle:       "Engineering Enhancement Study & Technical Proposal",
  logo:           image("images/iitgn_logo.png", width: 40%),
  course-code:    "CE403",
  course-title:   "Construction Technology and Management",
  academic-year:  "2025–26",
  group-members: (
    "Piyush Choudhary — 23110247",
    "Shivansh Shukla — 23110303",
    "Uday Maheshwari — 23110343",
    "Yashvardhan Soni — 23110368",
  ),
  study-area:    "Randesan, Gandhinagar, Gujarat, India",
  // submitted-to:  "Amarjit Singh",
  date:          datetime.today().display("[month repr:long] [day], [year]"),
  show-lof:      true,
  show-lot:      true,
)


// ── Draft-highlighting helpers ────────────────────────────────────────────────
// Yellow  = placeholder text that still needs to be filled in
// Green   = data / measured values
// Pink    = calculated values
#let highlight_placeholder(content) = highlight(fill: rgb("#FFFF00"), content)
#let highlight_data(content)        = highlight(fill: rgb("#90EE90"), content)
#let highlight_calc(content)        = highlight(fill: rgb("#FFB6C1"), content)

// ============================================================================
// ABSTRACT / EXECUTIVE SUMMARY
// ============================================================================
= Abstract / Executive Summary

The Randesan area in Gandhinagar presents a significant opportunity for infrastructure improvement and urban renewal. This study focuses on systematic enhancement of approximately 6 km meters of roadside area through dust mitigation, pedestrian safety improvement, and urban aesthetic enhancement.

== Study Overview

*Location:* Randesan Ward, Gandhinagar Municipality, Gujarat State \
*Total Study Area:* \~1.6 km² (Perimeter: \~5,000 m) 

== Key Problems Identified

- Missing or inadequate sidestones along road edges
- Barren, undeveloped land used informally for parking
- Significant dust generation due to unpaved surfaces
- Lack of pedestrian safety features and organized circulation
- Insufficient amenities for community use
- Poor drainage infrastructure

== Proposed Solutions

- *Comprehensive hardscape paving* using permeable materials to reduce dust and allow water infiltration
- *Organized parking areas* replacing informal parking on open land
- *Pedestrian circulation* with clear sidewalks and traffic delineation
- *Community amenities* including vendor stalls, seating areas, and other facilities
- *Tree preservation and landscaping* for environmental and aesthetic improvement
- *Drainage channels* along road shoulders to prevent waterlogging

== Total Estimated Project Cost

* ₹ 1,76,47,000 (excluding GST)* \
Source: SOR 2024-25, Roads & Buildings Department, Gandhinagar

== Expected Benefits

- Reduction in airborne dust and improvement in local Air Quality Index (AQI)
- Enhanced pedestrian safety and organized traffic circulation
- Improved aesthetic appeal and tourist/livability potential
- Better community spaces and commercial opportunity through vendor stalls
- Reduced maintenance burden through permeable paving technology





#include "chapters/ch1.typ"
#include "chapters/ch2.typ"
#include "chapters/ch3.typ"
#include "chapters/ch4.typ"
#include "chapters/ch5.typ"
#include "chapters/ch6.typ"
#include "chapters/ch7.typ"
#include "chapters/ch8.typ"
#include "chapters/ch9.typ"


