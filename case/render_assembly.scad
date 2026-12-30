// Preview: case + boards + cables (view only, do not print)
// Must be in the same folder as framework_lte_card.scad and inner_parts.scad.
include <framework_lte_card.scad>
part = "none";   // suppresses the output of the included file

show_lids = false;
$fn = 24;

include <inner_parts.scad>

// ---------- USB-C Breakout (Solder Party) ----------
module breakout() {
    // outline from the Solder Party KiCad files: main part 23.4 x 11.8 + tongue 13 x 5.9 below the plug
    color("darkgreen") {
        translate([base[0]/2-breakout_w/2, bo_tab_end-17.7, 0.6]) cube([breakout_w, 11.8, 1.6]);
        translate([base[0]/2-6.5, bo_tab_end-5.9, 0.6]) cube([13, 5.9, 1.6]);
    }
    // mounting holes (shown dark)
    for (sx = [-1, 1]) color("black") translate([base[0]/2+sx*bo_hole_dx, bo_hole_y, 2.2]) cylinder(d=2.7, h=0.02);
    // plug: 13.2 mm long, sticks out 7.1 mm past the board edge
    color("silver") hull() for (dx = [-usb_c_w/2+usb_c_r, usb_c_w/2-usb_c_r])
        translate([base[0]/2+dx, bo_tab_end+7.1-13.2, usb_c_r+usb_c_h]) rotate([-90,0,0]) cylinder(r=usb_c_r, h=13.2);
    // solder pads (1x6: GND VBUS CC D+ D- VCONN)
    for (i = [0:5]) color("gold") translate([base[0]/2-6.35+i*2.54, bo_tab_end-16.3, 2.2]) cylinder(d=1.4, h=0.1);
}

// ---------- EXVIST dongle (upside down) + cables ----------
module dongle() {
    color("darkgreen") difference() {
        translate([0, dy0, pcb_face_z]) cube([dongle_w, dongle_l, dongle_pcb]);
        for (x = dh_x, y = dh_ys) translate([x, y - pod_gap, pcb_face_z - 1]) cylinder(d = 2.6, h = 4, $fn = 24);
    }
    color("lightgray") translate([0.5, y_e-4.8-32, pcb_face_z-module_h]) cube([29, 32, module_h]);   // EG25-G (below)
    color("black") inner_label();
    color("white") inner_ph();                     // PH socket hangs below the board
    color("gold") for (x = ipex_x) translate([x, ipex_y, pcb_face_z-1.2]) cylinder(d=2.0, h=1.2);   // MAIN GPS DIV
    color("silver") translate([dongle_w-14, sim_cy-7, pcb_t]) cube([14, 14, 1.4]);                // SIM holder (top)
    color([0.76,0.09,0.42]) inner_sim();
}
module usb_wires() {
    cols = ["dimgray", "red", "limegreen", "dodgerblue"];   // GND, VBUS, D+, D-
    color("ivory") inner_plug();
    for (i = [0:3]) {
        color(cols[i]) inner_wire(i);
        color("lightgray") translate([pad_x[i], bo_tab_end-16.3, 2.3]) scale([1,1,0.55]) sphere(r=0.85);   // solder joint
    }
}
module coax() color("black") inner_coax();
module antennas() {
    for (y = ant_y) {
        color([0.15,0.15,0.15]) translate([0.2, y, ant_z]) cube([30, 20, 0.2]);
        color([0.85,0.55,0.1])  translate([0.2, y, ant_z-0.02]) cube([30, 20, 0.02]);
    }
    color("silver") inner_pig();
}

// ---------- scene ----------
color("dimgray") base_part();
breakout();
dongle();
usb_wires();
coax();
antennas();
if (show_lids) {
    color("silver", 0.35) lid();
}
