#include <ctype.h>
#include <string.h>
#include "bob.h"

#define TRUE 1
#define FALSE 0

// Exercise: Bob

// Simulate a responses to questions from an unresponsive teenager named 'Bob' 
// @param char* greeting: The question asked to Bob
// @return char*: Expected response to the question
char* hey_bob(char *greeting) {
    int greet_len = strlen(greeting);

    int ends_with_question = FALSE;
    for (int i = greet_len - 1; i >= 0; i--) {
        char ch = greeting[i];
        if (ch == '?') {
            ends_with_question = TRUE;
            break;
        }
        if (!isspace(ch)) {
            break;
        }
    }

    int all_caps = TRUE;
    int any_a_to_z = FALSE;
    int silence = TRUE;
    for (int i = 0; i < greet_len; i++) {
        char ch = greeting[i];
        if ((ch >= 'a' && ch <= 'z') || (ch >= 'A' && ch <= 'Z')) {
            any_a_to_z = TRUE;
        }
        if (!isspace(ch)) {
            silence = FALSE;
        }
        if (ch != toupper(ch)) {
            all_caps = FALSE;
        }
    }
    all_caps = all_caps && any_a_to_z;

    if (ends_with_question) {
        if (all_caps) {
            return "Calm down, I know what I'm doing!";
        }
        return "Sure.";
    }
    if (all_caps) {
        return "Whoa, chill out!";;
    }
    if (silence) {
        return "Fine. Be that way!" ;
    }
    return "Whatever.";
}