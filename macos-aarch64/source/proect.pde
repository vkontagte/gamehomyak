//проект в виде небольшой игры, реализация механики движения обьекта, его положения на экране с помощью классов, отрисовка обьекта и
//возможность менять его отображение с помощью подклассов, которые легко можно добавить
//реализация интерфейса через метод отрисовки разных экранов при условии screen(например при нажатии кнопки переменная становится screen=1, далее
//по коду при условии if screen==1 отрисовывается новый экран
//анимация кнопок и их появление на экране реализовано через отдельную функцию
//нажатие кнопок реализуется через два параметра(выполрняется при нажатии кнопки и отжатии кнопки при условии что до этого была нажата данная кнопка)
//взаимодействие с пользователем реализуется с помощью мышки(кнопок) а также и с помощью клавиратуры(клавиш)
lan lan;
las las;
Molot molot;
Target target;   //класс target.
int screen = 0;   //состояние начального экрана
int point = 0;    //рандомное значения для лунок
int score = 0;    //кол-во очков
int gameStartTime = 0;  //начало игры(задаётся во время запуска уровня для отсчёта времени)
int gameDuration = 20000;  //время на уровень
int timeLeft = 0;     //переменная для показа оставшегося времени
//on mac width=1512, height=982

boolean gameOver = false;   //значения для вывода миниэкрана по окончанию игры
float[] holeX;   //положение лунки по горизонтали
float[] holeY;   //положение лунки по вертикали
float holeSize;   //размер лунки

//экран
final float wind_W = 1920.0;  //холст в котором мы работаем - ширина 1920
final float wind_H = 1080.0;  //холст в котором мы работаем - высота 1080
float s;                   //значение для кратности фигур и их положения(растягивание)
float offX, offY;          //значения для "срезов" по бокам
//экран

//кнопки
float[] ScaleBtn= {1,1,1}; //начальная кратность размера для нажатия кнопок-элипсов
float[] ScaleBtn2= {1,1,1,1,1,1,1,1,1,1}; //начальная кратность размера для нажатия кнопок-квадратов
int pressedBtn = -1;   //значеник для настройки кнопок(начальное)
//кнопки

int sc = 0;   //скин(будущее)
float n = 1;   //значение для уменьшения при попадании
int k = 0;    //счётчик(попал/не попал)

int pressedBtnt = 3;   //состояние кнопок времени
float[] ScaleBtnt= {1,1,1,1,1};

int sm = 0;
int sl = 0;

void setup() {
  molot = new Molot();
  las = new las();
  lan = new lan();
  fullScreen();
  smooth();
  
  s=min(width / wind_W, height / wind_H);   //выбирается минимальная кратность для вставки холста в экран по наименьшей стороне увеличения
  
  offX = (width - wind_W*s)/2;            //расчёт размера "полосок" которые находятся вне холста
  offY = (height - wind_H*s)/2;
}


void draw() {
  noStroke();
  background(0);         //начальное заоплнение "полосок" чёрным(только для главного экрана screen=0)
  smooth();
  translate(offX, offY);   //смещение координат чтобы рисовать в начале холста(левый верхний угол) не затрагивая "полоски"(если не выходить по координатам за 1920 и 1080)
  scale(s);                //растягивание предметов при растягивании холста под экран
  fill(#94E0FC);
  rect(0, 0, wind_W, wind_H);
  
  
  
  
  
  if (screen == 0) {       //начальное положение(главное меню)
  cursor();
  fill(#000000);
  textSize(90);
  text("Выберите уровень ",wind_W/12*3.6,wind_H/4);
  
  menuButton(0, wind_W/4, wind_H/2, wind_W/7, wind_H/7, #0AA8F5, "Первый уровень");    //вызов кнопки функцией, см.ниже
  menuButton(1, wind_W/4*2, wind_H/2, wind_W/7, wind_H/7, #D600F7, "Второй уровень");   //(номер кнопки(добавить значение в ScaleBtn), положение по X, положение по Y)
  menuButton(2, wind_W/4*3, wind_H/2, wind_W/7, wind_H/7, #F24060, "Третий уровень");   //так как кнопки представляют элипс 4 и 5 значения это ширина и высота соотвественно, 6 значение цвет кнопки, и далее текст у кнопки
  menuButton2(0, 1600, 960,  300, 100, #19E317, "Скины");                    //вызов кнопки-квадрата, такая же запись параметров как выше
  
  menuButtont(0, 900, 40, 70, 70, #DE7016, "10"); //кнопка ставит 10 секунд на уровень
  menuButtont(1, 1000, 40, 70, 70, #DE7016, "15");
  menuButtont(2, 1100, 40, 70, 70, #DE7016, "20");
  menuButtont(3, 1200, 40, 70, 70, #DE7016, "25");
  menuButtont(4, 1300, 40, 70, 70, #DE7016, "30");
  
  fill(#DE7016);
  ellipse(800+(pressedBtnt*100), 90, 12, 12);  //отображение нажатой кнопки снизу
  
  textSize(45);
  fill(#DE7016);
  text("Время на уровень:", 475, 50);
  
  //авторские права
  fill(#363636);
  textSize(28);
  text("v1.0", 8, 1045);
  textSize(25);
  text("2026 AU-26-05. Created by Klenin, Auhatov, Bobrikov", 8, 1070);
  //авторские права
  
  menuButton2(2, 1700, 10, 200, 80, #AF1319, "Выйти");
  
  menuButton2(5, 10, 10, 50, 55, #F7D300, "i");
  
  } 





  if (screen == 1) {     //первый уровень
    if (millis() - gameStartTime >= gameDuration) {
    gameOver = true;         //проверка на время
    }
    background(0);
    fill(#B27E85);
    rect(0,0,wind_W,wind_H);
    fill(0);
    textSize(40);
    text("Очки: " + score, wind_W/20, wind_H/10);
    textSize(50);
    text("Первый уровень",wind_W/64*25,wind_H/8);
    if (sl==0) {
      las.display();
    }
    if (sl==1) {
      lan.display();
    }
    fill(#DEFFFF);
    ellipse(wind_W/5*2, wind_H/3, wind_H/5, wind_H/5);
    ellipse(wind_W/5*3, wind_H/3, wind_H/5, wind_H/5);
    ellipse(wind_W/5*2, wind_H/5*3, wind_H/5, wind_H/5);
    ellipse(wind_W/5*3, wind_H/5*3, wind_H/5, wind_H/5);
    menuButton2(1, 1700, 10,  200, 80, #363B36, "В меню(m)");
 
    if (!gameOver) {    //игра идёт пока время не кончилось по условию см. выше
        timeLeft = max(0, (gameDuration - (millis() - gameStartTime - 1000)) / 1000);
        textSize(40);
        fill(0,0,0);
        text("Время: " + timeLeft, wind_W/20, wind_H/10 + 40);
      target.update();    
      if (!target.visible && millis() - target.showTime >= 1150) {
        point = int(random(holeX.length));
        target.moveTo(holeX[point], holeY[point]);
      }
    
      target.display();
      }
      if (screen >= 1 && screen <= 3 && gameOver) {  //окончание времени, промежуточный экран с результатом
        background(0);
        fill(255);
        rect(0,0,wind_W,wind_H);
        fill(0);
        textAlign(CENTER);
        textSize(60);
        text("Время вышло!", wind_W/2, wind_H/2);
        textSize(30);
        text("Для перезапуска нажмите - R, для возврата в меню нажмите - M", wind_W/2, wind_H/4*3);
        textSize(35);
        text("Ваш счёт: " + score, wind_W/2, wind_H/2 + 60);
        textAlign(LEFT);
      } 
      if (sm==0) {
      cursor();
    } 
    else if (sm==1) {
      molot.display();
    }
  }
  
  
  
  
  
  
  if (screen == 2) {       //второй уровень
    if (millis() - gameStartTime >= gameDuration) {
    gameOver = true;
    }
    background(0);
    fill(#53BF89);
    rect(0,0,wind_W,wind_H);
    fill(0);
    textSize(40);
    text("Очки: " + score, wind_W/20, wind_H/10);
    textSize(50);
    fill(0);
    text("Второй уровень", wind_W/64*25,wind_H/12);
    if (sl==0) {
      las.display();
    }
    if (sl==1) {
      lan.display();
    }
    fill(#DEFFFF);
    ellipse(wind_W/3, wind_H/4, wind_H/5, wind_H/5);
    ellipse(wind_W/2, wind_H/4, wind_H/5, wind_H/5);
    ellipse(wind_W/3, wind_H/4*2, wind_H/5, wind_H/5);
    ellipse(wind_W/2, wind_H/4*2, wind_H/5, wind_H/5);
    ellipse(wind_W/3, wind_H/4*3, wind_H/5, wind_H/5);
    ellipse(wind_W/2, wind_H/4*3, wind_H/5, wind_H/5);
    ellipse(wind_W/6*4, wind_H/4, wind_H/5, wind_H/5);
    ellipse(wind_W/6*4, wind_H/4*2, wind_H/5, wind_H/5);
    ellipse(wind_W/6*4, wind_H/4*3, wind_H/5, wind_H/5);
    menuButton2(1, 1700, 10,  200, 80, #363B36, "В меню(m)");
    if (!gameOver) {
        timeLeft = max(0, (gameDuration - (millis() - gameStartTime - 1000)) / 1000);
        textSize(40);
        fill(0,0,0);
        text("Время: " + timeLeft, wind_W/20, wind_H/10 + 40);
      target.update();
      if (!target.visible && millis() - target.showTime >= 1150) {
        point = int(random(holeX.length));
        target.moveTo(holeX[point], holeY[point]);
      }
    
      target.display();
    }
      if (screen >= 1 && screen <= 3 && gameOver) {   //окончание времени, промежуточный экран с результатом
        background(0);
        fill(255);
        rect(0,0,wind_W,wind_H);
        fill(0);
        textAlign(CENTER);
        textSize(60);
        text("Время вышло!", wind_W/2, wind_H/2);
        textSize(30);
        text("Для перезапуска нажмите - R, для возврата в меню нажмите - M", wind_W/2, wind_H/4*3);
        textSize(35);
        text("Ваш счёт: " + score, wind_W/2, wind_H/2 + 60);
        textAlign(LEFT);
      }
     if (sm==0) {
      cursor();
    } 
    else if (sm==1) {
      molot.display();
    }
  }






  if (screen == 3) {     //третий уровень
    if (millis() - gameStartTime >= gameDuration) {
    gameOver = true;
    }
    background(0);
    fill(#88D661);
    rect(0,0,wind_W,wind_H);
    fill(0);
    textSize(40);
    text("Очки: " + score, wind_W/20, wind_H/10);
    textSize(50);
    fill(0);
    text("Третий уровень", wind_W/64*25,wind_H/8);
    if (sl==0) {
      las.display();
    }
    if (sl==1) {
      lan.display();
    }
    fill(#DEFFFF);
    ellipse(wind_W/3, wind_H/4, wind_H/6, wind_H/6);
    ellipse(wind_W/2, wind_H/4, wind_H/6, wind_H/6);
    ellipse(wind_W/3, wind_H/4*2, wind_H/6, wind_H/6);
    ellipse(wind_W/2, wind_H/4*2, wind_H/6, wind_H/6);
    ellipse(wind_W/3, wind_H/4*3, wind_H/6, wind_H/6);
    ellipse(wind_W/2, wind_H/4*3, wind_H/6, wind_H/6);
    ellipse(wind_W/6*4, wind_H/4, wind_H/6, wind_H/6);
    ellipse(wind_W/6*4, wind_H/4*2, wind_H/6, wind_H/6);
    ellipse(wind_W/6*4, wind_H/4*3, wind_H/6, wind_H/6);
    ellipse(wind_W/6, wind_H/4*2, wind_H/6, wind_H/6);
    ellipse(wind_W/6*5, wind_H/4*2, wind_H/6, wind_H/6);
    menuButton2(1, 1700, 10,  200, 80, #363B36, "В меню(m)");
    
    if (!gameOver) {
        timeLeft = max(0, (gameDuration - (millis() - gameStartTime - 1000)) / 1000);
        textSize(40);
            fill(0,0,0);
        text("Время: " + timeLeft, wind_W/20, wind_H/10 + 40);
      target.update();
    
      if (!target.visible && millis() - target.showTime >= 1150) {
        point = int(random(holeX.length));
        target.moveTo(holeX[point], holeY[point]);
      }
    
      target.display();
    }
    if (screen >= 1 && screen <= 3 && gameOver) {     //окончание времени, промежуточный экран с результатом
      background(0);
      fill(255);
      rect(0,0,wind_W,wind_H);
      fill(0);
      textAlign(CENTER);
      textSize(60);
      text("Время вышло!", wind_W/2, wind_H/2);
      textSize(30);
      text("Для перезапуска нажмите - R, для возврата в меню нажмите - M", wind_W/2, wind_H/4*3);
      textSize(35);
      text("Ваш счёт: " + score, wind_W/2, wind_H/2 + 60);
      textAlign(LEFT);
    }
     if (sm==0) {
      cursor();
    } 
    else if (sm==1) {
      molot.display();
    }
  }
  
  
  
  
  
  
  if (screen==4) {   //скины
    cursor();
    
    menuButton2(6, 1650, 950, 250, 100, #5A5958, "В меню(m)");
    
    fill(#937191);
    rect(470, 100, 1000, 800, 65);
    
    
    textSize(45);
    fill(0);
    text("Скины на хомяка:", 780, 170);
    fill(#4C504C);
    menuButton2(0, 500, 250, 300, 100, #F0AC74, "стандартный");
    menuButton2(1, 820, 250, 300, 100, #E0242A, "новогодний");
    menuButton2(2, 1140, 250, 300, 100, #1EE837, "третий");
    
    
    textSize(45);
    fill(0);
    text("Скины на курсор:", 780, 430);
    menuButton2(3, 500, 500, 300, 100, #F0AC74, "стандартный");
    menuButton2(4, 820, 500, 300, 100, #FFD166, "молот");
    menuButton2(5, 1140, 500, 300, 100, #1EE837, "третий");
    
    
    textSize(45);
    fill(0);
    text("Скины на ландшафт:", 780, 690);
    menuButton2(7, 500, 750, 300, 100, #F0AC74, "стандартный");
    menuButton2(8, 820, 750, 300, 100, #DE1036, "новогодний");
    menuButton2(9, 1140, 750, 300, 100, #1EE837, "третий");
    
    
    ellipse(650+(sc*320), 220, 12, 12);
    ellipse(650+(sm*320), 470, 12, 12);
    ellipse(650+(sl*320), 720, 12, 12);
  }
  
  
  
  
  
  if (screen==6) {  //окно выхода
    cursor();
    fill(#A09090);
    rect(-300+(wind_W/2), -200+(wind_H/2), 600, 400, 40);
    fill(255);
    textSize(50);
    text("Вы уверены в том, что\nхотите покинуть игру?", -250+(wind_W/2), -93+(wind_H/2));
    menuButton2(3, -200+(wind_W/2), 50+(wind_H/2), 150, 100, #02ED27, "Да(y)");
    menuButton2(4, 0+(wind_W/2), 50+(wind_H/2), 150, 100, #F50213, "Нет(m)");
  }
  
  
  
  
  
  
  if (screen==7) { //окно информации
    cursor();
    String[] inf = {
      "ОБ ИГРЕ",
      "",
      "1)В данной игре вам предстоит кликать по хомяку,",
      "чтобы получать очки.",
      "",
      "2)Если не кликнуть на хомяка в течении секунды,",
      "он спрячется на полсекунды а затем появиться",
      "в новой лунке.",
      "",
      "3)Также вы можете менять отрисовку обьектов",
      "в разделе 'скины'",
      "",
      "",
      "*Данная игра была написана студентами группы АУ-26-05",
      "с целью обучения основ програмирования в рамках", 
      "дисциплины базовые информационные технологии",
    };
    fill(#98F027);
    rect(-400+(wind_W/2), -300+(wind_H/2), 800, 600, 40);
    fill(0);
    textSize(30);
    text(join(inf, "\n"), -380+(wind_W/2), -260+(wind_H/2));
    textSize(34);
    text("2026 AU-26-05", 175+(wind_W/2), -260+(wind_H/2));
    menuButton2(6, 10, 10, 200, 70, #E82F4B, "Назад(m)");
  }
}





void mouseReleased() {    //функция на отжатие кнопки


  if (pressedBtn == 10 && clickedRect(10, 10, 200, 70)) {    //кнопка выйти(m) в i(отжатие)
    screen=0;
  }
  
  
  if (pressedBtn == 5 && clickedRect(1700, 10, 200, 80)) {   //кнопка в меню(m) в уровнях(отжатие)
    screen=0;
    score=0;
    gameOver = false;
  }
  
  
  if (pressedBtn == 9 && clickedRect(10, 10, 50, 55)) {     //кнопка i в меню(отжатие)
    screen=7;
  }
  
  
  if (screen==6 && clickedRect(-200+(wind_W/2), 50+(wind_H/2), 150, 100) && pressedBtn==7) {  //кнопка Да(y) в окне выхода
    exit();
  }
  
  
  if (screen==6 && clickedRect(0+(wind_W/2), 50+(wind_H/2), 150, 100) && pressedBtn==8) {      //кнопка Нет(m) в окне выхода
    screen=0;
  }
  
  
  if (screen == 0) {
    if (pressedBtn == 1 && clickedEllipse(wind_W/4, wind_H/2, wind_W/7, wind_H/7)) {   //отжатие кнопки первый уровень
      screen = 1;
      
      point = int(random(4));
      
      holeX = new float[] {
        wind_W/5*2, wind_W/5*3,
        wind_W/5*2, wind_W/5*3
      };
      
      holeY = new float[] {
        wind_H/3, wind_H/3,
        wind_H/5*3, wind_H/5*3
      };

      holeSize = wind_H/5;
      
      target = new Target(holeX[point], holeY[point], holeSize);
    }

    else if (pressedBtn == 2 && clickedEllipse(wind_W/2, wind_H/2, wind_W/7, wind_H/7)) {   //отжатие кнопки второй уровень
      screen = 2;
      
      point = int(random(9));

      holeX = new float[] {
        wind_W/3, wind_W/2,
        wind_W/3, wind_W/2,
        wind_W/3, wind_W/2,
        wind_W/6*4, wind_W/6*4, wind_W/6*4
      };

      holeY = new float[] {
        wind_H/4, wind_H/4,
        wind_H/2, wind_H/2,
        wind_H/4*3, wind_H/4*3,
        wind_H/4, wind_H/2, wind_H/4*3
      };

      holeSize = wind_H/5;
      
      target = new Target(holeX[point], holeY[point], holeSize);
    }

    else if (pressedBtn == 3 && clickedEllipse(wind_W/4*3, wind_H/2, wind_W/7, wind_H/7)) {    //отжатие кнопки третий уровень
      screen = 3;
      
      point = int(random(11));

      holeX = new float[] {
        wind_W/3, wind_W/2,
        wind_W/3, wind_W/2,
        wind_W/3, wind_W/2,
        wind_W/6*4, wind_W/6*4, wind_W/6*4,
        wind_W/6, wind_W/6*5
      };

      holeY = new float[] {
        wind_H/4, wind_H/4,
        wind_H/2, wind_H/2,
        wind_H/4*3, wind_H/4*3,
        wind_H/4, wind_H/2, wind_H/4*3,
        wind_H/2, wind_H/2
      };

      holeSize = wind_H/6;
      
      target = new Target(holeX[point], holeY[point], holeSize);
    }
    
    
    else if (pressedBtn == 4 && clickedRect(1600, 960, 300, 100)) {       //отжатие кнопки скины
      screen = 4;
    }
    
    
    else if(pressedBtn == 6 && clickedRect(1700, 10, 200, 80)) {      //отжатие кнопки Выход
      screen = 6;
    }
    
    
    if (sc==1 && 1<=screen && screen<=3) {      //смена скина по условию с
        target.setSkin(new Skin_ng_kr());
    }
    
    if (sc==0 && 1<=screen && screen<=3) {      //смена скина по условию с
        target.setSkin(new Skin_st_kr());
    }
    
    
    if (screen >= 1 && screen <= 3) {    //начало игры
    gameStartTime = millis();
    gameOver = false;
    score = 0;
    }
    pressedBtn = -1;
    
    
    if (clickedEllipse(900, 40, 70, 70) && pressedBtnt == 1) {
      gameDuration = 10000;
    }

    
    if (clickedEllipse(1000, 40, 70, 70) && pressedBtnt == 2) {
      gameDuration = 15000;
    }
    
    if (clickedEllipse(1100, 40, 70, 70) && pressedBtnt == 3) {
      gameDuration = 20000;
    }
    
    
    if (clickedEllipse(1200, 40, 70, 70) && pressedBtnt == 4) {
      gameDuration = 25000;
    }
    
    
    if (clickedEllipse(1300, 40, 70, 70) && pressedBtnt == 5) {
      gameDuration = 30000;
    }
  }
    
    if (clickedRect(500, 250, 300, 100) && screen==4 && pressedBtn==11){
      sc=0;
    }
    
    
    if (clickedRect(820, 250, 300, 100) && screen==4 && pressedBtn==12){
      sc=1;
    }
    
    
    if (clickedRect(500, 500, 300, 100) && screen==4 && pressedBtn==13) {
      sm=0;
    }
    
    
    if (clickedRect(820, 500, 300, 100) && screen==4 && pressedBtn==14) {
      sm=1;
    }
    
    
    if (clickedRect(1650, 950, 250, 100) && screen==4 && pressedBtn==15) {
      screen=0;
    }
    
    
    if (clickedRect(500, 750, 300, 100) && screen==4 && pressedBtn==16) {
      sl=0;
    }
    
    
    if (clickedRect(830, 750, 300, 100) && screen==4 && pressedBtn==17) {
      sl=1;
    }
}




void mousePressed() {    //нажатие кнопки

  if (screen == 0) {   //все кнопки в блоке находятся в меню

  if (clickedRect(10, 10, 50, 55)) pressedBtn=9;    //нажатие кнопки i
  
  
  if (clickedEllipse(wind_W/4, wind_H/2, wind_W/7, wind_H/7)) pressedBtn = 1;    //нажатие кнопки первый уровень
  
  
  else if (clickedEllipse(wind_W/2, wind_H/2, wind_W/7, wind_H/7)) pressedBtn = 2;   //нажатие кнопки второй уровень
  
  
  else if (clickedEllipse(wind_W/4*3, wind_H/2, wind_W/7, wind_H/7)) pressedBtn = 3;   //нажатие кнопки третий уровень
  
  
  else if (clickedRect(1600, 960, 300, 100)) pressedBtn=4;    ////нажатие кнопки магазин
  
  
  else if (clickedRect(1700, 10, 200, 80)) pressedBtn=6;     //нажатие кнопки выход
  
  
  if (clickedEllipse(900, 40, 70, 70)) pressedBtnt = 1;
  
  
  if (clickedEllipse(1000, 40, 70, 70)) pressedBtnt = 2;
  
  
  if (clickedEllipse(1100, 40, 70, 70)) pressedBtnt = 3;
  
  
  if (clickedEllipse(1200, 40, 70, 70)) pressedBtnt = 4;
  
  
  if (clickedEllipse(1300, 40, 70, 70)) pressedBtnt = 5;
  }
  
  if (clickedRect(1700, 10,  200, 80) && screen<=3 && screen>=1) pressedBtn=5;  //нажатие кнопки в меню(m) в уровнях
  
  
  if (screen==6) {       //окно выхода
    
  if (clickedRect(-200+(wind_W/2), 50+(wind_H/2), 150, 100)) pressedBtn=7; //нажатие кнопки да(y)
  
  if (clickedRect(0+(wind_W/2), 50+(wind_H/2), 150, 100)) pressedBtn=8;   //нажатие кнопки нет(m)
  }
  
  if (clickedRect(500, 250, 300, 100) && screen==4) pressedBtn=11;
  
  if (clickedRect(820, 250, 300, 100) && screen==4) pressedBtn=12;  
  
  if (clickedRect(500, 500, 300, 100) && screen==4) pressedBtn=13;
  
  if (clickedRect(820, 500, 300, 100) && screen==4) pressedBtn=14; 
  
  if (clickedRect(1650, 950, 250, 100) && screen==4) pressedBtn=15;
  
  if (clickedRect(500, 750, 300, 100) && screen==4) pressedBtn=16;
  
  if (clickedRect(830, 750, 300, 100) && screen==4) pressedBtn=17;
  
  if (clickedRect(10, 10, 200, 70) && screen==7) pressedBtn=10;    //нажатие кнопки назад(m) в i
  
  
   if (screen<=3 && screen>=1) {          //механика клика по хомяку
    if (!gameOver && target.visible) {
      if (clickedEllipse(target.x, target.y, target.size, target.size)) {
        score++;  //увеличение счёта
        k=1;   //попадание зафиксировано
      }
    }
  }
}


void keyPressed() {     //нажатие кнопок клавиатуры


  if (key == 'r' || key == 'R' || key=='к' || key=='К') {   //клавиша для перезапуска уровня в промежуточном окне при окончании уровня
    
    if (screen >= 1 && screen <= 3 && gameOver) {
      
      gameStartTime = millis();
      gameOver = false;
      score = 0;
      
      point = int(random(holeX.length));
      target.moveTo(holeX[point], holeY[point]);   
    }
  }
  
  
 if (key == 'm' || key == 'M' || key=='ь' || key=='Ь'){    //возврат в меню внезависимости от окна
   
    screen = 0;
    score = 0;
    gameOver = false;
    }
    
    
 if (screen==6) {
   if (key == 'y' || key == 'Y' || key == 'н' || key == 'Н') {  //подтверждение выхода в окне выхода
     exit();
   }
 }
  }
 
 
 
 //расчёт положения мышки в холсте(с начала холста без учета "полосок")
float mx() { return (mouseX - offX) / s; }   //по x
float my() { return (mouseY - offY) / s; }   //по y



boolean clickedEllipse(float x, float y, float w, float h) {   //функция нахождения мышки в элипсе(координата x, координата y, ширина, высота
  return sq((mx()-x)/(w/2)) + sq((my()-y)/(h/2)) <= 1; 
}



boolean clickedRect(float x, float y, float w, float h) {     //функция нахождения мышки в квадрате(x,y,ширина,высота)
  return x<=mx() && mx()<=x+w && y<=my() && my()<=y+h; 
}



void menuButton(int i, float x, float y, float w, float h, color c, String label) {   //функция для кнопки-эллипса, см. в начале
  
  boolean hover = clickedEllipse(x, y, w, h);   //мышка над элипсом?      
  
  float m = 1.0;
  if (hover) {   
    if (mousePressed) {
      m=0.92;   //мышка над элипсом и нажата
    } else {
      m=1.5;   //мышка над элипсом но не нажата
    }
  }
  
  ScaleBtn[i] = lerp(ScaleBtn[i], m, 0.4);  //анимация уменьшения, увеличения
  
  pushMatrix();
  
  translate(x,y);
  scale(ScaleBtn[i]);  //растягивание кнопки с помощью lerp(см.выше)
  fill(c);             //цвет кнопки
  ellipse(0, 0, w, h);    //отрисовка кнопки(центр в заданных координатах)
  fill(0);
  textAlign(CENTER);      //текст под кнопкой
  textSize(40);
  text(label, 0, 135);
  textAlign(LEFT);
  
  popMatrix();
  
}

void menuButton2(int i, float x, float y, float w, float h, color c, String label) {  //функция кнопки-квадрата
  
  boolean hover = clickedRect(x, y, w, h);   //мышка над квадратом?
  
  float m1 = 1.0;
  if (hover) {
    if (mousePressed) {
      m1=0.92;           //уменьшение при нажатии
    } else {
      m1=1.1;           //увеличение при наведении
    }
  }
  
  ScaleBtn2[i] = lerp(ScaleBtn2[i], m1, 0.4); //команда для анимации
  
  pushMatrix();
  
  translate(x+(w/2),y+(h/2));        //отрисовка кнопки(координаты левый верхний конец, отрисовка через центр кнопки)
  scale(ScaleBtn2[i]);        //растягивание с помощью изменения lerp
  fill(c);
  rect((-w/2), (-h/2), w, h, 10);
  fill(0);
  textAlign(CENTER);     //текст в середине кнопки
  textSize(40);
  text(label, 0, 10);
  textAlign(LEFT);
  
  popMatrix();
  
}

void menuButtont(int i, float x, float y, float w, float h, color c, String label) {   //функция для кнопки-эллипса, см. в начале
  
  boolean hover = clickedEllipse(x, y, w, h);   //мышка над элипсом?      
  
  float m = 1.0;
  if (hover) {   
    if (mousePressed) {
      m=0.92;   //мышка над элипсом и нажата
    } else {
      m=1.15;   //мышка над элипсом но не нажата
    }
  }
  
  ScaleBtnt[i] = lerp(ScaleBtnt[i], m, 0.4);  //анимация уменьшения, увеличения
  
  pushMatrix();
  
  translate(x,y);
  scale(ScaleBtnt[i]);  //растягивание кнопки с помощью lerp(см.выше)
  fill(c);             //цвет кнопки
  ellipse(0, 0, w, h);    //отрисовка кнопки(центр в заданных координатах)
  fill(0);
  textAlign(CENTER);      //текст в кнопке
  textSize(35);
  text(label, 0, 10);
  textAlign(LEFT);
  
  popMatrix();
  
}
