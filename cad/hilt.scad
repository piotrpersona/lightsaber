// Rękojeść. Oś = X. X=0 to pommel, X=hilt_len to emiter. Góra (+Z) to strona przycisku.
// style = "alu": kupiona rura aluminiowa 35/31 mm. Drukujesz tylko sled, pommel i emitter.
//   "tube" w podglądzie to rura do wywiercenia (przycisk, wyłącznik, śruby).
// Warianty wydrukowane (luke, quigon), wybierane zmienną part:
//   z sankami:  part = "tube" + part = "sled"   (rura z otworem, sanki wsuwane od strony pommela)
//   bez sanek:  part = "lower" + part = "upper" (dwie połówki skręcane M3, elektronika leży w dolnej)
// W obu wariantach potrzebny jest part = "pommel".
// Eksport wszystkiego: make hilt

style = "alu";     // alu (rura aluminiowa 35/31) | luke (ROTJ, tylko wariant z połówkami) | quigon
part = "preview";   // preview | tube | sled | lower | upper | pommel | emitter | tip
usb = 1;           // porty w pommelu: 1 = ładowanie (TP4056), 2 = ładowanie + programowanie

id = style == "alu" ? 31 : 30;   // otwór w rękojeści; koszyk 21x20 mm ma przekątną 29 mm, mniej nie wolno
wall = style == "alu" ? 2 : 2.5;
od = id + 2 * wall;
fit = 1.0;       // luz średnicy sanek w rurze
hilt_len = 290;

socket_d = 25.4; // ostrze 25 mm + luz
socket_len = 40;
socket_wall = 3;
pigtail_d = 14;  // przejście na wtyk JST
grub_d = 3.3;    // otwór pod gwint M4 (śruba dociskowa ostrza)
blade_od = 25;
blade_id = 21;   // rura ostrza 25/21
tip_wall = 1.2;  // same obrysy, bez wypełnienia: równe światło
tip_stem = 10;
tip_h = 26;      // wysokość kopułki, profil jak pocisk
tip_round = 2;   // 2 = elipsa, więcej = tępszy czubek
tip_fit = 0.3;

plug_len = 10;
cap_t = 6;
screw_d = 3.4;   // luz pod M3
pilot_d = 2.6;   // pod gwint M3 w tworzywie

// płytki: [długość, szerokość, wysokość z gniazdem] - zmierz swoje przed drukiem
chg_board = [28, 17.4, 5];    // TP4056 z zabezpieczeniem, w sankach pod Nano
port_board = [14, 15, 5];     // płytka z gniazdem USB-C żeńskim, w pommelu
chg_floor = -11;              // spód kieszeni TP4056
usb_slot = [9.4, 3.6];        // otwór w czole pommela
usb_axis = 3.2;               // od spodu płytki do środka gniazda
usb_face = 1;                 // grubość czoła przed płytką
usb_z = 5;                    // odsunięcie portów od osi, gdy są dwa
stop_d = 1.9;                 // kołek z filamentu 1,75 za płytką

button_d = 12.2;
switch_w = 12;   // zmierz swój wyłącznik
switch_l = 7;

nano_len = 45;
nano_w = 18.6;
nano_floor = -4;
cell_len = 76;   // koszyk 18650 21x20x76 mm
cell_h = 20;
front_len = 30;
front_w = 22;
front_floor = style == "alu" ? -6 : -3;   // alu: piny przycisku sięgają ok. 5 mm za nakrętkę
divider = 3;
notch_w = 8;
pull_hole = 2;

div1_x = nano_len + 1;
cell_x = div1_x + divider;
div2_x = cell_x + cell_len + 1;
front_x = div2_x + divider;
sled_len = front_x + front_len;

chamber_end = hilt_len - socket_len - socket_wall;
sled_x = chamber_end - sled_len - 2;
button_x = sled_x + front_x + 8;
switch_x = sled_x + front_x + 22;
grub_x = hilt_len - 15;
emitter_screw_x = chamber_end + 6;
plug_x = plug_len / 2;
ports = style == "luke" ? 0 : usb;   // szyjka luke'a jest za wąska na płytkę
pommel_len = ports > 0 ? usb_face - cap_t + port_board[0] + 4 : plug_len;
seam_x = style == "luke"
    ? [70, sled_x + nano_len / 2, sled_x + front_x + front_len / 2]
    : [30, 60, sled_x + nano_len / 2, sled_x + front_x + front_len / 2];
neck_r = 11.5;
neck_bore = 18;
neck_from = 14;
neck_to = 42;
neck_flare = 20;
boss_y = 12.6;
boss_d = 6.2;
outer_flat = 1.0;
box_top = od / 2 + 1;
box_w = 22;
emitter_x = chamber_end + socket_wall;

module along_x() { rotate([0, 90, 0]) children(); }

module sled_body(d, flat) {
    r = d / 2;
    intersection() {
        along_x() cylinder(d = d, h = sled_len, $fn = 120);
        translate([0, -d, -(r - flat)]) cube([sled_len, 2 * d, d]);
    }
}

module sled_pockets(d) {
    module pocket(x, len, width, floor_z) {
        translate([x, -width / 2, floor_z]) cube([len, width, d]);
    }
    module notch(x) { translate([x - 0.1, -notch_w / 2, -2]) cube([divider + 0.2, notch_w, d]); }
    pocket(-0.1, nano_len + 1.1, nano_w, nano_floor);
    pocket(cell_x, cell_len + 1, d + 2, -cell_h / 2);
    pocket(front_x, front_len + 0.1, front_w, front_floor);
    notch(div1_x);
    notch(div2_x);
    if (ports > 0) chg_pocket();
}

// TP4056 wsuwany od strony pommela; kable z tyłu płytki idą kanałem do przegrody
module chg_pocket() {
    module cut(x, len, width, h) { translate([x, -width / 2, chg_floor]) cube([len, width, h]); }
    cut(-0.1, chg_board[0] + 0.1, chg_board[1], chg_board[2]);
    cut(chg_board[0] - 1, div1_x - chg_board[0] + 1.1, notch_w, chg_board[2]);
    cut(div1_x - 0.1, divider + 0.2, notch_w, -chg_floor);
}

module sled(d, flat, pull) {
    difference() {
        sled_body(d, flat);
        sled_pockets(d);
        if (pull)
            translate([3, 0, -d / 2 + 2.7]) rotate([90, 0, 0]) cylinder(d = pull_hole, h = d + 2, center = true, $fn = 32);
    }
}

module sled_fused() {
    translate([sled_x, 0, 0]) {
        intersection() {
            sled(id + 0.2, 0, false);
            translate([-1, -od, -od]) cube([sled_len + 2, 2 * od, od]);
        }
        intersection() {
            sled(id - 0.3, 0, false);
            translate([-1, -od, 0]) cube([sled_len + 2, 2 * od, od]);
        }
    }
}

module bore() {
    if (style == "luke") {
        translate([-1, 0, 0]) along_x() cylinder(d = id, h = neck_from + 1, $fn = 120);
        translate([neck_from, 0, 0]) along_x() cylinder(d = neck_bore, h = neck_to - neck_from + 2, $fn = 120);
        translate([neck_to + 2, 0, 0]) along_x() cylinder(d1 = neck_bore, d2 = id, h = neck_flare - 2, $fn = 120);
        translate([neck_to + neck_flare - 0.1, 0, 0]) along_x() cylinder(d = id, h = chamber_end - neck_to - neck_flare + 0.1, $fn = 120);
    } else {
        translate([-1, 0, 0]) along_x() cylinder(d = id, h = chamber_end + 1, $fn = 120);
    }
    translate([chamber_end + socket_wall, 0, 0]) along_x() cylinder(d = socket_d, h = socket_len + 1, $fn = 120);
    translate([chamber_end - 1, 0, 0]) along_x() cylinder(d = pigtail_d, h = socket_wall + 2, $fn = 60);
}

module pad(x) {
    translate([x, 0, id / 2 - 3.5]) cylinder(d = 18, h = od, $fn = 60);
}

module ring(x, d, t) { translate([x, 0, 0]) along_x() cylinder(d = d, h = t, $fn = 120); }

module cylinder_x(d) { along_x() cylinder(d = d, h = hilt_len, $fn = 120); }

module rings(xs, d, t) { for (x = xs) ring(x, d, t); }

module revolve(points) { along_x() rotate_extrude($fn = 120) polygon(points); }

module luke_outer() {
    r = od / 2;
    difference() {
        union() {
            revolve([
                [0, 0], [r, 0], [r, neck_from - 2], [neck_r, neck_from],
                [neck_r, neck_to], [r, neck_to + neck_flare], [r, hilt_len], [0, hilt_len]
            ]);
            ring(26, 29, 5);
            ring(34, 25, 3);
            rings([72 : 9 : 126], od + 4, 4);
        }
        for (a = [0 : 60 : 300])
            rotate([a, 0, 0]) translate([hilt_len - 9, -2.5, r - 2]) cube([10, 5, 4]);
    }
}

module quigon_outer() {
    cylinder_x(od);
    ring(0, od + 2, 22);
    rings([30 : 8 : 198], od + 4, 4);
    ring(204, od + 2, 4);
    ring(emitter_x - 4, od + 3, 3);
    translate([emitter_x, 0, 0]) along_x() cylinder(d1 = od, d2 = od + 10, h = hilt_len - emitter_x, $fn = 120);
    ring(hilt_len - 5, od + 10, 5);
}

module outer() {
    if (style == "luke") luke_outer();
    else if (style == "quigon") quigon_outer();
    else cylinder_x(od);
}

module button_box() {
    translate([button_x - 11, -box_w / 2, 0])
        cube([switch_x - button_x + 22, box_w, box_top]);
    if (style == "quigon")
        translate([30, -3, 0]) cube([176, 6, od / 2 + 3.5]);
}

// z portami śruba pommela idzie bokiem, żeby ominąć płytki
module pommel_screw(d) {
    translate([plug_x, 0, 0]) rotate([ports > 0 ? 90 : 0, 0, 0]) cylinder(d = d, h = 2 * od, center = true, $fn = 32);
}

module alu_tube() {
    difference() {
        cylinder_x(od);
        translate([-1, 0, 0]) along_x() cylinder(d = id, h = hilt_len + 2, $fn = 120);
        translate([button_x, 0, 0]) cylinder(d = button_d, h = od, $fn = 60);
        translate([switch_x, 0, 0]) cylinder(d = switch_w, h = od, $fn = 60);
        translate([grub_x, 0, 0]) cylinder(d = 4.2, h = od, $fn = 32);
        pommel_screw(screw_d);
        translate([emitter_screw_x, 0, -od]) cylinder(d = screw_d, h = 2 * od, $fn = 32);
    }
}

module shell() {
    if (style == "alu") alu_tube();
    else printed_shell();
}

module printed_shell() {
    difference() {
        union() {
            difference() {
                union() { outer(); button_box(); }
                bore();
            }
            intersection() {
                union() { outer(); button_box(); }
                union() { pad(button_x); pad(switch_x); }
            }
        }
        translate([button_x, 0, 0]) cylinder(d = button_d, h = od, $fn = 60);
        translate([switch_x - switch_l / 2, -switch_w / 2, 0]) cube([switch_l, switch_w, od]);
        translate([grub_x, 0, 0]) cylinder(d = grub_d, h = od, $fn = 32);
        pommel_screw(screw_d);
    }
}

module half(side) {
    translate([-1, -od, side > 0 ? 0 : -od]) cube([hilt_len + 2, 2 * od, od]);
}

module lower_half() {
    difference() {
        union() {
            intersection() { shell(); half(-1); }
            sled_fused();
            for (x = seam_x, s = [-1, 1])
                translate([x, s * boss_y, -9]) cylinder(d = boss_d, h = 9, $fn = 40);
        }
        for (x = seam_x, s = [-1, 1]) {
            translate([x, s * boss_y, -od]) cylinder(d = screw_d, h = od, $fn = 32);
            translate([x, s * boss_y, -od]) cylinder(d = 6.2, h = od - 6.9, $fn = 40);
        }
        translate([-1, -od, -od]) cube([hilt_len + 2, 2 * od, od / 2 + outer_flat]);
    }
}

module upper_half() {
    difference() {
        union() {
            intersection() { shell(); half(1); }
            for (x = seam_x, s = [-1, 1])
                translate([x, s * boss_y, 0]) cylinder(d = boss_d, h = 8, $fn = 40);
        }
        for (x = seam_x, s = [-1, 1])
            translate([x, s * boss_y, -1]) cylinder(d = pilot_d, h = 8, $fn = 32);
    }
}

module pommel_cap() {
    if (style == "luke") {
        translate([-8, 0, 0]) along_x() cylinder(d1 = od + 10, d2 = od + 2, h = 8, $fn = 120);
        ring(-11, od + 10, 3);
    } else {
        ring(-6, od + 2, 6);
    }
}

// kieszeń na płytkę: wsuwana od tyłu, z przodu gniazdo w otworze, z tyłu kołek
module usb_port(board, z, pin_side) {
    x0 = usb_face - cap_t;
    translate([x0, -board[1] / 2, z - usb_axis]) cube([pommel_len - x0 + 1, board[1], board[2]]);
    translate([-cap_t - 6, 0, z]) rotate([0, 90, 0])
        linear_extrude(x0 + cap_t + 6.1) hull()
            for (y = [-1, 1]) translate([0, y * (usb_slot[0] - usb_slot[1]) / 2]) circle(d = usb_slot[1], $fn = 32);
    translate([x0 + board[0] + stop_d / 2, 0, z - usb_axis + 1])
        rotate([pin_side > 0 ? 0 : 180, 0, 0]) cylinder(d = stop_d, h = od, $fn = 24);
}

module pommel_model() {
    difference() {
        union() {
            pommel_cap();
            along_x() cylinder(d = id - 0.4, h = pommel_len, $fn = 120);
        }
        if (ports == 1) usb_port(port_board, 0, -1);
        if (ports == 2) {
            usb_port(port_board, -usb_z, -1);    // ładowanie
            usb_port(port_board, usb_z, 1);      // programowanie
        }
        pommel_screw(pilot_d);
    }
}

module emitter_plug() {
    difference() {
        translate([chamber_end, 0, 0]) along_x() cylinder(d = id - 0.4, h = socket_len + socket_wall, $fn = 120);
        translate([chamber_end + socket_wall, 0, 0]) along_x() cylinder(d = socket_d, h = socket_len + 1, $fn = 120);
        translate([chamber_end - 1, 0, 0]) along_x() cylinder(d = pigtail_d, h = socket_wall + 2, $fn = 60);
        translate([grub_x, 0, 0]) cylinder(d = pilot_d + 0.7, h = od, $fn = 32);
        translate([emitter_screw_x, 0, -od]) cylinder(d = pilot_d, h = 2 * od, $fn = 32);
    }
}

module emitter() { rotate([0, -90, 0]) translate([-chamber_end, 0, 0]) emitter_plug(); }

module dome(r, h) {
    rotate_extrude($fn = 120) polygon(concat([[0, 0]],
        [for (a = [0 : 2 : 90]) [r * pow(cos(a), 2 / tip_round), h * pow(sin(a), 2 / tip_round)]]));
}

module tip() {
    stem_d = blade_id - tip_fit;
    r = blade_od / 2;
    difference() {
        union() {
            cylinder(d = stem_d, h = tip_stem, $fn = 120);
            translate([0, 0, tip_stem]) {
                cylinder(r = r, h = tip_wall, $fn = 120);
                translate([0, 0, tip_wall]) dome(r, tip_h);
            }
        }
        translate([0, 0, -1]) cylinder(d = stem_d - 2 * tip_wall, h = tip_stem + tip_wall + 1, $fn = 120);
        translate([0, 0, tip_stem + tip_wall]) dome(r - tip_wall, tip_h - tip_wall);
    }
}

module pommel() { translate([0, 0, 11]) rotate([0, -90, 0]) pommel_model(); }

if (part == "preview") { shell(); pommel_model(); if (style == "alu") { translate([sled_x, 0, 0]) sled(id - fit, 1.5, false); emitter_plug(); } }
else if (part == "tube") shell();
else if (part == "sled") sled(id - fit, 1.5, true);
else if (part == "lower") lower_half();
else if (part == "upper") upper_half();
else if (part == "pommel") pommel();
else if (part == "emitter") emitter();
else if (part == "tip") tip();

echo(part = part, srednica_zewn = od, dlugosc = hilt_len, sanki_x = sled_x, przycisk_x = button_x, wylacznik_x = switch_x);
