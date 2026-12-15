class Laser {
  //Member Variables
  int x, y, laserspeed, w, h;
  PImage Rocket;
  //Constructor
  Laser(int x, int y) {
    this.x=x;
    this.y=y;
    w= 8;
    h=12;
    laserspeed=5;
    Rocket = loadImage("Missilefire.png");
  }
  //Member methods
  void display() {
    image(Rocket, x, y);
    //rect(x,y,w,h);
  }
  void move() {
    y=y-laserspeed;
  }
  boolean isOffScreen() {
    if (y < 0) {
      return true;
    } else {
      return false;
    }
  }
boolean reachCriminal(Criminal c) {
  float d = dist(x, y, c.x, c.y); 
  if (d < (w / 2 + c.w / 2)) {
    return true;
  } else {
    return false;
  }
}
}
