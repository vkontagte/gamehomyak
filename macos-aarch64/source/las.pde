class las {
  void display() {
    if (screen==1) {
      pushStyle();
      
      fill(#158E06);
      stroke(#C6C126);
      strokeWeight(8);
      rect(630, 240, 650, 530, 40);
      
      popStyle();
    }
    if (screen==2) {
      pushStyle();
      
      fill(#158E06);
      stroke(#C6C126);
      strokeWeight(8);
      rect(510, 140, 900, 800, 40);
      
      popStyle();
    }
    if (screen==3) {
      pushStyle();
      
      fill(#158E06);
      stroke(#C6C126);
      strokeWeight(8);
      rect(200, 165, 1520, 750, 40);
      
      popStyle();
    }
  }
}
