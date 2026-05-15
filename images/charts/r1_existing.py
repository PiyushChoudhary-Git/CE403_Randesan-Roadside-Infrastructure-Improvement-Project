"""
R1 — Existing Conditions Drawing
Gandhinagar Municipal Improvement Project — Part AJ
Scale: 1:500  |  All coordinates in metres
"""

import matplotlib.pyplot as plt
import matplotlib.patches as mpatches
from matplotlib.patches import FancyArrowPatch
import matplotlib.patheffects as pe
import numpy as np

# ─────────────────────────────────────────────
# CANVAS & AXES SETUP
# ─────────────────────────────────────────────
fig, ax = plt.subplots(figsize=(22, 10))
ax.set_xlim(-10, 145)
ax.set_ylim(-12, 30)
ax.set_aspect('equal')
ax.axis('off')
fig.patch.set_facecolor('#F5F0E8')      # off-white drafting paper colour

# ─────────────────────────────────────────────
# ROAD SURFACES  (grey filled rectangles)
# ─────────────────────────────────────────────

# North road:  y = 17 → 25, full x extent of frame
north_road = mpatches.Rectangle((-10, 17), 155, 8,
                                 facecolor='#A0A0A0', edgecolor='#606060', linewidth=0.8, zorder=2)
ax.add_patch(north_road)

# South road:  y = −7 → 0, full x extent of frame
south_road = mpatches.Rectangle((-10, -7), 155, 7,
                                 facecolor='#A0A0A0', edgecolor='#606060', linewidth=0.8, zorder=2)
ax.add_patch(south_road)

# Road connector block: x = 117 → 135, y = −7 → 17
# (junction / cross-road block — paved, not part of R1)
connector = mpatches.Rectangle((117, -7), 18, 24,
                                facecolor='#A0A0A0', edgecolor='#606060', linewidth=0.8, zorder=2)
ax.add_patch(connector)

# ─────────────────────────────────────────────
# R1 RECTANGLE  (sandy/tan hatch fill = unpaved ground)
# ─────────────────────────────────────────────
# R1: (0,0) → (117,0) → (117,17) → (0,17)
r1 = mpatches.Rectangle((0, 0), 117, 17,
                         facecolor='#D4B483',      # sandy tan
                         edgecolor='#5A3A1A', linewidth=1.5,
                         zorder=3)
ax.add_patch(r1)

# Overlay hatch to reinforce "unpaved" texture
r1_hatch = mpatches.Rectangle((0, 0), 117, 17,
                               facecolor='none',
                               edgecolor='#8B6914', linewidth=0.4,
                               hatch='....',       # dot stipple
                               zorder=4)
ax.add_patch(r1_hatch)

# ─────────────────────────────────────────────
# EXISTING TREES  (filled green circles)
# ─────────────────────────────────────────────
# Group A — small trees, radius 0.10 m
group_a = [(48.5, 9), (50.0, 9), (51.5, 9)]
for (x, y) in group_a:
    # Draw canopy circle (visually scaled up for legibility at 1:500)
    # Actual radius 0.10 m would be invisible; we display at r=0.6 m (3 px equivalent)
    tree = plt.Circle((x, y), 0.6, facecolor='#2D6A2D', edgecolor='#1A4A1A',
                       linewidth=0.6, zorder=6)
    ax.add_patch(tree)

# Group B — medium trees, radius 0.20 m  (display at r=0.9)
group_b = [(75, 9), (100, 9), (110, 9)]
for (x, y) in group_b:
    tree = plt.Circle((x, y), 0.9, facecolor='#2D6A2D', edgecolor='#1A4A1A',
                       linewidth=0.6, zorder=6)
    ax.add_patch(tree)

# Group C — medium trees, radius 0.15 m  (display at r=0.75)
group_c = [(82, 4), (82, 9), (82, 13)]
for (x, y) in group_c:
    tree = plt.Circle((x, y), 0.75, facecolor='#2D6A2D', edgecolor='#1A4A1A',
                       linewidth=0.6, zorder=6)
    ax.add_patch(tree)

# ─────────────────────────────────────────────
# DIMENSION ANNOTATIONS
# ─────────────────────────────────────────────
def dim_arrow(ax, xy1, xy2, label, lx=None, ly=None, fs=7.5):
    ax.annotate('', xy=xy2, xytext=xy1,
                arrowprops=dict(arrowstyle='<->', color='#333', lw=0.9))
    mx = lx if lx is not None else (xy1[0]+xy2[0])/2
    my = ly if ly is not None else (xy1[1]+xy2[1])/2
    ax.text(mx, my, label, fontsize=fs, ha='center', va='center', color='#111',
            bbox=dict(facecolor='white', edgecolor='none', pad=1.5, alpha=0.85))

# R1 length = 117 m
dim_arrow(ax, (0,-1.5), (117,-1.5), '117 m (R1 length)')
# R1 width = 17 m
dim_arrow(ax, (-2.5,0), (-2.5,17), '17 m\n(R1 width)', lx=-5.5, ly=8.5)
# North road = 8 m
dim_arrow(ax, (-2.5,17), (-2.5,25), '8 m\n(N road)', lx=-6.5, ly=21, fs=7)
# South road = 7 m
dim_arrow(ax, (-2.5,0), (-2.5,-7), '7 m\n(S road)', lx=-6.5, ly=-3.5, fs=7)
# Connector block = 18 m
dim_arrow(ax, (117,-9), (135,-9), '18 m (connector)', lx=126, ly=-10.5, fs=7)

# ─────────────────────────────────────────────
# ROAD CENTRE-LINE MARKINGS (dashed white)
# ─────────────────────────────────────────────
for road_y in [21, -3.5]:   # mid of north/south road
    ax.plot([-10, 145], [road_y, road_y], color='white',
            linewidth=0.8, linestyle=(0, (6, 4)), zorder=5)

# ─────────────────────────────────────────────
# NORTH ARROW
# ─────────────────────────────────────────────
nx, ny = 137, 22
ax.annotate('', xy=(nx, ny+3.5), xytext=(nx, ny),
            arrowprops=dict(arrowstyle='->', color='#111', lw=1.5))
ax.text(nx, ny+4.2, 'N', fontsize=9, ha='center', va='bottom', fontweight='bold', color='#111')

# ─────────────────────────────────────────────
# TITLE BLOCK  (bottom-right corner)
# ─────────────────────────────────────────────
tb_x, tb_y, tb_w, tb_h = 70, 25, 16, 3
title_box = mpatches.FancyBboxPatch((tb_x, tb_y), tb_w, tb_h,
                                     boxstyle='square,pad=0', linewidth=1.2,
                                     edgecolor='#333', facecolor='white', zorder=10)
ax.add_patch(title_box)
# Divider line
ax.plot([tb_x, tb_x+tb_w], [tb_y+1.5, tb_y+1.5], color='#555', lw=0.7, zorder=11)
ax.text(tb_x+tb_w/2, tb_y+tb_h-0.6,
        'R1 — EXISTING CONDITIONS', fontsize=9.5, ha='center', va='center',
        fontweight='bold', color='#111', zorder=11)
ax.text(tb_x+tb_w/2, tb_y+0.6,
        'Scale 1:500  |  All dims in metres',
        fontsize=6.8, ha='center', va='center', color='#333', zorder=11)

# ─────────────────────────────────────────────
# LEGEND  (top-left corner box)
# ─────────────────────────────────────────────
leg_x, leg_y = -9.5, 17.5
leg_bg = mpatches.FancyBboxPatch((leg_x, leg_y), 28, 11.5,
                                  boxstyle='square,pad=0', linewidth=1,
                                  edgecolor='#444', facecolor='white', alpha=0.92, zorder=10)
ax.add_patch(leg_bg)
ax.text(leg_x+14, leg_y+10.5, 'LEGEND', fontsize=8, fontweight='bold',
        ha='center', va='center', color='#111', zorder=11)

# Legend items
items = [
    ('Unpaved ground (sandy fill + stipple)', '#D4B483', '....'),
    ('Paved road surface', '#A0A0A0', None),
]
for i, (label, fc, hatch) in enumerate(items):
    sy = leg_y + 8.5 - i * 2.2
    swatch = mpatches.Rectangle((leg_x+1, sy-0.5), 3.2, 1.4,
                                  facecolor=fc, edgecolor='#555', linewidth=0.7,
                                  hatch=hatch if hatch else '', zorder=11)
    ax.add_patch(swatch)
    ax.text(leg_x+5.5, sy+0.2, label, fontsize=6.8, va='center', color='#111', zorder=11)

# Tree swatch
sy = leg_y + 4.1
tree_sw = plt.Circle((leg_x+2.6, sy), 0.7, facecolor='#2D6A2D', edgecolor='#1A4A1A',
                      linewidth=0.6, zorder=11)
ax.add_patch(tree_sw)
ax.text(leg_x+5.5, sy, 'Existing tree (green circle)', fontsize=6.8, va='center',
        color='#111', zorder=11)

# ─────────────────────────────────────────────
# SECTION LABEL
# ─────────────────────────────────────────────
ax.text(58.5, 8.5, 'R1', fontsize=18, fontweight='bold', ha='center', va='center',
        color='#7A5020', alpha=0.35, zorder=5)

# ─────────────────────────────────────────────
# BORDER & EXPORT
# ─────────────────────────────────────────────
for spine in ax.spines.values():
    spine.set_visible(False)

plt.tight_layout(pad=0.3)
out = 'R1_Existing_Conditions.pdf'
plt.savefig(out, dpi=300, bbox_inches='tight', facecolor=fig.get_facecolor())
plt.savefig(out.replace('.pdf', '.png'), dpi=300, bbox_inches='tight',
            facecolor=fig.get_facecolor())
print(f"Saved → {out}  +  PNG")
plt.show()
