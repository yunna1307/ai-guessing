int secretNumber;
int playerGuess = 50;
int score = 100;
int tries = 0;
int highScore = 0;
boolean gameOver = false;

color aiColor = color(80,150,255);
boolean happyAI = false;
float mouthSmile = 0;
String aiSpeech = "I'm thinking of a number 1–100...";
int gameState = 0; // 0=start, 1=play, 2=result

float btnH = 50;

// ---------------- SETUP ----------------
void setup() {
  size(700, 520);
  textAlign(CENTER, CENTER);
  textSize(28);
  resetGame();
}

// ---------------- DRAW ----------------
void draw() {
  background(30,50,80);
  fill(255);

  if (gameState == 0) {
    text("AI Guessing Numbers", width/2, 130);
    drawAIface(width/2, 250);
    drawButton(width/2, 400, "Start", 160, 55);
  } 
  else if (gameState == 1) {
    drawAIface(width/2, 200);
    text("Tries: " + tries + "    Score: " + score, width/2, 70);
    text(aiSpeech, width/2, 120);
    text("Your Guess: " + playerGuess, width/2, 340);

    // ---- Layout ----
    float margin = 60;
    float totalButtonArea = width - 2 * margin;
    float spacing = 20;
    int buttonCount = 4;
    float totalSpacing = spacing * (buttonCount - 1);
    float adjustedBtnW = (totalButtonArea - totalSpacing) / buttonCount;
    float y = 440; 
    drawButton(width / 2, 300, "Submit", 180, 55);

    // Number control buttons (-10, -1, +1, +10)
    float startX = margin + adjustedBtnW / 2;
    String[] labels = {"-10", "-1", "+1", "+10"};
    for (int i = 0; i < 4; i++) {
      drawButton(startX + i * (adjustedBtnW + spacing), y, labels[i], adjustedBtnW, btnH);
    }
  } 
  else if (gameState == 2) {
    background(40,80,40);
    drawAIface(width/2, 220);
    text("You got it in " + tries + " tries!", width/2, 120);
    text("Score: " + score, width/2, 160);
    text("High Score: " + highScore, width/2, 200);
    drawButton(width/2, 330, "Play Again", 180, 55);
  }

  // color transition
  aiColor = lerpColor(aiColor, color(80,150,255), 0.05);
}

// ---------------- INPUT ----------------
void mousePressed() {
  if (gameState == 0 && overButton(width/2, 400, 160, 55)) {
    resetGame();
    gameState = 1;
  } 
  else if (gameState == 1) {
    float margin = 60;
    float totalButtonArea = width - 2 * margin;
    float spacing = 20;
    int buttonCount = 4;
    float totalSpacing = spacing * (buttonCount - 1);
    float adjustedBtnW = (totalButtonArea - totalSpacing) / buttonCount;
    float y = 440;
    float startX = margin + adjustedBtnW / 2;

    // Submit
    if (overButton(width/2, 300, 180, 55)) {
      checkGuess();
      return;
    }

    // Guess buttons
    for (int i = 0; i < 4; i++) {
      float bx = startX + i * (adjustedBtnW + spacing);
      if (overButton(bx, y, adjustedBtnW, btnH)) {
        if (i == 0) playerGuess = max(1, playerGuess - 10);
        else if (i == 1) playerGuess = max(1, playerGuess - 1);
        else if (i == 2) playerGuess = min(100, playerGuess + 1);
        else if (i == 3) playerGuess = min(100, playerGuess + 10);
      }
    }
  } 
  else if (gameState == 2 && overButton(width/2, 330, 180, 55)) {
    resetGame();
    gameState = 1;
  }
}

// --------------------------------
void resetGame() {
  secretNumber = int(random(1, 101));
  playerGuess = 50;
  score = 100;
  tries = 0;
  happyAI = false;
  aiSpeech = "I'm thinking of a number 1–100...";
  gameOver = false;
}

void checkGuess() {
  tries++;
  score = max(0, score - 5);

  if (playerGuess == secretNumber) {
    aiColor = color(0,255,0);
    happyAI = true;
    aiSpeech = "Correct! You found my number!";
    gameOver = true;
    if (score > highScore) highScore = score;
    gameState = 2;
  } 
  else if (playerGuess < secretNumber) {
    aiColor = color(0,255,0);
    happyAI = false;
    aiSpeech = "Too low! Try a higher number.";
  } 
  else {
    aiColor = color(255,0,0);
    happyAI = false;
    aiSpeech = "Too high! Try lower.";
  }
}

// --------------------------------
void drawButton(float x, float y, String label, float w, float h) {
  rectMode(CENTER);
  if (overButton(x, y, w, h)) fill(255, 230, 180);
  else fill(230);
  noStroke();
  rect(x, y, w, h, 10);
  fill(0);
  textSize(20);
  text(label, x, y);
}

boolean overButton(float x, float y, float w, float h) {
  return mouseX > x - w/2 && mouseX < x + w/2 &&
         mouseY > y - h/2 && mouseY < y + h/2;
}

// ---------------- FACE ----------------
void drawAIface(float x, float y) {
  noStroke();
  fill(red(aiColor), green(aiColor), blue(aiColor), 80);
  ellipse(x, y, 200 + sin(frameCount * 0.05) * 10, 200 + sin(frameCount * 0.05) * 10);

  fill(aiColor);
  ellipse(x, y, 160, 160);

  float blink = abs(sin(frameCount * 0.15));
  fill(255);
  ellipse(x - 35, y - 25, 20, 20 * blink);
  ellipse(x + 35, y - 25, 20, 20 * blink);

  stroke(255);
  strokeWeight(4);
  if (happyAI) {
    mouthSmile = lerp(mouthSmile, 12, 0.1);
    noFill();
    arc(x, y + 20, 60, 30 + mouthSmile, 0, PI);
  } else {
    mouthSmile = lerp(mouthSmile, 0, 0.2);
    line(x - 30, y + 25, x + 30, y + 25);
  }
}
