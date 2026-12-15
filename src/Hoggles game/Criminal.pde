class Criminal {
  //Member Variables
  int x, y, w, h, health, hitPoints, speed;
  color c1, c2;
  PImage b1;
  //Constructor
  Criminal(int x, int y) {
    this.x = x;
    this.y = y;
    w = int(random(20, 70));
    h = int(random(20, 70));
    health = 100;
    hitPoints =
      c1 = (#FF0303);
    c2 = (#FFF303);
    b1 = loadImage("");
    speed = random(1,8);
  }
  //Member methods
  void display() {
    if (health > 50) {
      fill(c2);
    } else {
      fill(c1);
    }
    ellipse(x, y, w, h);
  }

  void move() {
    y = y + speed;
  }

  boolean  reachedBottom() {

    return true;
  }
}
