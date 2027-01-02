#include <math.h>
#include "armstrong_numbers.h"

// Exercise: Armstrong Numbers

// Check if a candidate number is an armstrong number.
// @param int candidate: The candidate number.
// @return bool: True if the candidate is an armstrong number.
bool is_armstrong_number(int candidate)
{
   if (candidate == 0) {
      return true;
   }

   int digits = 0;
   int test = candidate;
   while (test != 0) {
      digits++;
      test /= 10;
   }

   test = candidate;
   long total = 0;
   while (test != 0) {
      int digit = test % 10;
      total += (long)pow(digit, digits);
      test /= 10;
   }
   return total == candidate;
}
