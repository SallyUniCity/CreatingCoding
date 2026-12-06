//importing sound handling
import processing.sound.*;
SoundFile Please_Please_Please;

//creating constants
int X_AXIS = 2;
color b1, b2;
//initalising creating array
ArrayList<SabCircle> circles = new ArrayList<SabCircle>();

void setup() {
  size(1400, 1000);

  // Define background colours
  b1 = color(#050505);
  b2 = color(#FF2424);

  frameRate(100);
  //creating circle and text
  textAlign(CENTER, CENTER);
  //Format: Most Played Album, Date, Total Listening Time, Total Minutes
  circles.add(new SabCircle("Short n Sweet", "7th October", "6 Min 49 Sec"));

  circles.add(new SabCircle("Man's Best Friend", "8th October", "12 Min 50 Sec"));

  circles.add(new SabCircle("Singular Act I", "9th October", "15 Min 19 Sec"));

  circles.add(new SabCircle("Man's Best Friend", "11th October", "18 Min 26 Sec"));

  circles.add(new SabCircle("Man's Best Friend", "12th October", "25 Min 28 Sec"));

  circles.add(new SabCircle("Man's Best Friend", "13th October", "26 Min 47 Sec"));

  circles.add(new SabCircle("SNS , SAII (Tie)", "14th October", "5 Min 39 Sec"));

  circles.add(new SabCircle("Man's Best Friend", "15th October", "9 Min 06 Sec"));

  circles.add(new SabCircle("Short n' Sweet", "17th October", "42 Min 8 Sec"));

  circles.add(new SabCircle("Short n' Sweet", "18th October", "1 Hr 8 Min 46 Sec"));

  circles.add(new SabCircle("Man's Best Friend", "19th October", "37 Min 47 Sec"));

  circles.add(new SabCircle("Short n' Sweet", "21th October", "19 Min 32 Sec"));

  circles.add(new SabCircle("SAI, EICS, MBSF TIE!", "23th October", "9 Min 47 Sec"));

  circles.add(new SabCircle("Man's Best Friend", "24th October", "19 Min 13 Sec"));

  circles.add(new SabCircle("Man's Best Friend", "26th October", "34 Min 22 Sec"));

  circles.add(new SabCircle("EICS, MBSF, SNS TIE !!", "27th October", "10 Min 1 Sec"));
  
  
  // Randomise circle order
java.util.Collections.shuffle(circles);

//adding sound and playing it
 Please_Please_Please = new SoundFile(this,"Please Please Please (Instrumental).wav");
 Please_Please_Please.play();
 
 


}


void draw() {
  // Background gradient
  setGradient(0, 0, width/2, height, b1, b2, X_AXIS);
  setGradient(width/2, 0, width/2, height, b2, b1, X_AXIS);

  // Display all circles
  for (int i = 0; i < circles.size(); i++) {
    int col = i % 4;
    int row = i / 4;

    float x = 200 + col * 330;
    float y = 150 + row * 230;

    circles.get(i).display(x, y, 180);
  }
}




class SabCircle {
  String album;
  String date;
  String listeningTime;

  float currentX, currentY, currentSize;

  SabCircle(String album, String date, String listeningTime) {
    this.album = album;
    this.date = date;
    this.listeningTime = listeningTime;
  }

  void display(float x, float y, float diameter) {

    // Initialise position
    if (currentSize == 0) {
      currentX = x;
      currentY = y;
      currentSize = diameter;
    }

    // Check if mouse is hovering over circle
    boolean hovering = dist(mouseX, mouseY, x, y) < diameter / 2;

    // Target position and size
    float targetX = x;
    float targetY = y;
    float targetSize = hovering ? 200 : diameter;

    // Smooth animation
    currentX = lerp(currentX, targetX, 0.85);
    currentY = lerp(currentY, targetY, 0.85);
    currentSize = lerp(currentSize, targetSize, 0.85);

// Draw rectangle (album cover background)
rectMode(CENTER);

stroke(0);
strokeWeight(5);
fill(#B7AAAA);

rect(currentX, currentY, currentSize * 1.3, currentSize * 0.8);

// Draw circle on top
fill(255);
circle(currentX, currentY, currentSize);
    

    // Text settings
    fill(0);
    textAlign(CENTER, CENTER);

    float maxTextWidth = currentSize * 0.75;
    float fontSize = 30 * (currentSize / diameter);

    textSize(fontSize);

    while (textWidth(album) > maxTextWidth ||
           textWidth(date) > maxTextWidth ||
           textWidth(listeningTime) > maxTextWidth) {
      fontSize--;
      textSize(fontSize);
    }

    // Display text
    text(album, currentX, currentY - 23 * (currentSize / diameter));
    text(date, currentX, currentY);
    text(listeningTime, currentX, currentY + 23 * (currentSize / diameter));
  }
}
