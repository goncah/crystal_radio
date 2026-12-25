#!/usr/bin/env python3
"""Builds crystal_radio_assembly_guide.pdf and the README pictures in docs/images from the model.
Needs openscad, Pillow and google-chrome.   usage: ./build_guide.py [work dir]
"""
import pathlib, subprocess, sys, tempfile
from render import V, project, render
here = pathlib.Path(__file__).resolve().parent
tmp = None if len(sys.argv) > 1 else tempfile.TemporaryDirectory()
work = pathlib.Path(sys.argv[1] if len(sys.argv) > 1 else tmp.name)
work.mkdir(parents=True, exist_ok=True)
if "--no-render" not in sys.argv: render(work)

DOCS = {}                       # README pictures: name -> (width in mm, html, width in pixels)
def doc(name, width, html, px): DOCS[name] = (width, html, px); return html
def fig(view, width, labels=(), cap="", crop=(0, 0, 1, 1), doc_as=None, doc_px=800, doc_labels=True):
    """labels: (text, 3D target or None, label position in % of the picture[, css class])
    doc_as: also export the picture, as laid out here but without its caption, as
    docs/images/<doc_as>.png, doc_px wide"""
    if doc_as: doc(doc_as, width, fig(view, width, labels if doc_labels else (), "", crop), doc_px)
    w, h = V[view][3]
    x0, y0, x1, y1 = crop; cw, ch = x1 - x0, y1 - y0
    lines = spans = ""
    for l in labels:
        text, tgt, (lx, ly) = l[:3]; cls = l[3] if len(l) > 3 else ""
        if tgt:
            x, y = project(view, tgt); x, y = (x - x0)/cw*100, (y - y0)/ch*100
            lines += f'<line x1="{lx}%" y1="{ly}%" x2="{x:.2f}%" y2="{y:.2f}%"/><circle cx="{x:.2f}%" cy="{y:.2f}%" r="2.6"/>'
        spans += f'<span class="lb {cls}" style="left:{lx}%;top:{ly}%">{text}</span>'
    return (f'<figure style="width:{width}mm"><div class="im" style="aspect-ratio:{w*cw}/{h*ch}">'
            f'<img src="{view}.png" style="width:{100/cw}%;left:{-x0/cw*100}%;top:{-y0/ch*100}%">'
            f'<svg>{lines}</svg>{spans}</div>' + (f'<figcaption>{cap}</figcaption>' if cap else '') + '</figure>')

pages = []
def fx(fz): return 81.5 + 48.12 - fz          # coil winder: former height to base x
def page(html): pages.append(html)
def step(n, title, body): return f'<section class="step"><h2><b>{n}</b>{title}</h2>{body}</section>'
def ol(*i): return "<ol>" + "".join(f"<li>{x}</li>" for x in i) + "</ol>"
def ul(*i): return "<ul>" + "".join(f"<li>{x}</li>" for x in i) + "</ul>"
def row(*i): return '<div class="row">' + "".join(i) + "</div>"
def txt(h): return f'<div class="tx">{h}</div>'
def tip(h, k="tip", t="Tip"): return f'<div class="box {k}"><b>{t}</b> {h}</div>'

# ------------------------------------------------------------------ cover
page('<div class="cover"><p class="kick">Assembly guide</p><h1>Crystal Radio</h1>'
     '<p class="sub">A medium-wave receiver with no battery. It runs on the energy of the radio waves themselves.</p>'
     + fig("cover", 174, crop=(.13, .08, .87, .92), doc_as="hero", doc_px=1170) +
     '<div class="toc"><div><b>Prepare</b><br>What you need<br>Printed parts<br>1&ensp;Test the threads<br>W&ensp;Coil winder <small>(optional)</small></div>'
     '<div><b>Build</b><br>2&ensp;Wind the coil<br>3&ensp;Cover the stator<br>4&ensp;Cover the rotor<br>5&ensp;Fit the capacitor</div>'
     '<div><br>6&ensp;Fit the knob<br>7&ensp;Mount the coil<br>8&ensp;Fit the terminals<br>9&ensp;Wire it up</div>'
     '<div><b>Listen</b><br>10&ensp;Build the earphone<br>11&ensp;Close the case<br>12&ensp;Aerial and ground<br>13&ensp;Tune in</div></div></div>')

# ---------------------------------------------------------- what you need
def tr(*c): return "<tr>" + "".join(f"<td>{x}</td>" for x in c) + "</tr>"
M = "https://mauser.pt/"; PID = M + "catalog/product_info.php?products_id="
def shop(*rows):
    """rows: (quantity, part, ref, use[, url]); refs link to the shop"""
    return ('<table class="shop"><tr><th>Qty</th><th>Part</th><th>Ref.</th><th>Used for</th></tr>'
            + "".join(tr(q, n, f'<a href="{u[0] if u else PID + ref}">{ref}</a>', use) for q, n, ref, use, *u in rows) + "</table>")
PARTS = [
 (1, "Enamelled copper wire 0.2 mm, 888 m (Synflex)", "096-4911", "Coil (17 m) and aerial", M + "096-4911/fio-bobinagem-0-2mm-888m-synflex-1040-0200-44"),
 (1, "Flexible wire 0.14 mm&sup2;, <b>red</b>, 10 m (Goobay)", "016-0149", "Earphone lead, rotor wire"),
 (1, "Flexible wire 0.14 mm&sup2;, <b>black</b>, 10 m (Goobay)", "016-0150", "Earphone lead, ground lead"),
 (1, "Germanium diode OA95", "007-0513", "Detector", M + "007-0513/diodo-germanio-oa95"),
 (1, "Resistor 100 k&Omega;, 1/4 W", "104-0075", "Across the earphone"),
 (1, "Piezo disc 27 &times; 0.47 mm, no tone generator", "091-0664", "Earphone", M + "091-0664/pastilha-piezo-sem-gerador-de-tons-27x0-47mm-30v-4khz"),
 (1, "Copper foil tape 20 mm, 20 m", "095-6889", "Capacitor plates, terminals", M + "095-6889/fita-condutora-de-cobre-adesiva-20mm-20m"),
 (1, "Kapton (polyimide) tape 20 mm, 33 m", "096-6357", "Insulation between the plates")]
page('<h1>What you need</h1><p>Besides the printed parts, order these from mauser.pt. Click a reference to open its page, and check stock before you order.</p>'
     + shop(*PARTS) + '<h3>Cut the flexible wire</h3><table><tr><th>Piece</th><th>Length</th><th>Colour</th></tr>'
     + tr("Earphone lead", "1.5 m of each colour, twisted together", "Red and black") + tr("Rotor wire", "15 cm", "Red")
     + tr("Ground lead", "Up to 8 m: all the black that is left", "Black") + '</table>'
     '<p>If your ground is further away than 8 m, order a second spool of the black wire.</p>'
     + tip("PLA softens at about 60&nbsp;&deg;C. Wherever a step asks for solder on copper tape, tin the spot quickly with a hot iron and take the heat away at once. "
           "It is even safer to solder the wire to the tape first and stick the tape down afterwards.", "warn", "Soldering near PLA.")
     + tip("Work in a well-aired room and wash your hands afterwards: many solders contain lead. The iron stays hot for several minutes after you unplug it.", "warn", "Soldering safely.")
     + '<h3>How it works</h3><p>The <b>aerial</b> collects signals from every station at once. The <b>coil</b> and the <b>variable capacitor</b> '
       'resonate at one frequency, and turning the knob changes which. The <b>diode</b> turns that radio signal into sound, and the '
       '<b>piezo earphone</b> plays it. The current goes back through the <b>ground</b> wire, so the ground matters as much as the aerial.</p>')

# ---------------------------------------------------------- printed parts
P = [("tub","Case",1,2),("back","Back panel",1,3),("coil","Coil former",1,1),("stator","Stator",1,3),("rotor","Rotor",1,3),
     ("knob","Knob",1,1),("kscrew","Knob screw",1,1),("washer","Spring washer",1,1),("thumb","Thumbscrew",5,1),
     ("bolt","Terminal bolt",5,1),("nut","Terminal nut",5,1),("cup","Earphone cup",1,1),("ring","Spacer ring",1,1),
     ("nozzle","Earphone nozzle",1,1),("ins","Aerial insulator",2,1)]
page('<h1>Printed parts</h1><p>The Bambu Studio project has three plates for the radio and an optional fourth for the hand-cranked <b>coil winder</b>, which has its own pages after step 1. No part needs supports. Pictures are not to the same scale.</p><div class="parts">'
     + "".join(f'<div><img src="p_{f}.png"><b>{q}&times;</b> {n}<br><small>plate {pl}</small></div>' for f, n, q, pl in P) + '</div>'
     + tip("The engraved dial and lettering are shown in cream in this guide. To get the same look, rub acrylic paint or wax crayon into the engraving and wipe the surface clean."))

# ------------------------------------------------------------------ 1
page(step(1, "Test the threads", row(txt(
        '<p>Print plate 1 first. It contains every type of printed thread.</p>'
        + ol("Run a nut down a terminal bolt by hand.", "Screw the nozzle into the earphone cup.",
             "If they bind at first, work them back and forth a few times.")
        + '<p>Still too tight? Raise <code>THREAD_CLR</code> from 0.35 to 0.45 in <code>crystal_radio.scad</code> and run '
          '<code>print/build.sh</code> again <b>before</b> printing the case.</p>'), fig("fit", 92, crop=(.18,.12,.9,.95))))
     + '<h3>How everything fits together</h3>'
     + row(fig("explode", 128, [("Thumbscrews (4)", (92,52,245), (84, 6)), ("Terminal nuts (5)", (-72,-22,236), (12, 14)),
        ("Back panel", (-95,40,209), (10, 27)), ("Thumbscrew", (55,0,165), (89, 41)), ("Coil", (90,0,115), (91, 49)),
        ("Rotor", (-82,20,93), (11, 48)), ("Stator", (-85,-16,60), (10, 57)), ("Case", (-100,-40,40), (9, 70)),
        ("Spring washer", (-42,-15,-35), (14, 84)), ("Knob", (-20,-10,-90), (66, 87)), ("Knob screw", (-36,0,-124), (66, 94))], doc_as="exploded", doc_px=850)))


# ------------------------------------------------------------ coil winder
WP = [("wbase","Base",1),("wpost","Spool post",1),("warbor","Arbor shaft",1),("wchuck","Arbor chuck",1),("wstud","Stud",1),("wcrank","Crank",1),("whandle","Handle",1),("wcone","Top cone",1),
      ("thumb","Thumbscrew",1),("nut","Terminal nut",2)]
page('<h1>Coil winder <small class="opt">optional</small></h1>'
     '<p>Winding 64 turns of thin wire by hand is slow, and it is easy to lose count. This jig holds the coil former on a crank and the wire spool on a post. '
     'You turn the crank with your right hand and guide the wire with your left. <b>One turn of the crank is one turn of wire.</b> '
     'Skip these pages if you wind by hand. Step 2 still tells you <i>what</i> to wind, and these pages show how to do it on the jig.</p>'
     + row(fig("w_all", 150, [("Spool", (55,114,55), (8, 30)), ("Top cone", (98,128,95), (24, 8)), ("Wire guide", (98.3,55,32), (52, 95)),
           ("Coil former", (fx(36),-20,92), (56, 6)), ("Arbor", (40,0,69), (80, 18)), ("Bearings", (45,-8,70), (92, 34)),
           ("Crank", (-5,0,38), (93, 58)), ("Handle", (-18,0,20), (92, 82))], crop=(.02,.05,.98,.97), doc_as="winder", doc_px=1170))
   + step("W1", "Print the winder parts",
     '<div class="parts p7">' + "".join(f'<div><img src="p_{f}.png"><b>{q}&times;</b> {n}</div>' for f, n, q in WP) + '</div>'
     + ol("Print plate 4. The nut and screw are the same as the radio's, so spare ones from plate 1 work too.",
          "Push the spool post into the socket in the cone of the base, its flat side to the flat of the socket. Push the arbor shaft through each bearing of the base by itself. It must turn freely. If it is tight, rub a candle over the journal and twist it in a few times.",
          "Run a terminal nut down the threaded tip of the chuck and down the crank pin.",
          "Join the arbor: screw the stud into the wide end of the shaft, then the chuck onto the stud until the faces meet, firmly by hand. "
          "<b>The stud has a left-hand thread: turn it anticlockwise to screw it in.</b> Winding tightens it.")))

page(step("W2", "Fix the base to the table",
     row(txt(ol("Put the base on the edge of a sturdy table, <b>bearings towards you</b>, so that the crank will hang past the edge.",
                "Fix it with two wood screws through the holes by the bearings, or with a clamp across the strip between them. "
                "The two holes at the far end take two more screws if the base still moves.",
                "Sit facing the bearings. The spool post is then on your <b>left</b>.")),
         fig("w_table", 88, [("Screw or clamp", (25,-19,3), (82, 72)), ("Table edge", (-0.5,-40,0), (64, 92)), ("Spool post", (98.3,114,100), (12, 12)), ("Bearings", (5,0,77), (88, 10))],
             crop=(.08,.04,.98,.98))))
   + step("W3", "Fit the arbor and the crank",
     fig("w_crank", 174, [("Thumbscrew", (-63,0,62), (6, 30)), ("Crank", (-26,-14,45), (42, 64)), ("Handle", (-55,-8,22), (34, 95)), ("Terminal nut", (-85,0,20), (9, 70)),
         ("Hex", (64,0,66), (38, 10)), ("Bearings", (45,-8,76), (56, 6)), ("Arbor", (110,-8,66), (64, 30)), ("Push in from this side", (205,0,64), (88, 12))], crop=(0,.08,1,.92), doc_as="winder_crank", doc_px=1000)
     + ol("Push the arbor through both bearings from the <b>far</b> side, hex end first, until its cone touches the far bearing.",
          "Slide the crank onto the hex, with its pin pointing <b>towards you</b>.",
          "Screw a thumbscrew through the crank into the end of the arbor. Tighten it firmly: it holds the crank on.",
          "Slide the handle over the crank pin and screw a terminal nut onto the tip. The handle must spin freely under the nut.",
          "Turn the crank. The arbor should turn smoothly with a little end play, and nothing should rub.")))

page(step("W4", "Mount the coil former",
     fig("w_former", 174, [("Disc and spigot", (83,-30,72), (30, 10)), ("Coil former, open end first", (182,-34,60), (66, 6)),
         ("Flange", (199,-37,40), (80, 92)), ("Terminal nut", (263,0,68), (86, 24)), ("Tie rod", (125,0,63), (46, 92))], crop=(0,.06,1,.94), doc_as="winder_former", doc_px=1000)
     + row(txt(ol("Find the <b>index mark</b>: a short notch in the rim of the arbor's disc.",
                "Slide the former onto the arbor, <b>open end first</b>, so that the flange points away from the crank.",
                "Turn it until the anchor holes line up with the index mark, then press its rim onto the disc. The short spigot centres it.",
                "Screw a terminal nut onto the tie rod against the hub, and tighten it by hand until the former cannot slip.")),
           fig("w_notch", 84, [("Index mark", (80.5,0,95), (18, 8)), ("Notch in the spigot", (82.7,0,85), (24, 92)), ("Anchor holes", (112,0,95), (74, 8))],
               "The gap in the spigot keeps the wire that runs inside, between the holes, from being pinched.", crop=(.12,.04,.98,.96)))))

page(step("W5", "Load the spool",
     row(fig("w_spool", 70, [("Top cone,<br>point down", (113,114,177), (82, 14)), ("Spool", (143,114,110), (86, 40)), ("Post", (104,114,50), (82, 80)), ("Bottom cone", (113,114,11), (40, 95))],
             crop=(.04,.0,.96,1), doc_as="winder_spool", doc_px=480),
         txt(ol("Drop the spool onto the post. The bottom cone centres it in its bore, whatever the size.",
                "Turn the spool so that the wire leaves it towards the wire guide.",
                "Put the loose top cone over the post, <b>point down</b>, into the top of the bore.",
                "Spin the spool by hand. It should turn easily but stop by itself. The weight of the cone gives this drag. "
                "If the spool runs on after you stop, add a small weight on the cone, such as a nut or a coin.")
             + tip("The spool's size was not published. Spools with a bore from 13 mm to about 44 mm fit, with a flange up to 104 mm across. "
                   "For other spools, change <code>WD_POST</code> and <code>WD_SPOOL_R</code> in <code>crystal_radio.scad</code>."))))
   + step("W6", "Thread the wire",
     row(fig("w_thread", 90, [("Wire guide slot", (98.3,55,30), (66, 93)), ("Underside of the former", (fx(20.3),0,24.8), (24, 93)), ("From the spool", (80,85,40), (60, 8))],
             crop=(0,0,1,1)),
         txt(ol("Pull 30 cm of wire off the spool.",
                "Drop it into the slot of the wire guide from above. It does not need threading.",
                "Take it <b>under</b> the former and make the start of the coil (end <b>A</b>) as in step 2: in and out of the pair of holes nearest the flange, with a 20 cm tail.",
                "Run it to 18 mm above the flange and hold it with a strip of Kapton. You are ready to wind.")))))

page(step("W7", "Wind the coil",
     row(fig("w_wind", 84, [("Turn anticlockwise", (-36,36.8,96.8), (30, 6)), ("From the spool", (98.3,55,28), (14, 94)), ("Crank", (-10,0,40), (82, 70))],
             "Seen from where you sit.", crop=(.04,.02,.98,.98), doc_as="winder_wind", doc_px=600),
         txt(ol("Turn the crank <b>anticlockwise</b>, as seen from where you sit. The underside of the former moves away from the spool and pulls the wire on.",
                "Count each turn of the crank aloud, or make a tally mark every ten.",
                "Hold the wire lightly between thumb and finger of your left hand, between the guide and the former. "
                "Keep it slightly taut and lay each turn right against the last one.",
                "Wind <b>52 turns</b> away from the flange. At turns <b>20, 30 and 40</b>, stop with the slot of the former on top and make a tap.",
                "Lock the end of the 52 turns in the next pair of holes (end <b>B</b>). Then wind the 12 turns with the tap at turn 6, exactly as in step 2.")))
     + row(fig("w_tap", 84, [("Tap loop", (102.6,16.5,88.6), (14, 12)), ("Slot", (114.6,17.5,90.3), (12, 70))],
               "A tap: twist a 3 cm loop and push it into the slot.", crop=(.06,.02,.94,.98)),
           txt(tip("Whenever you let go, put a strip of Kapton over the last turn first. Otherwise the wire springs loose.")
               + tip("The crank only turns one way comfortably. If you go one turn too far, turn back by one and unwind it by hand onto the spool.")
               + tip("The wire breaks easily. If it does, scrape and twist the two ends together, solder them, and wind on. It makes no difference to the radio.", "warn", "Broken wire."))))
   + step("W8", "Take the coil off",
     row(fig("w_done", 92, [("Undo this nut", (263,0,68), (88, 14)), ("Finished coil", (fx(26)+70,-34,60), (54, 92))], crop=(0,.06,1,.94)),
         txt(ol("Tape the last turn, cut the wire with 20 cm to spare and tape the spool end down.",
                "Undo the terminal nut and slide the coil off the arbor.",
                "Continue with step 2, from the scraping of the ends.")))))

# ------------------------------------------------------------------ 2
page(step(2, "Wind the coil",
     tip("If you built the coil winder, do this step on it: pages W4 to W8 show how.", "tip", "Winder.")
     + row(txt(ol("Leave a 20 cm tail. Thread the wire in through one hole of the pair nearest the <b>flange</b> and out through the other, so it locks. The tail stays inside the tube. This is end <b>A</b>.",
                "Run the wire up the tube at a slant to <b>18 mm above the flange</b> and hold it with a strip of Kapton.", "Wind <b>52 turns</b> away from the flange, tight and side by side, all in the same direction. The last turn ends about 2 mm below the next pair of holes. Pull gently: this wire is thin.",
                "On the way, make three taps: after turns <b>20, 30 and 40</b>, twist a 3 cm loop in the wire and push it through the long slot into the tube.")),
         fig("coil0", 88, [("Flange", (-19,-33,1), (14, 93)), ("Start here (A)", (14.5,-32.5,5), (74, 93))], crop=(.2,.08,1,.92)))
     + row(txt('<ol start="5"><li>Lock the end in the next pair of holes: end <b>B</b>, with a 20 cm tail inside the tube.</li>'
               '<li>Start again in the pair just above it (end <b>C</b>). Wind <b>12 turns</b> in the same direction, placed so that turn 6 meets the single hole above.</li>'
               '<li>After turn <b>6</b>, push a twisted loop through that hole: tap <b>E</b>.</li>'
               '<li>Lock the end in the last pair of holes: end <b>D</b>.</li>'
               '<li>Scrape the enamel off the last 1 cm of every tail and loop, then tin it. Hold the blade upright and scrape very lightly on all sides: a cut wire breaks.</li></ol>'),
           fig("coil1", 88, [("D", (15.5,-32,45.3), (94, 18), "k"), ("E", (23.7,-27,41.4), (94, 30), "k"), ("C", (15.5,-32,37.6), (94, 42), "k"),
                             ("B", (15.5,-32,35.1), (94, 54), "k"), ("A", (15.5,-32,5), (94, 84), "k"),
                             ("12 turns", (-20,-29,41), (11, 10)), ("52 turns", (-25,-25,26), (11, 94))], crop=(.13,.1,.9,.92), doc_as="coil", doc_px=590))
     + row(fig("coil2", 80, [("Turn 20", (20.5,-29.2,24.7), (89, 68)), ("Turn 30", (20.5,-29.2,27.05), (90, 52)), ("Turn 40", (20.5,-29.2,29.4), (89, 36))],
               "The slot side. Turns are counted from the flange.", crop=(.13,.1,.95,.92)),
           txt(tip("The tap at turn 40 is nearest the ground end (B): it loads the coil least and tunes most sharply. The tap at turn 30 is a good first choice.")
               + tip("Hold the last turn down with a strip of Kapton tape whenever you take a break. The spool unwinds itself if you let go.")))))

# ------------------------------------------------------------------ 3
page(step(3, "Cover the stator with foil",
     '<p>The stator is the flat plate with two ears and a square lug. Work on the side with the engraved outline.</p>'
     + row(fig("stator1", 54, cap="1&ensp;The outline marks the foil area.", crop=(.04,.06,.96,.95)),
           fig("stator2", 54, [("Lug", (0,-54,2), (84, 92))], "2&ensp;Copper tape over the half ring and the lug.", crop=(.04,.06,.96,.95)),
           fig("stator3", 54, [("Leave bare", (0,-56,2), (80, 92))], "3&ensp;Kapton over the copper.", crop=(.04,.06,.96,.95), doc_as="stator", doc_px=620, doc_labels=False))
     + ol("Lay strips of copper tape side by side over the outlined half ring, overlapping by 2&ndash;3 mm. Carry one strip straight on over the lug.",
          "Trim along the outline. Keep copper away from the centre hole and off the other half of the plate.",
          "Put one tiny, flat dot of solder across each overlap, close to the outer edge, so all strips are connected.",
          "Rub the foil flat with the handle of the scissors. Bumps keep the plates apart and weaken the capacitor.",
          "Cover the copper with strips of Kapton, going 2 mm past its edges. Overlap slightly and leave no bubbles. Keep the last 7 mm of the lug bare for soldering.")))
# ------------------------------------------------------------------ 4
page(step(4, "Cover the rotor with foil",
     row(fig("rotor1", 84, [("Rim notch", (4,49,3), (64, 7)), ("Stop tab", (55,0,3), (88, 84)), ("Shaft", (0,-5,14), (32, 14))], "Shaft side: foil on the outlined half.", crop=(.14,.16,.88,.86), doc_as="rotor", doc_px=700, doc_labels=False),
         fig("rotor2", 84, [("Fold from the front", (-6,-42,0), (22, 92)), ("Flexible wire", (40,-24,14), (84, 48))], "Back: the foil folded over, with the wire.", crop=(.14,.16,.88,.86)))
     + ol("Cover the outlined half ring on the <b>shaft side</b> in the same way as the stator. The rotor gets <b>no Kapton</b>.",
          "Let one strip run over the edge at the shallow <b>notch</b> in the rim. Fold it onto the back of the plate, about 15 mm long.",
          "Solder the 15 cm piece of red flexible wire to that fold on the back.",
          "Join the overlaps with flat solder dots near the rim and rub the foil flat.")
     + tip("Both plates should feel smooth when you run a fingertip over them. Press down or scrape off any solder that stands proud: it would cut the Kapton.")))
# ------------------------------------------------------------------ 5/6
page(step(5, "Fit the capacitor",
     row(txt(ol("Lay the case on its face, with the feet towards you.",
                "Place the stator on the two posts, <b>Kapton side up</b>, with its lug towards the feet.",
                "Lower the rotor with its shaft <b>down</b>, through the stator and the front of the case. Its <b>stop tab</b> goes on the side away from the feet, between the two posts.",
                "Turn it by hand. It must swing half a turn and stop at each post.")),
         fig("cap", 100, [("Stop tab up", (-40,56,84), (72, 6)), ("Rotor", (-85,10,84), (9, 16)), ("Stator", (-88,-22,39), (9, 40)), ("Feet side", (10,-66,40), (40, 92))],
             crop=(.12,.15,.88,.87))))
   + step(6, "Fit the knob",
     row(fig("knob", 92, [("Knob screw", (-40,0,-74), (30, 8)), ("Knob", (-55,0,-50), (30, 22)), ("Washer, pads down", (-54,0,-22), (21, 36))], crop=(.12,.15,.85,.75)),
         txt(ol("Turn the case face up, holding the rotor in place from behind.",
                "Put the spring washer on the shaft with its three <b>pads towards the case</b>.",
                "Turn the shaft fully anticlockwise. Push the knob on with its notch pointing at <b>0</b>. Its own three pads must sit <b>between</b> the pads of the washer; if not, turn the washer by one sixth of a turn.",
                "Tighten the knob screw with a coin until the knob turns smoothly and stays where you leave it.")))
     + tip("Set the multimeter to resistance and measure between the rotor wire and the stator lug while you turn the knob through its full range. "
           "It must read <b>open circuit everywhere</b>. If not, find the spot where copper touches copper and add Kapton. Do this now: once the coil is connected, this test no longer works.", "check", "Check.")))
# ------------------------------------------------------------------ 7/8
page(step(7, "Mount the coil",
     row(txt(ol("Set the coil on the pillar behind the grille, <b>flange down</b>.", "Keep all tails and loops inside the tube, coming out of the open top.",
                "Drop a thumbscrew into the tube and reach in and tighten it by hand. Snug is enough: it is plastic.")),
         fig("mount", 92, [("Thumbscrew", (55,0,122), (86, 10)), ("Coil", (92,0,75), (92, 34)), ("Capacitor", (-70,-10,9), (10, 30))], crop=(.12,.18,.88,.88))))
   + step(8, "Fit the terminals",
     row(fig("panel", 90, [("Nut", (-72,-22,101), (8, 20)), ("Copper pad", (-72,-30,75), (12, 82)), ("Wire hole", (0,-31.4,75), (44, 92))], crop=(.18,.18,.82,.82)),
         fig("panel2", 80, [("Nut", (2,-31,82), (83, 14)), ("Outside wire", (2,-5,76), (16, 26)), ("Copper pad", (2,-33,75.4), (84, 32)), ("Bolt", (0,-22,70), (40, 92)), ("Inside wire", (.6,-31.4,62), (86, 80))],
             "Section through one terminal.", crop=(.1,.12,1,.95)))
     + ol("Stick a 20 &times; 20 mm square of copper tape on each of the five outlines on the <b>outside</b> of the panel.",
          "Cut out the large hole and pierce the small wire hole below it.",
          "Push a bolt through from the <b>inside</b>, so that its hexagonal head sits in the pocket.",
          "Screw a nut on from the outside. Later, outside wires are clamped between the nut and the copper pad.")))
# ------------------------------------------------------------------ 9
def w(c): return f'<i class="sw" style="background:{c}"></i>'
page(step(9, "Wire it up",
     '<p>Lay the back panel upside down above the case, so that you see its inside. Every wire to a terminal goes through the small hole next to it '
     'and is soldered to the copper pad on the outside. Leave enough slack to open the case again.</p>'
     + doc("wiring", 174, row(fig("wiring", 122, [("ANT 1", (-72,172,14), (8, 13)), ("ANT 2", (-36,172,14), (30, 5)), ("GND", (0,172,14), (45, 5)), ("PHONES left", (36,172,14), (64, 5)), ("PHONES right", (72,172,14), (88, 13)),
            ("Resistor", (54,181,16), (92, 26)), ("Diode", (-38.5,122,18), (9, 34)),
            ("Rotor fold", (-44,-44,9), (12, 95)), ("Stator lug", (-32,-56,6), (52, 92)), ("Coil", (82,-22,62), (93, 88))], crop=(.13,.04,.87,.97)),
        txt('<table class="sm"><tr><th colspan="2">Connect</th></tr>'
            + tr(w("#d22020"), "<b>A</b> &rarr; flexible wire from the <b>rotor</b>")
            + tr(w("#222"), "<b>B + C</b> together &rarr; <b>stator lug</b> and <b>GND</b>")
            + tr(w("#222"), "<b>GND</b> &rarr; <b>PHONES</b> left")
            + tr(w("#1f5fd0"), "<b>D</b> &rarr; <b>ANT 1</b>") + tr(w("#12a5c4"), "<b>E</b> &rarr; <b>ANT 2</b>")
            + tr(w("#1f9a3c"), "Tap at <b>turn 30</b> &rarr; <b>diode</b> &rarr; <b>PHONES</b> right") + '</table>'
            + "<p>The <b>resistor</b> goes between the two PHONES terminals: put one leg through each wire hole.</p>"
              "<p>Press the <b>diode</b> into one of the two small cradles. It works either way round.</p>")), 1180)
     + tip("Let the rotor wire make a loose loop so it can follow the plate. Turn the knob from 0 to 10 and make sure nothing pulls or rubs.")
     + tip("Hold the diode's leg with pliers between its body and the iron while you solder. Germanium diodes dislike heat.", "warn", "Heat.")))
# ------------------------------------------------------------- circuit
def coil(x, y, n, s=12): return f'<path d="M{x} {y}' + "".join(f' a{s/2+2} {s/2} 0 0 1 0 {s}' for _ in range(n)) + '"/>'
svg = ('<svg class="cir" viewBox="0 0 640 300">'
  '<g class="l">'
  # L1
  + coil(150, 80, 12) + '<path d="M150 80 V50 H70"/><path d="M150 152 H70"/><path d="M150 224 V250 H70"/>'
  # L2
  + '<g transform="matrix(-1 0 0 1 400 0)">' + coil(190, 80, 12) + '</g>'
  '<path d="M210 80 V50 H290 V138"/><path d="M270 138 H310 M270 148 H310"/><path d="M290 148 V250"/><path d="M262 166 L318 122"/><path d="M318 122 l-10 2 M318 122 l-5 9"/>'
  '<path d="M210 224 V250"/><path d="M150 250 H560"/>'
  # tap, diode, resistor, phones
  '<path d="M210 152 H236 M236 152 V100 M236 100 V30 H400"/><path d="M400 18 V42 L424 30 Z" class="f"/><path d="M424 18 V42"/><path d="M424 30 H560"/>'
  '<path d="M470 30 V110 M470 170 V250"/><rect x="461" y="110" width="18" height="60"/>'
  '<path d="M560 30 V120 M560 160 V250"/><rect x="548" y="120" width="24" height="40"/><path d="M572 120 L596 102 V178 L572 160"/></g>'
  '<g class="d"><circle cx="150" cy="250" r="3.5"/><circle cx="210" cy="250" r="3.5"/><circle cx="290" cy="250" r="3.5"/><circle cx="470" cy="250" r="3.5"/><circle cx="470" cy="30" r="3.5"/></g>'
  '<g class="o"><circle cx="66" cy="50" r="5"/><circle cx="66" cy="152" r="5"/><circle cx="66" cy="250" r="5"/></g>'
  '<g class="t"><text x="54" y="54" text-anchor="end">ANT 1</text><text x="54" y="156" text-anchor="end">ANT 2</text><text x="54" y="254" text-anchor="end">GND</text>'
  '<text x="140" y="72" text-anchor="end">D</text><text x="140" y="146" text-anchor="end">E</text><text x="140" y="240" text-anchor="end">C</text>'
  '<text x="222" y="74">A</text><text x="222" y="240">B</text><text x="322" y="118">Variable</text><text x="322" y="134">capacitor</text>'
  '<text x="412" y="60" text-anchor="middle">Diode</text><text x="452" y="145" text-anchor="end">100 k&Omega;</text><text x="536" y="145" text-anchor="end">Phone</text>'
  '<text x="150" y="275" text-anchor="middle">12 turns</text><text x="222" y="275" text-anchor="middle">52 turns</text></g></svg>')
doc("circuit", 174, svg, 1180)
page('<h1>Circuit and checks</h1><p>The same connections as in step 9, drawn as a circuit. The letters match the coil ends.</p>' + svg
     + '<h3>Check before you close the case</h3><table><tr><th>Measure between</th><th>Expected</th><th>If not</th></tr>'
     + tr("Rotor wire and GND", "About 6.5 &Omega;", "Enamel not scraped off at A or B")
     + tr("ANT 1 and GND", "Below 2.5 &Omega;", "Bad joint at C or D")
     + tr("ANT 2 and GND", "Below 1.5 &Omega;", "Bad joint at E")
     + tr("PHONES left and GND", "0 &Omega;", "Missing link")
     + tr("PHONES right and GND, multimeter on diode test", "A low reading one way round, a much higher or no reading with the probes swapped", "Diode damaged or not connected")
     + '</table>' + tip("Touch the two probes together first. Whatever the meter shows then is its own lead resistance; subtract it from these low readings."))
# ------------------------------------------------------------------ 10
page(step(10, "Build the earphone",
     row(fig("ear", 78, [("Nozzle", (10,0,52), (86, 17)), ("Spacer ring", (13,0,32.5), (86, 33)), ("Piezo disc,<br>white side down", (12,0,22.7), (80, 45)), ("Cup", (18,0,8), (90, 62)), ("Twisted lead", (1,0,-18), (74, 90))], crop=(.15,.07,.95,.98), doc_as="earphone", doc_px=480, doc_labels=False),
         txt(ol("Twist 1.5 m of red and 1.5 m of black flexible wire together. Pass this lead through the hole in the <b>back of the cup</b> and tie a knot inside so it cannot pull out.",
                "Solder the black wire to the <b>brass rim</b> and the red one to the <b>white ceramic</b>, both on the white side. Touch the ceramic for no more than a second.",
                "Lay the disc on the ledge in the cup, white side and wires <b>down</b>.",
                "Lay the <b>spacer ring</b> on top. It leaves room for the disc to vibrate.",
                "Screw in the nozzle until it just grips the disc. Too tight and the sound gets weak.")
             + fig("eardisc", 78, [("Ceramic", (4,0,1), (84, 22)), ("Brass rim", (-10.8,0,1), (14, 14))], "Keep the joint on the rim small and close to the ceramic, so that the disc still lies flat on the ledge.", crop=(.2,.12,.8,.82))))
     + tip("Put the earphone in your ear, set the multimeter to diode test and touch its probes to the two wires. Swap the probes and touch again. You should hear a faint click each time. A 1.5 V battery works too, and clicks louder.", "check", "Check.")))
# ------------------------------------------------------------------ 11
page(step(11, "Close the case",
     row(txt(ol("Fold the wires in, away from the turning rotor.", "Set the back panel in the rim of the case, with the terminals nearest the <b>feet</b>.",
                "Fasten it with the four thumbscrews, finger-tight.",
                "Clamp the two earphone wires under the PHONES nuts, either way round.")),
         fig("close", 84, [("Thumbscrews", (-92,52,146), (56, 6)), ("Back panel", (-95,0,110), (12, 52)), ("Feet side", (0,-66,40), (36, 92))], crop=(.15,.04,.85,.86))))
   + step(12, "Aerial and ground",
     '<svg class="cir" viewBox="0 0 640 235"><rect width="640" height="235" fill="#eef4f8" rx="6"/><rect y="195" width="640" height="40" fill="#cdb892"/>'
     '<path d="M70 195 V95 L130 55 L190 95 V195 Z" fill="#f7efe2" stroke="#6b4a35" stroke-width="2"/><rect x="100" y="135" width="46" height="28" rx="3" fill="#8a5a3c"/><circle cx="133" cy="149" r="6" fill="#d9a93f"/>'
     '<path d="M555 195 V85" stroke="#6b4a35" stroke-width="9"/><circle cx="555" cy="68" r="38" fill="#86a86b"/>'
     '<g fill="none" stroke="#b4622d" stroke-width="2.5"><path d="M240 62 Q380 80 500 62"/><path d="M240 62 Q215 120 146 142"/></g>'
     '<g stroke="#555" stroke-width="1.6"><path d="M190 92 L222 62"/><path d="M518 62 L540 70"/></g>'
     '<g fill="#efe6d2" stroke="#6b4a35"><rect x="220" y="57" width="22" height="9" rx="4"/><rect x="498" y="57" width="22" height="9" rx="4"/></g>'
     '<path d="M112 163 V218" stroke="#222" stroke-width="2.5"/><path d="M112 205 V230" stroke="#777" stroke-width="6"/>'
     '<g class="t"><text x="370" y="96" text-anchor="middle">10&ndash;30 m of wire, as high as you can</text><text x="231" y="46" text-anchor="middle">Insulator</text><text x="478" y="46" text-anchor="middle">Insulator</text>'
     '<text x="228" y="134">Lead-in to ANT 1 or ANT 2</text><text x="126" y="220">Ground rod, to GND</text></g></svg>'
     + ol("Make the aerial from <b>four strands</b> of the left-over enamelled wire, because one is too weak. Cut four equal lengths of up to 30 m and twist them together.", "Hang it outdoors between the two insulators, tied to the inner hole of each. Use another twisted piece from the outer hole to the support, so that the aerial itself touches only plastic. Let it sag a little.",
          "At the radio end, scrape all four strands bright, solder them together and clamp them under <b>ANT 1</b>.",
          "Drive the ground rod into moist soil, where you are sure that no cables or pipes are buried. Strip the black ground lead, fix one end under the rod clamp and the other under <b>GND</b>. A <b>metal water pipe</b> that runs into the ground works too: scrape it bright and wrap the bare wire tightly around it.")
     + tip("Never connect this radio to a mains socket, the mains earth or a gas pipe. Keep the aerial well away from power lines, where it could fall on them or they on it. "
           "Disconnect the aerial and keep away from it when thunderstorms are about, and whenever you are not listening.", "warn", "Safety.")))
# ------------------------------------------------------------------ 13
page(step(13, "Tune in",
     row(txt(ol("Put the earphone in and sit somewhere <b>quiet</b>. A crystal radio whispers.",
                "Turn the knob slowly from <b>0</b> (about 530 kHz) to <b>10</b> (about 1600 kHz).",
                "Try <b>ANT 1</b> for more volume. Change to <b>ANT 2</b> if stations overlap.",
                "Try again <b>after dark</b>, when medium wave carries much further.")
             + tip("Check with any ordinary AM radio that there are stations to hear where you live. Many medium-wave transmitters have closed.")),
         fig("knob2", 84, crop=(.04,.06,.96,.94))))
     + '<h3>If something is wrong</h3><table><tr><th>You notice</th><th>Try this</th></tr>'
     + tr("No sound at all", "Repeat the click test from step 10 on the earphone and the checks on the circuit page. Then improve the ground, the most common weak point.")
     + tr("The knob changes nothing", "The capacitor is shorted or a plate is not connected. Unsolder A from the rotor wire and repeat the check from step 6.")
     + tr("Very weak sound", "Use a longer or higher aerial. Loosen the earphone nozzle slightly. Try another coil tap for the diode.")
     + tr("Several stations at once", "Use ANT 2, or move the diode to the tap nearest the ground end (B).")
     + tr("Stations near 530 kHz are out of reach at 0", "Tighten the knob screw a little, flatten the foils, or add turns to the 52-turn coil.")
     + tr("Stations near 1600 kHz are out of reach at 10", "Take turns off the 52-turn coil at the flange end (A), two or three at a time.")
     + tr("The knob slips or drifts", "Tighten the knob screw a little.")
     + '</table><p>The tuning range is calculated, not measured, and depends on how flat your foils lie. Once you recognise a few stations, note their dial positions here:</p>'
       '<table class="log"><tr><th>Dial</th><th>Station</th><th>kHz</th><th>Dial</th><th>Station</th><th>kHz</th></tr>' + "<tr><td></td><td></td><td></td><td></td><td></td><td></td></tr>"*4 + '</table>')

CSS = """
@page{size:A4;margin:0} *{box-sizing:border-box} html{-webkit-print-color-adjust:exact}
body{margin:0;font:10.2pt/1.45 'Open Sans','Liberation Sans',sans-serif;color:#2b2320}
.page{width:210mm;height:297mm;padding:15mm 17mm 17mm;position:relative;break-after:page;overflow:hidden}
.page:last-child{break-after:auto}
.foot{position:absolute;bottom:8mm;left:17mm;right:17mm;font-size:8pt;color:#8a7a70;display:flex;justify-content:space-between}
h1{font-size:23pt;line-height:1.1;margin:0 0 5mm;color:#5a3420} h3{font-size:12pt;margin:5mm 0 2mm;color:#5a3420}
h2{font-size:17pt;line-height:1.2;margin:0 0 4mm;color:#5a3420;display:flex;align-items:center;gap:4mm}
h2 b{background:#c78f25;color:#fff;border-radius:50%;width:11mm;height:11mm;display:flex;align-items:center;justify-content:center;font-size:14pt;flex:none}
.step+.step{margin-top:8mm} p{margin:0 0 2.5mm} ol,ul{margin:0 0 3mm;padding-left:6mm} li{margin-bottom:1.6mm} li::marker{font-weight:700;color:#a8741a}
.row{display:flex;gap:6mm;align-items:center;margin-bottom:4mm;justify-content:center} .tx{flex:1;min-width:0}
figure{margin:0;flex:none} figcaption{font-size:8.6pt;color:#6b5d55;margin-top:1.5mm}
.im{position:relative;overflow:hidden;background:#f8f8f8;border-radius:2.5mm} .im img{position:absolute;max-width:none}
.im svg{position:absolute;inset:0;width:100%;height:100%} .im line{stroke:#2b2320;stroke-width:1} .im circle{fill:#2b2320;stroke:#fff;stroke-width:1}
.lb{position:absolute;transform:translate(-50%,-50%);background:#fff;border:.8px solid #2b2320;border-radius:1.2mm;padding:.3mm 1.6mm;font-size:8pt;line-height:1.3;white-space:nowrap;font-weight:600}
.lb.k{background:#c78f25;color:#fff;border-color:#c78f25}
.box{border-left:1.2mm solid #c78f25;background:#fbf4e4;padding:2.4mm 3.5mm;margin:3mm 0;border-radius:0 1.5mm 1.5mm 0;font-size:9.6pt}
.warn{border-color:#b3261e;background:#fcecea}.check{border-color:#2e7d4f;background:#eaf5ee}
table{border-collapse:collapse;width:100%;font-size:9.4pt;margin-bottom:3mm} th{text-align:left;background:#5a3420;color:#fff;padding:1.4mm 2mm;font-weight:600}
td{padding:1.4mm 2mm;border-bottom:.3mm solid #e2d8cd;vertical-align:top} .log td{height:7mm;border:.3mm solid #cfc3b6}
a{color:#8a5a12}.shop{font-size:8.9pt}.shop td:nth-child(1),.shop td:nth-child(3){white-space:nowrap}.shop td{padding:1mm 2mm}
.sw{display:inline-block;width:8mm;height:1.6mm;border-radius:1mm;vertical-align:middle} .two{display:grid;grid-template-columns:1fr 1fr;gap:8mm}
code{font:9pt 'Liberation Mono',monospace;background:#f1ece6;padding:0 1mm;border-radius:1mm}
.parts{display:grid;grid-template-columns:repeat(3,1fr);gap:4mm;margin-bottom:5mm}.parts div{background:#f8f8f8;border-radius:2mm;padding:1mm 3mm 2mm;text-align:center;font-size:9.6pt;line-height:1.3}
.parts img{width:100%;height:28mm;object-fit:cover;display:block}.parts small{color:#8a7a70}
.parts.p7{grid-template-columns:repeat(10,1fr);gap:2mm}.p7 div{padding:1mm 1mm 1.5mm;font-size:8.4pt}.p7 img{height:17mm}
h1 .opt{font-size:11pt;color:#a8741a;font-weight:600;vertical-align:middle;margin-left:2mm}.toc small{color:#8a7a70}
.cir{width:100%;display:block;margin:2mm 0 4mm}.cir .l{fill:none;stroke:#2b2320;stroke-width:2.2}.cir .f{fill:#2b2320}.cir .d{fill:#2b2320}.cir .o{fill:#fff;stroke:#2b2320;stroke-width:2.2}
.cir .t{font:600 12.5px 'Open Sans',sans-serif;fill:#2b2320}
.cover{text-align:center;padding-top:14mm}.cover h1{font-size:42pt;margin:0 0 4mm}.kick{font-size:13pt;color:#a8741a;font-weight:600;margin:0 0 2mm}.sub{font-size:13pt;max-width:130mm;margin:0 auto 9mm}
.cover figure{margin:0 auto 10mm}.toc{display:grid;grid-template-columns:repeat(4,auto);justify-content:space-between;text-align:left;font-size:9.8pt;line-height:1.75}
"""
body = "".join(f'<div class="page">{p}' + (f'<div class="foot"><span>Crystal Radio: assembly guide</span><span>{i}</span></div>' if i > 1 else "") + '</div>'
               for i, p in enumerate(pages, 1))
html = work/"guide.html"
html.write_text(f'<!doctype html><html lang="en"><meta charset="utf-8"><title>Crystal Radio: assembly guide</title><style>{CSS}</style>{body}'
    # flag pages whose content does not fit
    '<script>onload=()=>{document.title+=[...document.querySelectorAll(".page")].map((p,i)=>{let b=Math.max(...[...p.children].filter(c=>c.className!="foot").map(c=>c.getBoundingClientRect().bottom))-p.getBoundingClientRect().top;return b>1122-60?" OVERFLOW:"+(i+1):""}).join("")}</script></html>')
out = here/"crystal_radio_assembly_guide.pdf"
chrome = ["google-chrome", "--headless=new", "--disable-gpu", f"--user-data-dir={work/'chrome'}"]
dom = subprocess.run(chrome + ["--dump-dom", html.as_uri()], capture_output=True, text=True).stdout
title = dom[dom.find("<title>"):dom.find("</title>")]
if "OVERFLOW" in title: print("WARNING", title)
subprocess.run(chrome + ["--no-pdf-header-footer", f"--print-to-pdf={out}", html.as_uri()], capture_output=True, check=True)
print("wrote", out)

# README pictures: the same figures, without captions, screenshot one below the other
import json
from PIL import Image
SCALE = 3
dh = work/"docs.html"
dh.write_text(f'<!doctype html><html><meta charset="utf-8"><style>{CSS} body{{margin:0;background:#fff}} .doc{{padding:0;margin:0 0 10px}}'
    ' .doc .row{margin:0} .doc .cir{margin:0}</style>'
    + "".join(f'<div class="doc" id="{n}" style="width:{w}mm">{h}</div>' for n, (w, h, _) in DOCS.items())
    + '<script>onload=()=>{document.title=JSON.stringify(Object.fromEntries([...document.querySelectorAll(".doc")].map('
      'd=>{const r=d.firstElementChild.getBoundingClientRect();return [d.id,[r.left,r.top,r.right,r.bottom]]})))}</script></html>')
dom = subprocess.run(chrome + ["--dump-dom", dh.as_uri()], capture_output=True, text=True).stdout
rects = json.loads(dom[dom.find("<title>") + 7:dom.find("</title>")].replace("&quot;", '"'))
H = int(max(r[3] for r in rects.values())) + 20
shot = work/"docs.png"
subprocess.run(chrome + ["--hide-scrollbars", f"--force-device-scale-factor={SCALE}", f"--window-size=900,{H}",
                         f"--screenshot={shot}", dh.as_uri()], capture_output=True, check=True)
im = Image.open(shot).convert("RGB")
imgs = here.parent/"docs"/"images"
for n, r in rects.items():
    c = im.crop(tuple(round(v*SCALE) for v in r)); px = DOCS[n][2]
    c.resize((px, round(c.height*px/c.width)), Image.LANCZOS).save(imgs/f"{n}.png", optimize=True)
print("wrote", len(rects), "pictures in", imgs)
