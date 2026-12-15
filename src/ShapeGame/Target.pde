class Target {
  // Member Variables(properties or attributes)
  int x, y, size;
  color c1;
  PImage  tar1;

  //Constructor(Give all member variables their list value)
  Target() {
    x = int(random(width));
    y = int(random(height));
    size = int(random(20, 100));
    c1 = int(random(0, 255));
    tar1 = loadImage("");
  }

  //Member Methods (everything the target CAN do)
  void display() {
    fill(c1);
    ellipse(x, y, size, size);
  }

  void relocate() {
    //mimic behavior of game tab
    x = int(random(width));
    y = int(random(height));
  }

  boolean wasHit(Player p) {
    // boolean return type for collision
    // distance
    float d= dist(x, y, p.x, p.y); 
    if (d<50) { // Needs adjustment
      return true;
    }else{
    return false;
  }  }
}
