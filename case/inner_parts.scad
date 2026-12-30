// ---------- internals (view only): board UPSIDE DOWN ----------
// Coordinates as in the case: card y = 0 .. 32, pod y < 0, z = 0 floor.
module wire(pts, d=0.9) {
    for (i = [0:len(pts)-2]) hull() { translate(pts[i]) sphere(d=d, $fn=12); translate(pts[i+1]) sphere(d=d, $fn=12); }
}
y_e   = -pod_gap + dl_y1;              // board edge with the PH socket
dy0   = y_e - dongle_l;                // board edge with the antenna sockets
pcb_t = pcb_face_z + dongle_pcb;       // top side of the board (back side with the SIM holder)
sim_cy = y_e - sim_from_ph + sim_offset;
ipex_x = [8.9, 14.8, 21.3];            // MAIN, GPS, DIV (mirrored, from photo)
ipex_y = dy0 + 2.4;
ant_y  = [dy0 + 3.4, dy0 + 23.7];      // two antennas below the pod lid
ant_z  = pod_h - lid_t + ant_recess - 0.2;
cx_y   = [-45.4, -44.1];               // MAIN / DIV in the cable channel
cx_z   = pcb_face_z - 1.7;             // below the board
cx_top = ant_z - 1.0;                  // below the antennas
pin_x  = [12, 18, 14, 16];             // connector contacts per wire GND, VBUS, D+, D- (socket: GND D+ D- 5V)
pad_x  = [for (p = [0, 1, 3, 4]) base[0]/2-6.35+p*2.54];   // GND VBUS D+ D- on the USB-C board
plug_y0 = ph_face_y - 3.4;
plug_y1 = ph_face_y + plug_out;

module inner_pcb() {
    translate([base[0]/2-breakout_w/2, bo_tab_end-17.7, 0.6]) cube([breakout_w, 11.8, 1.6]);
    translate([base[0]/2-6.5, bo_tab_end-5.9, 0.6]) cube([13, 5.9, 1.6]);
    // dongle board with mounting holes
    difference() {
        union() {
            translate([0, dy0, pcb_face_z]) cube([dongle_w, dongle_l, dongle_pcb]);
            translate([base[0]/2-tab_w/2, y_e-0.01, pcb_face_z]) cube([tab_w, tab_l+0.01, dongle_pcb]);   // tab below the PH socket
        }
        for (x = dh_x, y = dh_ys) translate([x, y - pod_gap, pcb_face_z - 1]) cylinder(d = 2.0, h = 4, $fn = 24);
    }
}
module inner_metal() {
    // USB-C plug of the breakout board
    hull() for (dx = [-usb_c_w/2+usb_c_r, usb_c_w/2-usb_c_r])
        translate([base[0]/2+dx, bo_tab_end+7.1-13.2, usb_c_r+usb_c_h]) rotate([-90,0,0]) cylinder(r=usb_c_r, h=13.2, $fn=24);
    // EG25-G module (below the board)
    translate([0.5, y_e-4.8-32, pcb_face_z-module_h]) cube([29, 32, module_h]);
    // micro SIM holder (top, right edge)
    translate([dongle_w-15, y_e-29.4-7.8, pcb_t]) cube([15, 15.6, 1.4]);
    // tall parts top left: 2 tantalums, 2R2 inductor
    translate([0.95, y_e-40.3, pcb_t]) cube([4.9, 6.3, 2.2]);
    translate([4.3, y_e-16.4, pcb_t]) cube([4.8, 4.7, 2.2]);
}
module inner_label() translate([8, y_e-4.8-21, pcb_face_z-module_h-0.05]) cube([14, 9, 0.05]);
module inner_gold() {
    for (i = [0:5]) translate([base[0]/2-6.35+i*2.54, bo_tab_end-16.3, 2.2]) cylinder(d=1.4, h=0.1, $fn=16);
    for (x = ipex_x) translate([x, ipex_y, pcb_face_z-1.2]) cylinder(d=2.0, h=1.2, $fn=20);
}
module inner_ph() {
    // socket hangs below the board and sticks out past the edge into the card part
    difference() {
        translate([base[0]/2-ph_w/2, y_e-ph_onboard, pcb_face_z-ph_h]) cube([ph_w, ph_onboard+ph_over, ph_h]);
        translate([base[0]/2-4.975, ph_face_y-3.6, pcb_face_z-ph_h+0.4]) cube([9.95, 3.61, ph_h-0.8]);
    }
    // 4-pin connector (UART) at the top right edge, 3.4 mm tall
    translate([26, y_e-19.4, pcb_t]) cube([4.35, 10.6, 3.4]);
    for (d = [17.8, 11.2]) translate([30.3, y_e-d, pcb_t+0.3]) cube([0.97, 1.0, 2.8]);
    for (x = pin_x) translate([x-0.25, ph_face_y-3.65, pcb_face_z-ph_h/2-0.25]) cube([0.5, 1.6, 0.5]);
}
module inner_plug() translate([base[0]/2-4.85, plug_y0, pcb_face_z-ph_h+0.5]) cube([9.7, plug_y1-plug_y0, ph_h-1.0]);
function wire_pts(i, t=0) = let(x0 = pad_x[i], x1 = pin_x[i], zc = pcb_face_z-ph_h/2, l = t*0.6)
    concat([[x1, plug_y1-0.4, zc]], i == 1 ? [[x1, plug_y1+1.6, 4.4], [x0, 10.2, 4.4]] : [[x1, plug_y1+1.6, zc]], [[x0, 11.5, 3.1], [x0, 13.3, 3.2+l*.25], [x0, 14.7, 2.75+l*.7], [x0, 15.3-t*.2, 2.68+l]]);
module inner_wire(i) wire(wire_pts(i), 0.8);
module inner_sim() translate([dongle_w-13, sim_cy-6, pcb_t+0.3]) cube([15, 12, 0.76]);
// MAIN -> antenna 1, DIV -> antenna 2: below the board to the channel on the left, up, above the board to the antenna
function coax_pts(i) = let(x = ipex_x[i == 0 ? 0 : 2], yc = cx_y[i])
    i == 0 ? [[x, ipex_y, cx_z], [x, yc, cx_z], [-0.9, yc, cx_z], [-0.9, yc, cx_top], [1.5, yc, cx_top]]
           : [[x, ipex_y, cx_z], [x, yc, cx_z], [-0.9, yc, cx_z], [-0.9, yc, cx_top], [0.25, yc, cx_top], [0.25, ant_y[1] + 1.0, cx_top], [2.0, ant_y[1] + 1.0, cx_top]];
module inner_coax() {
    for (i = [0, 1]) wire(coax_pts(i), 1.13);
    for (x = [ipex_x[0], ipex_x[2]]) translate([x, ipex_y, pcb_face_z-2.2]) cylinder(d=2.0, h=1.0, $fn=20);   // U.FL plug
}
module inner_ant() for (y = ant_y) translate([0.2, y, ant_z]) cube([30, 20, 0.2]);
// pigtail ends of the antennas (U.FL) below the antennas
module inner_pig() { translate([1.5+0.6, cx_y[0], cx_top]) rotate([0,90,0]) cylinder(d=1.6, h=1.4, $fn=16);  translate([2.0+0.6, ant_y[1]+1.0, cx_top]) rotate([0,90,0]) cylinder(d=1.6, h=1.4, $fn=16); }
