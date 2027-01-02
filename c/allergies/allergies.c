#include "allergies.h"

// Exercise: Allergies

// Check if a student is allergic to a given allergen based on the score.
// @param allergen_t allergen: The allergen to test. If it a 2^n number.
// @param unsigned int score: The allergen score to match against.
// @return bool: True if allergic to that allergen.
bool is_allergic_to(allergen_t allergen, unsigned int score) {
    return ((1 << (int) allergen) & score) != 0;
}

// Check if what allergens a score indicates.
// @param unigned int score: The student's allergen score.
// @return allergen_list_t: A filled in allergen_list_t struct with count set to the 
// number of allergens found, and the allergens array filled in with a 1 or 0 depending
// on if the array index cast as an allergen_t is something they are allergic to.
allergen_list_t get_allergens(unsigned int score) {
    allergen_list_t result;
    result.count = 0;
    for(int i = 0; i < ALLERGEN_COUNT; i++) {
        int value = is_allergic_to((allergen_t) i, score) != false ? 1 : 0;
        result.count += value;
        result.allergens[(allergen_t)i] = value;
    }
    return result;
}
