// BREEHO V2-R0, mm. Parametric fit-test carrier, NOT waterproof enclosure.
// part: shell | rear_blank | spacer | assembly. Rear blank needs final RF/optical/acoustic processing.
$fn=192;
part="assembly";
outer_d=60; inner_d=15; height=16; outer_wall=1.5; inner_wall=1.7; front_t=1.5;
spacer_t=1.5;
module ring(od,id,h){difference(){cylinder(d=od,h=h);translate([0,0,-0.01])cylinder(d=id,h=h+0.02);}}
module shell(){difference(){ring(outer_d,inner_d,height);translate([0,0,-0.01])ring(outer_d-2*outer_wall,inner_d+2*inner_wall,height-front_t+0.01);}}
module rear_blank(){ring(56.4,19,1.2);}
module spacer(){ring(18,12,spacer_t);}
if(part=="shell")shell();
if(part=="rear_blank")rear_blank();
if(part=="spacer")spacer();
if(part=="assembly"){
 color([0.72,0.84,0.76,0.3])shell();
 color([0.5,0.8,0.9,0.4])translate([0,0,-3])rear_blank();
 color([0.2,0.5,0.3])translate([0,0,8])ring(54,21,1);
 color([0.9,0.65,0.25])translate([-25,-7,2.7])cube([14,14,2]);
 color([0.3,0.75,0.6])translate([12,-7,1.2])cube([12,14,3.5]);
}
