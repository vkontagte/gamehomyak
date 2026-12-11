class Molot {
  void display() {
    noCursor();
    
    pushMatrix();
    pushStyle();
    
    translate(mx(), my());
    rotate(radians(20));
    fill(#FFD166);
    rect(-30, -85, 240, 30);
    fill(#F77F00);
    rect(-20, -140, 50, 140, 20);
    fill(#D62828);
    rect(-20, -110, 50, 8);
    rect(-20, -40, 50, 8);
    fill(0);
    ellipse(0,0,5,5);
    
    popStyle();
    popMatrix();
  }
}
