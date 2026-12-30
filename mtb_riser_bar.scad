// Parametric MTB Riser Handlebar (Trail / Enduro)
// Adjustable width, rise, backsweep, upsweep
// Clamp diameter 31.8 mm, grip diameter 22.2 mm
// by Grok / OpenSCAD

// ========== PARAMETERS ==========
bar_width = 780;          // overall width in mm (cuttable)
rise = 30;                // rise in mm
backsweep = 8;            // backsweep angle in degrees
upsweep = 5;              // upsweep angle in degrees
clamp_dia = 31.8;         // center clamp diameter
grip_dia = 22.2;          // grip / end diameter
clamp_length = 50;        // length of flat clamp area in center
wall = 1.8;               // wall thickness (for hollow look, set 0 for solid)

$fn = 64;                 // smoothness

// ========== MODULES ==========
module tube(d, length) {
    difference() {
        cylinder(h = length, d = d, center = true);
        if (wall > 0)
            cylinder(h = length + 1, d = d - 2*wall, center = true);
    }
}

module half_bar() {
    // center clamp section
    translate([0, 0, 0])
        tube(clamp_dia, clamp_length);

    // transition + grip section with sweeps
    translate([clamp_length/2, 0, 0])
    rotate([0, -upsweep, backsweep]) {
        // transition length
        translate([40, 0, rise * 0.3])
            tube((clamp_dia + grip_dia)/2, 80);

        // outer grip section
        translate([40 + 80, 0, rise])
            tube(grip_dia, (bar_width/2) - clamp_length/2 - 120);
    }
}

// ========== ASSEMBLY ==========
// full symmetric bar
union() {
    half_bar();
    mirror([1, 0, 0])
        half_bar();
}

// Optional: end cut marks (comment out if not wanted)
// for (x = [1, -1])
//     translate([x * (bar_width/2 - 10), 0, rise])
//         cube([2, 25, 2], center = true);
