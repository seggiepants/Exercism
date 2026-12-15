#include "resistor_color.h"

// Exercise: Resistor Color

resistor_band_t band_colors[] = {BLACK, BROWN, RED, ORANGE, YELLOW, GREEN, BLUE, VIOLET, GREY, WHITE};

// Return the value for a given resistor band color.
// (can just case as an int)
// @param resistor_band_t color: The color to return as an integer
// @return int: Resistor band color as an integer
int color_code(resistor_band_t color) {
    return (int) color;
}

// Return an array filled with the resistor colors
// Previous solution using malloc never got freed, so I went with a community solution of a 
// pre-declared array.
// @return resistor_band_t*: Pointer to array with resistor colors
resistor_band_t* colors() {
    return band_colors;
}