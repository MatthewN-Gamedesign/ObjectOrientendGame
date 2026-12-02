// Declaring the player object
Player player;
// Declaring the player object
Orb orb;
// setup for an arrayList of goblins
ArrayList<Goblin> goblin;
//the varriable for the game satate, set to true automatically
boolean game = true;
//float for the score
float score = 0;
// variables for the timer
int timer;
int maxTime = 60;
int secondTime;
int minuteTime;

void setup() {
 size(400,400);
 //new player
 player = new Player();
 // new arrayList for the goblins
 goblin = new ArrayList<Goblin>();
 //new orb object
 orb = new Orb();
}

void draw() {
  // while the game state is true have the actual game play
  if (game == true) {
    // setup
    frameRate(60);
 background(255,230,137); 
 
 
 //Level
 fill(123,7,227);
 rect(0,0, 400, 100);
 rect(0,300, 400, 100);
 //displaying and moving the player and orb
 player.display();
 player.move();
 orb.display();
 orb.move();
 // setting the array so if its less then 30 add a goblin after a short delay
 if (goblin.size()<30) {
   if (frameCount % 10 == 0) {
    Goblin a = new Goblin();
    goblin.add(a);
   }
 }
 //every goblin that spawns is displayed and moves
 for ( int i = 0; i < goblin.size(); i++) {
    goblin.get(i).display();
    goblin.get(i).move();
    // if goblin touches the end it dies
    if (goblin.get(i).end()) {
      goblin.remove(i);
    }
    // when the goblin touches the player the game resets
    if (goblin.get(i).intersection(player)) {
   game = false;
 }
 // when the orb hits the goblin remove it and gain 500 score
 if (goblin.get(i).intersection(orb)) {
   goblin.remove(i);
   score = score + 500;
 }
 }
 // text to display the score and timer
 fill(255);
 textSize(30);
 text(minuteTime+ ":" + secondTime, 300, 60);
 textSize(30);
 text("Score: "+ score, 0, 60);
  } 
  //resets the game back to 0 when game state is false
  if (game == false) {
    background(123,7,227);
    goblin.clear();
    frameRate(1);
    game = true;
    score = 0;
    timer = 0;
    secondTime = 0;
    minuteTime = 0;
    player.position.x = width/2;
    player.position.y = height/2;
    orb.position.x = player.position.x;
    orb.position.y = player.position.y;
  }
  //timer, once timer hits 60 a second has passed so add one to the second time
  timer++;
  if (timer == maxTime) {
   timer = 0; 
   secondTime++;
  } 
  //when seconds is 60 add one to minute and reset seconds to 0
  if (secondTime == 60) {
   secondTime = 0;
   minuteTime++;
  }
 
}
// reset the game when a key is pressed
void keyPressed() {
  if (key == 'r') {
    game = false;
  }
}
