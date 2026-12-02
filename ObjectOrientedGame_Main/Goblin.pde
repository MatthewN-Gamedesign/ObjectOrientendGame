// setup the goblin class and variables
class Goblin {
 PImage Goblin;
 PVector position;
 PVector velocity;
 
 float size;
  Goblin(){
     // set PVctor and the object itself and size
    position = new PVector (0, random(100,300));
    
    velocity = new PVector(random(1,1.5),0);
    
    size = 15;
  }
  void display() {
    //displays the goblin
    imageMode(CENTER);
    Goblin = loadImage("Goblins1.png");
    image(Goblin, position.x, position.y);
  }
  
  void move(){
    // goblin moves right
    position.add(velocity);
    
  }
  // check if the goblin intersects with the player
  boolean intersection(Player b) {
   
   float distance = dist(position.x, position.y, b.position.x, b.position.y);
   
   if (distance < size) {
    return true;
   } else {
     return false;
   }
 }
  // check if the goblin intersects with the orb
  boolean intersection(Orb b) {
   
   float distance = dist(position.x, position.y, b.position.x + b.spin.x, b.position.y + b.spin.y);
   
   if (distance < size) {
    return true;
   } else {
     return false;
   }
 }
 
 //if the goblin is at the end stop them so they can be deleted
 boolean end() {
   if (position.x > 400) {
     velocity.x =  0;
     return true;
   } else {
    return false; 
   }
 }
}
