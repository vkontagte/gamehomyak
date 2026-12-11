class Skin_ng_kr implements Skin {
  void display() {
  // Ушки
    fill(#C58B65);
    ellipse(-30, -30, 28, 32);
    ellipse(30, -30, 28, 32);

    fill(#F5B6A0);
    ellipse(-30, -30, 15, 18);
    ellipse(30, -30, 15, 18);

    // Тело
    fill(#D9A477);
    ellipse(0, 10, 85, 75);

    // белая борода
    fill(255);
    ellipse(-17, 14, 34, 30);
    ellipse(17, 14, 34, 30);
    ellipse(0, 24, 42, 30);

    // Глазки
    fill(0);
    ellipse(-13, -10, 7, 7);
    ellipse(13, -10, 7, 7);

    // Красный румяный носик
    fill(#E63946);
    ellipse(0, 2, 10, 8);

    //НОВОГОДНИЙ КОЛПАК
    fill(#D62828);
    triangle(-28, -24, 28, -24, 16, -64);

    // Белый помпон
    fill(255);
    ellipse(18, -64, 15, 15);

    // Белая опушка на лбу (чуть приподнята над глазами)
    rectMode(CENTER);
    rect(0, -24, 62, 12, 8);
    rectMode(CORNER);

    // Лапки
    fill(#D62828);
    ellipse(-22, 43, 21, 11);
    ellipse(22, 43, 21, 11);
  }

}
