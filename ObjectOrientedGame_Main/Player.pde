// setup the player class and variables
class Player {
 PImage Guy;
 PVector position;
 PVector velocity;
 float tempSpeedX;
 float tempSpeedY;
  // set PVctor and the object itself
  Player() {
    position = new PVector(width/2,height/2);
    velocity = new PVector(tempSpeedX, tempSpeedY);
  }
  
  void display() {
    //dsiplay the player
    imageMode(CENTER);
    Guy = loadImage("Guy1.png");
    image(Guy, position.x, position.y);
  }
  
  void move(){
    // each key pressed moves the player in that direction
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
  colision();

 }
 // if the player position is the blocks then stop them
 void colision() {
   if(position.x == 400){
     velocity.x = 0;
     velocity.x = -1;
    }
  if(position.x == 0){
     velocity.x = 0;
     velocity.x = 1;
    }
  if(position.y == 100){
     velocity.y = 0;
     velocity.y = 1;
    }
   if(position.y == 300){
     velocity.y = 0;
     velocity.y = -1;
    }
 }

  }
