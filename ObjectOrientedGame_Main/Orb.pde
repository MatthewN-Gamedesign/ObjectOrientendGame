class Orb {
 PImage Orb;
 PVector position;
 PVector velocity;
 PVector spin;
  Orb() {
    position = new PVector (width/2-30, height/2);
    
    velocity = new PVector(0,0);
    
    spin = new PVector(10, 20);
  }
  void display() {
    imageMode(CENTER);
    Orb = loadImage("Orb1.png");
   // pushMatrix();
    //translate(position.x-30, position.y);
    //rotate(frameCount/100.0);
    image(Orb, position.x, position.y);
    //popMatrix();
  }
  void move(){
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
