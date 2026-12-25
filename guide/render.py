"""Renders the scenes of guide.scad and projects 3D points to image positions."""
import math, pathlib, subprocess
from concurrent.futures import ThreadPoolExecutor
from PIL import Image, ImageChops
here = pathlib.Path(__file__).resolve().parent
BG = (248, 248, 248)                            # OpenSCAD "Tomorrow" scheme
# name: (centre, rotation, distance, (w, h))
V = {
 "cover":   ((0,0,35), (20,207,0), 640, (1500,1000)),
 "explode": ((0,0,84), (62,0,28), 1110, (1300,1500)),
 "fit":     ((24,0,20), (65,0,15), 190, (1300,800)),
 "coil0":   ((0,0,22), (68,0,0), 270, (1200,800)),
 "coil1":   ((0,0,24), (72,0,0), 250, (1100,850)),
 "coil2":   ((0,0,24), (72,0,0), 250, (1100,850)),
 "stator1": ((0,-4,0), (0,0,0), 340, (900,900)),
 "stator2": ((0,-4,0), (0,0,0), 340, (900,900)),
 "stator3": ((0,-4,0), (0,0,0), 340, (900,900)),
 "rotor1":  ((3,0,5), (45,0,15), 350, (1100,850)),
 "rotor2":  ((3,0,5), (45,0,15), 350, (1100,850)),
 "cap":     ((0,0,45), (55,0,25), 700, (1400,1100)),
 "knob":    ((-10,0,0), (55,180,0), 640, (1300,1000)),
 "knob2":   ((0,0,0), (0,180,0), 420, (1300,900)),
 "mount":   ((0,0,55), (55,0,25), 720, (1400,1100)),
 "panel":   ((0,0,78), (38,0,12), 600, (1400,850)),
 "panel2":  ((0,-22,75), (82,0,-70), 110, (1200,800)),
 "wiring":  ((0,74,30), (5,0,0), 750, (1500,1350)),
 "ear":     ((0,0,24), (72,0,0), 260, (900,1250)),
 "eardisc": ((0,-4,0), (45,0,0), 125, (1000,700)),
 "close":   ((0,0,60), (58,0,25), 780, (1400,1100)),
 "w_all":     ((70,60,60), (60,0,228), 600, (1400,1050)),
 "w_table":   ((75,70,0), (52,0,220), 620, (1300,950)),
 "w_crank":   ((60,0,58), (66,0,330), 430, (1400,800)),
 "w_former":  ((118,0,58), (66,0,330), 400, (1400,800)),
 "w_notch":  ((100,0,88), (30,0,0), 150, (1100,750)),
 "w_spool":   ((95,90,105), (66,0,228), 560, (1000,1100)),
 "w_thread": ((100,45,35), (42,0,105), 250, (1300,850)),
 "w_wind":    ((40,40,50), (80,0,268), 330, (1200,1000)),
 "w_tap":     ((105,0,72), (50,0,215), 150, (1200,850)),
 "w_done":    ((118,0,58), (66,0,330), 400, (1400,800)),
}
for n, d in dict(p_tub=700, p_back=640, p_coil=270, p_stator=370, p_rotor=370, p_washer=110, p_knob=150,
                 p_kscrew=85, p_thumb=80, p_bolt=80, p_nut=65, p_cup=130, p_ring=100, p_nozzle=125, p_ins=200).items():
    V[n] = ((0, 0, {"p_tub": 30, "p_back": 148, "p_coil": 22}.get(n, 8)), (50, 0, 25), d, (640, 440))
V.update({"p_wbase": ((76, 70, 40), (50, 0, 205), 560, (640, 440)), "p_warbor": ((0, 0, 45), (50, 0, 25), 230, (640, 440)),
          "p_wpost": ((0, -64, 5), (50, 0, 25), 300, (640, 440)),
          "p_wchuck": ((0, 0, 28), (50, 0, 25), 200, (640, 440)), "p_wstud": ((0, 0, 13), (50, 0, 25), 70, (640, 440)),
          "p_wcrank": ((17, 0, 18), (50, 0, 25), 150, (640, 440)), "p_whandle": ((0, 0, 12), (50, 0, 25), 75, (640, 440)),
          "p_wcone": ((0, 0, 7), (50, 0, 25), 100, (640, 440))})

def project(view, p):
    """Fraction (x, y) of the image at which 3D point p appears."""
    c, r, dist, (w, h) = V[view]
    x, y, z = (a - b for a, b in zip(p, c))
    ax, ay, az = (math.radians(v) for v in (90 - r[0], -r[1], -r[2]))
    x, y = x*math.cos(az) - y*math.sin(az), x*math.sin(az) + y*math.cos(az)
    x, z = x*math.cos(ay) + z*math.sin(ay), -x*math.sin(ay) + z*math.cos(ay)
    y, z = y*math.cos(ax) - z*math.sin(ax), y*math.sin(ax) + z*math.cos(ax)
    half = dist * math.tan(math.radians(22.5/2))
    return 0.5 + x/half/2*h/w, 0.5 - z/half/2

def render(out, names=None):
    def one(n):
        c, r, dist, (w, h) = V[n]
        f = out / f"{n}.png"
        cmd = ["openscad", "-o", str(f), "-D", f'SCENE="{n}"', f"--imgsize={2*w},{2*h}", "--projection=o",
               "--colorscheme=Tomorrow", "--camera=" + ",".join(map(str, (*c, *r, dist))), str(here/"guide.scad")]
        p = subprocess.run(cmd, capture_output=True, text=True)
        bad = [l for l in p.stderr.splitlines() if "WARN" in l or "ERROR" in l]
        if p.returncode or bad: print(n, p.returncode, bad[:3])
        im = Image.open(f).convert("RGB")
        box = ImageChops.difference(im, Image.new("RGB", im.size, im.getpixel((2, 2)))).getbbox()
        print(n, "bg", im.getpixel((2,2)), "content", [round(b/s, 2) for b, s in zip(box, im.size*2)])
        im.resize((w, h), Image.LANCZOS).save(f)
    with ThreadPoolExecutor(6) as ex: list(ex.map(one, names or V))
if __name__ == "__main__":
    import sys
    o = pathlib.Path(sys.argv[1]); o.mkdir(exist_ok=True, parents=True); render(o, sys.argv[2:] or None)
