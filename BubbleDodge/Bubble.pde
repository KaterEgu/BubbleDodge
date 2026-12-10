class Bubble {
  PVector pos; // bubles location
  PVector vel; // how fast move
  PVector acc; // movement to the mouse
  float r = 15; // bubbles radius 
  
  Bubble(float x, float y){
    pos = new PVector(x,y);
    vel =new PVector(0,0);
    acc = new PVector(0,0);
  }
  
  void update(){
    PVector mouse = new PVector(mouseX, mouseY);
    acc = PVector.sub(mouse,pos);
    acc.mult(0.02);
    vel.add(acc);
    vel.mult(.9);
    vel.limit(8);
    pos.add(vel);
    
    pos.x = constrain(pos.x,r,width-r);
    pos.y = constrain(pos.y,r, height - r);
  }
  
  void display(){ // js the look for the bubble
    stroke(255);
    strokeWeight(2);
    fill(150,215,255);
    ellipse(pos.x,pos.y,r*2,r*2);
    noStroke();
    fill(255);
    ellipse(pos.x-5, pos.y-5,8,8);
    strokeWeight(1);
  }
}
