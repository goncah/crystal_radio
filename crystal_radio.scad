// =====================================================================
//  CRYSTAL RADIO (radio de galena) - medium wave, about 530-1600 kHz
//  No battery. Everything is printed except wire, foil and electronics:
//  enclosure, coil former, VARIABLE CAPACITOR, knob, terminals, screws,
//  earphone body and aerial insulators.  No metal screws are needed.
//
//  Printer: Bambu Lab A1 (256 x 256), 0.4 nozzle, Bambu PLA Basic.
//  All parts export in print orientation and need NO supports.
//
//  One part:     openscad -D 'PART="tub"' -o tub.stl crystal_radio.scad
//  Everything:   print/build.sh      (STLs + Bambu Studio .3mf)
//  PART values:  see the dispatcher at the end.  "assembly" = preview.
//
// ---------------------------------------------------------------------
//  SHOPPING LIST - mauser.pt
//  (refs as indexed by a search engine in Dec 2026; the shop
//   blocks automated access, so check stock when ordering)
// ---------------------------------------------------------------------
//  Qty Ref.      Item                                             Use
//  1   096-4911  Synflex 1040 0200 44 enamelled wire 0.2 mm       coil: ~17 m;
//                888 m                                      aerial: 4 strands
//                mauser.pt/096-4911/fio-bobinagem-0-2mm-888m-synflex-1040-0200-44
//                Other wire on the same former, same inductance:
//                0.3 mm: 56 turns, starting 12 mm above the flange
//                0.4 mm: 60 turns, starting  4 mm above the flange
//  1   007-0513  Germanium diode OA95                             detector
//                mauser.pt/007-0513/diodo-germanio-oa95
//  1   104-0075  Resistor 100 k 1/4 W                             across phone
//                mauser.pt/catalog/product_info.php?products_id=104-0075
//  1   091-0664  Piezo disc 27 x 0.47 mm, NO tone gen.            earphone
//                mauser.pt/091-0664/pastilha-piezo-sem-gerador-de-tons-27x0-47mm-30v-4khz
//                (not 091-0099: its rim cannot be soldered)
//  1   095-6889  Copper foil tape 20 mm x 20 m                    capacitor
//                mauser.pt/095-6889/fita-condutora-de-cobre-adesiva-20mm-20m
//                                                               + terminals
//  1   096-6357  Polyimide (Kapton) tape 20 mm x 33 m             capacitor
//                mauser.pt/catalog/product_info.php?products_id=096-6357
//                                                               dielectric
//  1   016-0149  Flexible wire 0.14 mm2 red 10 m (Goobay)         earphone, rotor
//                mauser.pt/catalog/product_info.php?products_id=016-0149
//  1   016-0150  Flexible wire 0.14 mm2 black 10 m                earphone,
//                (Goobay, 1.1 mm outside diameter)                ground lead
//  Earphone lead = 1.5 m of red and black twisted together (fits the
//  3.4 mm hole). Rotor wire = 15 cm of red. Ground lead = rest of black.
//  Not at Mauser (none found): AM variable capacitor and crystal
//  earphone. Both are PRINTED here instead.
//  Budget diode: BAT43 Schottky, ref 007-0146. It works, but germanium
//  is clearly louder on weak stations.
//
// ---------------------------------------------------------------------
//  CIRCUIT
// ---------------------------------------------------------------------
//   ANT 1 ---- L1 start (12 turns)      more signal, less selective
//   ANT 2 ---- L1 turn 6                less signal, more selective
//   GND  ---- L1 end = L2 end = STATOR foil = PHONES (a)
//   L2 start (52 turns) ---- ROTOR foil
//   L2 tap ---->|---- PHONES (b)        OA95, either direction works
//   100 k between PHONES (a) and (b)
//   L2 is about 300 uH; the capacitor is estimated at 30 to 250-400 pF.
//
// ---------------------------------------------------------------------
//  ASSEMBLY
// ---------------------------------------------------------------------
//  1 Coil (optional jig: PART="winder", see the coil winder section):
//    pass the wire in and out of the holes at the flange end, run it
//    up to 18 mm above the flange and wind 52 tight turns (L2), ending
//    2 mm below the next holes. At turns 20, 30 and 40 counted from the flange end
//    push a twisted loop through the long slot: these are the taps.
//    Leave the gap, then wind 12 turns (L1) the same way, with a
//    loop at turn 6. Leave 20 cm tails. Scrape the enamel to solder.
//  2 Capacitor: cover the half ring outlined on the STATOR and on the
//    ROTOR with overlapping copper tape; put a dot of solder on each
//    overlap. Stator: continue the tape onto the lug. Rotor: fold one
//    strip through the rim notch to the back. Rub the foil dead flat.
//    Cover the stator foil and 2 mm beyond it with Kapton, no bubbles
//    (leave the outer end of the lug bare). Solder the flexible wire to
//    the rotor's back, and the GND wire to the stator lug.
//  3 Drop the stator on its two posts in the tub, foil up. Push the rotor
//    shaft through the front. Outside: washer (pads to the panel), knob
//    (pads between the washer's pads), screw. Tighten until it turns
//    smoothly and stays put. Notch must point to 0 when fully meshed.
//  4 Fix the coil on its pillar with a thumbscrew.
//  5 Back panel: stick a 20 x 20 mm copper pad on each outline outside,
//    cut out the hole, push bolts from inside, nuts outside. Solder each
//    inside wire to its pad through the small hole.
//  6 Earphone: cable through the back of the cup, knot it, solder one
//    core to the brass, one to the white ceramic (quick, cool iron).
//    Disc on the ledge, spacer ring on top, screw the nozzle in.
//  7 Aerial: 10-30 m of the left-over wire, outdoors and high, hung from
//    the two insulators. One strand is too weak: twist four together and
//    solder all four at the radio end. Ground: metal water pipe or ground rod. NEVER
//    use mains earth, keep far from power lines, and disconnect it when
//    thunderstorms are about.
//  Tuning range too low? Take turns off the flange end of L2.
//  Too high? Press the foils closer (screw), or add turns.
// =====================================================================

PART = "assembly";
EXPLODE = 0;              // [0:60] preview only, spreads the parts

/* [Text] */
TITLE = "CRYSTAL RADIO";
FONT  = "Liberation Sans:style=Bold";

/* [Enclosure] */
W = 205;  H = 126;  D = 75;     // outside, without feet
R = 14;                         // corner radius
WALL = 2.4;                     // 6 lines of 0.4
FRONT = 3;
BACK = 4;
ENG = 0.6;                      // engraving depth (3 layers)

/* [Printed threads] */
M = 8;  PITCH = 2;
THREAD_CLR = 0.35;              // radial clearance, internal threads only

/* [Coil] */
WIRE = 0.235;                   // 0.2 mm wire with enamel, as wound
L2_TURNS = 52;  L1_TURNS = 12;
L2_H = 27.6;  L1_H = 5.52;      // winding windows on the printed former;
L2_START = 20;                  // first turn of L2 (18 mm above the flange)
L1_START = 39.9;                // puts turn 6 of L1 at its tap hole
COIL_D = 70;  COIL_WALL = 2;
COIL_X = 55;  PILLAR = 14;

/* [Capacitor] */
CAP_X = -40;
CAP_R = 50;                     // plate radius
FOIL_R = 48;  FOIL_RI = 14;     // foil half ring
SHAFT = 16;  HEX = 13.5;        // shaft diameter, hex across flats
STATOR_T = 2.4;  ROTOR_T = 3;
FILM = 0.15;                    // foil + Kapton allowance
STOP_R = 54;  STOP_D = 6;  TAB_W = 8;

/* [Earphone] */
PIEZO_D = 27;
EAR_T = 32;                     // thread diameter

$fa = 3;  $fs = 0.5;
SIMPLE_THREADS = false;         // true = plain cylinders, fast fit checks

// derived
IW = W - 2*WALL;  IH = H - 2*WALL;
STOP_A = asin((STOP_D/2 + TAB_W/2) / STOP_R);   // gives 180 deg of travel
ROTOR_Z = FRONT + STATOR_T + FILM;
POST_X = [-72, -36, 0, 36, 72];  POST_Y = -22;
CORNER = [IW/2 - 8.1, IH/2 - 8.6];
assert(L2_START + L2_TURNS*WIRE <= L2_Z + L2_H && L1_START + L1_TURNS*WIRE <= L1_Z + L1_H,
       "winding too long for the former");
L2_Z = 6.5;                     // start of L2 above the flange
L1_Z = L2_Z + L2_H + 4.5;
COIL_H = L1_Z + L1_H + 4;

// ---------------------------------------------------------------- tools
// Single-start thread with 45 deg flanks: prints upright, no support.
module thread(d, len, clr = 0) {
    depth = 0.4 * PITCH;
    ro = d/2 + clr;
    function prof(t) =          // t = 0..1 around; flats 10 %, flanks 40 %
        t < 0.4 ? t/0.4 : t < 0.5 ? 1 : t < 0.9 ? (0.9 - t)/0.4 : 0;
    n = d > 20 ? 120 : 80;
    // Facets between slices cut inward by r*(1 - cos(half the twist per
    // slice)): 0.8 mm on the earphone thread at 10 slices a turn, so use 40.
    dz = d > 20 ? PITCH/40 : 0.2;
    if (SIMPLE_THREADS) cylinder(r = clr > 0 ? ro : ro - depth, h = len);
    else linear_extrude(len, twist = -360*len/PITCH, slices = ceil(len/dz),
                        convexity = 10)
        polygon([for (i = [0:n-1]) let (r = ro - depth + depth*prof(i/n))
                 [r*cos(360*i/n), r*sin(360*i/n)]]);
}
module bolt_thread(d, len)      // external, chamfered tip
    intersection() {
        thread(d, len);
        union() {
            cylinder(d = d + 1, h = len - 1);
            translate([0, 0, len - 1]) cylinder(d1 = d, d2 = d - 2, h = 1);
        }
    }
module nut_thread(d, len) {     // subtract; chamfered at the top
    translate([0, 0, -0.01]) thread(d, len + 0.02, THREAD_CLR);
    translate([0, 0, len - 0.9]) cylinder(d1 = d - 1.4, d2 = d + 0.6, h = 1);
}
module hexagon(af, h) cylinder(d = af/cos(30), h = h, $fn = 6);
module grip2d(r, n) difference() {              // fluted outline
    circle(r);
    for (a = [0:360/n:359]) rotate(a) translate([r + 0.6, 0]) circle(1.5);
}
module rrect(w, h, r) offset(r) square([w - 2*r, h - 2*r], center = true);
module body2d(inset = 0) rrect(W - 2*inset, H - 2*inset, R - inset);
module half_ring(a0)                            // foil area, a0..a0+180
    rotate(a0) difference() {
        intersection() { circle(FOIL_R); translate([-99, 0]) square([198, 99]); }
        circle(FOIL_RI);
    }
module outline(w = 0.6) difference() { children(); offset(-w) children(); }
module label(s, size, mirrored = false)
    mirror([mirrored ? 1 : 0, 0])
        text(s, size, font = FONT, halign = "center", valign = "center",
             spacing = 1.08);

// ------------------------------------------------------------ enclosure
// Seen from inside. z = 0 is the front face (on the print bed), so the
// dial looks mirrored here and is correct from the front.
module shell() {
    c = 2.5;
    difference() {
        union() {
            hull() {
                linear_extrude(0.01) body2d(c);
                translate([0, 0, c]) linear_extrude(D - c) body2d();
            }
        }
        translate([0, 0, FRONT]) linear_extrude(D) body2d(WALL);
        for (z = [10, 14, D - 13, D - 9]) translate([0, 0, z]) vgroove(0.8);
    }
    for (x = [-65, 65]) hull() {                // feet
        translate([x, -H/2 + 1, 7]) cube([26, 2, 0.01], center = true);
        translate([x - 13, -H/2 - 4, 12]) cube([26, 5, D - 12]);
    }
}
module vgroove(g) difference() {                // decorative line, 45 deg
    linear_extrude(2*g) difference() { offset(3) body2d(); body2d(1.5); }
    for (m = [0, 1]) translate([0, 0, m*2*g]) mirror([0, 0, m]) hull() {
        translate([0, 0, -0.01]) linear_extrude(0.01) body2d();
        translate([0, 0, g]) linear_extrude(0.01) body2d(g);
    }
}
module grille2d() difference() {
    intersection() {
        circle(39);
        for (i = [-6:6]) translate([i*7, 0]) square([4, 90], center = true);
    }
    circle(11);
    square([90, 4], center = true);
}
module dial2d() {
    for (i = [0:50]) rotate(i*3.6) {
        major = i % 5 == 0;
        translate([26, 0]) square([major ? 7 : 4, major ? 1.2 : 0.8], center = false);
    }
    for (i = [0:2:10]) rotate(i*18) translate([39, 0]) rotate(-i*18)
        label(str(i), 6, true);
}
module tub() difference() {
    union() {
        shell();
        for (sx = [-1, 1], sy = [-1, 1])        // back panel pillars
            translate([sx*CORNER[0], sy*CORNER[1], 1])
                intersection() {
                    cylinder(d = 17, h = D - BACK - 1);
                    translate([-sx*CORNER[0], -sy*CORNER[1]])
                        linear_extrude(D) body2d(1);
                }
        translate([COIL_X, 0, 1]) cylinder(d = 15, h = FRONT + PILLAR - 1);
        for (a = [-STOP_A, 180 + STOP_A])       // capacitor stops
            translate([CAP_X, 0, 1]) rotate(a) translate([STOP_R, 0])
                cylinder(d = STOP_D, h = ROTOR_Z + ROTOR_T + 1);
    }
    for (sx = [-1, 1], sy = [-1, 1])
        translate([sx*CORNER[0], sy*CORNER[1], D - BACK - 14]) nut_thread(M, 14);
    translate([COIL_X, 0, FRONT + PILLAR - 14]) nut_thread(M, 14);
    translate([COIL_X, 0, -1]) linear_extrude(FRONT + 2) grille2d();
    translate([CAP_X, 0, -1]) cylinder(d = SHAFT + 0.6, h = FRONT + 2);
    translate([0, 0, -0.01]) linear_extrude(ENG) {
        translate([CAP_X, 0]) dial2d();
        translate([CAP_X, -44]) label(TITLE, 8, true);
        translate([CAP_X, -53]) square([82, 1.2], center = true);
        translate([COIL_X, 0]) difference() { circle(42.2); circle(41); }
    }
}
module back_panel() {                           // in tub coordinates
    z = D - BACK;
    difference() {
        translate([0, 0, z]) linear_extrude(BACK) body2d(WALL + 0.25);
        for (sx = [-1, 1], sy = [-1, 1])
            translate([sx*CORNER[0], sy*CORNER[1], z - 1]) cylinder(d = M + 0.8, h = BACK + 2);
        for (x = POST_X) translate([x, POST_Y, z - 0.01]) {
            cylinder(d = M + 0.5, h = BACK + 1);
            rotate(30) hexagon(13.4, 2);
            translate([0, -9.4, 0]) cylinder(d = 2, h = BACK + 1);
        }
        translate([0, 0, D - ENG + 0.01]) linear_extrude(ENG) {
            for (x = POST_X) translate([x, POST_Y]) outline() square(22, center = true);
            translate([POST_X[0], POST_Y + 17]) label("ANT 1", 6);
            translate([POST_X[1], POST_Y + 17]) label("ANT 2", 6);
            translate([POST_X[2], POST_Y + 17]) label("GND", 6);
            translate([(POST_X[3] + POST_X[4])/2, POST_Y + 17]) label("PHONES", 6);
            translate([0, 32]) label(TITLE, 10);
            translate([0, 19]) label("530 - 1600 kHz", 6);
        }
    }
    for (y = [14, 28], x = [-44, -37])          // diode / resistor cradles
        difference() {
            translate([x, y - 4, z - 6]) cube([2, 8, 6.5]);
            translate([x - 1, y - 1.4, z - 7]) cube([4, 2.8, 4.5]);
        }
}

// ----------------------------------------------------------------- coil
module coil_former() {
    r = COIL_D/2;
    difference() {
        union() {
            cylinder(r = r, h = COIL_H);
            cylinder(r = r + 3, h = 2);
        }
        translate([0, 0, -1]) cylinder(r = r - COIL_WALL, h = COIL_H + 2);
        // wire anchor holes, in pairs: L2 start/end, L1 end/start, L1 tap
        for (z = [L2_Z - 1.5, L2_Z + L2_H + 1, L1_Z - 1, L1_Z + L1_H + 1.2],
             a = [-5, 5]) rotate(a) hole(z);
        rotate(15) hole(L1_Z + L1_H/2);
        // slot for the detector taps
        rotate(180) translate([r - 5, -1, L2_Z + 4]) cube([9, 2, L2_H - 8]);
    }
    difference() {
        union() {
            cylinder(d = 22, h = 3);
            for (a = [0:60:300]) rotate(a) translate([8, -3, 0]) cube([r - 9, 6, 3]);
        }
        translate([0, 0, -1]) cylinder(d = M + 0.6, h = 5);
    }
    module hole(z) translate([r - 5, 0, z]) rotate([0, 90]) cylinder(d = 1.4, h = 9);
}

// ------------------------------------------------------------ capacitor
module stator() difference() {                  // foil side up
    linear_extrude(STATOR_T) difference() {
        union() {
            circle(CAP_R);
            for (a = [-STOP_A, 180 + STOP_A]) hull() {
                rotate(a) translate([STOP_R, 0]) circle(5);
                rotate(a) translate([40, 0]) circle(8);
            }
            translate([-11, -59]) square([22, 20]);     // solder lug
        }
        circle(d = SHAFT + 0.8);
        for (a = [-STOP_A, 180 + STOP_A])
            rotate(a) translate([STOP_R, 0]) circle(d = STOP_D + 0.4);
    }
    translate([0, 0, STATOR_T - 0.4]) linear_extrude(1)
        outline() offset(0.6) half_ring(180);
}
module rotor() difference() {                   // foil side up, shaft up
    s = ROTOR_Z;                                // reaches the front face
    union() {
        linear_extrude(ROTOR_T) {
            circle(CAP_R);
            // At 0 on the dial the foils mesh. The rotor is face down in
            // the tub, so its foil (this view) is the upper half.
            translate([40, -TAB_W/2]) square([STOP_R + 3.5 - 40, TAB_W]);
        }
        cylinder(d = SHAFT, h = ROTOR_T + s + 0.3);
        cylinder(d = HEX/cos(30), h = ROTOR_T + s + 10, $fn = 6);
    }
    translate([0, 0, ROTOR_T - 0.4]) linear_extrude(0.5)
        outline() offset(0.6) half_ring(0);
    translate([-11, CAP_R - 0.8, -1]) cube([22, 5, 9]); // foil fold notch
    translate([0, 0, ROTOR_T + s + 10 - 14]) nut_thread(M, 14);
}
module washer() difference() {                  // spring, pads to panel
    union() {
        cylinder(d = 32, h = 1);
        for (a = [60:120:300]) rotate(a) translate([13, 0]) cylinder(d = 4, h = 2);
    }
    translate([0, 0, -1]) hexagon(HEX + 0.5, 5);
}
module knob() difference() {                    // visible face down
    union() {
        linear_extrude(12) grip2d(17, 24);
        translate([0, 0, 1]) cylinder(r = 15.6, h = 10);
        translate([0, 0, 7]) cylinder(r1 = 15.5, r2 = 22.5, h = 7);
        translate([0, 0, 14]) cylinder(r = 22.5, h = 2);
        for (a = [0:120:240]) rotate(a) translate([13, 0]) cylinder(d = 4, h = 17);
    }
    translate([0, 0, -0.01]) {
        cylinder(d = 16.6, h = 1.2);
        translate([0, 0, 1.19]) cylinder(d1 = 16.6, d2 = 8.8, h = 3.9);
        cylinder(d = 8.8, h = 9);
    }
    translate([0, 0, 7]) hexagon(HEX + 0.3, 10);
    translate([10, -0.8, -1]) cube([8, 1.6, 1.8]);      // pointer
    translate([19, -1.1, 0]) cube([9, 2.2, 20]);
}
module knob_screw() difference() {              // head down
    union() {
        cylinder(d = 16, h = 1.2);
        translate([0, 0, 1.2]) cylinder(d1 = 16, d2 = 8, h = 4);
        translate([0, 0, 5.1]) bolt_thread(M, 14);
    }
    translate([-9, -0.9, -1]) cube([18, 1.8, 2.4]);     // coin slot
}

// ------------------------------------------------- terminals and screws
module thumbscrew() difference() {              // 4 back panel + 1 coil
    union() {
        linear_extrude(5) grip2d(7, 12);
        translate([0, 0, 4.9]) bolt_thread(M, 14.1);
    }
    translate([-8, -0.9, -1]) cube([16, 1.8, 3]);
}
module post_bolt() {
    hexagon(13, 4);
    translate([0, 0, 3.9]) bolt_thread(M, 14.1);
}
module post_nut() difference() {
    linear_extrude(7) grip2d(8, 14);
    nut_thread(M, 7);
}

// ------------------------------------------------------------- earphone
module ear_cup() difference() {
    union() {
        cylinder(d1 = 35, d2 = 38, h = 1.5);
        translate([0, 0, 1.5]) linear_extrude(13) grip2d(19, 36);
    }
    translate([0, 0, 2.4]) cylinder(d = 23.5, h = 20);          // rear chamber
    translate([0, 0, 7.5]) cylinder(d = PIEZO_D + 0.7, h = 20); // disc ledge
    translate([0, 0, 8.5]) nut_thread(EAR_T, 6);
    translate([0, 0, -1]) cylinder(d = 3.4, h = 5);             // cable
}
module ear_ring() difference() {                // 0.8 mm front chamber
    cylinder(d = PIEZO_D + 0.4, h = 0.8);
    translate([0, 0, -1]) cylinder(d = 24, h = 3);
}
module ear_nozzle() difference() {
    union() {
        intersection() {        // the bed end goes in first: chamfer it too
            bolt_thread(EAR_T, 6);
            union() {
                cylinder(d1 = EAR_T - 2.4, d2 = EAR_T, h = 1.2);
                translate([0, 0, 1.19]) cylinder(d = EAR_T + 1, h = 5);
            }
        }
        rotate_extrude() {
            polygon([[0, 5], [10, 5], [10, 6], [5.6, 12], [4.4, 18], [0, 18]]);
            translate([0, 18]) intersection() {
                circle(4.4);
                square(10);
            }
        }
    }
    translate([0, 0, -1]) cylinder(d = 3, h = 30);
    for (a = [0, 180]) rotate(a) translate([12.6, 0, 3]) cylinder(d = 3, h = 5);
}

// --------------------------------------------------------------- aerial
module insulator() difference() {
    union() {
        linear_extrude(8) hull()
            for (x = [-25, 25]) translate([x, 0]) circle(8);
    }
    for (x = [-25, 25]) translate([x, 0, -1]) {
        cylinder(d = 6, h = 10);
        translate([0, 0, 0.99]) cylinder(d1 = 8, d2 = 6, h = 1);
        translate([0, 0, 8.01]) cylinder(d1 = 6, d2 = 8, h = 1);
    }
}

// ---------------------------------------------------------- coil winder
// A hand winding jig, printed in PLA like the radio.  The arbor runs in
// two bearings on the base and is turned by a crank: one turn of the
// crank is one turn of wire.  The former slides onto the arbor open end
// first, centred by a spigot, and a terminal nut clamps it through the
// hub.  The wire spool sits on a cone on a vertical post, so a spool with
// any bore from WD_POST to about 44 mm fits; a loose cone on top centres
// it and its weight gives a little drag.  The wire runs through a slot
// at the height of the bottom of the former.  Seen from the crank end the
// spool is on the left, and the crank turns anticlockwise: the right hand
// cranks while the left hand guides the wire.
// In the base frame x runs along the arbor, z = 0 is the table.
/* [Coil winder] */
WD_T = 3;                       // base plate
WD_AX = 60;                     // arbor axis above the table
WD_J = 18;  WD_HEX = 14;        // journal diameter, crank hex across flats
WD_PED = [0, 40];  WD_PED_T = 10;   // bearing pedestals, x of outer faces
WD_CRANK = 40;                  // crank radius
WD_POST = 12;                   // spool post diameter
WD_SPOOL_R = 52;                // largest spool flange radius with room
WD_RUN = 55;                    // guide slot, distance to the left of the axis

// derived, in arbor coordinates (z along the axis, z = 0 at the crank end)
WD_HEX_L = 9;                                   // hex for the crank
WD_X0 = WD_PED[0] - WD_HEX_L - 1;               // arbor z = 0 in base x
WD_CONE_Z = WD_PED[1] + WD_PED_T - WD_X0 + 0.5; // 0.5 mm end play
WD_DISC = COIL_D + 6;
WD_SHOULDER = WD_CONE_Z + (WD_DISC - WD_J)/2 + 2;   // former's open end
WD_FORMER_X = WD_X0 + WD_SHOULDER;              // open end of the former
WD_MID_X = WD_FORMER_X + COIL_H - (L2_START + L1_START + L1_TURNS*WIRE)/2;
WD_SPOOL = [WD_MID_X, WD_RUN + 7 + WD_SPOOL_R];
WD_SLOT_Z = WD_AX - COIL_D/2 - WIRE;            // bottom of the former

module teardrop(d) {            // horizontal hole that prints without support
    circle(d = d);
    rotate(45) square(d/2);
}
module winder_base() {
    s = WD_SPOOL;
    difference() {
        union() {
            linear_extrude(WD_T) difference() {
                union() {
                    translate([WD_PED[0] - 1, -27]) rrect2(WD_PED[1] + WD_PED_T + 15, 54, 6);
                    translate([s[0] - WD_SPOOL_R - 4, 12])
                        rrect2(2*WD_SPOOL_R + 8, s[1] + WD_SPOOL_R + 4 - 12, 6);
                    translate([WD_PED[1], 10]) square([s[0] - WD_PED[1], 30]);
                }
                for (p = [[25, 19], [25, -19],
                          [s[0] - WD_SPOOL_R + 4, s[1] + WD_SPOOL_R - 4],
                          [s[0] + WD_SPOOL_R - 4, s[1] + WD_SPOOL_R - 4]])
                    translate(p) circle(d = 4.5);       // screw or clamp it down
            }
            for (x = WD_PED) translate([x, 0, 0]) rotate([90, 0, 90])
                linear_extrude(WD_PED_T) hull() {
                    translate([-22, 0]) square([44, WD_T]);
                    translate([0, WD_AX]) circle(17);
                }
            translate([WD_PED[0], -3, 0]) cube([WD_PED[1] - WD_PED[0], 6, 30]);
            // bottom cone, with the socket for the spool post
            translate([s[0], s[1], WD_T - 0.01]) cylinder(d1 = 46, d2 = WD_POST + 6, h = (46 - WD_POST - 6)/2);
            // wire guide
            translate([WD_MID_X, WD_RUN, 0]) hull() {
                translate([-8, -10, 0]) cube([16, 20, WD_T]);
                translate([-3, -7, 0]) cube([6, 14, WD_SLOT_Z + 10]);
            }
        }
        for (x = WD_PED) translate([x - 1, 0, WD_AX]) rotate([90, 0, 90])
            linear_extrude(WD_PED_T + 2) teardrop(WD_J + 0.6);
        translate([s[0], s[1], WD_POST_Z]) linear_extrude(30) offset(0.15) post2d();
        translate([WD_MID_X, WD_RUN, WD_SLOT_Z]) {     // the slot, flared at the top
            rotate([90, 0, 0]) cylinder(d = 1.2, h = 30, center = true, $fn = 16);
            translate([-0.6, -15, 0]) cube([1.2, 30, 20]);
            translate([0, 0, 10]) rotate([90, 0, 0]) linear_extrude(30, center = true)
                polygon([[-0.6, -4], [0.6, -4], [4, 0.6], [-4, 0.6]]);
        }
        translate([0, 0, WD_T - ENG + 0.01]) linear_extrude(ENG + 0.01) {
            translate([s[0] + 26, 26]) rotate(-90) label("WIRE", 5);
        }
    }
    module rrect2(w, h, r) translate([w/2, h/2]) rrect(w, h, r);
}
// The arbor is two parts, split at the back of the disc so that each
// prints standing on a wide flat face (in one piece it was a 150 mm
// tower on a 14 mm hex: it came off the bed).  A stud joins them; its
// thread is left-handed so that the drag of the wire tightens it.
WD_SPLIT = WD_SHOULDER - 2;     // the joint face, arbor coordinates
WD_STUD = 10;                   // stud thread into each part
WD_KEY = 14;                    // centring cone on the stud, widest
WD_ROD = 16;                    // tie rod inside the former

module lh() mirror([1, 0, 0]) children();       // left-hand thread
module wd_socket(down) translate([0, 0, WD_SPLIT]) rotate([down ? 180 : 0, 0, 0]) {
    // countersink for the stud's cone, then the thread
    translate([0, 0, -0.01]) cylinder(d1 = WD_KEY + 0.4, d2 = M + 0.4, h = (WD_KEY - M)/2 + 0.01);
    translate([0, 0, 2.5]) lh() nut_thread(M, WD_STUD + 2);
}
// The spool post is a separate part, printed lying on a flat: upright on
// the base it was a 12 mm column 125 mm tall that swayed and strung, and
// its layers ran across it, where a knock would snap it.
WD_POST_Z = 1;                  // the floor of its socket in the base
WD_POST_L = WD_T + 125 + 1.5 - WD_POST_Z;
module post2d() intersection() {                // D section: the flat goes down
    circle(d = WD_POST);
    translate([-WD_POST/2, -WD_POST/2 + 1.2]) square(WD_POST);
}
module winder_post_upright() intersection() {
    linear_extrude(WD_POST_L) post2d();
    union() {
        cylinder(d = WD_POST, h = WD_POST_L - 1.5);
        translate([0, 0, WD_POST_L - 1.5]) cylinder(d1 = WD_POST, d2 = WD_POST - 3, h = 1.5);
    }
}
module winder_post() translate([0, 0, WD_POST/2 - 1.2]) rotate([90, 0, 0]) winder_post_upright();
module at_post() translate([WD_SPOOL[0], WD_SPOOL[1], WD_POST_Z]) children();

module winder_arbor() {         // the shaft: prints standing on its wide end
    difference() {
        union() {
            hexagon(WD_HEX, WD_HEX_L);
            translate([0, 0, WD_HEX_L - 1]) cylinder(d1 = WD_HEX/cos(30), d2 = WD_J, h = 1);
            translate([0, 0, WD_HEX_L]) cylinder(d = WD_J, h = WD_CONE_Z - WD_HEX_L + 0.01);
            translate([0, 0, WD_CONE_Z]) cylinder(d1 = WD_J, d2 = WD_DISC, h = (WD_DISC - WD_J)/2);
        }
        // crank screw; rotated, not mirrored, to stay right-handed
        translate([0, 0, 14]) rotate([180, 0, 0]) nut_thread(M, 14);
        wd_socket(true);
    }
}
module winder_chuck() {         // disc, spigot and tie rod: prints standing on its back
    r_in = COIL_D/2 - COIL_WALL;
    hub = COIL_H - 4;           // just short of the hub of the former
    taper = (WD_ROD - M + 0.4)/2;
    difference() {
        union() {
            translate([0, 0, WD_SPLIT]) cylinder(d = WD_DISC, h = 2);
            // spigot into the open end of the former, notched for the
            // wire that runs inside between the anchor holes of L1
            translate([0, 0, WD_SHOULDER - 0.01]) difference() {
                cylinder(r = r_in - 0.2, h = 1.6);
                translate([0, 0, -1]) cylinder(r = r_in - 4, h = 4);
                translate([0, 0, -1]) rotate(-15) rotate_extrude(angle = 40) square([r_in + 1, 4]);
                translate([0, 0, 1.2]) cylinder(r1 = r_in - 0.6, r2 = r_in + 1, h = 1);
            }
            // tie rod through the hub of the former
            translate([0, 0, WD_SHOULDER - 0.01]) {
                cylinder(d = WD_ROD, h = hub - taper);
                translate([0, 0, hub - taper - 0.01]) cylinder(d1 = WD_ROD, d2 = M - 0.4, h = taper);
                cylinder(d = M - 0.4, h = COIL_H - 5);
                translate([0, 0, COIL_H - 6]) bolt_thread(M, 15);
            }
        }
        wd_socket(false);
        // index mark at the anchor holes, on the edge of the disc
        translate([0, 0, WD_SHOULDER - 1.5]) rotate(5)
            translate([WD_DISC/2 - 1, -0.8, 0]) cube([3, 1.6, 2]);
    }
}
module winder_stud() lh() {     // left-hand thread; either end down
    k = (WD_KEY - M)/2;         // 45 deg cones, so they print
    translate([0, 0, WD_STUD]) rotate([180, 0, 0]) bolt_thread(M, WD_STUD);
    translate([0, 0, WD_STUD - 0.01]) {
        cylinder(d1 = M, d2 = WD_KEY, h = k);
        translate([0, 0, k]) cylinder(d1 = WD_KEY, d2 = M, h = k);
        translate([0, 0, 2*k - 0.01]) bolt_thread(M, WD_STUD);
    }
}
module winder_spindle() { winder_arbor(); winder_chuck(); }     // assembled
module winder_crank() {         // pedestal side down
    difference() {
        union() {
            linear_extrude(8) hull() { circle(16); translate([WD_CRANK, 0]) circle(10); }
            cylinder(r = 16, h = WD_HEX_L + 3);
            translate([WD_CRANK, 0, 7.99]) {
                cylinder(d1 = 16, d2 = 9.6, h = 3.2);
                cylinder(d = 9.6, h = 25);
                translate([0, 0, 24.99]) bolt_thread(M, 10);
            }
        }
        translate([0, 0, -1]) hexagon(WD_HEX + 0.4, WD_HEX_L + 1.3);
        translate([0, 0, -1]) cylinder(d = M + 0.8, h = 20);
    }
}
module winder_handle() difference() {           // turns on the crank pin; prints flat end down
    linear_extrude(24) grip2d(9, 16);
    translate([0, 0, -1]) cylinder(d = 10.4, h = 30);
    translate([0, 0, -0.01]) cylinder(d1 = 17.2, d2 = 10.4, h = 3.4);    // clears the pin fillet
}
module winder_cone() difference() {             // wide side down; used upside down
    union() {
        cylinder(d1 = 46, d2 = WD_POST + 4, h = (46 - WD_POST - 4)/2);
    }
    translate([0, 0, -1]) cylinder(d = WD_POST + 1, h = 40);
}

// placement for the preview and the checks
module at_arbor(a = 0) translate([WD_X0, 0, WD_AX]) rotate([0, 90, 0]) rotate(a) children();
module at_former(a = 0) at_arbor(a) translate([0, 0, WD_SHOULDER + COIL_H]) mirror([0, 0, 1]) children();
module at_crank(a = 0) at_arbor(a) translate([0, 0, WD_HEX_L + 0.3]) mirror([0, 0, 1]) children();
module winder(a = 0, e = EXPLODE) {
    ivory = "#e8dcc0"; gold = "#c99a3b"; grey = "#6d7378";
    color(grey) winder_base();
    color(grey) at_post() winder_post_upright();
    color(ivory) translate([0, 0, 0]) at_arbor(a) winder_spindle();
    color(ivory) translate([e, 0, 0]) at_former(a) wound_coil();
    color(gold) translate([2*e, 0, 0]) at_arbor(a) translate([0, 0, WD_SHOULDER + COIL_H]) post_nut();
    color(ivory) translate([-e, 0, 0]) at_crank(a) winder_crank();
    color(gold) translate([-1.5*e, 0, 0]) at_crank(a) translate([WD_CRANK, 0, 8.2]) winder_handle();
    color(gold) translate([-2*e, 0, 0]) at_crank(a) translate([WD_CRANK, 0, 33]) post_nut();
    color(gold) translate([-2*e, 0, 0]) at_arbor(a) translate([0, 0, -7.7]) thumbscrew();
    translate([WD_SPOOL[0], WD_SPOOL[1], 0]) {
        color("#b4622d") translate([0, 0, 18]) difference() {   // a guess at the spool
            union() { cylinder(r = 45, h = 3); translate([0, 0, 3]) cylinder(r = 38, h = 60);
                      translate([0, 0, 63]) cylinder(r = 45, h = 3); }
            translate([0, 0, -1]) cylinder(d = 16, h = 70);
        }
        color(ivory) translate([0, 0, 99 + 2*e]) mirror([0, 0, 1]) winder_cone();
    }
    color("#b4622d") hull() {                   // the wire's path
        translate([WD_SPOOL[0], WD_SPOOL[1] - 38, 50]) sphere(0.4);
        translate([WD_MID_X, WD_RUN, WD_SLOT_Z + 0.3]) sphere(0.4);
    }
    color("#b4622d") hull() {
        translate([WD_MID_X, WD_RUN, WD_SLOT_Z + 0.3]) sphere(0.4);
        translate([WD_MID_X, 0, WD_SLOT_Z + 0.3]) sphere(0.4);
    }
}

// ------------------------------------------------------------- assembly
module wound_coil() {
    coil_former();
    color("#b4622d") for (w = [[L2_START, L2_TURNS*WIRE], [L1_START, L1_TURNS*WIRE]])
        translate([0, 0, w[0]]) difference() {
            cylinder(d = COIL_D + 2*WIRE, h = w[1]);
            translate([0, 0, -1]) cylinder(d = COIL_D, h = w[1] + 2);
        }
}
module at_rotor(dial = 0)                       // dial 0..10
    translate([CAP_X, 0, ROTOR_Z + ROTOR_T]) rotate(dial*18) rotate([180, 0, 0]) children();
module at_knob(dial = 0, gap = 2.6)
    translate([CAP_X, 0, -gap]) rotate(dial*18) translate([0, 0, -16]) children();
module assembly(dial = 3, e = EXPLODE) {
    ivory = "#e8dcc0"; brown = "#5a3420"; gold = "#c99a3b";
    color(brown) tub();
    color(brown) translate([0, 0, 3*e]) back_panel();
    color(ivory) translate([CAP_X, 0, FRONT + 0.5*e]) stator();
    color(ivory) translate([0, 0, e]) at_rotor(dial) rotor();
    color(ivory) translate([COIL_X, 0, FRONT + PILLAR + e]) wound_coil();
    color(gold) translate([COIL_X, 0, FRONT + PILLAR + 8 + 1.7*e]) rotate([180, 0]) thumbscrew();
    color(gold) translate([CAP_X, 0, -0.5*e]) rotate(dial*18) rotate([180, 0]) rotate(60) mirror([0,0,1]) translate([0, 0, 0.1]) washer();
    color(gold) translate([0, 0, -e]) at_knob(dial) knob();
    color(gold) translate([0, 0, -1.7*e]) at_knob(dial) knob_screw();
    for (sx = [-1, 1], sy = [-1, 1]) color(gold)
        translate([sx*CORNER[0], sy*CORNER[1], D + 5 + 4*e]) rotate([180, 0]) thumbscrew();
    for (x = POST_X) color(gold) {
        translate([x, POST_Y, D - BACK - 2 + 2*e]) rotate(30) post_bolt();
        translate([x, POST_Y, D + 1 + 4*e]) post_nut();
    }
    translate([165, 0, 0]) color(gold) {
        ear_cup();
        translate([0, 0, 8 + e/2]) ear_ring();
        translate([0, 0, 8.8 + e]) ear_nozzle();
    }
}

// Interference check: renders only the overlap of parts that must not
// touch. An empty result is the good result.
//   openscad -D 'PART="check"' -D SIMPLE_THREADS=true -D CHECK=1 -o c.stl ...
CHECK = 0;
module check(n) {
    if (n == 1) intersection() { tub(); back_panel(); }
    if (n == 2) intersection() { tub(); translate([CAP_X, 0, FRONT + 0.01]) stator(); }
    if (n == 3) intersection() {                // rotor anywhere on the dial
        union() { tub(); translate([CAP_X, 0, FRONT]) stator(); }
        for (d = [0.02, 2, 5, 8, 9.98]) at_rotor(d) rotor();
    }
    if (n == 4) intersection() {                // coil against everything
        union() { tub(); back_panel(); translate([CAP_X, 0, FRONT]) stator(); at_rotor(5) rotor();
            for (x = POST_X) translate([x, POST_Y, D - BACK - 2]) rotate(30) post_bolt(); }
        translate([COIL_X, 0, FRONT + PILLAR + 0.01]) union() { coil_former(); cylinder(d = COIL_D + 2, h = COIL_H); }
    }
    if (n == 5) intersection() {                // knob against shaft, panel
        union() { tub(); at_rotor(0) rotor(); }
        union() { at_knob(0) knob(); }
    }
    if (n == 6) intersection() {                // bolts against panel
        back_panel();
        for (x = POST_X) translate([x, POST_Y, D - BACK - 2]) rotate(30) post_bolt();
    }
    // 7, 8: must NOT be empty - the stops really block at each end
    if (n == 7) intersection() { tub(); at_rotor(-0.3) rotor(); }
    if (n == 8) intersection() { tub(); at_rotor(10.3) rotor(); }
    // 9, 10: foil overlap at dial 0 (full) and dial 10 (none)
    if (n == 9 || n == 10) linear_extrude(1) intersection() {
        half_ring(180);
        rotate(n == 9 ? 0 : 180) mirror([0, 1]) offset(-0.01) half_ring(0);
    }
    // 11-13: coil winder, all through a full turn of the crank; 14-15 the split arbor, 16 the spool post
    if (n == 11) intersection() {               // turning parts against the base
        union() { winder_base(); at_post() winder_post_upright(); }
        for (a = [0:45:315]) {
            at_arbor(a) winder_spindle();
            at_former(a) union() { coil_former(); cylinder(d = COIL_D + 2, h = COIL_H); }
            at_crank(a) { winder_crank(); translate([WD_CRANK, 0, 8.2]) winder_handle(); }
        }
    }
    if (n == 12) intersection() {               // former on the arbor
        at_arbor() winder_spindle();
        at_former() coil_former();
    }
    if (n == 13) for (a = [0:45:315]) intersection() {   // crank above the table
        at_crank(a) { winder_crank(); translate([WD_CRANK, 0, 8.2]) winder_handle(); }
        translate([-100, -100, -50]) cube([200, 200, 50 + 1]);
    }
    if (n == 14) intersection() {               // stud in the two halves of the arbor
        union() { winder_arbor(); winder_chuck(); }
        translate([0, 0, WD_SPLIT - WD_STUD - (WD_KEY - M)/2]) winder_stud();
    }
    if (n == 15) intersection() { winder_arbor(); winder_chuck(); }
    if (n == 16) intersection() { winder_base(); at_post() winder_post_upright(); }  // post in its socket
}

// ----------------------------------------------------------- dispatcher
// Print quantities are in the comments.
if (PART == "assembly")         assembly();
else if (PART == "tub")         tub();                              // 1
else if (PART == "back_panel")  translate([0, 0, D]) rotate([0, 180]) back_panel(); // 1
else if (PART == "coil_former") coil_former();                      // 1
else if (PART == "stator")      stator();                           // 1
else if (PART == "rotor")       rotor();                            // 1
else if (PART == "washer")      washer();                           // 1
else if (PART == "knob")        knob();                             // 1
else if (PART == "knob_screw")  knob_screw();                       // 1
else if (PART == "thumbscrew")  thumbscrew();                       // 5
else if (PART == "post_bolt")   post_bolt();                        // 5
else if (PART == "post_nut")    post_nut();                         // 5
else if (PART == "ear_cup")     ear_cup();                          // 1
else if (PART == "ear_ring")    ear_ring();                         // 1
else if (PART == "ear_nozzle")  ear_nozzle();                       // 1
else if (PART == "insulator")   insulator();                        // 2
// coil winder: also print 1 thumbscrew and 2 post_nut
else if (PART == "winder")        winder();                         // preview
else if (PART == "winder_base")   winder_base();                    // 1
else if (PART == "winder_arbor")  translate([0, 0, WD_SPLIT]) rotate([180, 0, 0]) winder_arbor(); // 1
else if (PART == "winder_chuck")  translate([0, 0, -WD_SPLIT]) winder_chuck();   // 1
else if (PART == "winder_stud")   winder_stud();                    // 1
else if (PART == "winder_crank")  winder_crank();                   // 1
else if (PART == "winder_handle") translate([0, 0, 24]) rotate([180, 0, 0]) winder_handle(); // 1
else if (PART == "winder_post")   winder_post();                    // 1
else if (PART == "winder_cone")   winder_cone();                    // 1
else if (PART == "check")       check(CHECK);
else assert(false, str("unknown PART: ", PART));
