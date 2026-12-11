class Target {
  float x;
  float y;
  float size;

  boolean visible;
  int showTime;
  
  Skin sk;

  Target(float x, float y, float size) {
    this.x = x;
    this.y = y;
    this.size = size;

    visible = true;
    showTime = millis();
    
    sk = new Skin_st_kr();
  }
  
  void setSkin(Skin newSkin) {
    sk = newSkin;
  }
  void moveTo(float newX, float newY) {
  n=1;
  x = newX;
  y = newY;
  visible = true;
  showTime = millis();
}

  void update() {
    if (k==1) {
      n = lerp(n, 0.4, 0.35);
      if (n <= 0.5) {
        visible = false;
        k=0;
        point = int(random(holeX.length));
        target.moveTo(holeX[point], holeY[point]);
      }
    }
    else if (visible && millis() - showTime >= 1000) {
      visible = false;
    }
  }

  void display() {
  if (visible) {
    pushMatrix();
    translate(x, y);
    scale((size / 100)*n);

    noStroke(); 
    
    if (sk != null) {
        sk.display();
      }

    
    popMatrix();
  }
}
    }
