class Skin_st_kr implements Skin {
  void display() {
  // Ушки
    fill(#C58B65);
    ellipse(-25, -30, 30, 35);
    ellipse(25, -30, 30, 35);

    fill(#F5B6A0);
    ellipse(-25, -30, 16, 20);
    ellipse(25, -30, 16, 20);

    // Тело
    fill(#D9A477);
    ellipse(0, 10, 85, 75);

    // Щёчки
    fill(#FFF0D5);
    ellipse(-23, 12, 30, 35);
    ellipse(23, 12, 30, 35);

    // Глазки
    fill(0);
    ellipse(-13, -12, 7, 7);
    ellipse(13, -12, 7, 7);

    // Носик
    fill(#E87985);
    ellipse(0, 3, 9, 7);

    // Лапки
    fill(#F5B6A0);
    ellipse(-22, 43, 20, 10);
    ellipse(22, 43, 20, 10);
  }
}
