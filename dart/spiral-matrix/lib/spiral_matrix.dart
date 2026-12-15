// Exercise: Spiral Matrix

class SpiralMatrix {
  // Your code goes here.
  late int size;

  // Constructor.
  // @param int size: The size of a size x size matrix.
  SpiralMatrix(this.size);

  // Override the toList function and provide the sprial matrix of size size x size
  // @return List<List<int>>: The spiral matrix.
  List<List<int>> toList() {

    // Create a 2D list of size this.size
    List<List<int>> result = [];
    for(int row = 0; row < size; row++) {
     result.add(List.filled(this.size, 0));
    }

    int minX = 0;
    int minY = 0;
    int maxX = this.size - 1;
    int maxY = this.size - 1;

    int x = minX - 1; // will increment in loop
    int y = minY - 1;

    int counter = 0;

    while (counter < this.size * this.size) {
      // Right
      x++;
      y++;
      while (x <= maxX && counter < this.size * this.size) {
        counter++;
        result[y][x] = counter;
        x++;
      }
      minY++;

      // Down
      x--;
      y++;
      while (y <= maxY && counter < this.size * this.size) {
        counter++;
        result[y][x] = counter;
        y++;
      }
      maxX--;

      // Left 
      x--;
      y--;
      while (x >= minX && counter < this.size * this.size) {
        counter++;
        result[y][x] = counter;
        x--;
      }
      maxY--;

      // Up
      y--;
      x++;
      while (y >= minY && counter < this.size * this.size) {
        counter++;
        result[y][x] = counter;
        y--;
      }
      minX++;      
    }
    return result;
  }
}
