Player player;
Orb orb;
ArrayList<Goblin> goblin;
//float speedX;
//float speedY;\
boolean game = true;
//float timeM;
//float timeS;
float score = 0;
int timer;
int maxTime = 60;
int secondTime;
int minuteTime;

void setup() {
 size(400,400);
 player = new Player();
 goblin = new ArrayList<Goblin>();
 orb = new Orb();
}

void draw() {
  if (game == true) {
   //timeM = millis()/60000;
    //timeS = millis()/1000;
    
    frameRate(60);
 background(255,230,137); 
 
 
 //Level
 fill(123,7,227);
 rect(0,0, 400, 100);
 rect(0,300, 400, 100);
 player.display();
 player.move();
 orb.display();
 orb.move();
 if (goblin.size()<30) {
   if (frameCount % 10 == 0) {
    Goblin a = new Goblin();
    goblin.add(a);
   }
 }
 for ( int i = 0; i < goblin.size(); i++) {
    goblin.get(i).display();
    goblin.get(i).move();
    if (goblin.get(i).end()) {
      goblin.remove(i);
    }
    if (goblin.get(i).intersection(player)) {
   game = false;
 }
 if (goblin.get(i).intersection(orb)) {
   goblin.remove(i);
   score = score + 500;
 }
 }
 fill(255);
 textSize(30);
 text(minuteTime+ ":" + secondTime, 300, 60);
 textSize(30);
 text("Score: "+ score, 0, 60);
  } 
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
  timer++;
  if (timer == maxTime) {
   timer = 0; 
   secondTime++;
  } 
  if (secondTime == 60) {
   secondTime = 0;
   minuteTime++;
  }
 
}

void keyPressed() {
  if (key == 'r') {
    game = false;
  }
}
