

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
    }
  }
  // 5 points per second until 300 total score. 
  if (score < 300){
    score += 5.0 / 60.0;
  }
}

void resetGame(){ // game reset
  bubble = new Bubble(width/2, height/2 );
  obstacles = new ArrayList<Obstacle>();
  score = 0;
  spawnTimer = 0;
  gameState = PLAYING;
}
