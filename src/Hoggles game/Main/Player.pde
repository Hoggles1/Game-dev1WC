class Player {
  //Member variables
  int x, y, health, turretCount,w,h;
  PImage adventurer01;
  //Constructor
  Player() {
   //this.x = x;
   //this.y = y;
   x =100;
   y = 100;
   health = 100;
   turretCount=1;
    adventurer01 = loadImage("hoggles1.png");
  }


  //Member Methods
  void display() {
    imageMode(CENTER);
    image(adventurer01, x, y);
  }
  void move() {
    x = mouseX;
    y = mouseY;
  }
}
