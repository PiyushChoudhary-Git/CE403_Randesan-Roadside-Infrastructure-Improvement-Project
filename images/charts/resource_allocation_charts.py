"""
Construction Project Gantt Chart & Resource Histogram
Randesan, Gandhinagar Roads Project
------------------------------------------------------
Generates:
  1. gantt_chart.png   – Horizontal bar chart (Gantt) of all activities
  2. resource_histogram.png – Weekly manpower histogram (60-worker workforce)
"""

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
import matplotlib.patches as mpatches
import numpy as np

# ── Activity Data ──────────────────────────────────────────────────────────────
# Each tuple: (Activity Name, Zone/Phase, Start Week, End Week, Crew Size, Person-Days)
activities = [
    # Phase 1
    ("Site Mobilization & Preparation",         "Mobilization",  1,   2,  60,  720),

    # Phase 2  (Weeks 3-9): R1 + AB + BE + ED in parallel
    ("R1: Sidestones & Earthwork",              "Zone AJ-R1",    3,   4.5, 22, 198),
    ("R1: Driveway Foundation & Asphalt",       "Zone AJ-R1",    4.5, 6,   22, 198),
    ("R1: Parking Pavers & Drainage",           "Zone AJ-R1",    6,   8,   22, 264),
    ("R1: Amenities, Stalls & Finishing",       "Zone AJ-R1",    8,   9.5, 22, 198),

    ("AB: Sidewalk, Parking & Infrastructure",  "Zone AB",        3,   6,   18, 324),
    ("AB: Road Markings & Greenery",            "Zone AB",        6,   7,   18, 108),

    ("BE: Edge Levelling & Earthwork",          "Zone BE",        3,   5,   17, 204),
    ("BE: Cycling Track Paver Laying",          "Zone BE",        5,   7.5, 17, 255),

    ("ED: Parking, Sidewalk & Greenery",        "Zone ED",        7.5, 9.5, 18, 216),

    # Phase 3  (Weeks 10-17): R2 + BC + HIJK in parallel
    ("R2: Sidestones & Earthwork",              "Zone AJ-R2",   10,  11.5, 22, 198),
    ("R2: Driveway Foundation & Asphalt",       "Zone AJ-R2",   11.5,13,   22, 198),
    ("R2: Parking Pavers & Drainage",           "Zone AJ-R2",   13,  15,   22, 264),
    ("R2: Amenities & Finishing",               "Zone AJ-R2",   15,  17,   22, 264),

    ("BC: Earthwork & Parking Pavers",          "Zone BC",       10,  12,   20, 240),
    ("BC: Sidewalk Construction",               "Zone BC",       12,  16,   20, 480),
    ("BC: Greenery & Finishing",                "Zone BC",       16,  17,   20, 120),

    ("HIJK: Cycling Track Pavers",              "Zone HIJK",     10,  14,   18, 432),
    ("HIJK: Grass Strip & Finishing",           "Zone HIJK",     14,  16,   18, 216),

    ("Part B: Maintenance & Vegetation",        "Zone AJ-B",    16,  17.5, 15, 135),

    # Phase 4  (Weeks 18-24): R3 (largest sub-section)
    ("R3: Sidestones & Earthwork",              "Zone AJ-R3",   18,  20,   35, 420),
    ("R3: Driveway Foundation & Asphalt",       "Zone AJ-R3",   20,  21.5, 35, 315),
    ("R3: Parking Pavers & Drainage",           "Zone AJ-R3",   21.5,23.5, 35, 420),
    ("R3: Amenities & Finishing",               "Zone AJ-R3",   23.5,25,   35, 315),

    ("Landscaping Touch-ups (all zones)",       "Finishing",     18,  21,   15, 270),
    ("Punch List & Rectification",              "Finishing",     21,  24,   15, 270),

    # Phase 5
    ("Final Inspection & Handover",             "Handover",      25,  26,   10,  60),
]

# ── Color scheme by zone ──────────────────────────────────────────────────────
zone_colors = {
    "Mobilization": "#4A90D9",
    "Zone AJ-R1":   "#E74C3C",
    "Zone AJ-R2":   "#C0392B",
    "Zone AJ-R3":   "#922B21",
    "Zone AJ-B":    "#F1948A",
    "Zone AB":      "#27AE60",
    "Zone BE":      "#F39C12",
    "Zone BC":      "#8E44AD",
    "Zone ED":      "#1ABC9C",
    "Zone HIJK":    "#D4AC0D",
    "Finishing":     "#7F8C8D",
    "Handover":     "#2C3E50",
}

# ═══════════════════════════════════════════════════════════════════════════════
# FIGURE 1 — GANTT CHART
# ═══════════════════════════════════════════════════════════════════════════════
fig, ax = plt.subplots(figsize=(20, 14))

y_labels = []
y_positions = []
for i, (name, zone, start, end, crew, pd) in enumerate(reversed(activities)):
    y = i
    duration = end - start
    color = zone_colors.get(zone, "#95A5A6")
    bar = ax.barh(y, duration, left=start, height=0.8, color=color,
                  edgecolor="white", linewidth=0.5)
    # Annotate with crew size & person-days inside bar
    mid_x = start + duration / 2
    label_text = f"{crew}w|{pd} PD"
    ax.text(mid_x, y, label_text, ha="center", va="center",
            fontsize=7, color="white", fontweight="bold")
    y_labels.append(name)
    y_positions.append(y)

ax.set_yticks(y_positions)
ax.set_yticklabels(y_labels, fontsize=9)
ax.set_xlabel("Project Week", fontsize=11, fontweight="bold")
ax.set_title("Randesan Roads Project — Construction Bar Chart (Gantt)\n"
             "Workforce: 60 persons  |  Total Duration: 26 weeks",
             fontsize=14, fontweight="bold", pad=15)

# Week grid lines
ax.set_xlim(0.5, 27)
ax.set_xticks(range(1, 27))
ax.xaxis.set_tick_params(labelsize=8)
ax.grid(axis="x", linestyle="--", alpha=0.4)

# Phase separators (horizontal dashed lines)
phase_breaks = [0.5, 1.5, 5.5, 10.5, 16.5, 19.5]  # after reversed indexing, use labels
# Instead, add vertical phase labels
phase_labels = [
    (1.5,  "Phase 1\nMobilization"),
    (6,    "Phase 2\nR1 + AB + BE + ED"),
    (13.5, "Phase 3\nR2 + BC + HIJK"),
    (21,   "Phase 4\nR3 + Finishing"),
    (25.5, "Phase 5\nHandover"),
]
for wx, plabel in phase_labels:
    ax.axvline(x=wx - 0.3, color="#CCCCCC", linestyle=":", linewidth=0.8, alpha=0.5)

# Legend
legend_patches = [mpatches.Patch(color=c, label=z) for z, c in zone_colors.items()]
ax.legend(handles=legend_patches, loc="upper right", fontsize=8, ncol=3,
          framealpha=0.9, title="Zone Legend", title_fontsize=9)

plt.tight_layout()
plt.savefig("gantt_chart.png", dpi=720, bbox_inches="tight")
plt.close()
print("Saved: gantt_chart.png")


# ═══════════════════════════════════════════════════════════════════════════════
# FIGURE 2 — WEEKLY MANPOWER HISTOGRAM
# ═══════════════════════════════════════════════════════════════════════════════
weeks = np.arange(1, 27)
manpower = np.zeros(26)

for name, zone, start, end, crew, pd in activities:
    for w in weeks:
        # Activity is active during week w if start <= w < end (approximately)
        if start <= w < end or (w == int(end) and end % 1 > 0.3):
            idx = w - 1
            manpower[idx] += crew

fig2, ax2 = plt.subplots(figsize=(16, 6))
colors_hist = []
for m in manpower:
    if m <= 30:
        colors_hist.append("#27AE60")
    elif m <= 55:
        colors_hist.append("#F39C12")
    else:
        colors_hist.append("#E74C3C")

bars = ax2.bar(weeks, manpower, color=colors_hist, edgecolor="white", width=0.8)

# Add value labels on bars
for bar, m in zip(bars, manpower):
    if m > 0:
        ax2.text(bar.get_x() + bar.get_width() / 2, bar.get_height() + 1,
                 f"{int(m)}", ha="center", va="bottom", fontsize=8, fontweight="bold")

ax2.axhline(y=60, color="#E74C3C", linestyle="--", linewidth=1.5, label="Max Workforce (60)")
ax2.axhline(y=45, color="#F39C12", linestyle="--", linewidth=1, alpha=0.6, label="75% Utilization")

ax2.set_xlabel("Project Week", fontsize=11, fontweight="bold")
ax2.set_ylabel("Number of Workers Deployed", fontsize=11, fontweight="bold")
ax2.set_title("Randesan Roads Project — Weekly Manpower Histogram\n"
              "Available Workforce: 60 persons",
              fontsize=13, fontweight="bold", pad=12)
ax2.set_xlim(0.3, 26.7)
ax2.set_ylim(0, 80)
ax2.set_xticks(weeks)
ax2.legend(fontsize=9)
ax2.grid(axis="y", linestyle="--", alpha=0.3)

# Phase annotations
phase_spans = [(1, 2, "Ph 1"), (3, 9.5, "Ph 2"), (10, 17.5, "Ph 3"), (18, 25, "Ph 4"), (25, 26, "Ph 5")]
for ps, pe, plbl in phase_spans:
    mid = (ps + pe) / 2
    ax2.text(mid, 75, plbl, ha="center", va="center", fontsize=9,
             fontweight="bold", color="#2C3E50",
             bbox=dict(boxstyle="round,pad=0.3", facecolor="#ECF0F1", edgecolor="#BDC3C7"))

plt.tight_layout()
plt.savefig("resource_histogram.png", dpi=360, bbox_inches="tight")
plt.close()
print("Saved: resource_histogram.png")


# ═══════════════════════════════════════════════════════════════════════════════
# FIGURE 3 — PERSON-DAYS SUMMARY BY ZONE (pie + bar)
# ═══════════════════════════════════════════════════════════════════════════════
zone_pd = {}
for name, zone, start, end, crew, pd in activities:
    base = zone.replace("Zone ", "").replace("AJ-", "")
    zone_pd[base] = zone_pd.get(base, 0) + pd

labels = list(zone_pd.keys())
values = list(zone_pd.values())
colors_pie = [zone_colors.get(z, zone_colors.get("Zone " + z, "#95A5A6"))
              for z in [a[1] for a in activities]]

# Use a simple bar chart
fig3, ax3 = plt.subplots(figsize=(12, 5))
zone_display = list(zone_pd.keys())
zone_vals = list(zone_pd.values())
zone_cols = []
for zk in zone_display:
    for full_key, col in zone_colors.items():
        if zk in full_key:
            zone_cols.append(col)
            break
    else:
        zone_cols.append("#95A5A6")

bars3 = ax3.barh(zone_display, zone_vals, color=zone_cols, edgecolor="white", height=0.6)
for bar, val in zip(bars3, zone_vals):
    ax3.text(bar.get_width() + 15, bar.get_y() + bar.get_height() / 2,
             f"{val} PD", ha="left", va="center", fontsize=9, fontweight="bold")

ax3.set_xlabel("Total Person-Days", fontsize=11, fontweight="bold")
ax3.set_title("Person-Days Distribution by Zone / Phase", fontsize=13, fontweight="bold")
ax3.grid(axis="x", linestyle="--", alpha=0.3)
plt.tight_layout()
plt.savefig("person_days_chart.png", dpi=360, bbox_inches="tight")
plt.close()
print("Saved: person_days_chart.png")

print("\n=== Summary ===")
total_pd = sum(zone_pd.values())
print(f"Total Person-Days: {total_pd}")
print(f"Workforce: 60 workers")
print(f"Project Duration: 26 weeks")
print(f"Effective working days: {26*6} days")
print(f"Theoretical capacity (60 × 156 days): {60*26*6} PD")
print(f"Utilization: {total_pd/(60*26*6)*100:.1f}%")
