tolerance = 0.5;
wallWidth = 2;

pushHoleDiameter = 20;
lightHeight = 32 + tolerance;
lightDiameter = 71.5 + tolerance;
ledDiameter = 60;

difference() {
  cylinder(h = lightHeight + 2*wallWidth, d = lightDiameter + 2*wallWidth);
  translate([0, 0, wallWidth]) {
    cylinder(h = lightHeight, d = lightDiameter);
  }
  translate([0, 0, lightHeight + wallWidth - tolerance]) {
    cylinder(h = 2*wallWidth, d = ledDiameter);
  }
  translate([-lightDiameter/2, lightDiameter/7, wallWidth]) {
    cube([lightDiameter, lightDiameter, lightHeight + 2*wallWidth]);
  }
  translate([0, -lightDiameter/2 + 2.5*wallWidth, (lightHeight + 2*wallWidth)/2]) {
    rotate([90, 0, 0]) {
      cylinder(h = 5*wallWidth, d = pushHoleDiameter);
    }
  }
}

translate([-13, lightDiameter/2 - 1, 0]) {
  cube([26, 26, wallWidth]);
}

