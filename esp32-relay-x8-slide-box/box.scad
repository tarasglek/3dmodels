// ESP32 Relay X8 | three slides, screws only for wall mounting | mm
// +Y is insertion (from the relay side), +Z is up. Print the three individual
// selections as exported. The colored board in the views is a clearance model.
// Prototype only: openings do not provide touch protection. Not mains rated.
// Hang the empty tray first. Slide PCB toward rear stops; thread gate and
// slide it down; connect through the open top. Slide lid toward rear, thumb
// ridges last. Reverse to open.
// Example: openscad --export-format binstl -D 'part="body"' -o body.stl box.scad

/* [Output] */
part = "assembly"; // [assembly,exploded,open,body,gate,lid]
show_board = true;
explode = 42; // [20:2:80]

/* [Measure the PCB] */
// Long edge parallel to relay bank
board_length = 148; // [140:0.1:160]
board_width = 80; // [70:0.1:90]
board_thickness = 1.6; // [1:0.1:2.4]
// From the PCB underside to the tallest component
board_height = 19; // [12:0.1:30]
// Free space under the PCB for solder tails
underclear = 4; // [3:0.2:8]
// Per end; keep below half of edge_rail
pcb_fit = 0.4; // [0.2:0.05:0.5]
// Extra slot height at root (45 degree roof rises towards the board)
pcb_z_fit = 0.4; // [0.2:0.05:0.8]
// Maximum rail intrusion from each short end
edge_rail = 1.2; // [0.9:0.05:1.2]
// Bare corner area needed for the fore/aft stops
stop_width = 3.2; // [2:0.2:5]
// Nominal play at each stop
end_fit = 0.4; // [0.3:0.05:0.8]

/* [Tray and cable bays] */
inside_height = 28; // [24:0.5:42]
floor_t = 2; // [2:0.2:4]
back_wall = 2.4; // [2:0.2:4]
side_wall = 4.4; // [4:0.2:6]
corner_cut = 1.6; // [0:0.2:2]
// Gate inside face to PCB stop; allow for terminal overhang and wire bend radius
relay_bay = 15; // [10:0.5:30]
// From PCB rear stop to rear wall
rear_bay = 6; // [4:0.5:24]

/* [Wall mounts] */
// Use pre-driven 3.5–4 mm screws with flat head undersides, 7–8 mm head OD,
// and head height <= 3 mm. Leave ~1.9 mm from wall to underside of head
// (mount_lip_t + 0.3 mm). With the slots up (gate and relay wires up by
// default), place the round openings over the heads and lower the box to
// seat it; lift to remove. The heads stay outside the electronics cavity.
// Entry center inset from all four PCB edges
mount_inset = 15; // [10:1:25]
// Shank slot direction; orient that end up when mounting
mount_direction = -1; // [-1:Gate (-Y),1:Rear (+Y)]
// Head entry diameter at the wall face
mount_entry_d = 8.8; // [8.4:0.1:9.6]
// Rounded shank slot width at the wall face
mount_slot_d = 4.6; // [4.4:0.1:5]
// Travel between the entry and the rounded slot end centers
mount_travel = 9; // [8.5:0.1:12]
// Thickness of the screw-retaining lip
mount_lip_t = 1.6; // [1.6:0.2:2.4]
// Depth available for screw heads above the lip
mount_pocket_h = 3.6; // [3.6:0.2:5]
// Swept head pocket width (also the maximum roof bridge span)
mount_pocket_d = 9.2; // [9:0.1:10]

/* [Vertical front gate] */
gate_t = 2.4; // [2:0.2:3.2]
gate_depth = 2; // [1.6:0.2:2.8]
// Clearance on each face of the vertical slide
gate_fit = 0.35; // [0.2:0.05:0.5]
front_rim = 3.2; // [2.4:0.2:5]
// Height above the flat edge; 0 disables. Must exceed gate_fit + lid_fit + lid_z_fit to latch.
catch_rise = 1.2; // [0:0.1:1.4]
catch_width = 18; // [12:2:30]

/* [Top slide] */
lid_t = 3.6; // [3:0.2:5]
lid_rail = 2.4; // [1.8:0.2:3]
lid_fit = 0.35; // [0.2:0.05:0.55]
lid_z_fit = 0.3; // [0.25:0.05:0.65]
rail_skin = 1.6; // [1.2:0.2:2.4]
// Ramp at the lower leading edge rides over the gate catch
lead_in = 1; // [0.6:0.1:1.4]
grip_width = 42; // [20:2:80]
grip_h = 1.2; // [0.8:0.2:2]
grip_pitch = 4; // [3:0.5:6]

/* [Relay wire entries - individual insulated wires, not plugs] */
relay_count = 8; // [1:8]
// Bank centered across gate; positive offset moves right seen from front
bank_offset = 0; // [-30:0.5:30]
// Relay slot center spacing; keep at least 2 mm of web between slots
relay_pitch = 17; // [12:0.1:20]
// One capsule per relay; width = (wires_per_relay - 1) * wire_pitch + wire_d
wires_per_relay = 3; // [1:3]
wire_pitch = 4.8; // [3:0.1:6]
// Base width of the relay slot; wire_pitch adds width for each extra wire
wire_d = 3.4; // [2:0.1:4.5]
// Overall height of each relay capsule, independent of its width
wire_slot_h = 6; // [3:0.1:8]
// Slot center height above the floor
wire_z = 10; // [7:0.5:20]
// Optional internal tie saddles, one per relay group
tie_saddles = false;
// Passage for a miniature cable tie (width x thickness, including play)
tie_width = 3.8; // [3:0.2:5]
tie_gap = 1.8; // [1.4:0.2:2.6]
tie_wall = 1.8; // [1.4:0.2:2.4]
tie_bar_h = 3.2; // [2.4:0.2:4]
tie_bottom = 2.2; // [1.6:0.2:4]

/* [Rear entries - measure before printing] */
// X from inner left wall viewed from FRONT; Z from floor top.
// Optional small power capsule: width = (count - 1) * pitch + diameter; diameter is its height.
power_x = 20; // [5:0.5:145]
power_z = 17; // [6:0.5:24]
// Optional small power-wire slot; it overlaps the wide opening at default X.
// Disable the wide port or move one before enabling. Straight bridge max 12 mm.
power_count = 0; // [0:4]
power_pitch = 5; // [3:0.1:8]
power_d = 3.5; // [2:0.1:4.5]
// Wide TX/RX/GND/5V cable opening at the power-input end (left viewed from front)
program_x = 22.8; // [5:0.1:145]
// Center of the full-width clear band below the roof
program_z = 17; // [6:0.5:24]
// Full clear width; 0 disables. Wider than 10 mm adds a 45 degree roof.
program_width = 26; // [0:0.5:34]
// Height of the full-width clear band, not including the roof
program_h = 2.4; // [1.5:0.1:4]

/* [Hidden] */
$fn = 40;
e = 0.02; // cutter overshoot only
X = board_length + 2*pcb_fit;
gy = front_rim + gate_fit;
inner = gy + gate_t;
track = inner + gate_fit;
stop_y = inner + relay_bay;
by = stop_y + end_fit;
rear_stop = by + board_width + end_fit;
Y = rear_stop + rear_bay;
D = Y + back_wall;
Z = floor_t + inside_height;
seat = floor_t + underclear;
roof = seat + board_thickness + pcb_z_fit;
cap = Z + lid_t - lid_rail + lid_z_fit;
H = cap + lid_rail + rail_skin;
gw = X + 2*(gate_depth-gate_fit);
gh = inside_height - gate_fit;
lw = X - 2*lid_fit;
ld = Y - lid_fit;
// Gate stops have to pass BOTH sets of rails during vertical insertion.
stop_x = max(edge_rail,lid_rail) + 2*gate_fit;
stop_h = underclear + board_thickness - pcb_z_fit/2;
catch_cut = catch_rise + lid_z_fit - gate_fit;
catch_play = gate_fit + lid_fit;
bank_span = (relay_count-1)*relay_pitch;
wire_span = (wires_per_relay-1)*wire_pitch + wire_d;
program_bottom = program_z-program_h/2;
program_shoulder = program_z+program_h/2;
program_roof_rise = max(0,(program_width-10)/2);
program_peak = program_shoulder+program_roof_rise;
tie_span = tie_saddles ? tie_width + 2*tie_wall : 0;
mount_backing_t = mount_lip_t + mount_pocket_h;
mount_dy = mount_direction * mount_travel;
mount_r = mount_pocket_d/2;
mount_web = 1.6; // minimum web between pockets and to rails / stop zones
mount_pad_r = mount_r + 2.4; // solid material outside the swept pocket
backing_rib = 0.84; // two extrusion lines with a 0.4 mm nozzle
backing_width = X+2*side_wall;
backing_gaps = ceil((backing_width-backing_rib)/(12+backing_rib));
backing_pitch = (backing_width-backing_rib)/backing_gaps;
function centered(i,n,p) = (i-(n-1)/2)*p;
function relay_x(i) = X/2 + bank_offset + centered(i,relay_count,relay_pitch);
function rear_flat(n,p) = (n-1)*p;

assert(2*pcb_fit < edge_rail && edge_rail <= 1.2, "PCB must engage both rails even at full lateral travel");
assert(underclear+board_height+pcb_z_fit+2 <= inside_height, "Increase inside height");
assert(side_wall-gate_depth >= 1.6 && gate_depth > 2*gate_fit && front_rim > corner_cut);
assert(corner_cut <= min(side_wall,back_wall) && floor_t >= 2);
assert(lid_t-lid_rail >= 1 && lid_rail > 2*lid_fit && lid_t > catch_cut+1);
assert(catch_rise == 0 || (catch_rise > gate_fit+lid_fit+lid_z_fit && lead_in >= catch_rise-gate_fit), "Check latch height and lid lead-in");
assert(lead_in < lid_t-lid_rail && grip_pitch >= 2*grip_h+0.4);
assert(gate_t+2*catch_play <= 4.5 && gy > catch_cut+catch_play, "Keep latch bridge short");
assert(2*end_fit > gate_fit && stop_h > underclear && roof+edge_rail+rail_skin < Z-lid_rail-rail_skin);
assert(abs(mount_direction) == 1, "Mount slots must point toward gate (-1) or rear (+1)");
assert(mount_lip_t >= 1.6 && mount_slot_d >= 4.4 && mount_slot_d <= 5,
    "Keep a 1.6 mm thick lip and at least 1 mm of bearing per side for a 7 mm head");
assert(mount_entry_d >= 8.4 && mount_pocket_h >= 3.5,
    "Provide entry and depth clearance for an 8 mm diameter, 3 mm tall head");
assert(mount_pocket_d >= mount_entry_d+0.4-1e-9 && mount_pocket_d <= 10,
    "Leave pocket clearance outside the entry and keep the crosswise bridge at most 10 mm");
assert(mount_travel >= (mount_entry_d+8)/2, "Seated head must move clear of the round entry");
assert(board_length-2*mount_inset >= mount_pocket_d+mount_web &&
       board_width-2*mount_inset >= mount_travel+mount_pocket_d+mount_web,
    "Keep a solid web between the four swept wall mount pockets");
// Both PCB stop faces are end_fit beyond the board footprint.
assert(end_fit+mount_inset-mount_travel-mount_r >= mount_web-1e-9 &&
       pcb_fit+mount_inset-mount_r >= max(edge_rail,lid_rail)+mount_web,
    "Swept wall mount pockets must clear the rails and PCB end stops");
assert(board_length-2*mount_inset > 2*mount_pad_r &&
       board_width-2*mount_inset > mount_travel+2*mount_pad_r &&
       pcb_fit+mount_inset+side_wall > mount_pad_r+corner_cut &&
       by+mount_inset+min(0,mount_dy) > mount_pad_r &&
       D-(by+board_width-mount_inset+max(0,mount_dy)) > mount_pad_r,
    "Keep four separate mounting pads inside the tray footprint");
assert(relay_pitch >= wire_span+2, "Keep at least 2 mm of web between relay slots");
assert(!tie_saddles || relay_pitch >= tie_span+1, "Keep at least 1 mm between saddles");
assert(abs(bank_offset)*2+bank_span+max(wire_span,tie_span)+2*(stop_x+stop_width+1) <= X, "Relay array hits stops");
assert(wire_slot_h > 0 && wire_z+wire_slot_h/2+1 < gh &&
       wire_z-wire_slot_h/2 > (tie_saddles ? tie_bottom+tie_bar_h+1 : 1),
    "Relay slots must clear the gate edges and tie saddles");
assert(!tie_saddles || tie_gap+tie_width/2+tie_wall+1 < relay_bay);
// If both ports are enabled, check the web using the power capsule's center
// segment and the wide rear port's bounding box (including its roof).
assert(!power_count || !program_width || norm([
    max(0,abs(power_x-program_x)-(rear_flat(power_count,power_pitch)+program_width)/2),
    max(0,program_bottom-power_z,power_z-program_peak)
]) >= power_d/2+1, "Keep at least 1 mm of web between rear slots");

// Extrude a section in X,Z along +Y, or in Y,Z along +X.
module along_y(p,y,len) {
    translate([0,y+len,0]) rotate([90,0,0]) linear_extrude(len) polygon(p);
}
module along_x(p,x,len) {
    translate([x,0,0]) rotate([90,0,90]) linear_extrude(len) polygon(p);
}
module ends() {
    children();
    translate([X,0,0]) mirror([1,0,0]) children();
}

// Rails only touch bare short edges. The guide ends at the vertical gate
// channel; the unobstructed front rim admits the board and the beveled lid.
module rail_side() {
    r = edge_rail;
    l = lid_rail;
    translate([-side_wall,0,0]) cube([side_wall,front_rim,Z-gate_fit]);
    translate([-side_wall,front_rim-e,0]) cube([side_wall-gate_depth,track-front_rim+2*e,Z-gate_fit]);
    translate([-side_wall,track,0]) cube([side_wall,D-track+e,H+e]);
    translate([-e,track,0]) cube([r+e,Y-track+e,seat]);
    along_y([[-e,roof-e],[r,roof+r],[r,roof+r+rail_skin],[-e,roof+r+rail_skin]],track,Y-track+e);
    translate([-e,rear_stop,0]) cube([stop_x+stop_width+e,rear_bay+e,floor_t+stop_h]);
    along_y([[-e,Z-l-rail_skin-e],[l,Z-rail_skin],[l,Z],[-e,Z]],track,Y-track+e);
    along_y([[-e,cap-e],[l,cap+l],[l,H+e],[-e,H+e]],track,Y-track+e);
}

// Through-wall capsule from the high-Y face; the long axis can be X or Z.
module capsule_cut(cx,y,z,w,h,wall) {
    d = min(w,h);
    hull() for(s=[-1,1])
        translate([cx+s*(w-d)/2,y+e,z+s*(h-d)/2])
            rotate([90,0,0]) cylinder(d=d,h=wall+2*e);
}

module rear_port(cx,z,n,p,d) {
    if (n>0) {
        flat = rear_flat(n,p);
        r = d/2;
        assert(flat <= 12, "Rear slot's straight bridge must be at most 12 mm");
        assert(min(cx,X-cx) >= flat/2+r+stop_x+stop_width+1, "Rear slot hits PCB stops");
        assert(z > r+1 && z+r+1 < inside_height, "Rear slot hits floor or lid");
        capsule_cut(cx,D,floor_t+z,flat+d,d,back_wall);
    }
}
module program_port() {
    assert(program_width >= 0, "Programming port width must be nonnegative");
    if (program_width>0) {
        half = program_width/2;
        bridge_half = half-program_roof_rise;
        assert(min(program_x,X-program_x) >= half+stop_x+stop_width+1,
            "Programming port hits PCB stops or side rails");
        assert(program_h > 0 && program_bottom > 1 && program_peak+1 < inside_height,
            "Programming port must clear the floor and lid, including at the roof peak");
        translate([program_x,0,floor_t]) along_y(concat(
            [[-half,program_bottom],[half,program_bottom],[half,program_shoulder]],
            program_roof_rise>0 ? [[bridge_half,program_peak],[-bridge_half,program_peak]] : [],
            [[-half,program_shoulder]]),Y-e,back_wall+2*e);
    }
}
// The intact floor roofs both the keyholes and the open-backed channels.
// With the mounts down, bridge across X (across ribs and head pockets).
module mount_capsule(d) {
    hull() for (y=[0,mount_dy]) translate([0,y]) circle(d=d);
}
module mount_keyhole_cut() {
    translate([0,0,-mount_backing_t-e]) linear_extrude(mount_lip_t+2*e) {
        circle(d=mount_entry_d);
        mount_capsule(mount_slot_d);
    }
    translate([0,0,-mount_pocket_h]) linear_extrude(mount_pocket_h)
        mount_capsule(mount_pocket_d);
}
module mount_positions() {
    for(x=[mount_inset,board_length-mount_inset],y=[mount_inset,board_width-mount_inset])
        translate([pcb_fit+x,by+y,0]) children();
}
module underside() {
    h = mount_backing_t+e; // positive overlap into the floor
    mount_positions() translate([-mount_pad_r,min(0,mount_dy)-mount_pad_r,-mount_backing_t])
        cube([2*mount_pad_r,abs(mount_dy)+2*mount_pad_r,h]);
    for(i=[0:backing_gaps])
        translate([-side_wall+i*backing_pitch,0,-mount_backing_t]) cube([backing_rib,D,h]);
    // End rims tie the ribs at the bed and support the floor perimeter.
    rim = 2*backing_rib;
    for(y=[0,D-rim])
        translate([-side_wall,y,-mount_backing_t]) cube([backing_width,rim,h]);
}
module tray() {
    w = side_wall;
    c = corner_cut;
    difference() {
        union() {
            translate([-w,0,0]) cube([X+2*w,D,floor_t]);
            underside();
            ends() rail_side();
            translate([-e,Y,0]) cube([X+2*e,back_wall+e,H+e]);
        }
        // Trim overlapping profiles to common planes after CGAL quantization.
        translate([-w-e,-e,H]) cube([X+2*w+2*e,D+3*e,2*e]);
        translate([-w-e,D,-e]) cube([X+2*w+2*e,2*e,H+3*e]);
        if(c>0) ends() translate([-w,0,-mount_backing_t-e]) linear_extrude(H+mount_backing_t+2*e) {
            polygon([[-e,-e],[c+e,-e],[-e,c+e]]);
            polygon([[-e,D+e],[c+e,D+e],[-e,D-c-e]]);
        }
        rear_port(power_x,power_z,power_count,power_pitch,power_d);
        program_port();
        mount_positions() mount_keyhole_cut();
    }
}

// Gate modeled upright in tray coordinates. Printed outside down, so the
// through-tie tunnels build as little pointed arches in the X,Y plane.
module saddle() {
    a = tie_width/2;
    b = a+tie_wall;
    t = tie_gap+a+tie_wall;
    translate([0,inner,floor_t+tie_bottom]) linear_extrude(tie_bar_h)
        polygon([[-b,-e],[-a,-e],[-a,tie_gap],[0,tie_gap+a],[a,tie_gap],[a,-e],[b,-e],[b,t],[-b,t]]);
}
module gate() {
    difference() {
        translate([(X-gw)/2,gy,floor_t]) cube([gw,gate_t,gh]);
        for(i=[0:relay_count-1])
            capsule_cut(relay_x(i),inner,floor_t+wire_z,wire_span,wire_slot_h,gate_t);
    }
    if(catch_rise>0) translate([(X-catch_width)/2,gy,floor_t+gh-e]) cube([catch_width,gate_t,catch_rise+e]);
    // Narrow bearing faces stop the PCB, not its components.
    ends() translate([stop_x,inner-e,floor_t+stop_h/2]) cube([stop_width,relay_bay+e,stop_h/2]);
    if(tie_saddles) for(i=[0:relay_count-1]) translate([relay_x(i),0,0]) saddle();
}

module lid() {
    l = lid_rail;
    a = gy-catch_play;
    b = inner+catch_play;
    h = catch_cut;
    translate([lid_fit,0,Z]) {
        difference() {
            along_y([[0,0],[lw,0],[lw,lid_t-l],[lw-l,lid_t],[l,lid_t],[0,lid_t-l]],0,ld);
            along_x([[ld-lead_in-e,-e],[ld+e,-e],[ld+e,lead_in+e]],-e,lw+2*e);
            // Both ramps let the center of the lid bow over the gate tab.
            // Only the short flat between them bridges (3.8 mm by default).
            if(catch_rise>0) along_x([[a-h-e,-e],[a,h],[b,h],[b+h+e,-e]],
                (lw-catch_width)/2-catch_play,catch_width+2*catch_play);
        }
        for(i=[0:2]) translate([lw/2,front_rim+(1+i)*grip_pitch,lid_t])
            along_x([[-grip_h,-e],[grip_h,-e],[grip_h/2,grip_h],[-grip_h/2,grip_h]],-grip_width/2,grip_width);
    }
}

module mock_board() {
    translate([pcb_fit,by,seat]) {
        color("SeaGreen") cube([board_length,board_width,board_thickness]);
        color("Teal") for(i=[0:relay_count-1])
            translate([relay_x(i)-pcb_fit-relay_pitch*0.42,1,board_thickness])
                cube([relay_pitch*0.84,8,min(10,board_height-board_thickness)]);
        color("SteelBlue") for(i=[0:relay_count-1])
            translate([relay_x(i)-pcb_fit-relay_pitch*0.42,11,board_thickness])
                cube([relay_pitch*0.84,20,board_height-board_thickness]);
    }
}
module view(sep=0,open=false) {
    color("#41556d") tray();
    color("#efa74b") translate([0,-sep,0]) gate();
    if(show_board) translate([0,-sep/3,sep*0.78]) mock_board();
    if(!open) color("#a7c9cf") translate([0,0,sep*1.6]) lid();
}
if(part=="body") translate([side_wall,0,mount_backing_t]) tray();
else if(part=="gate") rotate([90,0,0]) translate([(gw-X)/2,-gy,-floor_t-gh-catch_rise]) gate();
else if(part=="lid") translate([-lid_fit,0,-Z]) lid();
else if(part=="assembly") view();
else if(part=="exploded") view(explode);
else if(part=="open") view(0,true);
else assert(false,"Unknown part");
