#include "grains.h"
// Exercise: Grains

// Calculate the number of grains on a given square of the chess board.
// Saw someone else use bit shifting, I liked that so I modified mine to match.
// @param uint8_t index: Square number should be between 1 and 64 (inclusive).
// @return uint64_t: 0 if index outside of bounds and cacluated grains of rice otherwise.
uint64_t square(uint8_t index)
{
    if (index < 1ull || index > 64ull) {
        return 0;
    }

    return 1ull << (index -1);
}

// Calculate the number of grains of rice on a chess board when you start at 1
// and double for each square.
// @return uint64_t: The total number of rice grains.
uint64_t total(void) 
{
    uint64_t sum = 0;
    for(int i = 0; i < 64; i++) 
    {
        sum += square(i + 1);
    }
    return sum;
}
