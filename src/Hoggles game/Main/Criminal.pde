class Criminal {
  //Member Variables
  int x, y, w, h, health, hitPoints, speed;
  color c1, c2;
  boolean isHit;
  PImage crim;
  //Constructor
  Criminal(int x, int y) {
    this.x = x;
    this.y = y;
    w = int(random(20, 70));
    h = int(random(20, 70));
    health = 100;
    hitPoints = 20;
    c1 = (#FF0303);
    c2 = (#FFF390);
    speed = int(random(1, 8));
    isHit = false;
    PImage r1 = loadImage("Criminalfire.png");
    PImage r2 = loadImage("Witchpig.png");

    if (random(2) > 1.0) {
      crim = r1;
    } else {
      crim = r2;
    }
    crim.resize(w, h);
  }
  //Member methods
  void display() {
    //fill(127);
    //r1.resize(w, w);
    //if (health > 50) {
    //  fill(c2);
    //} else {
    //  fill(c1);
    //}
    image(crim, x, y);
  }
    void move() {
      y = y + speed;
    }
    boolean isHit(Criminal c) {
      float d = dist (x, y, c.x, c.y);
      if (d<20) {
        return true;
      } else {
        return false;
      }
    }
    boolean isOffScreen() {
      if (y > height) {
        return true;
      } else {
        return false;
      }
    }
    //boolean  reachedBottom() {

    //  return true;
    //}
  }
