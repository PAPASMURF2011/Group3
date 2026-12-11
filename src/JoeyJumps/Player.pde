// Isabella Cox
class Player {

  float x,y;
  float w = 250; 
  float h = 250; 
  float velocityY = 0;
  float gravity = 0.5;
  float jumpPower = -15;
  float ground = 480;
  int health;

  boolean onGround = true;

  Gif idleAnimation;
  Gif jumpAnimation;

  Player(PApplet app, float x, float y) {
    this.x = x;
    this.y = y;
    health = 3;

    idleAnimation = new Gif(app, "kangaroo3.gif");
    jumpAnimation = new Gif(app, "kangaroo3.gif");

    idleAnimation.loop();
    jumpAnimation.loop();
  }

  // Initiates a jump when the player is grounded.
  void jump() {
    if (onGround) {
      velocityY = jumpPower;
      onGround = false;
    }
  }

  // Applies gravity and checks for landing.
  void update() {
    velocityY += gravity;
    y += velocityY;

    if (y >= ground) {
      y = ground;
      velocityY = 0;
      onGround = true;
    }
  }

  // Selects the appropriate player animation.
 void display() {
    if (onGround) {
      image(idleAnimation, x, y - h, w, h);
    } else {
      image(jumpAnimation, x, y - h, w, h);
    }
  }
}
