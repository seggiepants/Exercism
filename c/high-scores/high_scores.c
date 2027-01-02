#include <stdbool.h>
#include "high_scores.h"

// Exercise: High Scores

// Helper function forward declaration
int32_t personal_best_with_exclusions(const int32_t *scores, size_t scores_len, const int32_t *exclusions, size_t exclusions_len);

// Return the latest score.
// @param const int32_t *scores: The array of high score values
// @param size_t scores_len: The number of high scores in the array.
int32_t latest(const int32_t *scores, size_t scores_len) {
    return scores[scores_len - 1];
}

// Return the highest score.
// @param const int32_t *scores: The array of scores.
// @param size_t scores_len: The number of scores in the array.
// @return int32_t: The high score from the list or -1 if not found.
int32_t personal_best(const int32_t *scores, size_t scores_len) {
    int32_t index = personal_best_with_exclusions(scores, scores_len, NULL, 0);
    if (index < 0 || index >= (int32_t)scores_len) {
        return -1;
    }
    return scores[index];
}

// Return the high score from the array but ignore array indices in the exclusions array.
// @param const int32_t *scores: The array of scores.
// @param size_t scores_len: The number of scores in the array.
// @param const int32_t *exclusions: The array indices to skip.
// @param size_t exclusions_len: Length of the exclusions array
// @return int32_t: The index of the high score from the list or scores_len if not found.
int32_t personal_best_with_exclusions(const int32_t *scores, size_t scores_len, const int32_t *exclusions, size_t exclusions_len) {
    int32_t result = (int32_t) scores_len;
    int index = -1;
    bool first = true;
    for(size_t i = 0; i < scores_len; i++) {
        bool excluded = false;
        for(size_t j = 0; j < exclusions_len; j++) {
            if (exclusions[j] == (int32_t) i) {
                excluded = true;
            }
        }
        if (!excluded && (first || scores[i] > result )) {
            result = scores[i];
            index = i;
            first = false;
        }
    }
    return index;
}

// Write the highest scores to 'output' (in descending order).
// Return the number of scores written.
// @param const int32_t *scores: The scores array.
// @param size_t scores_len: The length of the scores array.
// @param int32_t *output: The array to write the top 3 scores in descending order to.
// @return size_t: The number of high scores written. Can be smaller than 3 if scores length is less than three for example
size_t personal_top_three(const int32_t *scores, size_t scores_len, int32_t *output) {
    int32_t exclusions[3] = {-1, -1, -1};
    size_t written = 0;
    for (int i = 0; i < 3; i++) {
        int32_t index = personal_best_with_exclusions(scores, scores_len, exclusions, written);
        if (index >= 0 && index < (int32_t)scores_len) {
            exclusions[written] = index;
            output[written] = scores[index];
            written++;
        }
    }
    return written;
}
