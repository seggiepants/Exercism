import 'package:binary_search/value_not_found_exception.dart';

// Exercise: Binary Search
class BinarySearch {
  // Your code here.
  List<int> data;
  
  // Constructor - Class allows binary searches against a given array of integers.
  // @param List<int>: Array of integers to search on. Sorted by the class before use.
  BinarySearch(this.data) {
    this.data.sort((a, b) => a - b);
  }

  // Find a value in the sorted array data.
  // @param int value: The value to search for.
  // @returns int: The location of the value in the array.
  // @throws: ValueNotFoundException if the value is not found.
  int find(int value) {
    int left = 0;
    int right = this.data.length - 1;
    int middle;

    while (true) {
      if (right - left < 0) {
        throw ValueNotFoundException("Value not found.");
      }
      middle = left + ((right - left) ~/ 2);
      int compare = this.data[middle];
      if (compare == value) {
        return middle;
      }
      if (compare < value) {
        left = middle + 1;
      }
      if (compare > value) {
        right = middle - 1;
      }                  
    }
  }
}
