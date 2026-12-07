import 'package:yacht/categories.dart';

// Exercise: Yacht a dice roll game
class Yacht {
  // Your code here.
  List<int> dice;
  Yacht(this.dice);

  // Calculate the score for a hand of yacht in the given category of play.
  // @param Category category: The chosen category to score on.
  // @returns int: The calculated score for the dice in that category.
  int score(Category category) {
    int total = 0;
    List<int> keys = [1, 2, 3, 4, 5, 6];
    Map<int, int> frequency = {1: 0, 2: 0, 3: 0, 4: 0, 5: 0, 6: 0};
    for (int face in this.dice) {
      frequency[face] = frequency[face]! + 1;
    }

    switch(category) {
      case Category.ones:
        List<int>ones = this.dice.where((n) => n == 1).toList();
        if (ones.length > 0) {
          total = ones.reduce((accumulator, value) => accumulator + value);
        }
      case Category.twos:
        List<int>twos = this.dice.where((n) => n == 2).toList();
        if (twos.length > 0) {
          total = twos.reduce((accumulator, value) => accumulator + value);
        }
      case Category.threes:
        List<int>threes = this.dice.where((n) => n == 3).toList();
        if (threes.length > 0) {
          total = threes.reduce((accumulator, value) => accumulator + value);
        }
      case Category.fours:
        List<int>fours = this.dice.where((n) => n == 4).toList();
        if (fours.length > 0) {
          total = fours.reduce((accumulator, value) => accumulator + value);
        }
      case Category.fives:
        List<int>fives = this.dice.where((n) => n == 5).toList();
        if (fives.length > 0) {
          total = fives.reduce((accumulator, value) => accumulator + value);
        }
      case Category.sixes:
        List<int>sixes = this.dice.where((n) => n == 6).toList();
        if (sixes.length > 0) {
          total = sixes.reduce((accumulator, value) => accumulator + value);
        }
      case Category.full_house:
        List<int> three = keys.where((key) => frequency[key]! == 3).toList();
        List<int> two = keys.where((key) => frequency[key]! == 2).toList();
        if (three.length >= 1 && two.length >= 1) {
          total = 3 * three[0] + 2 * two[0];
        }
      case Category.four_of_a_kind:
        List<int> four = keys.where((key) => frequency[key]! >= 4).toList();
        if (four.length >= 1) {
          total = 4 * four[0];
        }
      case Category.little_straight:
        if (frequency[1]! >= 1 && frequency[2]! >= 1 && frequency[3]! >= 1 && frequency[4]! >= 1 && frequency[5]! >= 1) {
          total = 30;
        }
      case Category.big_straight:
        if (frequency[2]! >= 1 && frequency[3]! >= 1 && frequency[4]! >= 1 && frequency[5]! >= 1 && frequency[6]! >= 1) {
          total = 30;
        }
      case Category.choice:
        total = this.dice.reduce((accumulator, value) => accumulator + value);
      case Category.yacht:
        List<int> five = keys.where((key) => frequency[key]! >= 5).toList();
        if (five.length >= 1) {
          total = 50;
        }
    }
    return total;
  }
}
