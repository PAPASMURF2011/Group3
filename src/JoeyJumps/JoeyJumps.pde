// Elle Birgenheier
char screen = 's';  // start, play, game over, win
int score = 0;
int coins = 0;
PImage p1;
import gifAnimation.*;
Gif myAnimation;
Player joey;
Item[] food_leaf = new Item[2];
//Obstacle[] cactus = new Obstacle[2];
ArrayList<Obstacle> obstacles = new ArrayList<Obstacle>();
Item[] coin = new Item [1];
Timer objDist;

PImage cloud1;
PImage cloud2;
PImage grass1;
PImage grass2;
PImage grass3;
PImage grass4;

//int playStartedAt;

//playStartedAt = millis();
//screen = 'p';

//Score Will Davis
//void drawPlay() {
  //int elapsed = millis() - playStartedAt;
  //int secondsLeft = max(0, ceil((5000 - elapsed) / 1000.0f));

  //drawScorePanel();
  //text("Time left: " + secondsLeft, 30, 120);

  //if (elapsed >= 5000) {
   // screen = 'g';
 // }
//}



void setup() {
  cloud1 = loadImage("cloud1.png");
  cloud2 = loadImage("cloud2.png");
  grass1 = loadImage("grass1.png");
  grass2 = loadImage("grass2.png");
  grass3 = loadImage("grass3.png");
  grass4 = loadImage("grass4.png");
  p1 = loadImage("startScreen.png");
  objDist = new Timer(2000);
  objDist.start();
  
  size(800, 500);
  joey = new Player();
  food_leaf[0] = new Item(400, loadImage("Food_Leaf.png"));
  food_leaf[1] = new Item(1000, loadImage("Food_Leaf.png"));
  //cactus[0] = new Obstacle(800, loadImage("cactus1.png"));
  //cactus[1] = new Obstacle(1200, loadImage("cactus2.png"));
  coin[0] = new Item (400, loadImage("Kangacoin.png"));

  myAnimation = new Gif(this, "kangaroo3.gif");
  myAnimation.play();
}

void draw() {
  background(#7CBFF5);
  image(myAnimation, joey.x, joey.jump(), 250, 250);
  switch (screen) {
    case 's':
      drawStart();
      break;
    case 'p':
      drawPlay();
      break;
    case 'g':
      drawGameOver();
      break;
    case 'w':
      drawWin();
      break;
  }
}
// Adam McConkie's method
void drawStart() {
  image(p1, 0, 0);
  fill(255);
  textSize(30);
  text("Press Space to Play", 255, 250);
}

void drawPlay() {
  background(#7CBFF5);
  text("Playing", 0, 0);
  if(objDist.isFinished()) {
  //add object
  obstacles.add(new Obstacle(width+50));
  //restart timer 
  objDist.start();
  }
  //show cactus
  for (Obstacle o : obstacles) {
  o.display();
  o.move();
}
  image(cloud1, 50, -40, 350, 300);
  image(cloud2, 500, -40, 250, 300);
  image(cloud2, 300, -20, 250, 200);
  image(grass1, -80, 30, 1000, 950);
  image(grass2, -30, 305, 200, 150);
  image(grass3, 40, 307, 200, 150);
  image(grass4, 75, 320, 200, 150);
  image(grass2, 112, 305, 200, 150);
  image(grass3, 175, 307, 200, 150);
  image(grass4, 210, 320, 200, 150);
  image(grass2, 245, 305, 200, 150);
  image(grass3, 320, 307, 200, 150);
  image(grass4, 360, 320, 200, 150);
  image(grass2, 400, 305, 200, 150);
  image(grass3, 475, 307, 200, 150);
  image(grass4, 515, 320, 200, 150);
  image(grass2, 560, 305, 200, 150);
  image(grass3, 620, 307, 200, 150);
  image(grass4, 660, 320, 200, 150);
  image(grass2, 700, 305, 200, 150);
  image(grass3, 730, 307, 200, 150);
  image(grass4, 750, 320, 200, 150);
  //joey.display();
  food_leaf[0].display();
  food_leaf[1].display();
  //cactus[0].display();
  //cactus[1].display();
  coin[0].display();
  if (screen == 'p') {
  //cactus[0].move();
  //cactus[1].move();
  food_leaf[0].move();
  food_leaf[1].move();
  coin[0].move();
  drawScorePanel();
drawCoinPanel();
}

void drawScorePanel() {
  text("Score: " + score, 30, 85);
}
//William Davis Method
void drawCoinPanel (){
  fill(0);
  text("Coins:" + coins, 30, 55);
}

void drawGameOver() {
  text("Game Over. Final score: " + score, 30, 50);
}

void drawWin() {
  text("You win! Final score: " + score, 30, 50);
}


void keyPressed() {
  //myPlayer.keyPressed();
  if (key == ' ' || keyCode == 38 ) {
    joey.jump();
      screen = 'p';
    }
     if (screen == 's' && key == ' ') {
    score = 0;
    screen = 'p';
  }
  }

//void mousePressed() {
//  joey.jump();
//}
//}
void mousePressed() {
  joey.jump();
}
