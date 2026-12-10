// 0-4 are the different types of obstacles, there are 5 in total. 0 is the ndeele, 1 is the spike ball,
// 2 is the fly, 3 is the bouncing ball, 4 is the seeker aka as anything but 0123

class Obstacle {
  int type; // for what obstacle of the 5 it is
  PVector pos;
  PVector vel;
  PVector acc;
  float r; // hit detection radius
  float startY;
  int age = 0; // how long the obstacle has been up
  int bounces = 0; // for the bouncing ball
  int maxLife =300; // 300 is 5s for the seekers life span
  
  Obstacle(int t){ // constructor
    type = t;
    pos = new PVector(0,0);
    vel = new PVector(0,0);
    acc = new PVector(0,0);
    
    if (type == 0){ // needles left or right path
      r = 8;
      pos.y = random(30,height-30);
      if (random(1)<0.5){
        pos.x= -20;
        vel.x= 4;
      } else {
        pos.x =width + 20;
        vel.x=-4;
      }
    } else if (type == 1){ // spike ball that falls from the top of the svreen
      r = 14;
      pos.set(random(20,width - 20),-20);
      vel.set(0,1);
      acc.set(0,0.08);
    } else if (type == 2){ // the fly that flies in a wave
      r = 8;
      startY = random (60, height -60);
      pos.y = startY;
      if (random(1)<0.5){
        pos.x=-20;
        vel.x=2.5;
      } else { 
        pos.x=width +20;
        vel.x = -2.5;
      }
    } else if (type == 3){ // bouncy ball
      r =15;
      pos = edgePoint(r);
      PVector aim = new PVector(random(100,300), random(100,300));
      vel = PVector.sub(aim, pos);
      vel.setMag(3);
    } else { // seeker that follows player
      r = 11;
      pos = edgePoint(20);
    }
  }
  
  PVector edgePoint(float margin){ // gives a point outside the canvas, top, bottom, left, right for spawning
    int side = int(random(4));
    if (side == 0){
      return new PVector(random(width),-margin);
    } else if (side ==1 ){
      return new PVector(random(width), -margin);
    } else if (side == 2){
      return new PVector(-margin, random(height));
    } else {
      return new PVector(width+margin, random(height));
    }
  }
  
  void update(PVector target){ // moves the seeker to the players position
    age++;
    if (type == 0){
      pos.add(vel);
    } else if (type == 1){
      vel.add(acc);
      pos.add(vel);
    } else if (type == 2){
      pos.x += vel.x;
      pos.y = startY+35*sin(age*0.12);
    } else if (type ==3){
      pos.add(vel);
      if (pos.x<r&& vel.x<0){
        vel.x*= -1;
        bounces++;
      }
      if (pos.x>width-r&& vel.x> 0){
        vel.x *= -1;
        bounces++;
      }
      if (pos.y<r&& vel.y<0){
        vel.y*= -1;
        bounces++;
      }
      if (pos.y> height - r && vel.y>0){
        vel.y*= -1;
        bounces++;
      }
    } else {
      acc = PVector.sub(target,pos);
      acc.setMag(0.05);
      vel.add(acc);
      vel.limit(2);
      pos.add(vel);
    }
  }
  
  boolean isDead(){ // when the obstacle should be removed
    if (type == 3) {
      return bounces >= 5;
    } else if (type == 4){
      return age >= maxLife;
    } else{
      return pos.x < -40 || pos.x> width+40|| pos.y < -40 || pos.y >height+40;
    }
  }
  
  void display(){ // the looks for the obstacles
    if (type == 0){ // needle
      noStroke();
      fill(220,220,230);
      if (vel.x<0){
        triangle(pos.x - 16,pos.y, pos.x+16, pos.y -4, pos.x+16, pos.y+4);
      } else{
        triangle(pos.x+16, pos.y,pos.x-16,pos.y-4,pos.x -16, pos.y+4);
      }
    } else if (type == 1){ // spikey ball
      stroke(210,60,60);
      strokeWeight(3);
      line(pos.x,pos.y -17, pos.x,pos.y+17);
      line(pos.x-17, pos.y, pos.x +17,pos.y);
      noStroke();
      fill(210,60,60);
      ellipse(pos.x,pos.y,26,26);
    } else if (type == 2){ // fly
      noStroke();
      fill(255,255,255,170);
      ellipse(pos.x-4, pos.y-7,10,7);
      ellipse(pos.x+4,pos.y - 7, 10,7);
      fill(255,235,120);
      ellipse(pos.x,pos.y, 12,12);
    } else if (type == 3){ // bouncy ball
      noStroke();
      fill(255,150,40);
      ellipse(pos.x,pos.y,30,30);
    } else { //  seeker
      noStroke();
      fill(170,80,200);
      ellipse(pos.x,pos.y, 22,22);
      fill(255);
      ellipse(pos.x-4, pos.y -3,6,6);
      ellipse(pos.x+4, pos.y - 3,6,6);
    }
    strokeWeight(1);
  }
}
      
  
