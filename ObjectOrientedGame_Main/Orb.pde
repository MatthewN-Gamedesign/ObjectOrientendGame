// setup the orb class and variables
class Orb {
 PImage Orb;
 PVector position;
 PVector velocity;
 PVector spin;
 // set PVctor and the object itself
  Orb() {
    position = new PVector (player.position.x, player.position.y);
    
    velocity = new PVector(0,0);
    
    spin = new PVector(0, 40);
  }
  void display() {
    // display the orb
    imageMode(CENTER);
    Orb = loadImage("Orb1.png");
    image(Orb, position.x +spin.x , position.y+ spin.y);
    spin.rotate(0.05);
  }
  void move(){
    //each key moves the orb in that direction
    position.add(velocity);
     if (keyPressed) {
  if (key == 'w' || key =='W'){
   // velocity.x = 0;
    velocity.y = -1;
    
  } if (key == 'a' || key == 'A'){
    velocity.x = -1;
    //velocity.y = 0;
    
  } if (key =='s') {
   // velocity.x = 0;
    velocity.y = 1;
    
  } if (key =='d') {
    velocity.x = 1;
    //velocity.y = 0;
    
  }
  
  }
  if (keyPressed == false) {
    velocity.x = 0;
    velocity.y = 0;
  }
    
  }
}
