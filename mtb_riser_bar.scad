// Parametric MTB Riser Handlebar (Trail / Enduro)
// Adjustable width, rise, backsweep, upsweep
// Clamp diameter 31.8 mm, grip diameter 22.2 mm

// ========== PARAMETERS ==========
bar_width = 780;          // overall width in mm (cuttable)
rise = 30;                // rise in mm
backsweep = 8;            // backsweep angle in degrees
upsweep = 5;              // upsweep angle in degrees
clamp_dia = 31.8;         // center clamp diameter
grip_dia = 22.2;          // grip / end diameter
clamp_length = 50;        // length of flat clamp area in center
wall = 1.8;               // wall thickness (set 0 for solid)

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
    tube(clamp_dia, clamp_length);

    // transition + grip section with sweeps
    translate([clamp_length/2, 0, 0])
    rotate([0, -upsweep, backsweep]) {
        translate([40, 0, rise * 0.3])
            tube((clamp_dia + grip_dia)/2, 80);

        translate([120, 0, rise])
            tube(grip_dia, (bar_width/2) - clamp_length/2 - 120);
    }
}

// ========== ASSEMBLY ==========
union() {
    half_bar();
    mirror([1, 0, 0])
        half_bar();
}
