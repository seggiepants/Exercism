import 'dart:math';

// Exercise: Largest Series Product
class LargestSeriesProduct {
  // Your code here.

  // For each substring of size size in the series, convert the digits in the substring into integers and multiply them all together.
  // Return the largest product of such substrings.
  // @param String series: Series of digits to test.
  // @param int size: The size of the window to take.
  // @return int: The largest product of digits for a substring found.
  // @raises ArgumentError: if size is negative, greater in length than the series length, or contains non-digits.
  int largestProduct(String series, int size) {
    int maxProduct = 0;
    if (size < 0) {
      throw ArgumentError('span must not be negative');
    }
    if (size > series.length) {
      throw ArgumentError('span must not exceed string length');
    }
    if (series.split('').any((char) => int.tryParse(char) == null)) {
      throw ArgumentError('digits input must only contain digits');
    }
    for (int i = 0; i <= series.length - size; i++) {
      maxProduct = max(maxProduct, series.substring(i, i+size).split('').map((digit) => int.parse(digit)).fold(1, (total, value) => total * value));
    }
    return maxProduct;
  }
}
