class PowerUp {
  //Member Variables
  int x, y, size, speed;
  int health, hitPoints;
  color c1, c2;
  char type;
  PImage b1;
  //Constructor
  PowerUp(int x, int y) {
    this.x = x;
    this.y = y;
    size = int(random(20, 70));
    speed = int(random(1, 3));
    hitPoints = 20;
    if(random(3)>2.0)
    
    c1 = (#FF0303);
    if (random(2) > 1) {
    }
    c2 = (#FFF303);
    b1 = loadImage("");
  }
  //Member methods
  void display() {
    if (size > 50) {
      fill(255);
    } else {
      fill(c1);
    }
    ellipse(x, y, size, size);
  }

  void move() {
    x = x + speed;
  }
boolean isOffScreen() {
  if(y > height) {
    return true;
  } else{
    return false;
  }
 

}
  //boolean  reachedBottom() {

  //  return true;
  //}
}
