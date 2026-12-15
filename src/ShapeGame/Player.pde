class Player {
  //Member Variables
  int x, y, w, h, score;
  PImage p1;

  // Constructor
  Player(int x, int y) {
    this.x = x;
    this.y = y;
    w = 50;
    h = 50;
    p1 = loadImage("Hoggleshunter.png");
  }

  //Member Methods
  void display() {
    imageMode(CENTER);
    image(p1, x, y);
  }

  void move(char dir) {
    if (dir == 'w') {
       y = y - 10;
    } else if (dir == 's') {
       y = y + 10;  
       } else if (dir == 'a') {
       x = x - 10;  
       } else if (dir == 'd') {
       x = x + 10; 
       // place in player
  //if (x<0) {
  //  x = width;
  //}
  //if (x > width) {
  //  x = 0;
  //}
  //if (y < 0) {
  //  y =height;
  //}
  //if (y > height) {
  //  y = 0;
  //}
       
    }
  }
}
