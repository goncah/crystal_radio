// Illustrations for the assembly guide. Rendered by build_guide.py.
use <../crystal_radio.scad>
SCENE = "cover";
$fa = 4; $fs = 0.6;
// Same values as crystal_radio.scad ("use" imports modules, not variables)
CAP_X = -40; COIL_X = 55; FRONT = 3; PILLAR = 14; D = 75; BACK = 4;
STATOR_T = 2.4; ROTOR_T = 3; ROTOR_Z = 5.55; PX = [-72,-36,0,36,72]; PY = -22;
COIL_Z = FRONT + PILLAR; CORNER = [92, 52]; TUBE = 35;
L2_Z = 20; L1_Z = 39.9; WIRE = 0.235;   // L2_Z: first turn

CASE = "#8a5a3c"; IVORY = "#efe6d2"; GOLD = "#d9a93f"; CU = "#cf7a3c"; INK = "#f5ead2";

// Knurled parts come from the STLs: their preview shows slivers otherwise
module part(n) import(str("../print/stl/", n, ".stl"), convexity = 10);
module cut(c) color(c) render() intersection() { children(); translate([0, PY - 25, 40]) cube([18, 50, 60]); }

module ctub() {
    color(CASE) tub();
    color(INK) translate([0, 0, -0.05]) linear_extrude(0.3) {   // filled engraving
        translate([CAP_X, 0]) dial2d();
        translate([CAP_X, -44]) label("CRYSTAL RADIO", 8, true);
        translate([CAP_X, -53]) square([82, 1.2], center = true);
        translate([COIL_X, 0]) difference() { circle(42.2); circle(41); }
    }
}
module cpanel() {
    color(CASE) back_panel();
    color(INK) translate([0, 0, D - 0.25]) linear_extrude(0.3) {
        translate([PX[0], PY + 17]) label("ANT 1", 6);
        translate([PX[1], PY + 17]) label("ANT 2", 6);
        translate([PX[2], PY + 17]) label("GND", 6);
        translate([54, PY + 17]) label("PHONES", 6);
        translate([0, 32]) label("CRYSTAL RADIO", 10);
        translate([0, 19]) label("530 - 1600 kHz", 6);
    }
}
module pads() color(CU) for (x = PX) translate([x, PY, D]) linear_extrude(0.2)
    difference() { square(20, center = true); circle(4.3); translate([0, -9.4]) circle(1); }
module turns(z, n) color(CU) for (i = [0:n-1]) translate([0, 0, z + (i + 0.5)*WIRE])
    rotate_extrude($fn = 90) translate([TUBE + 0.11, 0]) circle(d = 0.205, $fn = 8);
module lead_in() color(CU) for (a = [-5:-5:-75]) line(          // holes A to first turn
    [35.2*cos(a), 35.2*sin(a), 5 + (-a-5)/75*15.1], [35.2*cos(a-5), 35.2*sin(a-5), 5 + (-a)/75*15.1], 0.4);
module coil(l2 = 52, l1 = 12) {
    lead_in();
    color(IVORY) coil_former();
    if (l2 > 0) turns(L2_Z, l2);
    if (l1 > 0) turns(L1_Z, l1);
}
module stator_foil() color(CU) translate([0, 0, STATOR_T]) linear_extrude(0.12) {
    half_ring(180);
    translate([-10, -58]) square([20, 15]);
}
module rotor_foil() color(CU) {
    translate([0, 0, ROTOR_T]) linear_extrude(0.12) { half_ring(0); translate([-10, 40]) square([20, 9.3]); }
    translate([-10, 49.2, -0.1]) cube([20, 0.12, 3.3]);
    translate([-10, 34, -0.12]) cube([20, 15.3, 0.12]);
}
module kapton() color([0.95, 0.65, 0.1, 0.45]) translate([0, 0, STATOR_T + 0.13]) linear_extrude(0.1) {
    intersection() { circle(50); translate([-50, -52]) square([100, 54]); }
    translate([-11, -52]) square([22, 6]);
}
module wire(p, c, d = 1.3) {                // cubic bezier
    function b(t) = pow(1-t,3)*p[0] + 3*pow(1-t,2)*t*p[1] + 3*(1-t)*t*t*p[2] + t*t*t*p[3];
    n = 24;
    color(c) for (i = [0:n-1]) hull() { translate(b(i/n)) sphere(d = d, $fn = 8); translate(b((i+1)/n)) sphere(d = d, $fn = 8); }
}
module line(a, b, d = 1.2) hull() { translate(a) sphere(d = d, $fn = 8); translate(b) sphere(d = d, $fn = 8); }
module axis(a, b) color("#777") for (i = [0:2:30]) line(a + (b-a)*i/31, a + (b-a)*(i+1)/31, 0.6);
module knobset(dial = 3, e = 0) {
    color(GOLD) translate([CAP_X, 0, -0.1 - e]) rotate(dial*18) rotate([180, 0]) rotate(60) mirror([0,0,1]) translate([0,0,-2]) washer();
    color(GOLD) translate([0, 0, -2.3*e]) at_knob(dial) part("knob");
    color(GOLD) translate([0, 0, -3.6*e]) at_knob(dial) part("knob_screw");
}
module crotor(dial) at_rotor(dial) { color(IVORY) rotor(); rotor_foil(); }
module cstator() translate([CAP_X, 0, FRONT]) { color(IVORY) stator(); stator_foil(); kapton(); }
module ear(e = 0) {
    color(GOLD) part("ear_cup");
    translate([0, 0, 7.5 + e]) {
        color("#e3bd55") cylinder(d = 27, h = 0.3);
        color("white") translate([0, 0, -0.2]) cylinder(d = 20, h = 0.2);
    }
    color(IVORY) translate([0, 0, 8 + 1.6*e]) ear_ring();
    color(GOLD) translate([0, 0, 8.8 + 2.4*e]) ear_nozzle();
}
module posts(e = 0) color(GOLD) for (x = PX) {
    translate([x, PY, D - BACK - 2 - e]) rotate(30) post_bolt();
    translate([x, PY, D + 0.4 + e]) part("post_nut");
}
module screws(e = 0) color(GOLD) for (sx = [-1, 1], sy = [-1, 1])
    translate([sx*CORNER[0] + sx*0.0, sy*CORNER[1], D + 5 + e]) rotate([180, 0]) part("thumbscrew");
module diode() { color("#d98b4a", 0.9) rotate([0, 90]) cylinder(d = 2.6, h = 7.5, center = true);
    color("#222") translate([-2.6, 0, 0]) rotate([0, 90]) cylinder(d = 2.8, h = 1, center = true); }
module resistor() { color("#d8c08a") rotate([0, 90]) cylinder(d = 2.6, h = 6.5, center = true);
    for (i = [[-2, "#5a2d0c"], [-0.8, "#111"], [0.4, "#e8c500"], [2, "#c9a227"]]) color(i[1]) translate([i[0], 0, 0]) rotate([0, 90]) cylinder(d = 2.8, h = 0.6, center = true); }

if (SCENE == "cover") { ctub(); knobset(3); color(IVORY) translate([COIL_X, 0, COIL_Z]) coil_former();
    translate([COIL_X, 0, COIL_Z]) coil(); cpanel(); }
if (SCENE == "explode") {
    ctub(); knobset(3, 32);
    translate([0, 0, 55]) cstator();
    translate([0, 0, 85]) crotor(3);
    translate([COIL_X, 0, COIL_Z + 75]) coil();
    color(GOLD) translate([COIL_X, 0, COIL_Z + 150]) rotate([180, 0]) part("thumbscrew");
    translate([0, 0, 135]) { cpanel(); pads(); posts(16); }
    translate([0, 0, 180]) screws();
}
// ---- parts thumbnails
if (SCENE == "p_tub") color(CASE) tub();
if (SCENE == "p_back") { translate([0, 0, D]) cpanel(); }
if (SCENE == "p_coil") color(IVORY) coil_former();
if (SCENE == "p_stator") color(IVORY) stator();
if (SCENE == "p_rotor") color(IVORY) rotor();
if (SCENE == "p_washer") color(GOLD) washer();
if (SCENE == "p_knob") color(GOLD) translate([0, 0, 17]) rotate([180, 0]) part("knob");
if (SCENE == "p_kscrew") color(GOLD) part("knob_screw");
if (SCENE == "p_thumb") color(GOLD) part("thumbscrew");
if (SCENE == "p_bolt") color(GOLD) post_bolt();
if (SCENE == "p_nut") color(GOLD) part("post_nut");
if (SCENE == "p_cup") color(GOLD) part("ear_cup");
if (SCENE == "p_ring") color(GOLD) ear_ring();
if (SCENE == "p_nozzle") color(GOLD) ear_nozzle();
if (SCENE == "p_ins") color(IVORY) insulator();
// ---- steps
if (SCENE == "fit") {
    color(GOLD) post_bolt(); color(GOLD) translate([0, 0, 24]) part("post_nut");
    translate([48, 0, 0]) { color(GOLD) part("ear_cup"); color(GOLD) translate([0, 0, 24]) ear_nozzle(); }
}
if (SCENE == "coil0") rotate(-60) {
    color(IVORY) coil_former();
    lead_in(); turns(L2_Z, 14);
    color(CU) { line([35.2, 0, 23.2], [70, 45, 31], 0.45); }
}
if (SCENE == "coil1") rotate(-65) {                  // anchor side
    coil();
    color(CU) for (z = [5, 35.1, 37.6, 45.32]) line(35.6*[cos(-5), sin(-5), 0] + [0,0,z], 35.6*[cos(5), sin(5), 0] + [0,0,z], 0.5);
    color(CU) line([34.5, 9.2, 41.4], [35.8, 9.6, 41.4], 1);
}
if (SCENE == "coil2") rotate(125) {                  // tap-slot side
    coil();
    for (t = [20, 30, 40]) color("#7a2f10") line([-35.7, 0, L2_Z + t*WIRE], [-33, 0, L2_Z + t*WIRE], 1.3);
}
if (SCENE == "stator1") { color(IVORY) stator(); }
if (SCENE == "stator2") { color(IVORY) stator(); stator_foil(); }
if (SCENE == "stator3") { color(IVORY) stator(); stator_foil(); kapton(); }
if (SCENE == "rotor1") { color(IVORY) rotor(); rotor_foil(); }
if (SCENE == "rotor2") rotate([180, 0]) { color(IVORY) rotor(); rotor_foil();
    color("#bbb") translate([0, 41, -0.5]) sphere(d = 4);
    wire([[0, 41, -1], [0, 41, -22], [30, 20, -20], [62, 26, -4]], "#c22"); }
if (SCENE == "cap") { ctub(); translate([0, 0, 34]) cstator(); translate([0, 0, 76]) crotor(5);
    axis([CAP_X, 0, 4], [CAP_X, 0, 100]); }
if (SCENE == "knob") { ctub(); color(IVORY) at_rotor(0) rotor(); knobset(0, 20); axis([CAP_X, 0, -85], [CAP_X, 0, -8]); }
if (SCENE == "knob2") { ctub(); color(IVORY) at_rotor(0) rotor(); knobset(0); }
if (SCENE == "mount") { ctub(); cstator(); crotor(0);
    translate([COIL_X, 0, COIL_Z + 32]) coil();
    color(GOLD) translate([COIL_X, 0, COIL_Z + 108]) rotate([180, 0]) part("thumbscrew");
    axis([COIL_X, 0, 17], [COIL_X, 0, 110]); }
if (SCENE == "panel") { cpanel(); pads(); color(GOLD) for (i = [0:4]) {
    e = i == 0 ? 26 : 0;
    translate([PX[i], PY, D - BACK - 2 - e]) rotate(30) post_bolt();
    translate([PX[i], PY, D + 0.4 + e]) part("post_nut"); } }
if (SCENE == "panel2") {                             // section through a terminal
    cut(CASE) back_panel();
    cut(CU) translate([0, 0, D]) linear_extrude(0.5) difference() { translate([-10, PY - 10]) square(20); translate([0, PY]) circle(4.3); }
    cut(GOLD) translate([0, PY, D - BACK - 2]) rotate(30) post_bolt();
    cut("#efc765") translate([0, PY, D + 1.7]) part("post_nut");
    color("#333") line([0.6, PY - 9.4, 58], [0.6, PY - 9.4, D + 0.6], 1);
    color("#bbb") translate([0.6, PY - 9.4, D + 0.7]) sphere(d = 2.2);
    color("#c22") line([0.6, PY + 22, D + 1.1], [0.6, PY + 4.4, D + 1.1], 1);
}
function h(i) = [PX[i], 181.4, 14];
if (SCENE == "wiring") {
    ctub(); cstator(); crotor(0); translate([COIL_X, 0, COIL_Z]) coil();
    color(GOLD) translate([COIL_X, 0, COIL_Z + 8]) rotate([180, 0]) part("thumbscrew");
    P = [0, 150, 85];
    translate(P) rotate([180, 0, 0]) { cpanel(); posts(0); }
    RED = "#d22020"; BLK = "#222"; BLU = "#1f5fd0"; CYN = "#12a5c4"; GRN = "#1f9a3c";
    wire([[78, 6, 50], [60, -30, 110], [-10, -60, 70], [CAP_X, -41, 10]], RED);
    wire([[70, -18, 60], [50, -50, 105], [0, -70, 50], [CAP_X, -56, 6]], BLK);
    wire([[70, 22, 60], [60, 70, 120], [0, 120, 60], h(2)], BLK);
    wire([h(2), h(2) + [8, 8, 14], h(3) + [-8, 8, 14], h(3)], BLK);
    wire([[42, 28, 62], [20, 80, 130], [-72, 100, 70], h(0)], BLU);
    wire([[55, 32, 62], [30, 80, 115], [-36, 110, 60], h(1)], CYN);
    dy = P[1] - 28; dz = 18;
    wire([[34, 0, 58], [10, 30, 120], [-80, 95, 105], [-48, dy, dz]], GRN);
    translate([-38.5, dy, dz]) diode();
    wire([[-35, dy, dz], [0, dy - 8, 24], [80, dy + 5, 26], h(4)], GRN);
    translate([54, h(3)[1], 16]) resistor();
    color("#999") { line([h(3)[0], h(3)[1], 14], [51, h(3)[1], 16], 0.9); line([57, h(3)[1], 16], [h(4)[0], h(4)[1], 14], 0.9); }
}
if (SCENE == "ear") { ear(15);
    for (k = [[0, "#c22"], [180, "#222"]]) color(k[1]) for (z = [-25:0.8:3])    // twisted lead
        line([0.62*cos(z*40 + k[0]), 0.62*sin(z*40 + k[0]), z], [0.62*cos((z+0.8)*40 + k[0]), 0.62*sin((z+0.8)*40 + k[0]), z + 0.8], 1.15);
    wire([[0, 0, 3], [0, 0, 12], [3, 0, 12], [3, 0, 22]], "#c22", 1); wire([[0, 0, 3], [0, 0, 12], [-11, 0, 12], [-11, 0, 22.3]], "#222", 1); }
if (SCENE == "eardisc") { color("#e3bd55") cylinder(d = 27, h = 0.4); color("white") translate([0,0,0.4]) cylinder(d = 20, h = 0.3);
    color("#bbb") { translate([4, 0, 0.8]) sphere(d = 2); translate([-10.8, 0, 0.5]) sphere(d = 1.7); }
    wire([[4, 0, 1], [4, 0, 9], [8, -5, 9], [14, -20, 4]], "#c22", 0.9); wire([[-10.8, 0, 1], [-10.8, 0, 9], [0, -8, 9], [12, -21, 4]], "#222", 0.9); }
if (SCENE == "close") { ctub(); translate([0, 0, 35]) { cpanel(); pads(); posts(0); } translate([0, 0, 75]) screws();
    translate([COIL_X, 0, COIL_Z]) coil(); }

// ------------------------------------------------------------ coil winder
// Same values as the coil winder section of crystal_radio.scad
WD_AX = 60; WD_FX = 81.5; COIL_H = 48.12; WD_MID = 98.26; WD_RUN = 55; WD_SLOT_Z = 24.77;
WD_SP = [98.26, 114]; WD_CRANK = 40;
GREY = "#7b6a5c"; TABLE = "#c9b79a"; SPOOL = "#3f6fa8";

function fx(fz) = WD_FX + COIL_H - fz;          // former height to base x
module wbase() color(GREY) { winder_base(); at_post() winder_post_upright(); }
module warbor(a = 0) color(IVORY) at_arbor(a) winder_spindle();
module wcrank(a = 0, e = 0) {
    color(GOLD) translate([-e, 0, 0]) at_crank(a) winder_crank();
    color(IVORY) translate([-1.6*e, 0, 0]) at_crank(a) translate([WD_CRANK, 0, 8.2]) winder_handle();
    color(GOLD) translate([-2.2*e, 0, 0]) at_crank(a) translate([WD_CRANK, 0, 33]) part("post_nut");
    color(GOLD) translate([-2.2*e, 0, 0]) at_arbor(a) translate([0, 0, -7.7]) part("thumbscrew");
}
module wformer(a = 0, l2 = 0, l1 = 0, e = 0) translate([e, 0, 0]) at_former(a) {
    color(IVORY) coil_former();
    if (l2 > 0) { lead_in(); turns(L2_Z, l2); }
    if (l1 > 0) turns(L1_Z, l1);
}
module wnut(a = 0, e = 0) color(GOLD) translate([e, 0, 0]) at_arbor(a) translate([0, 0, 91.5 + COIL_H]) part("post_nut");
module spool(z = 18) translate([WD_SP[0], WD_SP[1], z]) {     // an example spool
    color(SPOOL) difference() {
        union() { cylinder(r = 45, h = 3); cylinder(r = 15, h = 66); translate([0, 0, 63]) cylinder(r = 45, h = 3); }
        translate([0, 0, -1]) cylinder(d = 16, h = 70);
    }
    color(CU) translate([0, 0, 3]) difference() { cylinder(r = 36, h = 60); translate([0, 0, -1]) cylinder(r = 15, h = 62); }
}
module wcone(z = 99) color(IVORY) translate([WD_SP[0], WD_SP[1], z]) mirror([0, 0, 1]) part("winder_cone");
module wwire(x) color(CU) {                     // spool, slot, bottom of the former at x
    line([WD_SP[0] - 36, WD_SP[1] - 2, 50], [WD_MID, WD_RUN, WD_SLOT_Z + 0.4], 0.5);
    line([WD_MID, WD_RUN, WD_SLOT_Z + 0.4], [x, 0, WD_SLOT_Z + 0.1], 0.5);
}
module table() color(TABLE) translate([-0.5, -70, -18]) cube([260, 270, 18]);
module arc_arrow(r, a0, a1, d = 2.2) {          // in the xy plane, from a0 to a1
    n = 24;
    for (i = [0:n-1]) let (p = a0 + (a1 - a0)*i/n, q = a0 + (a1 - a0)*(i+1)/n)
        line([r*cos(p), r*sin(p), 0], [r*cos(q), r*sin(q), 0], d);
    s = sign(a1 - a0);
    translate([r*cos(a1), r*sin(a1), 0]) rotate(a1 + s*90) rotate([0, 90, 0])
        cylinder(d1 = 4*d, d2 = 0, h = 4*d, $fn = 16);
}
module jig(a = 0, l2 = 0, l1 = 0) { wbase(); warbor(a); wcrank(a); wformer(a, l2, l1); wnut(a); }

if (SCENE == "p_wbase") wbase();
if (SCENE == "p_warbor") color(IVORY) part("winder_arbor");
if (SCENE == "p_wpost") color(GREY) part("winder_post");
if (SCENE == "p_wchuck") color(IVORY) part("winder_chuck");
if (SCENE == "p_wstud") color(GOLD) part("winder_stud");
if (SCENE == "p_wcrank") color(GOLD) part("winder_crank");
if (SCENE == "p_whandle") color(IVORY) part("winder_handle");
if (SCENE == "p_wcone") color(IVORY) part("winder_cone");
if (SCENE == "w_all") { jig(0, 30); spool(); wcone(); wwire(fx(L2_Z + 30*WIRE)); }
if (SCENE == "w_table") { table(); wbase();
    color("#999") for (p = [[25, 19], [25, -19]]) translate([p[0], p[1], 3]) {
        cylinder(d = 8, h = 1.5); cylinder(d = 3.5, h = 1.5 + 0.01); } }
if (SCENE == "w_crank") { wbase(); color(IVORY) translate([70, 0, 0]) at_arbor() winder_spindle(); wcrank(0, 22);
    axis([-90, 0, WD_AX], [250, 0, WD_AX]); }
if (SCENE == "w_former") { wbase(); warbor(175); wcrank(175); wformer(175, 0, 0, 70); wnut(175, 130);
    axis([WD_FX, 0, WD_AX], [WD_FX + 200, 0, WD_AX]); }
if (SCENE == "w_notch") { warbor(175); wformer(175, 0, 0, 28); }
if (SCENE == "w_spool") { wbase(); warbor(); spool(78); wcone(185);
    axis([WD_SP[0], WD_SP[1], 130], [WD_SP[0], WD_SP[1], 240]); }
if (SCENE == "w_thread") { jig(0, 1); spool(); wcone(); wwire(fx(L2_Z + WIRE)); }
if (SCENE == "w_wind") { jig(0, 30); spool(); wcone(); wwire(fx(L2_Z + 30*WIRE));
    color("#b3261e") translate([-36, 0, WD_AX]) rotate([0, 90, 0]) arc_arrow(52, 200, 70, 2.4); }
if (SCENE == "w_tap") { jig(-30, 30); wwire(fx(L2_Z + 30*WIRE));
    color("#7a2f10") at_former(-30) line([-35.7, 0, L2_Z + 30*WIRE], [-31, 0, L2_Z + 30*WIRE], 1.3); }
if (SCENE == "w_done") { wbase(); warbor(); wcrank(); wformer(0, 52, 12, 70); wnut(0, 130);
    axis([WD_FX, 0, WD_AX], [WD_FX + 200, 0, WD_AX]); }
