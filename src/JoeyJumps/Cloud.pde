// Isabella Cox and Elle Birgenheier

class Cloud {
  int x = 200;
  int y = 10;
  int w = 250;
  int h = 200;
  int speed;
  PImage p1;

  Cloud(int x, PImage p1) {
    this.x = x;
    this.p1 = p1;
    this.y = int(random (-20,60));
    this.speed = int (random(10,20));
    //if(random(2)>1){
    //  p1 = loadImage("cloud1.png");
    //} else {
    // p1 = loadImage("cloud2.png");
    //}
    
  }


  // Member Methods
  void display() {
    //p1 = loadImage("cloud1.png");
    //= loadImage("cloud2.png");
    image(p1, x, y, w, h);
  }

  void move() {
    x=x-10;
  }
}
