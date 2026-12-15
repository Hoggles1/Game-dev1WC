// Will Comstock|Aug 25 2026 | ShapeGame
// Global Variables
Target t1, t3, t2;
Player p1;
int countDown;
PImage Ttarget, Colloseum;


void setup () {
  size(500, 700);
  Colloseum = loadImage("Shapegamebg.png");
  background(Colloseum);
  t1 = new Target();
  t2 = new Target();
  t3 = new Target();
  p1 = new Player(width/2, height/2);
  countDown = 1000;
  Ttarget = loadImage("Friendlytargetsprite.png");
  Colloseum = loadImage("Shapegamebg.png");

}

void draw() {
  background(Colloseum);
  t1.display();
  t2.display();
  t3.display();
  // how do i turn on wasHit();
  image(Colloseum, width/2, height/2);
  //d = dist(x, y, tarX, tarY);
  println();
  fill(23, 200, 34);
  stroke(255);
  // user controlled object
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
  //user object
  //ellipse(x, y, 50, 50);
  p1.display();
    t1.display();
  t2.display();
  t3.display();
  
  // random target
  fill(200, 44, 33);
  rectMode(CENTER);
  //image(Ttarget, tarX, tarY);
  imageMode(CENTER);
 
  scorePanel();
  //Where collision occurs
  if (t1.wasHit(p1)==true)
  {
    t1.relocate();
    p1.score = p1.score + 10;
    countDown = 1000;
    
  
}

 if (t2.wasHit(p1)==true)
 {
    t2.relocate();
   p1.score = p1.score + 10;
   countDown = 1000;
  }
  if (t3.wasHit(p1)==true)
 {
   t3.relocate();
    p1.score = p1.score + 10;
    countDown = 1000;
  }


  // if (d<32) 
  {
  //  tarX = int(random(width));
  // tarY = int(random(height));
  //score=score+10;        //Collision + Score
  //countDown=1000;
  }
  countDown = countDown - 1;
  if (countDown < 1) {
    textAlign(CENTER);
    textSize(40);
    fill(245, 6, 89);
    text("Game over.", width/2, height/2);
    noLoop();
  }
}

void keyPressed() {
  if (key == 's' || key== 'S') {
    p1.move('s');
  } else if (key == 'w' || key == 'W') {
p1.move('w');
} else if (key == 'a' || key == 'A') {
    p1.move('a');
  } else if (key == 'd' || key == 'D') {
    p1.move('d');
  }
}


//  // Arrow Movement

//  if (key == CODED) {
//    if (keyCode == UP) {
//      y-=10;
//    } else if (keyCode == DOWN) {
//      y+=10;
//    } else if (keyCode == LEFT) {
//      x-=10;
//    } else if (keyCode == RIGHT) {
//      x+=10;
//    }
//  }
//}

void scorePanel() {
  fill(200, 45, 9, 127);
  rectMode(CORNER);
  rect(0, 0, width, 30);
  fill(255);
  text("Score: " + p1.score, 10, 25);
  text("Count Down:" +countDown, 250, 25);
}
