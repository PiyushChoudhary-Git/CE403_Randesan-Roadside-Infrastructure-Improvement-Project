"""
R1 — Proposed Development Drawing
Gandhinagar Municipal Improvement Project — Part AJ
Scale: 1:500  |  All coordinates in metres

ASSUMPTIONS (Indian Urban Design Norms):
─────────────────────────────────────────
1. Sidestones        : 0.10 m wide, inner edges (broken at entry/exit ramps)
2. Car parking bay   : 2.5 m wide × 5.0 m deep — IRC:SP:12-2015 urban parking norm
3. Driveway aisle    : 6.0 m wide for two-way circulation with 6.0m access ramps
4. Vendor stalls     : 2 rows of 3x3m stalls back-to-back at the centre (y=5.5 to 11.5)
5. Covered seating   : 1m wide strips with 3m buffer from stalls and 1.5m buffer from road
6. Public washroom   : 4.0 m × 3.0 m — MoUD Swachh Bharat toilet block norm
7. Cycle parking     : 4.5 m × 4.0 m relocated to clear space (away from trees)
8. Tree buffer zone  : actual_radius + 0.20 m — IRC:35 tree protection guideline
9. Shrubs/Planters   : placed in unoccupied areas to add greenery without deep root buffers
10. Permeable paving : used throughout (no solid impervious surfaces in R1 area)
"""

import matplotlib.pyplot as plt
import matplotlib.patches as mpatches
from matplotlib.patches import FancyBboxPatch, Rectangle
import numpy as np

# ─────────────────────────────────────────────
# CANVAS
# ─────────────────────────────────────────────
fig, ax = plt.subplots(figsize=(26, 12))
ax.set_xlim(-10, 145)
ax.set_ylim(-12, 32)
ax.set_aspect('equal')
ax.axis('off')
fig.patch.set_facecolor('#F5F0E8')

# ─────────────────────────────────────────────
# ROAD SURFACES
# ─────────────────────────────────────────────
north_road = mpatches.Rectangle((-10, 17), 155, 8, facecolor='#A0A0A0', edgecolor='#606060', lw=0.8, zorder=2)
ax.add_patch(north_road)

south_road = mpatches.Rectangle((-10, -7), 155, 7, facecolor='#A0A0A0', edgecolor='#606060', lw=0.8, zorder=2)
ax.add_patch(south_road)

connector = mpatches.Rectangle((117, -7), 18, 24, facecolor='#A0A0A0', edgecolor='#606060', lw=0.8, zorder=2)
ax.add_patch(connector)

for road_y in [21, -3.5]:
    ax.plot([-10, 145], [road_y, road_y], color='white', lw=0.8, linestyle=(0, (6, 4)), zorder=5)

# ─────────────────────────────────────────────
# R1 BASE — permeable paving
# ─────────────────────────────────────────────
r1_base = mpatches.Rectangle((0, 0), 117, 17, facecolor='#E8E0D0', edgecolor='#5A3A1A', lw=1.5, zorder=3)
ax.add_patch(r1_base)

# ─────────────────────────────────────────────
# SIDESTONES & ACCESS RAMPS (Curb Cuts)
# ─────────────────────────────────────────────
# Ramps at x=2 to 8, and x=68 to 74
ax.add_patch(mpatches.Rectangle((2, 0.1), 6, 16.8, facecolor='#C8C8C8', edgecolor='none', zorder=3.4))
ax.add_patch(mpatches.Rectangle((68, 0.1), 6, 16.8, facecolor='#C8C8C8', edgecolor='none', zorder=3.4))

# Horizontal Driveway Aisle connecting the ramps
ax.add_patch(mpatches.Rectangle((2, 5.5), 72, 6.0, facecolor='#C8C8C8', edgecolor='none', zorder=3.4))

# Sidestone segments (broken for ramps)
curb_segments = [(0, 2), (8, 60), (74, 43)]
for x0, w in curb_segments:
    ax.add_patch(mpatches.Rectangle((x0, 0), w, 0.1, facecolor='#FFD700', edgecolor='#111', lw=0.5, hatch='///', zorder=8))
    ax.add_patch(mpatches.Rectangle((x0, 16.9), w, 0.1, facecolor='#FFD700', edgecolor='#111', lw=0.5, hatch='///', zorder=8))

# West and East full edges
ax.add_patch(mpatches.Rectangle((0, 0), 0.1, 17, facecolor='#FFD700', edgecolor='#111', lw=0.5, hatch='///', zorder=8))
ax.add_patch(mpatches.Rectangle((116.9, 0), 0.1, 17, facecolor='#FFD700', edgecolor='#111', lw=0.5, hatch='///', zorder=8))

# Entry/Exit Annotations
for rx in [5, 71]:
    ax.annotate('', xy=(rx, 15), xytext=(rx, 2), arrowprops=dict(arrowstyle='<->', color='white', lw=1.2), zorder=6)
    ax.text(rx, 8.5, 'ENTRY / EXIT', color='#444', fontsize=5.5, ha='center', va='center', rotation=90, zorder=7, bbox=dict(facecolor='#C8C8C8', edgecolor='none', pad=0.5))

# ─────────────────────────────────────────────
# TREE PROTECTION BUFFER ZONES
# ─────────────────────────────────────────────
tree_data = {
    'A': {'coords': [(48.5, 9), (50.0, 9), (51.5, 9)], 'r': 0.10},
    'B': {'coords': [(75, 9), (100, 9), (110, 9)],      'r': 0.20},
    'C': {'coords': [(82, 4), (82, 9), (82, 13)],        'r': 0.15},
}
display_r = {'A': 0.6, 'B': 0.9, 'C': 0.75}

for grp, data in tree_data.items():
    for (tx, ty) in data['coords']:
        buf_r_display = display_r[grp] + 0.50 
        buf = plt.Circle((tx, ty), buf_r_display, facecolor='#B8E0B8', edgecolor='#2D6A2D', linewidth=0.8, hatch='xxx', alpha=0.75, zorder=5)
        ax.add_patch(buf)
        tree = plt.Circle((tx, ty), display_r[grp], facecolor='#2D6A2D', edgecolor='#1A4A1A', linewidth=0.6, zorder=6)
        ax.add_patch(tree)

# ─────────────────────────────────────────────
# PARKING ZONES
# ─────────────────────────────────────────────
BAY_W = 2.5
BAY_D = 5.0
SIDE = 0.1

def draw_parking_zone(ax, x0, x1):
    n_bays = int((x1 - x0) / BAY_W)
    actual_w = n_bays * BAY_W
    north_y0 = 17 - SIDE - BAY_D

    # South and North bay rectangles
    ax.add_patch(mpatches.Rectangle((x0, SIDE), actual_w, BAY_D, facecolor='#D0E8D0', edgecolor='#666', lw=0.5, hatch='..', zorder=4))
    ax.add_patch(mpatches.Rectangle((x0, north_y0), actual_w, BAY_D, facecolor='#D0E8D0', edgecolor='#666', lw=0.5, hatch='..', zorder=4))

    # Bay dividers
    for i in range(n_bays + 1):
        bx = x0 + i * BAY_W
        ax.plot([bx, bx], [SIDE, SIDE + BAY_D], color='#777', lw=0.5, zorder=7)
        ax.plot([bx, bx], [north_y0, 17 - SIDE], color='#777', lw=0.5, zorder=7)

    # Centreline dashes
    ax.plot([x0, x0 + actual_w], [8.5, 8.5], color='white', lw=0.8, linestyle=(0, (6, 3)), zorder=7)
    
    # Bay labels
    lx = x0 + actual_w / 2
    ax.text(lx, 2.5, f'{n_bays} bays', fontsize=5.5, ha='center', color='#333', zorder=8)
    ax.text(lx, 14.5, f'{n_bays} bays', fontsize=5.5, ha='center', color='#333', zorder=8)

draw_parking_zone(ax, 8.0, 45.5)   # P1: 15 bays (starts after West Ramp)
draw_parking_zone(ax, 55.5, 68.0)  # P2: 5 bays (ends before East Ramp)

# ─────────────────────────────────────────────
# AMENITY ZONES
# ─────────────────────────────────────────────
def label_box(ax, x0, y0, w, h, label, color, hatch=None, fontsize=6.2, zorder=8):
    box = mpatches.Rectangle((x0, y0), w, h, facecolor=color, edgecolor='#333', lw=0.8, hatch=hatch or '', zorder=zorder)
    ax.add_patch(box)
    ax.text(x0 + w/2, y0 + h/2, label, fontsize=fontsize, ha='center', va='center', color='#111',
            fontweight='bold', zorder=zorder+1, bbox=dict(facecolor=color, edgecolor='none', pad=0.8, alpha=0.7))

# ── Cycle parking
label_box(ax, 74, 12.0, 4.5, 4.0, 'CYCLE\nPARKING\n4.5×4 m', '#BDE0F5', zorder=8)
ax.text(76.25, 11.3, '(≈10 cycles)', fontsize=4.5, ha='center', color='#333')

# ── Central Vendor Stalls & Seating
stall_x_start = 86
stall_len = 12

# 1. South seating strip
label_box(ax, stall_x_start, 1.5, stall_len, 1.0, 'SHADED SEATING (1m)', '#FFF5CC', hatch='+', fontsize=4.5, zorder=8)

# 2. South-facing vendor stalls
for i in range(4):
    vx = stall_x_start + i * 3.0
    label_box(ax, vx, 5.5, 3.0, 3.0, f'V-S{i+1}\n3×3', '#FFE0A0', fontsize=5, zorder=8)

# 3. North-facing vendor stalls
for i in range(4):
    vx = stall_x_start + i * 3.0
    label_box(ax, vx, 8.5, 3.0, 3.0, f'V-N{i+1}\n3×3', '#FFE0A0', fontsize=5, zorder=8)

# 4. North seating strip
label_box(ax, stall_x_start, 14.5, stall_len, 1.0, 'SHADED SEATING (1m)', '#FFF5CC', hatch='+', fontsize=4.5, zorder=8)
ax.text(stall_x_start + stall_len/2, -0.8, 'CENTRAL VENDOR & SEATING PLAZA', fontsize=5.5, ha='center', color='#7A5000')

# ── Public washroom 
label_box(ax, 102.5, 11.2, 5.5, 4.8, 'PUBLIC\nWASHROOM\n6×5 m', '#E0D0F5', zorder=8)

# ─────────────────────────────────────────────
# SHRUB & PLANTER ZONES (Filling unoccupied gaps)
# ─────────────────────────────────────────────
shrub_color = '#A8E6A8'

# Gap between P1 and P2 (x=46 to 55)
label_box(ax, 46.5, 1.5, 8.0, 3.5, 'SHRUBS', shrub_color, hatch='*', fontsize=5, zorder=8)
label_box(ax, 46.5, 12.0, 8.0, 3.5, 'SHRUBS', shrub_color, hatch='*', fontsize=5, zorder=8)

# East end gaps (avoiding Tree B & C buffers)
label_box(ax, 108.5, 11.2, 7.5, 4.8, 'SHRUBS', shrub_color, hatch='*', fontsize=5, zorder=8) # East of washroom
label_box(ax, 102.0, 1.5, 14.0, 3.5, 'SHRUB PLANTERS', shrub_color, hatch='*', fontsize=5, zorder=8) # South edge, east end

# West end tiny corner fillers
label_box(ax, 0.5, 1.5, 1.0, 3.5, '', shrub_color, hatch='*', zorder=8)
label_box(ax, 0.5, 12.0, 1.0, 3.5, '', shrub_color, hatch='*', zorder=8)

# ─────────────────────────────────────────────
# DIMENSIONS, LABELS & TITLE BLOCK
# ─────────────────────────────────────────────
def dim_arrow(ax, xy1, xy2, label, offset=None):
    ax.annotate('', xy=xy2, xytext=xy1, arrowprops=dict(arrowstyle='<->', color='#333', lw=0.9))
    mx = (xy1[0]+xy2[0])/2 + (offset[0] if offset else 0)
    my = (xy1[1]+xy2[1])/2 + (offset[1] if offset else 0)
    ax.text(mx, my, label, fontsize=6.5, ha='center', va='center', color='#111',
            bbox=dict(facecolor='white', edgecolor='none', pad=1.2, alpha=0.9))

dim_arrow(ax, (0, -1.8), (117, -1.8), '117 m (R1)', (0, 0))
dim_arrow(ax, (-3, 0),   (-3, 17),    '17 m', (0, 0))
dim_arrow(ax, (-3, 17),  (-3, 25),    '8 m\nN road', (0, 0))
dim_arrow(ax, (-3, 0),   (-3, -7),    '7 m\nS road', (0, 0))
dim_arrow(ax, (117, -9.5), (135, -9.5), '18 m connector', (0, 0))
dim_arrow(ax, (1, 5.5), (1, 11.5), '6 m\naisle', (-1.2, 0))

ax.text(5, 8.5, 'R1', fontsize=16, fontweight='bold', ha='center', va='center', color='#7A5020', alpha=0.25, zorder=5)

nx, ny = 139, 24
ax.annotate('', xy=(nx, ny+3.5), xytext=(nx, ny), arrowprops=dict(arrowstyle='->', color='#111', lw=1.5))
ax.text(nx, ny+4.3, 'N', fontsize=9, ha='center', va='bottom', fontweight='bold', color='#111')

tb_x, tb_y, tb_w, tb_h = 70, 25, 16, 3
title_box = mpatches.FancyBboxPatch((tb_x, tb_y), tb_w, tb_h, boxstyle='square,pad=0', lw=1.2, edgecolor='#333', facecolor='white', zorder=10)
ax.add_patch(title_box)
ax.plot([tb_x, tb_x+tb_w], [tb_y+1.5, tb_y+1.5], color='#555', lw=0.7, zorder=11)
ax.text(tb_x+tb_w/2, tb_y+tb_h-0.6, 'R1 — PROPOSED DEVELOPMENT', fontsize=9.5, ha='center', va='center', fontweight='bold', color='#111', zorder=11)
ax.text(tb_x+tb_w/2, tb_y+0.6, 'Scale 1:500  |  All dims in metres', fontsize=6.8, ha='center', va='center', color='#333', zorder=11)

# ─────────────────────────────────────────────
# LEGEND & EXPORT
# ─────────────────────────────────────────────
leg_x, leg_y, leg_w, leg_h = -9.5, 17.2, 16, 13
leg_bg = mpatches.FancyBboxPatch((leg_x, leg_y), leg_w, leg_h, boxstyle='square,pad=0', lw=1, edgecolor='#444', facecolor='white', alpha=0.93, zorder=10)
ax.add_patch(leg_bg)
ax.text(leg_x+leg_w/2, leg_y+leg_h-0.7, 'LEGEND', fontsize=8, fontweight='bold', ha='center', va='center', color='#111', zorder=11)

legend_entries = [
    ('Paved road/driveway',          '#C8C8C8', '#606060', None,    False, None, None),
    ('Permeable paving — parking',   '#D0E8D0', '#666',    '..',    False, None, None),
    ('Permeable paving — amenity',   '#FFF5CC', '#888',    '+',     False, None, None),
    ('Sidestone (black-yellow)',     '#FFD700', '#111',    '///',   False, None, None),
    ('Existing tree',                '#2D6A2D', '#1A4A1A', None,    False, None, None),
    ('Tree protection buffer',       '#B8E0B8', '#2D6A2D', 'xxx',   False, None, None),
    ('Shrubs / Planter zone',        '#A8E6A8', '#555',    '*',     False, None, None),
    ('Vendor stall',                 '#FFE0A0', '#555',    None,    False, None, None),
    ('Covered seating / shade',      '#FFF5CC', '#555',    '+',     False, None, None),
    ('Public washroom block',        '#E0D0F5', '#555',    None,    False, None, None),
    ('Cycle parking',                '#BDE0F5', '#555',    None,    False, None, None),
]

row_h = 1.05
for i, (label, fc, ec, hatch, is_line, lc, ls) in enumerate(legend_entries):
    sy = leg_y + leg_h - 1.9 - i * row_h
    sx = leg_x + 0.8
    if is_line:
        ax.plot([sx, sx+3.2], [sy+0.35, sy+0.35], color=lc, lw=1.4, linestyle=ls, zorder=11)
    elif label == 'Existing tree':
        c = plt.Circle((sx+1.6, sy+0.35), 0.4, facecolor=fc, edgecolor=ec, lw=0.6, zorder=11)
        ax.add_patch(c)
    else:
        sw = mpatches.Rectangle((sx, sy), 3.2, 0.75, facecolor=fc, edgecolor=ec, lw=0.6, hatch=hatch or '', zorder=11)
        ax.add_patch(sw)
    ax.text(sx+4.0, sy+0.35, label, fontsize=5.8, va='center', color='#111', zorder=11)

plt.tight_layout(pad=0.3)
out = 'R1_Proposed_Development.pdf'
plt.savefig(out, dpi=300, bbox_inches='tight', facecolor=fig.get_facecolor())
plt.savefig(out.replace('.pdf', '.png'), dpi=300, bbox_inches='tight', facecolor=fig.get_facecolor())
print(f"Saved → {out}  +  PNG")
plt.show()