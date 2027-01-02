#include <stdlib.h>
#include <string.h>
#include "reverse_string.h"

// Exercise: Reverse String

// Return a new string that is the original string reversed.
// You need to free() the string when finished with it.
// This does not mutate the original.
// @param const char *value: The string to make a reversed copy of.
// @return char *: The reversed string result. 
char *reverse(const char *value) {
    int len = strlen(value);
    char *result = malloc(sizeof(char) * (len + 1));
    result[len] = '\0'; // Null terminator.
    int read = len - 1;
    int write = 0;
    while (read >= 0) {
        result[write] = value[read];
        write++;
        read--;
    }    
    return result;
}