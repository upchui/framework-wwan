// Framework LTE Expansion Card - case for the EXVIST EG25-G dongle (PH2.0)
// + Solder Party USB-C plug breakout (SP006)
//
// Based on "Parametric Expansion Card" (c) 2021 Nirav Patel, Framework
// Computer LLC, licensed under CC BY 4.0:
// https://github.com/FrameworkComputer/ExpansionCards
// Changes: extended case ("pod") for the LTE modem, snap-on lids,
// antenna routing, recess for the USB-C plug board.
//
// Coordinates (as in the original): x = width, y = length
// (y = 32 is the laptop side with the USB-C plug, y = 0 is the outer
// edge that sits flush with the laptop), z = height
// (z = 0 is the floor, open at the top for the lid).
//
// Render: part = "base" | "lid" (both lids) | "lid_pod" | "lid_card" | "assembly" | "print_all"
//
// PRINT SETTINGS:
//  Material   PETG or ASA recommended (heat near the laptop, hooks must flex). Prototypes were printed in PLA+.
//  Nozzle     0.4 mm, 0.2 mm layers
//  Walls      4 perimeters (walls and spring arms come out solid), any infill
//  Base       floor on the bed, NO supports (optionally "build plate only" for the 0.6 mm step at the plug end)
//  Lids       two parts (pod lid + card lid), already flipped: top side on the bed, NO supports
//             The spring arms point straight up while printing.
//  Hooks      all inside, the outside stays smooth. Hook grooves have a 45 degree ceiling (no supports).
//  Opening    The holding face is at 45 degrees: pull the lid off firmly with a fingernail at the seam.
//  Latch      pocket for the laptop latch with a straight holding edge (latch_fix) -> card sits firmly in the bay.
//  No brim (it changes the outer dimensions of the card)
part = "assembly";

/* ---------- MEASURE AND ADJUST ---------- */
// EXVIST dongle board: the 49.9 x 30 mm in the datasheet INCLUDE the tab at the PH socket.
// Measured on the real board: 47.6 mm without the tab
dongle_l      = 47.6;
dongle_w      = 30.0;
dongle_pcb    = 1.6;   // board thickness -> measure
dongle_under  = 1.5;   // height of the parts UNDER the board -> measure
dongle_over   = 3.5;   // height of the parts ABOVE the board -> measure
fit           = 0.4;   // clearance all around

// Board is mounted UPSIDE DOWN (module side down), mirrored around its long axis:
// PH socket still faces the card, SIM holder is on top at the right long edge,
// antenna sockets (MAIN / GPS / DIV) point down.
pcb_face_z    = 5.8;   // underside of the board (= side with the module)
module_h      = 2.4;   // Quectel EG25-G LCC below the board
// PH socket (JST PH, side entry): sticks out past the board edge into the card part
ph_over       = 5.2;   // overhang of the socket from the main board edge -> measure
// board tab below the PH socket (the board extends a bit under the connector)
tab_l         = 2.4;   // how far the tab extends past the main edge -> measure
tab_w         = 14.5;  // width of the tab (centred) -> measure
ph_side_gap   = 0.5;   // gap main edge <-> step wall (the tab reaches into the step)
end_fit       = 0.4;   // clearance at the antenna end
pod_end_wall  = 1.2;   // end wall of the pod
ph_h          = 4.8;   // height from the board (JST: about 4.5 .. 4.8) -> measure
ph_w          = 11.0;  // width including retention tabs (from photo)
ph_onboard    = 1.0;   // part of the socket that sits on the board
plug_out      = 2.6;   // how far the mated plug sticks out
ph_relief_z   = 0.8;   // floor below socket and plug locally thinned to 0.8 mm (4 layers)
ph_lid_z      = 6.0;   // card lid thinned on the inside above the socket up to here (0.7 mm remain)
// Mounting holes of the dongle board (from photo, after mirroring): distance from the edges
dh_x          = [1.9, 28.1];   // across
dh_from_ph    = 1.5;           // from the edge with the PH socket
dh_from_end   = 1.8;           // from the edge with the antenna sockets
post_d        = 4.1;           // supports below the board: FLAT on top, no pins (the board would otherwise ride on the pins)
// Teeth on the long edges (leftovers of depanelling, stick out about 0.5 mm): distance from the PH edge [from, to]
teeth_y       = [[2.1, 7.4], [39.5, 45.2]];
teeth_relief  = 0.6;           // side strips are recessed by this much there
// Antenna pocket inside the pod lid (thins the lid locally to gain height)
ant_recess    = 0;             // 0 = lid has the same thickness everywhere (1.2 mm)
// 4-pin connector (UART) next to the SIM holder: 3.4 mm tall and sticks out 1.3 mm past the board edge
uart_y        = [8.3, 19.9];   // distance from the PH edge [from, to] incl. clearance
uart_x        = 31.7;          // clearance up to here
ant_rec_x     = [-0.15, 30.2];
ant_rec_dy    = [3.35, 44.05]; // from the board edge with the antenna sockets
coax_ch_y     = [-46.5, -43.0];   // cable channel on the left (card coordinates), behind the tantalum capacitors
hold_rib_y    = [-48.3, -5.1];     // cross ribs on the pod lid (card coordinates), outside the antennas
coax_ch_wall  = 0.0;           // channel reaches the outer wall (wall there = pod_wall = 1.6 mm, as everywhere on the pod)
dh_post_d     = 3.0;           // hold-downs on the lid above the board (narrow enough for the flexing hooks)

// Solder Party breakout: 17.6 long (incl. plug) x 23.4 wide
breakout_w    = 23.4;
breakout_l_pcb = 11.5; // board length behind the plug
breakout_floor = 0.6;  // remaining floor thickness below the breakout board
bo_tab_end    = 31.6;  // position of the board edge below the plug (card end = 32)
breakout_pcb  = 1.6;   // breakout board thickness
hold_press    = 0.0;   // hold-downs just touch the board (no interference -> lid does not bulge, card stays 6.8 mm)
// Mounting holes of the breakout (from KiCad: 2.7 mm, 8.5 mm behind the tongue edge, +/-9.05 mm from the centre)
bo_hole_y     = bo_tab_end - 8.5;
bo_hole_dx    = 9.05;

// Antennas: 2x Quectel YFCA002HA (30 x 20 mm FPC), glued to the underside of the pod lid.
// ant_gap = extra distance between board and antennas.
// More distance = better reception but a taller case.
ant_gap       = 3.1;   // Pod is 13.0 mm tall = board 7.4 + connector 3.4 + 1.0 for the antennas + lid 1.2: room for the white 4-pin connector (3.4 mm) and the 2R2 inductor.
                       // 0.6 = flush with the laptop (10.5 mm), only if the 4-pin connector is desoldered
// Alternative: separate antenna bay at the end (e.g. 32.5), then ant_gap = 0
antenna_bay_l = 0;
ant_slot      = false;   // slot for routing antenna cables to the outside
ant_slot_w    = 10;
ant_slot_h    = 2.6;

// SIM access from outside (micro SIM 15 x 12 x 0.76 mm, inserted along its long side, 12 mm wide)
// Position of the SIM slot on the dongle -> check on your board and adjust here:
sim_wall   = "right";   // upside down: SIM holder is on top at the right long edge
sim_from_ph = 30.6;    // centre of the SIM holder, measured from the board edge with the PH socket
sim_offset = 0;         // shift along the wall (mm, 0 = centred)
sim_side   = "top";     // upside down: SIM holder on the top side
sim_w      = 14.0;      // opening width (12 mm card + 1 mm clearance per side)
sim_h      = 1.8;       // opening height (card is 0.76 mm)
grip_r     = 7;         // grip recess outside (radius)
sim_stick  = 2.0;       // how far the SIM sticks out past the board edge (measure at the holder)
sim_reach  = 0.8;       // grip recess reaches this far behind the SIM edge -> card can be grabbed with a fingernail
sim_flare  = 0.7;       // lead-in chamfer at the slot (45 degrees)
sim_grip_r_top = 5;     // grip recess when the SIM is on top (stays within the slot width)

// 3D printing
ef_chamfer    = 0;      // chamfer on the bottom edges: 0 = sharp 90 degree edges. Use the slicer's "Elephant foot compensation" (~0.2 mm) instead

// snap hooks on the pod (positions)
pod_clip_ys_l = [-36.8, -26, -10.2];   // left pod wall: 3 hooks; the front one sits behind the step slope
pod_clip_ys_r = [-44.8, -6.5];   // right pod wall: 2 hooks, SIM slot and 4-pin connector in between
pod_end_snap_dx = [];             // end wall: no hooks (keeps the pod short)

// transition card <-> pod
passage_w  = 14;        // width of the cable passage (the rest of the wall stays = stronger)
lower_wall = 5.6;       // height of the lower transition wall (the lid step rests on it)

// Lid retention: 5 flexing snap hooks on the INSIDE (outside of the case stays smooth)
// The spring arms hang from the lid into pockets next to the modem; the hook grabs outwards
// into a groove on the inside of the wall. Values for PETG/ASA, 0.4 mm nozzle:
// strain while snapping in about 2 % (PETG tolerates ~4 %).
clip_w      = 8;      // width of a hook
clip_t      = 1.0;    // spring arm at the hook tip
clip_t_root = 1.4;    // spring arm at the lid (tapered + longer: ~20 % less strain at the root)
pod_clip_fillet = 0.6; // fillet at the root of the pod hooks (no room for more: antenna right next to it)
clip_hook   = 0.75;   // hook overhang from the arm (grabs 0.6 mm into the wall; more = tighter)
clip_tip_z  = 2.4;    // height of the hook tip above the floor (lower = longer, softer arm)
clip_gap    = 0.2;    // gap between spring arm and wall (= lid gap)
clip_flex   = 0.7;    // room for flexing between arm and modem
clip_clear  = 0.15;   // clearance of the hook groove in the wall
clip_zone   = clip_gap + 1.2 + clip_flex;   // strip along the inside of the wall for the hooks
// Card part: 4 wide snap hooks (2 per side) on the inside of the side walls (next to cables and USB-C board).
// Only 5.3 mm inner height -> thinner, shorter arm; strain about 3 %.
cclip_w     = 8;      // width
cclip_t     = 0.7;    // spring arm at the hook tip (2 lines of 0.4 mm)
cclip_t_root = 1.2;   // spring arm at the lid: tapered -> stress is spread, does not snap at the root
clip_fillet = 1.0;    // 45 degree fillet at the root of all spring arms (they break there otherwise)
cclip_hook  = 0.65;   // overhang from the arm (grabs 0.3 mm into the wall)
cclip_tip_z = 1.9;    // height of the hook tip
cclip_lead  = 40;     // lead-in angle (degrees from vertical)
card_clip_ys = [11, 21.5];      // 2 wide hooks per side (shifted back, the corner hook sits in front)
// + 2 hooks on the end wall next to the USB-C plug, left and right of it (rotated by 90 degrees)
end_clip_xs = [5.3, 24.7];   // centre of the hooks (plug cut-out is at x = 10.8 .. 19.2)
end_clip_w  = 5;
// Corner card/pod: 45 degree gusset connected to the step wall,
// next to it a corner hook, rotated by 90 degrees, that grabs into the step wall
corner_g      = 2.5;  // leg length of the gusset
corner_clip_w = 3.4;  // hook width (space between gusset and socket passage)
lid_clips   = true;   // also output the spring arms (can be exported separately for the animation)

// Latch in the laptop: pocket for the tooth of the laptop latch (Framework LOG_LOW_IO_LATCH)
// Straight holding edge instead of the 45 degree "printable" slope of the original -> the laptop latch holds properly.
latch_fix   = true;
latch_l_fix = 2.45;   // pocket length (tooth 1.98 mm + 0.2 mm clearance to the holding edge + rest to the end face)

/* ---------- Framework base dimensions (do not change) ---------- */
base = [30.0, 32.0, 6.8];
side_wall = 1.5;
usb_c_r = 1.315;
usb_c_w = 5.86+usb_c_r*2;
usb_c_h = 2.2;
rail_h = 4.25;
// card end: completely filled
latch_funnel = true;  // lead-in funnel in front of the latch channel (original Framework shape)
end_notch    = true;  // step at the bottom of the card end as in the Framework template (clears the lip in the laptop floor);
                      // set to true if the card does not click in completely

/* ---------- derived pod dimensions ---------- */
pod_wall   = 1.6;      // outer wall (hook groove 0.75 deep inside -> 0.85 mm remain outside)
lid_t      = 1.2;
pod_in_w   = dongle_w + 2*fit + 2*clip_zone;
pod_in_l   = dongle_l + ph_side_gap + end_fit + antenna_bay_l;
pod_in_h   = dongle_under + dongle_pcb + dongle_over + fit + ant_gap + 0.2;   // above the floor
pod_floor  = side_wall;
pod_h      = pod_floor + pod_in_h + lid_t;
pod_w      = pod_in_w + 2*pod_wall;
pod_x0     = base[0]/2 - pod_w/2;
step_wall  = 1.5;                       // wall between pod and card
// Gap pod <-> laptop: the laptop latch only has 0.27 mm of play. If the pod touches the laptop,
// it stops the card before the latch engages. With a gap the card stops in the bay itself.
pod_gap    = 0.8;
card_top_relief = 0.1;                 // card lid 0.1 mm below the top of the card (bay is 6.9 mm high)
// Lid overlap: the card lid has a tongue that reaches below the step of the pod lid
lid_overlap_z = base[2] - card_top_relief + 0.1;   // underside of the pod lid step (0.1 mm above the tongue)
pod_l      = step_wall + pod_in_l + pod_end_wall;
ledge_w    = 1.2;
ledge_z    = pod_floor + dongle_under;   // (only used for the hook arm recess)
dl_y1      = -step_wall - ph_side_gap;   // main board edge on the PH side (pod coordinates)
tab_zone_x = [base[0]/2 - tab_w/2 - 0.4, base[0]/2 + tab_w/2 + 0.4];
tab_end_y  = -pod_gap + dl_y1 + tab_l;      // end of the tab (card coordinates)
dl_y0      = dl_y1 - dongle_l;           // board edge with the antenna sockets
dh_ys      = [dl_y1 - dh_from_ph, dl_y0 + dh_from_end];
ph_face_y  = -pod_gap + dl_y1 + ph_over;  // mating face of the socket (card coordinates)
ph_zone_x  = [base[0]/2 - ph_w/2 - 0.4, base[0]/2 + ph_w/2 + 0.4];
ph_zone_y1 = ph_face_y + plug_out + 1.2;  // socket + plug + wire exit reach up to here

// Support segments on the long pod walls [y_from, y_to] - clear of the antennas below the lid
// (antennas: 2x 30 x 20 mm in a row; there is room between them and at the ends)
ant_y0          = -pod_gap + dl_y1 - dongle_l + 2;            // start of antenna 1 (pod end)


echo(str("Ueberstand aus dem Laptop: ", pod_l, " mm"));
echo(str("Pod-Breite: ", pod_w, " mm (Karte: 30 mm)"));
echo(str("Pod-Hoehe: ", pod_h, " mm (Karte: 6.8 mm)"));

/* ---------- original modules by Framework (CC BY 4.0) ---------- */
module rail(make_printable) {
    rail_depth = 0.81;
    rail_flat_h = 0.32;
    mirror([0, 1, 0]) {
        bottom_angle = 43.54;
        difference() {
            union() {
                translate([rail_depth, 0, -rail_flat_h]) rotate([0, 180+bottom_angle, 0]) cube([2, base[1]-side_wall, 2]);
                translate([-2+rail_depth, 0, -rail_flat_h]) cube([2, base[1]-side_wall, rail_flat_h]);
            }
            translate([-5+rail_depth, 0, 0]) cube([5, base[1]-side_wall, 5]);
        }
        pyramid_b = 3.23*sqrt(2);
        pyramid_t = 1.75*sqrt(2);
        pyramid_h = 1.0;
        pyramid_inset = 1.3+0.5;
        pyramid_step = 3.06;
        translate([-1.75/2+pyramid_inset, 0, -1.75/2]) rotate([-90, 0, 0]) rotate([0, 0, 45]) {
            if (latch_funnel) cylinder(r1 = pyramid_b/2, r2 = pyramid_t/2, h = pyramid_h, $fn=4);   // lead-in funnel (off: corner stays solid)
            cylinder(r = pyramid_t/2, h = pyramid_step+pyramid_h, $fn=4);
            translate([-0.1, 0.1, 0])cylinder(r = pyramid_t/2, h = pyramid_step+pyramid_h, $fn=4);
        }
        latch_l = latch_fix ? latch_l_fix : 2.67;
        latch_d = pyramid_inset;
        latch_h = 2.85;
        latch_wall = 1.39;
        translate([0, latch_wall, -latch_h]) cube([latch_d, latch_l, latch_h]);
        if (make_printable && !latch_fix) {
            translate([latch_d, latch_wall+latch_l, -latch_h]) rotate([0, 0, -180+45]) translate([0, -latch_l, 0]) cube([latch_d*2, latch_l, latch_h]);
        }
    }
}

module rib(thickness, height) {
    translate([-thickness/2, 0, 0]) difference() {
        cube([thickness, height, height]);
        translate([-thickness/2, height, 0]) rotate([45, 0, 0]) cube([thickness*2, height*2, height*2]);
    }
}

// ledge with a 45 degree underside (prints without supports), runs along y
// w = width at the top, at the wall at x = 0, sticks out towards +x
module ledge45(len, w) {
    rotate([90, 0, 0]) translate([0, 0, -len]) linear_extrude(len)
        polygon([[0, 0], [w, 0], [0, -w]]);
}

// snap nose: prism with a triangular cross-section (prints without supports)
// runs along x, sticks out towards -y, height h centred around z = 0
module snap_wedge(len, out, h) {
    rotate([90, 0, 90]) linear_extrude(len)
        polygon([[0, -h/2], [-out, 0], [0, h/2]]);
}

module fillet(radius, length) {
    translate([length, 0, 0]) rotate([0, -90, 0]) difference() {
        cube([radius, radius, length]);
        translate([radius, radius, -1]) cylinder(h = length+2, r = radius, $fn = 64);
    }
}

module usb_c_cutout(open_top) {
    translate([-usb_c_w/2+usb_c_r, 7-10+0.6, usb_c_r]) rotate([-90, 0, 0]) union() {
        translate([0, usb_c_r, 0]) cylinder(r = usb_c_r, h = 10, $fn = 64);
        translate([usb_c_w-usb_c_r*2, usb_c_r, 0]) cylinder(r = usb_c_r, h = 10, $fn = 64);
        cube([usb_c_w-usb_c_r*2, usb_c_r*2, 10]);
        translate([0, usb_c_r, 0]) cylinder(r2 = usb_c_r, r1 = 3.84/2, h = 10-7.7, $fn = 64);
        translate([usb_c_w-usb_c_r*2, usb_c_r, 0]) cylinder(r2 = usb_c_r, r1 = 3.84/2, h = 10-7.7, $fn = 64);
        translate([usb_c_w/2-usb_c_r, usb_c_r, 0]) scale([1.8, 1, 1]) rotate([0, 0, 45]) cylinder(r2 = usb_c_r*sqrt(2), r1 = 3.84/2*sqrt(2), h = 10-7.7, $fn = 4);
        if (open_top) {
            translate([-usb_c_r, -10+usb_c_r, 0]) cube([usb_c_w, 10, 10]);
        }
    }
}

/* ---------- card part (inside the laptop) ---------- */
module card_body() {
    extra = 0.1;
    inner = [base[0]-side_wall*2, base[1]-side_wall*2, base[2]-side_wall+extra];
    difference() {
        cube(base);
        difference() {
            notch = 1.0; notch_l = 3.0; notch_h = 3.8;
            // cavity, open towards the pod (y = 0)
            translate([side_wall, -1, side_wall]) cube([inner[0], inner[1]+side_wall+1, inner[2]]);
            translate([side_wall, inner[1]+side_wall-notch_l, side_wall+notch_h/2]) rotate([0, 0, -90]) rotate([0, 90, 0]) rib(notch_h, notch);
            translate([side_wall, inner[1]+side_wall-notch_l, side_wall]) cube([notch, notch_l, notch_h]);
            translate([inner[0]+side_wall, inner[1]+side_wall-notch_l, side_wall+notch_h/2]) rotate([0, 0, 180]) rotate([0, 90, 0]) rib(notch_h, notch);
            translate([inner[0]+side_wall-notch, inner[1]+side_wall-notch_l, side_wall]) cube([notch, notch_l, notch_h]);
        }
        // USB-C plug (lid open -> plug is inserted from above)
        translate([base[0]/2, base[1], usb_c_r+usb_c_h]) usb_c_cutout(true);
        // guide rails / latch
        translate([0, base[1], rail_h]) rail(true);
        translate([base[0], base[1], rail_h]) mirror([1, 0, 0]) rail(true);
        // edge as in the original
        // Bottom of the card end: the laptop floor has a 0.45 mm high lip
        // over the last 0.6 mm at the end of the bay
        // step at the bottom of the card end as in the Framework template (0.6 x 3.2 mm, rounded transition)
        if (end_notch) {
            ledge_cut = 0.6; ledge_cut_d = 3.2;
            translate([0, base[1]-ledge_cut_d, 0]) cube([base[0], ledge_cut_d, ledge_cut]);
            translate([base[0], base[1]-ledge_cut_d, 0]) rotate([0, 0, 180]) fillet(ledge_cut/2, base[0]);
        }
        // recess for the breakout board (outline from the Solder Party KiCad files):
        // main part 23.4 x 11.8 mm, in front of it a 13 mm wide tongue (5.9 mm) below the plug.
        // The tongue ends at bo_tab_end, the plug sticks out another 7.1 mm.
        translate([base[0]/2-(breakout_w+0.6)/2, bo_tab_end-17.7-0.3, breakout_floor])
            cube([breakout_w+0.6, 11.8+0.6, base[2]]);
        translate([base[0]/2-13.6/2, bo_tab_end-5.9-0.3, breakout_floor])
            cube([13.6, 5.9+0.6+1, usb_c_r+usb_c_h-usb_c_r-breakout_floor+0.01]);
    }
}

/* ---------- pod (outside the laptop, y < 0) ---------- */
module pod_body() {
    difference() {
        union() {
    y0 = -pod_l;
    difference() {
        translate([pod_x0, y0, 0]) cube([pod_w, pod_l, pod_h]);
        // interior
        translate([pod_x0+pod_wall, y0+pod_end_wall, pod_floor]) cube([pod_in_w, pod_in_l, pod_in_h+lid_t+1]);
        // passage to the card (same cross-section as the card cavity)
        // open at the top up to the lid step -> no bridge above the passage
        translate([base[0]/2-passage_w/2, -step_wall-1, side_wall]) cube([passage_w, step_wall+2, pod_h]);
        // antenna cable slot at the end (open up to the lid edge -> lay the cable in)
        if (ant_slot) translate([base[0]/2-ant_slot_w/2, y0-1, pod_h-lid_t-ant_slot_h]) cube([ant_slot_w, pod_wall+2, ant_slot_h+lid_t+1]);
    }
    // Hook strips on the inside of the walls: solid up to the lid (= lid support all around
    // + side guide for the modem), with pockets for the spring arms
    difference() {
        union() {
            for (m = [0, 1]) translate([m ? pod_x0+pod_wall+pod_in_w-clip_zone-0.01 : pod_x0+pod_wall-0.01, y0+pod_end_wall-0.01, pod_floor-0.01])
                cube([clip_zone+0.02, pod_in_l+0.02, pod_h-lid_t-pod_floor+0.01]);
        }
        for (c = clip_frames()) clip_frame(c) clip_pocket();
        // cable channel for both antenna cables: from below the board up to the antennas
        translate([pod_x0+pod_wall+coax_ch_wall, coax_ch_y[0]+pod_gap, pod_floor-0.02]) cube([clip_zone-coax_ch_wall+0.2, coax_ch_y[1]-coax_ch_y[0], pod_h]);
    }
    // (no support ledge at the end wall: it would block inserting the board)
    // Board upside down: rests flat on 4 supports below the mounting holes (no pins);
    // guided by the hook strips sideways, by step wall and end wall lengthwise
    for (x = dh_x, y = dh_ys) translate([x, y, pod_floor-0.01])
        cylinder(d = post_d, h = pcb_face_z - pod_floor + 0.01, $fn = 40);
    // stop between dongle and antenna bay (cables run above it)
    if (antenna_bay_l > 0)
        translate([pod_x0+pod_wall, y0+pod_end_wall+antenna_bay_l-1.2, pod_floor-0.01]) cube([pod_in_w, 1.2, dongle_under+dongle_pcb+0.01]);
        }
        sim_access();
        // clearance for the teeth on the board edges (open at the top -> board drops straight in)
        for (t = teeth_y, m = [0, 1])
            translate([m ? dongle_w + fit - 0.01 : -fit - teeth_relief, dl_y1 - t[1], pcb_face_z - 0.3])
                cube([teeth_relief + 0.01, t[1] - t[0], pod_h]);
        // clearance for the 4-pin connector (sticks out sideways past the board)
        translate([dongle_w + fit - 0.02, dl_y1 - uart_y[1], pcb_face_z + 1.3]) cube([uart_x - dongle_w - fit + 0.02, uart_y[1] - uart_y[0], pod_h]);
        for (c = clip_frames()) clip_frame(c) clip_groove();
        // thin the floor below the PH socket (the socket hangs below the board)
        translate([ph_zone_x[0], dl_y1 - ph_onboard - 0.6, ph_relief_z]) cube([ph_zone_x[1]-ph_zone_x[0], -dl_y1 + ph_onboard + 1.6, pod_floor]);
    }
}

// opening + thumb recess for the SIM card
module sim_access() {
    y0 = -pod_l;
    sz = (sim_side == "bottom") ? pcb_face_z - sim_h - 0.1 : pcb_face_z + dongle_pcb + 0.05;
    if (sim_wall == "end") {
        cx = base[0]/2 + sim_offset;
        translate([cx - sim_w/2, y0 - 1, sz]) cube([sim_w, pod_wall + 2 + (sim_side=="bottom" ? 0 : 0), sim_h + 0.2]);
        // thumb recess in the outer wall
        translate([cx, y0 - grip_r + pod_wall*0.6, -1]) cylinder(r = grip_r, h = sz + sim_h + 1.2, $fn = 64);
    } else {
        sx  = (sim_wall == "left") ? pod_x0 : pod_x0 + pod_w;
        dir = (sim_wall == "left") ? 1 : -1;
        cy  = dl_y1 - sim_from_ph + sim_offset;
        translate([sx - 1 - (dir < 0 ? pod_wall + clip_zone + ledge_w : 0), cy - sim_w/2, sz])
            cube([pod_wall + clip_zone + ledge_w + 2, sim_w, sim_h + 0.2]);
        // grip recess: reaches behind the SIM edge, open at the bottom
        xin = (sim_wall == "left") ? -sim_stick + sim_reach : dongle_w + sim_stick - sim_reach;
        if (sim_side == "bottom") translate([xin - dir*grip_r, cy, -1]) {
            cylinder(r = grip_r, h = sz + sim_h + 1.8, $fn = 72);
            translate([0, 0, sz + sim_h + 1.8 - 0.01]) cylinder(r1 = grip_r, r2 = grip_r - 3.5, h = 3.5, $fn = 72);
        } else {
            // SIM on top: recess only BELOW the slot, its ceiling is the slot ceiling -> wall above stays intact
            gr = sim_grip_r_top;
            translate([xin - dir*gr, cy, sz - 3.0]) cylinder(r = gr, h = 3.0 + sim_h + 0.2, $fn = 72);
        }
        // lead-in chamfer at the top and bottom of the slot (45 degrees -> prints without supports)
        translate([sx, cy, sz + (sim_h+0.2)/2]) rotate([90, 0, 0]) linear_extrude(sim_w, center = true)
            polygon([[-dir*1, -(sim_h+0.2)/2 - sim_flare - 1], [dir*(sim_flare+0.01), -(sim_h+0.2)/2 + 0.01],
                     [dir*(sim_flare+0.01), (sim_h+0.2)/2 - 0.01], [-dir*1, (sim_h+0.2)/2 + sim_flare + 1]]);
    }
}

// ---------- snap hooks on the pod (inside) ----------
// Local coordinate system of a hook: inner wall face at x = 0 (pod interior = +x),
// hook centred at y = 0, z as global.
function clip_frames() = concat(
    [for (y = pod_clip_ys_l) [pod_x0+pod_wall, y, 0]],                     // left wall
    [for (y = pod_clip_ys_r) [pod_x0+pod_w-pod_wall, y, 180]],             // right wall
    [for (dx = pod_end_snap_dx) [base[0]/2+dx, -pod_l+pod_wall, 90]]                 // end wall
);
module clip_frame(c) { translate([c[0], c[1], 0]) rotate([0, 0, c[2]]) children(); }
clip_lead_h = clip_hook / tan(30);                  // lead-in 30 degrees from vertical
clip_hold_h = clip_hook;                            // holding face 45 degrees (prints without supports)
clip_bot_z  = clip_tip_z - clip_lead_h;
clip_tip_x  = clip_gap - clip_hook;                 // hook tip inside the wall (negative = inside the wall)
// Hook groove on the inside of the wall: hook cross-section + clearance.
// Ceiling 45 degrees, floor steep (30 degrees from vertical) -> prints without supports.
module clip_groove() {
    w  = clip_w + 2*clip_clear;
    zl = clip_tip_z - (-clip_tip_x)/(clip_gap-clip_tip_x)*clip_lead_h - 1.5*clip_clear;   // bottom at the wall face
    zh = clip_tip_z + (-clip_tip_x) + 1.5*clip_clear;                                      // top at the wall face
    translate([0, w/2, 0]) rotate([90, 0, 0]) linear_extrude(w)
        polygon([[0.01, zl], [clip_tip_x-clip_clear, clip_tip_z], [0.01, zh]]);
}
module clip_pocket() {
    // pocket in the hook strip: room for spring arm + flexing, open to the top and to the modem
    translate([-0.02, -clip_w/2-0.3, clip_bot_z-0.3]) cube([clip_zone+0.05, clip_w+0.6, pod_h]);
}
module clip_ledge_cut() {
    // cut the modem support ledge below the spring arm (arm flexes inwards here)
    translate([clip_zone-0.05, -clip_w/2-0.3, clip_bot_z-0.3]) cube([ledge_w+0.1, clip_w+0.6, ledge_z-clip_bot_z+0.31]);
}
module clip_spring() {
    // spring arm below the lid, hook facing outwards
    top = pod_h - lid_t;
    translate([0, clip_w/2, 0]) rotate([90, 0, 0]) linear_extrude(clip_w)
        polygon([[clip_gap, clip_bot_z], [clip_gap+clip_t, clip_bot_z], [clip_gap+clip_t_root, top-pod_clip_fillet],
                 [clip_gap+clip_t_root+pod_clip_fillet, top+0.01], [clip_gap, top+0.01]]);
    translate([0, clip_w/2, 0]) rotate([90, 0, 0]) linear_extrude(clip_w)
        polygon([[clip_gap+0.01, clip_bot_z+0.05], [clip_tip_x, clip_tip_z], [clip_gap+0.01, clip_tip_z+clip_hold_h]]);
}

// ---------- snap hooks in the card part ----------
function cclip_frames() = concat([for (y = card_clip_ys) [side_wall, y, 0]], [for (y = card_clip_ys) [base[0]-side_wall, y, 180]]);
function eclip_frames() = [for (x = end_clip_xs) [x, base[1]-side_wall, 270]];
corner_clip_x = side_wall + corner_g + 0.2 + corner_clip_w/2;
function kclip_frames() = [[corner_clip_x, -pod_gap, 90], [base[0]-corner_clip_x, -pod_gap, 90]];
cclip_gap   = 0.35;   // gap between spring arm and wall (FDM friendly)
cclip_clear = 0.25;   // clearance of the hook groove
cclip_tip_x = cclip_gap - cclip_hook;
cclip_bot_z = cclip_tip_z - cclip_hook/tan(cclip_lead);
module cclip_spring(w = cclip_w) {
    top = base[2] - card_lid_t;
    // tapered arm + fillet at the root
    translate([0, w/2, 0]) rotate([90, 0, 0]) linear_extrude(w)
        polygon([[cclip_gap, cclip_bot_z], [cclip_gap+cclip_t, cclip_bot_z], [cclip_gap+cclip_t_root, top-clip_fillet],
                 [cclip_gap+cclip_t_root+clip_fillet, top+0.01], [cclip_gap, top+0.01]]);
    translate([0, w/2, 0]) rotate([90, 0, 0]) linear_extrude(w)
        polygon([[cclip_gap+0.01, cclip_bot_z+0.05], [cclip_tip_x, cclip_tip_z], [cclip_gap+0.01, cclip_tip_z+cclip_hook]]);
}
module cclip_groove(cw = cclip_w) {
    w  = cw + 2*cclip_clear;
    zl = cclip_tip_z - (-cclip_tip_x)/(cclip_gap-cclip_tip_x)*(cclip_tip_z-cclip_bot_z) - 1.5*cclip_clear;
    zh = cclip_tip_z + (-cclip_tip_x) + 1.5*cclip_clear;
    translate([0, w/2, 0]) rotate([90, 0, 0]) linear_extrude(w)
        polygon([[0.01, zl], [cclip_tip_x-cclip_clear, cclip_tip_z], [0.01, zh]]);
}
module cclip_floor_cut(w = cclip_w) {
    // recess the floor a little below the arm (outside stays smooth)
    translate([-0.02, -w/2-0.3, cclip_bot_z-0.2]) cube([cclip_gap+cclip_t_root+0.3, w+0.6, side_wall-cclip_bot_z+0.21]);
}
module cclip_seat_cut() {
    // cut the lid support ledge where the spring arm hangs
    translate([-0.02, -cclip_w/2-0.3, cclip_bot_z-0.2]) cube([cclip_gap+cclip_t_root+clip_fillet+0.3, cclip_w+0.6, base[2]]);
}

// card lid: support ledges in the side walls
card_lid_t  = 1.2;
seat_w = 1.2;   // lid support on the card walls (45 degrees, larger = prints cleaner)
// Support as a continuous ledge from the step wall (runs flush into the corner gusset),
// at the hooks it fades out at 45 degrees instead of being cut off bluntly.
// seg = [y_start, y_end, fade in?, fade out?]
function seat_segments() = let(
    cut = [for (y = card_clip_ys) [y - cclip_w/2 - 0.6, y + cclip_w/2 + 0.6]],
    y0 = -pod_gap - 0.01, y1 = base[1] - side_wall + 0.01)
    [[y0, cut[0][0], false, true], [cut[0][1], cut[1][0], true, true], [cut[1][1], y1, true, false]];
module seat_ledge(sg, w) {
    len = sg[1] - sg[0];
    a = sg[2] ? w : 0;  b = sg[3] ? w : 0;
    // cross-section: triangle at the wall, top edge level, underside 45 degrees
    module tri(wi) rotate([90, 0, 0]) linear_extrude(0.01, center = true) polygon([[0, 0], [max(wi, 0.01), 0], [0, -max(wi, 0.01)]]);
    if (len > 2*w + 0.5 || (len > w + 0.5 && !(sg[2] && sg[3])))
        hull() {
            translate([0, 0, 0])   tri(sg[2] ? 0.01 : w);
            translate([0, a, 0])   tri(w);
            translate([0, len-b, 0]) tri(w);
            translate([0, len, 0]) tri(sg[3] ? 0.01 : w);
        }
}
module card_lid_seat() {
    for (sg = seat_segments(), m = [0, 1])
        translate([m ? base[0] : 0, 0, 0]) mirror([m, 0, 0])
            translate([side_wall-0.01, sg[0], base[2]-card_lid_t]) seat_ledge(sg, seat_w+0.01);
}

// card section between pod and laptop (pod_gap long): walls + floor like the card
module card_extension() {
    translate([0, -pod_gap-0.01, 0]) difference() {
        cube([base[0], pod_gap+0.02, base[2]]);
        translate([side_wall, -0.01, side_wall]) cube([base[0]-2*side_wall, pod_gap+0.04, base[2]]);
    }
}

// chamfers on the lower outer edges (elephant foot)
module bottom_chamfers() {
    c = ef_chamfer;
    // card: long edges
    for (m = [0, 1]) translate([m ? base[0] : 0, 0, 0]) mirror([m, 0, 0])
        translate([0, 0, 0]) rotate([-90, 0, 0]) linear_extrude(base[1]) polygon([[-0.01, 0.01], [c, 0.01], [-0.01, -c]]);
    // pod: long edges
    for (m = [0, 1]) translate([m ? pod_x0+pod_w : pod_x0, -pod_l-pod_gap, 0]) mirror([m, 0, 0])
        rotate([-90, 0, 0]) linear_extrude(pod_l) polygon([[-0.01, 0.01], [c, 0.01], [-0.01, -c]]);
    // pod: outer end edge
    translate([pod_x0, -pod_l-pod_gap, 0]) rotate([0, 90, 0]) linear_extrude(pod_w)
        polygon([[0.01, -0.01], [0.01, c], [-c, -0.01]]);
}

// corner reinforcements inside the card part at the transition to the pod
// Stops for the USB-C board: take plug-in and pull-out forces directly in the base
// (instead of loading the lid hooks)
bo_y0 = bo_tab_end - 17.7;          // rear edge of the board
bo_y1 = bo_y0 + 11.8;               // shoulder in front of the tongue
module bo_stops() {
    top = base[2] - card_lid_t;     // up to the lid (supports it as well)
    for (m = [0, 1]) translate([m ? base[0] : 0, 0, 0]) mirror([m, 0, 0]) {
        // front: shoulder of the board rests here -> pulling the card out of the laptop
        translate([side_wall-0.01, bo_y1+0.3-0.01, side_wall-0.01])   // up to the side wall: no gap, stiffer
            cube([base[0]/2-13.6/2-side_wall+0.01, 1.2, top-side_wall+0.01]);
        // rear: rear edge rests here -> pushing the card into the laptop (cables run free in the middle)
        translate([base[0]/2-(breakout_w+0.6)/2+0.4, bo_y0-0.3-1.6+0.01, side_wall-0.01])
            cube([4.6, 1.6, top-side_wall+0.01]);   // up to the lid -> supports it
        // 45 degree brace to the rear: stop cannot fold over (narrower than the stop, GND wire stays free)
        let(yb = bo_y0-0.3-1.6+0.02, hgt = top-side_wall)
            translate([base[0]/2-(breakout_w+0.6)/2+0.4, yb, side_wall-0.01]) rotate([90, 0, 90]) linear_extrude(4.05)
                polygon([[0, 0], [0, hgt], [-hgt, 0]]);
    }
}
module junction_gussets() {
    // solid corner block: flush with the step wall (also across pod_gap), carries the corner hook
    for (m = [0, 1]) translate([m ? base[0]-side_wall : side_wall, 0, side_wall-0.01])
        mirror([m, 0, 0]) linear_extrude(base[2]-card_lid_t-side_wall+0.01)
            polygon([[-0.01, -pod_gap-0.02], [corner_g, -pod_gap-0.02], [-0.01, -pod_gap+corner_g]]);
}

module base_part() {
    difference() {
        union() {
            card_body(); card_lid_seat(); junction_gussets(); bo_stops();
            // rib on the side wall between the two side hooks: from the floor up to the lid
            // (stiffens the wall and supports the lid; stays clear of the USB-C board)
            for (m = [0, 1]) translate([m ? base[0] : 0, 0, 0]) mirror([m, 0, 0])
                let(ya = card_clip_ys[0] + cclip_w/2 + 0.3 + 0.15, yb = card_clip_ys[1] - cclip_w/2 - 0.3 - 0.15)
                    translate([side_wall - 0.01, ya, 0.5]) cube([base[0]/2 - (breakout_w + 0.6)/2 - 0.1 - side_wall + 0.01, yb - ya, base[2] - card_lid_t - 0.5]);
            // card side of the step wall: vertical block
            // (side wall is wider here, up to 0.2 mm in front of the corner hook's arm)
            for (m = [0, 1]) translate([m ? base[0] : 0, 0, 0]) mirror([m, 0, 0])
                let(x0 = side_wall - 0.01, x1 = corner_clip_x - corner_clip_w/2 - 0.2, hgt = base[2] - card_lid_t - side_wall)
                    translate([x0, -pod_gap - 0.02, side_wall - 0.01]) cube([x1 - x0, hgt + 0.02, hgt + 0.01]);
            // card side at the side wall: solid from the step wall to the first side hook,
            // as wide as the corner block (up to 0.2 mm in front of the corner hook's arm)
            for (m = [0, 1]) translate([m ? base[0] : 0, 0, 0]) mirror([m, 0, 0])
                let(ya = -pod_gap - 0.01, yb = card_clip_ys[0] - cclip_w/2 - 0.3 - 0.15)
                    translate([side_wall - 0.01, ya, side_wall - 0.01]) cube([corner_clip_x - corner_clip_w/2 - 0.2 - side_wall + 0.01, yb - ya, base[2] - card_lid_t - side_wall + 0.01]);
            // 45 degree braces on the pod side of the step wall (left/right of the socket passage):
            // the wall stands free there -> weak spot. From the passage into the corner.
            for (m = [0, 1]) translate([m ? base[0] : 0, 0, 0]) mirror([m, 0, 0])
                let(x0 = pod_x0 + pod_wall - 0.01, x1 = base[0]/2 - passage_w/2, hgt = lower_wall - pod_floor)   // into the wall (merges with the hook strip), the board support grows out of the slope
                    translate([x0, -pod_gap - step_wall + 0.01, pod_floor - 0.01]) rotate([90, 0, 90]) linear_extrude(x1 - x0)
                        polygon([[0, 0], [0, hgt], [-hgt, 0]]);
            // lower latch edge at the card end without slope: land in front of the latch pocket is level at 2.48 mm
            // (wall and ceiling of the latch channel stay original)
            for (m = [0, 1]) translate([m ? base[0] : 0, 0, 0]) mirror([m, 0, 0])
                translate([0, base[1] - 1.39 - 0.01, rail_h - 2.85 - 0.01]) cube([3.4, 1.39 + 0.01, 2.48 - (rail_h - 2.85) + 0.01]);   // 3.4: this is how far the funnel cuts inwards
            translate([0, -pod_gap, 0]) pod_body();
            card_extension();
        }
        if (ef_chamfer > 0) bottom_chamfers();
        for (c = cclip_frames()) clip_frame(c) { cclip_groove(); cclip_seat_cut(); }
        // re-cut the spring arm pockets after all additions (the step slope runs into the hook strip)
        translate([0, -pod_gap, 0]) for (c = clip_frames()) clip_frame(c) clip_pocket();
        // recess the pod floor below the spring arms
        translate([0, -pod_gap, 0]) for (c = clip_frames()) clip_frame(c)
            translate([-0.02, -clip_w/2-0.3, clip_bot_z-0.3]) cube([clip_zone+0.05, clip_w+0.6, pod_floor-clip_bot_z+0.31]);
        for (c = eclip_frames()) clip_frame(c) { cclip_groove(end_clip_w); cclip_floor_cut(end_clip_w); }
        for (c = kclip_frames()) clip_frame(c) { cclip_groove(corner_clip_w); cclip_floor_cut(corner_clip_w); }
        // thin the floor below PH socket + plug in the card part (inside only)
        translate([ph_zone_x[0], -pod_gap-step_wall-0.5, ph_relief_z]) cube([ph_zone_x[1]-ph_zone_x[0], ph_zone_y1+pod_gap+step_wall+0.5, side_wall]);
        // the upper step wall between card and pod is part of the lid
        translate([side_wall, -step_wall-pod_gap-0.01, lower_wall])
            cube([base[0]-2*side_wall, step_wall+0.02, pod_h]);
    }
}

/* ---------- lids ---------- */
gap = 0.2;
// TWO lids (both print without supports, top side on the bed):
//  lid_pod()  = pod lid with step towards the card and 5 hooks
//  lid_card() = card lid with USB block, hold-downs and 8 hooks
// They snap in independently.
module lid() { lid_pod(); lid_card(); }

module lid_pod() translate([0, -pod_gap, 0]) lid_pod_local();
module lid_pod_local() {
    t = card_lid_t;
    y0 = -pod_l;
    difference() {
    union() {
        // step between card and pod: sits ABOVE the tongue of the card lid (overlap)
        translate([side_wall+gap, -step_wall+gap, lid_overlap_z])
            cube([base[0]-2*side_wall-2*gap, step_wall-gap, pod_h-lid_overlap_z]);
        // pod part
        translate([pod_x0+pod_wall+gap, y0+pod_end_wall+gap, pod_h-lid_t])
            cube([pod_in_w-2*gap, (-step_wall-gap) - (y0+pod_end_wall+gap), lid_t]);
        // web between pod part and step (only between the columns of the base)
        translate([side_wall+gap, -step_wall-gap-0.01, pod_h-lid_t])
            cube([base[0]-2*side_wall-2*gap, 2*gap+0.5, lid_t]);
        // reinforcement: 45 degree fillet between step and pod part (inside)
        translate([side_wall+gap, -step_wall+gap, pod_h-lid_t])
            rotate([0, 90, 0]) linear_extrude(base[0]-2*side_wall-2*gap)
                polygon([[0, 0], [2.5, 0], [0, -2.5]]);
        // cross ribs press the board down at both ends (between the corner hold-downs)
        for (y = hold_rib_y) translate([dh_x[0]+dh_post_d/2+0.3, y + pod_gap - 0.6, pcb_face_z + dongle_pcb]) {
            cube([dh_x[1]-dh_x[0]-dh_post_d-0.6, 1.2, pod_h - lid_t - pcb_face_z - dongle_pcb + 0.01]);
            // 45 degree fillets on both sides at the root (0.6 mm: antenna is right next to it)
            for (sd = (y == hold_rib_y[0] ? [1] : [0, 1])) translate([0, sd ? 1.2 : 0, pod_h - lid_t - pcb_face_z - dongle_pcb]) mirror([0, sd ? 0 : 1, 0])   // none at the rear
                rotate([90, 0, 90]) linear_extrude(dh_x[1]-dh_x[0]-dh_post_d-0.6) polygon([[-0.01, 0.01], [0.6, 0.01], [-0.01, -0.6]]);
        }
        // hold-downs: press the 4 board corners onto the supports
        for (x = dh_x, y = dh_ys) translate([x, y, pcb_face_z + dongle_pcb])
            cylinder(d = dh_post_d, h = pod_h - lid_t - pcb_face_z - dongle_pcb + 0.01, $fn = 40);
    }
        // optional antenna pocket (ant_recess)
        if (ant_recess > 0) translate([ant_rec_x[0], dl_y0 + ant_rec_dy[0], pod_h - lid_t - 0.01])
            cube([ant_rec_x[1] - ant_rec_x[0], ant_rec_dy[1] - ant_rec_dy[0], ant_recess + 0.01]);
        if (ant_recess > 0) translate([25, dl_y1 - uart_y[1], pod_h - lid_t - 0.01]) cube([uart_x - 25, uart_y[1] - uart_y[0] - 0.35, ant_recess + 0.01]);
        // notch the step above the PH socket (socket reaches ph_lid_z - 0.2)
        translate([ph_zone_x[0], -step_wall-0.5, base[2]-card_lid_t-0.01]) cube([ph_zone_x[1]-ph_zone_x[0], step_wall+1, ph_lid_z-(base[2]-card_lid_t)+0.01]);
        // notch the step above the board tab
        translate([tab_zone_x[0], -step_wall-0.5, base[2]-card_lid_t-0.01]) cube([tab_zone_x[1]-tab_zone_x[0], tab_end_y+pod_gap+step_wall+0.7, pcb_face_z+dongle_pcb+0.2-(base[2]-card_lid_t)+0.01]);
    }
    if (lid_clips) for (c = clip_frames()) clip_frame(c) clip_spring();
}

module lid_card() {
    t = card_lid_t;
    difference() {
        union() {
            // card part, flush with the top of the card (z = 5.6 .. 6.8), starts behind the step
            // plate + tongue below the step of the pod lid (rests on the transition wall there)
            translate([side_wall+gap, -pod_gap-step_wall+gap, base[2]-t])
                cube([base[0]-side_wall*2-gap*2, base[1]-side_wall-2*gap+pod_gap+step_wall, t-card_top_relief]);
            // block above the USB-C plug
            translate([base[0]/2-usb_c_w/2+gap, base[1]-side_wall-gap, usb_c_r+usb_c_h])
                cube([usb_c_w-gap*2, side_wall+gap, base[2]-card_top_relief-(usb_c_r+usb_c_h)]);
        }
        translate([base[0]/2, base[1], usb_c_r+usb_c_h]) usb_c_cutout(false);
        // thinned on the inside above PH socket and plug (0.7 mm remain)
        translate([ph_zone_x[0], -pod_gap-step_wall-0.5, base[2]-card_lid_t-0.01]) cube([ph_zone_x[1]-ph_zone_x[0], ph_zone_y1+pod_gap+step_wall+0.5, ph_lid_z-(base[2]-card_lid_t)+0.01]);
        // notch the tongue above the board tab
        translate([tab_zone_x[0], -pod_gap-step_wall-0.5, base[2]-card_lid_t-0.01]) cube([tab_zone_x[1]-tab_zone_x[0], tab_end_y+0.2+pod_gap+step_wall+0.5, card_lid_t+0.1]);
        // no chamfer on the lid edges: against elephant foot use the slicer's
        // "Elephant foot compensation", about 0.2 mm
    }
    // hold-downs for the breakout board: stamp on the board + pin into the mounting hole
    pcb_top = breakout_floor + breakout_pcb;
    lid_u = base[2] - t;   // underside of the lid
    for (sx = [-1, 1]) translate([base[0]/2 + sx*bo_hole_dx, bo_hole_y, 0]) {
        // D-shaped stamp: flattened towards the wall so the spring arm next to it stays free
        intersection() {
            union() {
                translate([0, 0, pcb_top - hold_press]) cylinder(d = 4.6, h = lid_u - pcb_top + hold_press + 0.01, $fn = 48);
                // 45 degree fillet at the root: stamp does not snap off the lid
                translate([0, 0, lid_u - 1.2]) cylinder(d1 = 4.6, d2 = 4.6 + 2*1.2, h = 1.21, $fn = 48);
            }
            // distance hole centre -> free area in front of the spring arm (wall + gap + arm + fillet + 0.3);
            // forwards up to just before the stops in the base
            let(free = base[0]/2 - bo_hole_dx - (side_wall + cclip_gap + cclip_t_root + clip_fillet + 0.3),
                fwd = bo_y1 + 0.3 - 0.15 - bo_hole_y)
                translate([sx < 0 ? -free : -5, -5, 0]) cube([5 + free, 5 + fwd, base[2]]);
        }
        // pin into the mounting hole (2.7 mm): 2.4 mm -> hardly any play
        translate([0, 0, breakout_floor + 0.15]) cylinder(d = 2.4, h = pcb_top - breakout_floor, $fn = 32);
        translate([0, 0, breakout_floor + 0.15]) cylinder(d1 = 1.8, d2 = 2.4, h = 0.4, $fn = 32);
    }
    // saddle on the flat top of the USB-C plug: holds the plug itself from above
    usb_top = usb_c_r + usb_c_h + usb_c_r;
    translate([base[0]/2 - 5.6/2, bo_y1 + 0.6, usb_top + 0.05]) cube([5.6, base[1] - side_wall - 0.2 - (bo_y1 + 0.6), lid_u - usb_top - 0.05 + 0.01]);
    // pressure pads on the rear board corners (next to the solder pads, wires stay free)
    for (m = [0, 1]) translate([m ? base[0] : 0, 0, 0]) mirror([m, 0, 0])
        translate([base[0]/2 - breakout_w/2 + 1.0, bo_y0 + 0.3, pcb_top - hold_press]) {
            cube([3.2, 1.6, lid_u - pcb_top + hold_press + 0.01]);
            // fillet at the root: 1 mm (45 degrees) towards the board centre and the front, only 0.4 to the rear
            // (the stop in the base is there), none towards the wall (spring arm)
            pf = 1.0;
            hull() {
                translate([0, 0, lid_u - pcb_top - pf]) cube([3.2, 1.6, 0.01]);
                translate([0, -0.4, lid_u - pcb_top]) cube([3.2 + pf, 1.6 + 0.4 + pf, 0.01]);
            }
        }
    if (lid_clips) for (c = cclip_frames()) clip_frame(c) cclip_spring();
    if (lid_clips) for (c = eclip_frames()) clip_frame(c) cclip_spring(end_clip_w);
    if (lid_clips) for (c = kclip_frames()) clip_frame(c) cclip_spring(corner_clip_w);
}

// print orientation: top side on the bed
module lid_pod_print()  rotate([180, 0, 0]) translate([0, 0, -pod_h])   lid_pod();
module lid_card_print() rotate([180, 0, 0]) translate([0, 0, -(base[2]-card_top_relief)]) lid_card();

/* ---------- output ---------- */
if (part == "base") base_part();
else if (part == "lid") {                 // both lids side by side, ready to print
    lid_pod_print();
    translate([40, 0, 0]) lid_card_print();
}
else if (part == "lid_pod")  lid_pod_print();
else if (part == "lid_card") lid_card_print();
else if (part == "lid_assembled") lid();
else if (part == "assembly") {
    color("dimgray") base_part();
    color("silver", 0.8) lid();
}
else if (part == "print_all") {     // all three parts side by side, ready to print
    base_part();
    translate([45, 0, 0]) lid_pod_print();
    translate([85, 0, 0]) lid_card_print();
}
