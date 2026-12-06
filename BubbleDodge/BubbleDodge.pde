final int PLAYING = 0;
final int WIN = 1;
final int LOSE = 2;
int gameState = PLAYING;

Bubble bubble;





void setup(){
  size(400,400);
  frameRate(60);
  resetGame();
}

void draw(){
  background(15,40,80);
  if (gameState == PLAYING){
    bubble.update();
  }
  bubble.display();
}


void resetGame(){
  bubble = new Bubble(width/2, height/2 );
  gameState = PLAYING;
}
