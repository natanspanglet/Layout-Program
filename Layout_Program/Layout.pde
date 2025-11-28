class Layout {
  //Fields
  //In the final program, numRows and numCols will be passed into the new Layout object
  //from the GUI sliders
  int numRows;
  int numCols;
  float leftBound;
  float rightBound;
  float upBound;
  float lowBound;
  float cellWidth;
  float cellHeight;
  int[][] layoutData;
  //vertCoords = coordinates of vertical lines
  //horzCoords = coordinates of horizontal lines
  float[] vertCoords;
  float[] horzCoords;
  
  //Constructor
  Layout(int r, int c) {
    //Initialize values for coordinates of the bounds of the design rectangle and dimensions of individual cells
    this.numRows = r;
    this.numCols = c;
    this.leftBound = 100;
    this.rightBound = 700;
    this.upBound = 50;
    this.lowBound = 400;
    this.cellWidth = (this.rightBound - this.leftBound) / this.numCols;
    this.cellHeight = (this.lowBound - this.upBound) / this.numRows;
    
    //Initialize coordinates for individual cells (in effect)
    this.horzCoords = new float[this.numRows + 1];
    this.vertCoords = new float[this.numCols + 1];
    this.horzCoords[0] = this.upBound;
    for(int h = 1; h < this.numRows + 1; h ++) {
      this.horzCoords[h] = this.upBound + this.cellHeight * h;
    }
    this.vertCoords[0] = this.leftBound;
    for(int i = 1; i < this.numCols + 1; i ++) {
      this.vertCoords[i] = this.leftBound + this.cellWidth * i;
    }
    
    //Create the 2-D array responsible for storing data pertaining to type of object present in each individual cell
    //Populate the array; by default all values are initialized as 0
    this.layoutData = new int[this.numRows][this.numCols];
    for(int i = 0; i < this.numRows; i ++) {
      for(int j = 0; j < this.numCols; j ++) {
        this.layoutData[i][j] = 0;
      }
    }
  }
  
  void drawGrid() {
    //Code for drawing the lines goes here
    //Vertical lines drawn here
    for(int f = 0; f < this.numCols + 1; f ++) {
      stroke(255);
      strokeWeight(2);
      line(this.vertCoords[f], this.upBound, this.vertCoords[f], this.lowBound);
    }
    //delay(2000);
    //Horizontal lines drawn here
    for(int f = 0; f < this.numRows + 1; f ++) {
      stroke(255);
      strokeWeight(2);
      line(this.leftBound, this.horzCoords[f], this.rightBound, this.horzCoords[f]);
    }
    //Code for drawing the squares and in their correct colours goes here
    //(will be done later)
  }
}
