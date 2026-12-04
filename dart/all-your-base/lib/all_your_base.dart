// Exercise: All Your Base
class AllYourBase {
  // Put your code here

  // Change a sequence of digits from one number base to another.
  // @param int source_base: The number of digits in the source number 2 = Binary, 10 = Decimal, etc.
  // @param List<int> digits: The digits comprising the source number.
  // @param int target_base: The number of digits in the target number 2 = Binary, 10 = Decimal, etc.
  // @returns Iterable<int>: The original digits expressed in the target base as an iterable of integers.
  Iterable<int> rebase(int source_base, List<int> digits, int target_base)
  {
    if (source_base <= 1 || target_base <= 1) {
      throw ArgumentError("Source/Target base must be two or greater");
    }
    // First convert to a base 10 number.
    int base10 = 0;
    int multiplier = 1;
    for(int i = digits.length - 1; i >= 0; i--) {
      int digit = digits[i];
      if (digit < 0) {
        throw ArgumentError("Digit may not be negative.");
      } else if (digit >= source_base) {
        throw ArgumentError("Digit too large for expected base.");
      }
      base10 += (multiplier * digit);
      multiplier *= source_base;
    }
    List<int> result = [];
    // Now convert base 10 to target base.
    if (base10 == 0) {
      result.add(0);
    } else {
      while (base10 != 0) {
        int digit = base10 % target_base;
        base10 = (base10 - digit) ~/ target_base;
        result.add(digit);
      }
    }
    return result.reversed;
  }
}
