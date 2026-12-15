//HogglesAdventure | Will Comstock | September 22
//import processing.sound.*;
//SoundFile laser1;
ArrayList<Criminal> criminals = new ArrayList<Criminal>();
ArrayList<PowerUp> powUps = new ArrayList<PowerUp>();
ArrayList<Laser> lasers = new ArrayList<Laser>();
Player Hoggles;
//Boss madwitch;
Timer crimDist, puDist;
int score, criminalCount, criminalsOffScreen, laserspeed;
boolean play, isHit;
PImage Road;
void setup() {
  size (600, 800);
  noCursor();
  textAlign(CENTER, CENTER);
  //criminals.add(new Criminal(int(random(width)), -60));
  //powUps.add(new PowerUp(int(random(width)), -60));
  Hoggles = new Player();
  //madwitch= new Boss();
  crimDist = new Timer(2000);
  crimDist.start();
  puDist = new Timer(2000);
  puDist.start();
  score = 0;
  laserspeed=10;
  criminalCount = 0;
  criminalsOffScreen = 0;
  play = false;
  isHit = false;
  //laser1 = new SoundFile(this, "Lasersound.mp3");
  Road = loadImage("Road.png");
}

void draw() {
  noCursor();

  // check for start screen
  if (play == false) {
    startScreen();
  } else {
    background(Road);

    //Add Criminals
    if (crimDist.isFinished() == true) {
      crimDist.start();
      criminals.add(new Criminal(int(random(width)), -60));
    }
    //Player Control
    Hoggles.move();
    Hoggles.display();
    for (int i = criminals.size() - 1; i >= 0; i--) {
      Criminal c = criminals.get(i);
      c.display();
      c.move();
      if (c.isOffScreen() == true) {
        criminals.remove(i);
        criminalsOffScreen++;
      }
      if (dist(Hoggles.x, Hoggles.y, c.x, c.y) < (Hoggles.w / 2 + c.w / 2)) {
        Hoggles.health -= 10;
      }

      for (int j = lasers.size() - 1; j >= 0; j--) {
        Laser l = lasers.get(j);
        l.display();
        l.move();

        if (l.isOffScreen() == true) {
          lasers.remove(l);
        }
        if (l.reachCriminal(c)) {
          criminals.remove(i);
          lasers.remove(j);
          score += 10;
          break;
        }
        {
          println(lasers.size());
        }
        //if (l.reachCriminal(c)) {
        //  criminals.remove(i);
        //  lasers.remove(i);
        //  score += 10;
        //  boolean isHit = true;
        //  break;
      }
    }
  }
  //if (c.isOffScreen() == true) {
  //  criminals.remove(i);
  //  criminalsOffScreen++;
  //}
  println(criminals.size());
  
  for (int i = powUps.size() - 1; i >= 0; i--) {
    PowerUp pu = powUps.get(i);
    pu.display();
    pu.move();
    if (pu.type=='h') {
      Hoggles.health+= 100;
      powUps.remove(pu);
    } else if (pu.type == 's') {
      laserspeed = laserspeed + 1;
      powUps.remove(pu);
    } else if (pu.type == 't') {
      Hoggles.turretCount += 1;
      powUps.remove(pu);
    }
    if (pu.isOffScreen() == true) {
      powUps.remove(pu);
    }
  }
  {
    println(powUps.size());
  }
  //madwitch.display();
  // madwitch.move();

  //for (int i = lasers.size() - 1; i >= 0; i--) {
  //  Laser l = lasers.get(i);
  //  l.display();
  //  l.move();

  //  if (l.isOffScreen() == true) {
  //    lasers.remove(l);
  //  }
  //    if (l.reachCriminal(i)) {
  //      criminals.remove(i);
  //      lasers.remove(i);
  //      score += 10;
  //      break;
  //    }
  //    {
  //      println(lasers.size());
  //    }
  //if (l.reachCriminal(c)) {
  //  criminals.remove(i);
  //  lasers.remove(i);
  //  score += 10;
  //  boolean isHit = true;
  //  break;
}


void mousePressed() {
  if (play == true) {
    if (Hoggles.turretCount == 1) {
      lasers.add(new Laser(Hoggles.x, Hoggles.y));
    } else if (Hoggles. turretCount ==2) {
      lasers.add(new Laser(Hoggles.x, Hoggles.y));
      lasers.add(new Laser(Hoggles.x, Hoggles.y));
    } else {
      lasers.add(new Laser(Hoggles.x, Hoggles.y));
      lasers.add(new Laser(Hoggles.x, Hoggles.y));
      lasers.add(new Laser(Hoggles.x, Hoggles.y));
    }
  }
}
// add info Panel
void infoPanel() {
}

void startScreen () {
  background(0);
  fill(255);
  text("Press Any Button, New Friend", width/2, height/2);
  if (keyPressed) {
    play = true;
  }
}

void gameOver() {
  if (Hoggles.health <=0) {
    gameOver();
  }
  background(0);
  //add game over graphic
  fill(255);
  text("Game over. The universe thanks you for your service", width/2, height/2);
  noLoop();
}
