//Screen size will be 800 by 600
//6 rows, 7 columns
Layout waterloo = new Layout(6, 7);

void setup() {
  size(800, 600);
  background(0, 255, 0);
}

void draw() {
  waterloo.drawGrid();
}
