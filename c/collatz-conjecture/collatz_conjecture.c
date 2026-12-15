#include "collatz_conjecture.h"
// Exercise: Collatz Conjecture

// Return the number of steps for a given value to get to 0 using the Collatz Conjecture.
// @param int start: The starting number.
// @return int: ERROR_VALUE if <= 0, or the number of steps if positive.
int steps(int start) {
    long current = start;
    int steps = 0;
    if (current < 1) 
    {
        return ERROR_VALUE;
    }

    while (current != 1) {
        if (current % 2 == 0) 
        {
            current /= 2;
        } else {
            current = (current * 3) + 1;
        }
        steps++;
    }
    return steps;
}