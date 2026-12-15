class PowerUp
//Member Variables
  int x, y, size, speed;
  color c1;
  char type;
  PImage b1;
  //Constructor
PowerUp(int x, int y) {
    this.x = x;
    this.y = y;
    size = int(random(20, 70));
    speed = int(random(1, 3));
    health = 100;
    hitPoints =
      c1 = (#FF0303);
      if(random(2) > 1) {
      
      }
    c2 = (#FFF303);
    b1 = loadImage("");
  }
  //Member methods
  void display() {
    if (size > 50) {
      fill(255);
    } else {
      fill(c);
    }
    ellipse(x, y, w, h);
  }

  void move() {
    x = x + speed;
  }

  boolean  reachedBottom() {

    return true;
  }
}
