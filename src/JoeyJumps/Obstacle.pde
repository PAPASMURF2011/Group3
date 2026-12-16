// Adam McConkie

class Obstacle {
  // Member Variable
  int x, y, w, h;
  PImage p1;
  int speed;

  // Constructor
  Obstacle(int x, PImage p1) {
    this.x = x;
    y = 230;
    w = 150;
    h = 150;
    this.p1 = p1;
    this.speed = int (random(15,30));
  }

  // Member Methods
  void display() {
    image(p1, x, y, w, h);
  }
  void move() {
    x=x-speed;
  }
  boolean collision(float x1, float y1, float r1,
    float x2, float y2, float r2) {

    return dist(x1, y1, x2, y2) < r1 + r2;
  }
  
}
