/*
USB switcher openConnect plate — capture version (rounded, cohesive)
Base mounts to an openGrid board via openConnect (slots underneath). Each end is one cohesive
L-shaped piece — the end wall plus a back-corner return — built from a rounded 2D profile, so
the wall and back-stop join smoothly with rounded corners (no separate protruding fin). A small
inward LID at the top (45 deg wedge, support-free, clearance kept) holds the switcher down. The
front and most of the top stay open for cables/loading. Derived from mitufy's openConnect plate.
*/

/* [Device] */
//Switcher length (X, long dimension).
device_length = 108.58;
//Switcher width / front-to-back depth (Y).
device_width = 54.37;
//Switcher height including feet (Z) — walls/lid clear this.
device_height = 17.56;
//Gap around the device footprint inside the walls (per side).
fit_clearance = 0.3;

/* [Plate] */
//Wall / base border thickness (3 mm gives room to round the corners cohesively).
plate_wall = 3;
//Extra base thickness under the openConnect slot layer.
base_extra_thickness = 0.6;
//Fillet on the outer base-plate corners.
plate_corner_rounding = 1.0;

/* [Capture] */
//Gap above the device, under the lid.
top_gap = 0.5;
//How far the lid reaches inward over the device top. (45 deg chamfered underside.)
lid_overhang = 3;
//Lid thickness at the wall (>= lid_overhang for a clean 45 deg wedge).
lid_thickness = 3;
//How far the end walls wrap into the back as corner returns (back-stop).
back_return = 3;
//Fillet/gusset where the end walls meet the base (inner). Keep <= feet height (~1 mm).
wall_base_fillet = 1.0;

// The end assembly's outer corners use the SAME rounding as the base plate, so the corner
// treatment is continuous from the base up through the walls (no seam).
corner_round = plate_corner_rounding;

/* [openConnect slots] */
slot_lock_distribution = "Corners"; //["All", "Staggered", "Corners", "Top Corners", "None"]
slot_position = "Corners"; //["All", "Staggered", "Edge Rows", "Edge Columns", "Corners"]
slot_side_clearance = 0.1;
slot_depth_clearance = 0.1;

/* [Hidden] */
$fa = 1;
$fs = 0.4;
include <opengrid-projects/lib/opengrid_base.scad>
use <opengrid-projects/lib/openconnect_lib.scad>

slot_cfg = ocslot_cfg(
  edge_feature="Both", edge_bridge_min_w=0.8, edge_wall_min_w=0.6,
  side_clearance=slot_side_clearance, depth_clearance=slot_depth_clearance
);
base_t = struct_val(slot_cfg, "total_height") + base_extra_thickness;

inner_l = device_length + fit_clearance * 2;
inner_w = device_width + fit_clearance * 2;
plate_l = inner_l + plate_wall * 2;
plate_w = inner_w + plate_wall * 2;
h_grids = max(1, floor(plate_l / OG_TILE_SIZE));
v_grids = max(1, floor(plate_w / OG_TILE_SIZE));
wall_h = device_height + top_gap;

// One cohesive end piece: the full-width end wall + the back-corner return, as a rounded L.
module end_assembly(s) {
  translate([0, 0, base_t])
    linear_extrude(height=wall_h + lid_thickness)
      offset(r=corner_round) offset(r=-2 * corner_round) offset(r=corner_round)
        union() {
          // end wall, full plate width
          translate([s * (plate_l / 2 - plate_wall / 2), 0])
            square([plate_wall, plate_w], center=true);
          // back-corner return (wraps into the back, behind the device)
          translate([s * (plate_l / 2 - (plate_wall + back_return) / 2), (inner_w / 2 + plate_w / 2) / 2])
            square([plate_wall + back_return, plate_w / 2 - inner_w / 2], center=true);
        }
}

// Y span for the lid/gusset — stops at the start of the corner rounding so they don't poke
// past the chamfered front/back edges.
capture_y = plate_w - plate_corner_rounding * 2;

// Inward top lid: 45 deg wedge, underside rises inward (support-free, clearance kept).
module end_lid(s) {
  wha = base_t + wall_h;
  pts = [
    [s * inner_l / 2,                   wha],
    [s * inner_l / 2,                   wha + lid_thickness],
    [s * (inner_l / 2 - lid_overhang),  wha + lid_thickness],
  ];
  rotate([90, 0, 0]) linear_extrude(height=capture_y, center=true) polygon(pts);
}

// Fillet/gusset bracing the inner base of an end wall to the base plate.
module wall_base_gusset(s) {
  pts = [
    [s * inner_l / 2,                       base_t],
    [s * (inner_l / 2 - wall_base_fillet),  base_t],
    [s * inner_l / 2,                       base_t + wall_base_fillet],
  ];
  rotate([90, 0, 0]) linear_extrude(height=capture_y, center=true) polygon(pts);
}

//BEGIN generation
// Base plate with openConnect slots underneath
diff()
    cuboid([plate_l, plate_w, base_t], anchor=BOTTOM, rounding=plate_corner_rounding, edges="Z") {
        attach(BOTTOM, TOP, inside=true)
          tag("remove")
            openconnect_slot_grid(slot_cfg=slot_cfg, slot_type="slot", horizontal_grids=h_grids, vertical_grids=v_grids, slot_position=slot_position, slot_lock_distribution=slot_lock_distribution, slot_lock_side="Left", slot_entryramp_flip=false, excess_thickness=EPS);
      }

// Cohesive rounded end assemblies + lids + base gussets
for (s = [-1, 1]) {
  end_assembly(s);
  end_lid(s);
  if (wall_base_fillet > 0) wall_base_gusset(s);
}
//END generation
