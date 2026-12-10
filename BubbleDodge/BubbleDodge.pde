// THis is bubble dodge, your goal is to avoid the flying obstacles and reeach
// a certain score without dying. 
// use ur mouse to control the bubble
// survive a minute
// I should mention that this game is hard Prof, while I don't doubt ur skills I was only
// able to beat it twice. If u want to make it easier just ctrl f and search "CHANGE ME", i've marked
//where to change to make it easier.
// By easier I also mean just shortening the win condition from 1 minute to 30 seconds survived. 
final int PLAYING = 0;
final int WIN = 1;
final int LOSE = 2;
int gameState = PLAYING;

Bubble bubble;
ArrayList<Obstacle> obstacles; // obstacles on screen
float score = 0; // spawn rate goes up as score goes up
int spawnTimer = 0; // frames since last obstacles appearance






void setup(){
  size(400,400);
  frameRate(60);
  resetGame();
}

void draw(){
  background(15,40,80);
  if (gameState == PLAYING){
    updateGame();
  }
  for (int i = 0; i < obstacles.size(); i++){
    obstacles.get(i).display();
  }
  bubble.display();
  drawScoreMeter();
  
  if (gameState == LOSE){
    drawLoseScreen();
  } else if (gameState == WIN){
    drawWinScreen();
}
}
void updateGame(){
  bubble.update();
  
 
 float spawnDelay = map(score,0,300,60,20); // obstacle spawn delay going down as the score goes up
 
  spawnTimer++;
  if (spawnTimer >= spawnDelay ){
    obstacles.add(new Obstacle(int(random(5))));
    spawnTimer = 0;
  }
  
  for (int i = obstacles.size() - 1; i >=0; i--){
    Obstacle o = obstacles.get(i);
    o.update(bubble.pos);
    if (o.isDead()){
      obstacles.remove(i);
    } else if (bubble.pos.dist(o.pos)<bubble.r + o.r){
      gameState = LOSE; // pop bubble
  }
  }
  // 5 points per second until 300 total score. 
  if (score < 300){ // CHANGE ME   just change 300 to 150
    score += 5.0 / 60.0;
    if (score >= 300){ // CHANGE ME   also change this to 150
      gameState = WIN;
    }
  }
}


void drawScoreMeter(){
  noFill();
  stroke(255);
  strokeWeight(1);
  rect(10,10,120,14);
  noStroke();
  fill(255,210,60);
  rect(10,10,map(score,0,300,0,120),14); // CHANGE ME   also just change the 300 to 150, this is just so the score meter amatches up
  fill(255);
  text(int(score),140, 23);
}

void drawLoseScreen(){ // win and lose screens
  noStroke();
  fill(200,40,40,150);
  rect(0,0,width,height);
  stroke(255);
  strokeWeight(12);
  line(150,110,250,210);
  line(250,110,150,210);
  drawPlayIcon();
}

void drawWinScreen(){
  noStroke();
  fill(40,170,90,150);
  rect(0,0,width,height);
  stroke(255);
  strokeWeight(12);
  line(150,160,185,195);
  line(185,195,255,115);
  drawPlayIcon();
}

void drawPlayIcon(){
  noStroke();
  fill(255);
  triangle(180,255,180,305,225,280);
  strokeWeight(1);
}

void resetGame(){ // game reset
  bubble = new Bubble(width/2, height/2 );
  obstacles = new ArrayList<Obstacle>();
  score = 0;
  spawnTimer = 0;
  gameState = PLAYING;
}

void mousePressed(){ // click to continue if u die
  if (gameState !=PLAYING) {
    resetGame();
  }
}
