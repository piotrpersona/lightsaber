// Wizualizacja okablowania. Przybliżone trasy kabli, nie symulacja.
// Otwórz w OpenSCAD (F5). Zmieniaj: cut_front, section, show_tube.
include <hilt.scad>
part = "none";

cut_front = true;   // sanki bez przedniej kieszeni, wtyczki w wolnym miejscu
section = true;     // przekrój: usuwa bliższą połowę rury, sanek, emitera i pommela
show_tube = true;
$fn = 40;

$vpr = [90, 0, 0];
$vpt = [150, 0, 0];
$vpd = 700;

sx = sled_x;
bus_x = sx + 42;
cx = cell_x + sx;
conn_x = front_x + sx + 1;
zt = 12;

c_red = "#d32f2f";
c_blk = "#1a1a1a";
c_grn = "#2e9d4a";
c_tin = "#c9c9c9";

module wire(p, d = 1.8, c = "red") {
    color(c) for (i = [0 : len(p) - 2])
        hull() {
            translate(p[i]) sphere(d / 2, $fn = 12);
            translate(p[i + 1]) sphere(d / 2, $fn = 12);
        }
}

module between(a, b, d, c, alpha = 1) {
    v = b - a;
    l = norm(v);
    color(c, alpha) translate(a)
        rotate([0, acos(v[2] / l), atan2(v[1], v[0])])
            cylinder(h = l, d = d, $fn = 24);
}

module solder(p) { color(c_tin) translate(p) sphere(1.6, $fn = 16); }

module shrink(a, b, d = 3.4, c = "#222222") { between(a, b, d, c, 0.55); }

module half_cut() {
    if (section) translate([-50, -60, -60]) cube([500, 60, 120]);
}

module shell_part() { difference() { children(); half_cut(); } }

module nano_on_board() {
    translate([sx, -9, -4]) color("#2e7d32") cube([nano_len, 18, 1.6]);
    translate([sx + 2, -8.7, -2.4]) color("#1565c0") cube([nano_len - 4, 17.4, 1.6]);
    translate([sx - 1, -4, -2.2]) color("#b0b0b0") cube([8, 8, 3]);
    translate([sx + 18, -3.5, -0.8]) color("#222") cube([10, 7, 1.2]);
    for (y = [-8, 8]) for (i = [0 : 14])
        translate([sx + 6 + i * 2.54, y, -2.4]) color("#222") cube([1.4, 1.4, 2.4], center = false);
}

module tp4056_on_board() {
    translate([sx, -8.5, chg_floor]) color("#6a1b9a") cube([chg_board[0], 17, 1.6]);
    translate([sx - 1, -4.5, chg_floor + 1.6]) color("#b0b0b0") cube([7, 9, 3.2]);
}

module cell_holder() {
    translate([cx, -10.5, -10]) color("#3b3b3b") cube([cell_len, 21, 20]);
    translate([cx + 5, 0, 0]) rotate([0, 90, 0]) color("#e0a526") cylinder(d = 18, h = 65);
    translate([cx + 5, 0, 0]) rotate([0, 90, 0]) color("#b0b0b0") cylinder(d = 7, h = 66);
}

module button() {
    bx = button_x;
    translate([bx, 0, 15.5]) color("#9aa0a6") cylinder(d = 13, h = 2);
    translate([bx, 0, 7]) color("#c9ccd0") cylinder(d = 12, h = 9);
    translate([bx, 0, 12.5]) color("#9aa0a6") cylinder(d = 15, h = 2.2, $fn = 6);
    for (y = [-2.5, 2.5]) translate([bx, y, 3]) color("#d4af37") cylinder(d = 1.2, h = 4.5);
}

module rocker() {
    sw = switch_x;
    translate([sw - 3.5, -6, 8]) color("#222") cube([7, 12, 8]);
    translate([sw - 3.5, -6, 15.6]) color("#b71c1c") cube([7, 12, 1.4]);
    for (y = [-3, 3]) translate([sw, y, 4]) color("#d4af37") cylinder(d = 1.2, h = 4.5);
}

module jst(x, y, z, pins, c = "#e8e4d4") {
    translate([x, y - pins * 1.25, z - 3]) color(c) cube([7, pins * 2.5, 6]);
}

module blade_core() {
    translate([emitter_x + 6, 0, 0]) color("#ffffff", 0.9) cube([60, 10, 3.5]);
    translate([emitter_x + 6, 0, 0]) color("#7cd37c", 0.5) cube([60, 10.2, 1]);
}

module capacitor(p) {
    translate(p) rotate([0, 90, 0]) {
        color("#1a237e") cylinder(d = 6, h = 11);
        color("#cfcfcf") translate([0, 0, 0]) cylinder(d = 6.05, h = 2);
    }
}

module resistor(p) {
    translate(p) rotate([0, 90, 0]) color("#d9c28a") cylinder(d = 2.5, h = 6.5);
}

module wiring() {
    // -- punkty
    bus_plus  = [bus_x, 6, -1];
    bus_gnd   = [bus_x, -6, -1];
    d2        = [sx + 36, 6, -1];
    d6        = [sx + 38, -6, -1];
    cell_pos  = [cx + 1, 5, 8];
    cell_neg  = [cx + 1, -5, 8];

    swc_x = conn_x + 1;
    btc_x = conn_x + 1;
    blc_x = conn_x + 12;

    // złącza (połówka sanek | połówka rury)
    jst(swc_x, 6, 0, 2, "#e8e4d4");
    jst(swc_x + 8, 6, 0, 2, "#e8e4d4");
    jst(btc_x, -7, 0, 2, "#e8e4d4");
    jst(btc_x + 8, -7, 0, 2, "#e8e4d4");
    jst(blc_x, 0, -7, 3, "#f0f0f0");
    jst(blc_x + 8, 0, -7, 3, "#f0f0f0");

    // -- sanki: minus ogniwa do magistrali masy
    wire([cell_neg, [cx - 3, -5, 6], [bus_x + 1, -5, 2], bus_gnd], 2, c_blk);
    // plus ogniwa do złącza wyłącznika
    wire([cell_pos, [cx + 4, 6, zt], [conn_x - 6, 6, zt], [swc_x - 2, 6, 3], [swc_x, 6.5, 0]], 2, c_red);
    // powrót z wyłącznika do magistrali plusa
    wire([bus_plus, [bus_x + 4, 4, 3], [bus_x + 8, 3, zt - 1], [conn_x - 8, 3, zt - 1], [swc_x - 2, 3, 3], [swc_x, 3.5, 0]], 1.8, c_red);
    // przycisk: D2 i GND
    wire([d2, [d2[0] + 3, 2, 3], [bus_x + 8, 0, zt - 2], [conn_x - 8, 0, zt - 2], [btc_x - 2, -3, 3], [btc_x, -6.5, 0]], 1.2, c_grn);
    wire([bus_gnd, [bus_x + 2, -3, 3], [bus_x + 8, -3, zt - 2], [conn_x - 8, -3, zt - 2], [btc_x - 2, -4, 3], [btc_x, -8, 0]], 1.5, c_blk);
    // ostrze: plus, dane przez 330 Ω, masa
    wire([bus_plus, [bus_x + 3, 7, 2], [bus_x + 7, 7, zt - 3], [blc_x - 8, 5, zt - 3], [blc_x - 2, 3, -3], [blc_x, 2.5, -7]], 1.8, c_red);
    wire([d6, [d6[0] + 4, -5, 2], [bus_x + 7, -6, zt - 3], [blc_x - 8, -2, zt - 3], [blc_x - 2, 0, -3], [blc_x, 0, -7]], 1.2, c_grn);
    wire([bus_gnd, [bus_x + 3, -7, 2], [bus_x + 6, -7, zt - 3], [blc_x - 8, -5, zt - 3], [blc_x - 2, -3, -3], [blc_x, -2.5, -7]], 1.8, c_blk);
    resistor([bus_x + 20, -2, zt - 2.6]);

    // -- pigtaile do wyłącznika i przycisku (zostają w rurze)
    wire([[swc_x + 15, 6.5, 0], [swc_x + 19, 4, 4], [switch_x, 3, 5], [switch_x, 3, 7]], 2, c_red);
    wire([[swc_x + 15, 3.5, 0], [swc_x + 19, 0, 3], [switch_x, -3, 5], [switch_x, -3, 7]], 2, c_red);
    wire([[btc_x + 15, -6.5, 0], [btc_x + 18, -4, 3], [button_x, 2.5, 3.5], [button_x, 2.5, 5]], 1.2, c_grn);
    wire([[btc_x + 15, -8, 0], [btc_x + 18, -6, 2], [button_x, -2.5, 3.5], [button_x, -2.5, 5]], 1.5, c_blk);

    // -- ostrze: kable do rdzenia taśm LED, kondensator na plus i masie
    wire([[blc_x + 15, 2.5, -7], [blc_x + 17, 3, -5], [emitter_x - 6, 3, -1], [emitter_x + 6, 2.5, 0]], 1.8, c_red);
    wire([[blc_x + 15, 0, -7], [blc_x + 17, 0, -5], [emitter_x - 6, 0, -1], [emitter_x + 6, 0, 0.5]], 1.2, c_grn);
    wire([[blc_x + 15, -2.5, -7], [blc_x + 17, -3, -5], [emitter_x - 6, -3, -1], [emitter_x + 6, -2.5, 0]], 1.8, c_blk);
    capacitor([blc_x + 17, 0, -9.5]);
    shrink([blc_x + 17, 0, -9.5], [blc_x + 28.5, 0, -9.5], 7.4, "#f2c12e");

    // -- luty i koszulki
    for (p = [bus_plus, bus_gnd, d2, d6, cell_pos, cell_neg]) solder(p);
    for (p = [[switch_x, 3, 5], [switch_x, -3, 5], [button_x, 2.5, 3.5], [button_x, -2.5, 3.5]]) solder(p);
    shrink([switch_x, 3, 4], [switch_x, 3, 9], 2.6);
    shrink([switch_x, -3, 4], [switch_x, -3, 9], 2.6);
    shrink([button_x, 2.5, 3.2], [button_x, 2.5, 8], 2.2);
    shrink([button_x, -2.5, 3.2], [button_x, -2.5, 8], 2.2);
    shrink([swc_x + 13, 6.5, 0], [swc_x + 20, 6.5, 0.5], 4, "#3a3a3a");
}

if (show_tube) shell_part() color("#b9c2cc", 0.28) shell();
shell_part() color("#8d6e63") emitter_plug();
shell_part() color("#8d6e63") pommel_model();
shell_part() color("#e08a2e") translate([sx, 0, 0]) intersection() {
    sled(id - fit, 1.5, false);
    if (cut_front) translate([-1, -od, -od]) cube([front_x + 1, 2 * od, 2 * od]);
}

nano_on_board();
if (ports > 0) tp4056_on_board();
cell_holder();
button();
rocker();
blade_core();
wiring();

// podpis wymiarów
echo(sled_x = sled_x, wtyczki_od_x = conn_x, przycisk_x = button_x, wylacznik_x = switch_x, emiter_x = emitter_x);
