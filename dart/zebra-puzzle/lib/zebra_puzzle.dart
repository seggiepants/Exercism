// Exercise: The dreaded Zebra Puzzle

class ZebraPuzzle {
  // your solution goes here ...

  // I made this global so I only have to compute the puzzle once.
  late List<Map<String, String>> data;

  List<String> colors = ['ivory', 'yellow', 'blue', 'red', 'green'];
  List<String> nationalities = ['Englishman', 'Japanese', 'Spainiard', 'Norwegian', 'Ukranian'];
  List<String> drinks = ['water', 'tea', 'milk', 'coffee', 'orange juice'];
  List<String> pets = ['dog', 'zebra', 'fox', 'horse', 'snail'];
  List<String> hobbies = ['dancing', 'painting', 'reading', 'football', 'chess'];
  late Map<String, List<String>>pairs;

  ZebraPuzzle() {    
    this.pairs = {'color': colors, 'nationality': nationalities, 'drink': drinks, 'pet': pets, 'hobby': hobbies};
  }

  // Find the house that has a key with the given value
  // @param string key: the property to search
  // @param string value: the desired value of that property
  // @returns int: -1 if not found otherwise zero based index of house with match
  int find(String key, String value) {
    return this.data.indexWhere((row) => row[key] == value);    
  }
  
  //Is the board filled in
  //@Returns: True/False
  bool is_full() {
    return ! this.data.any((data) => data['color'] == '' || 
                    data['nationality'] == '' ||
                    data['drink'] == '' ||
                    data['pet'] == '' ||
                    data['hobby'] == '');
  }

  // Populate the puzzle
  // @param List<int> undo_stack: Moves taken in LIFO order.
  bool fill_puzzle(List<(int, String)> undo_stack) {    
    for (int house = 0; house < data.length; house++) {        
        for (MapEntry<String, List<String>>entry in this.pairs.entries) {
          String key = entry.key;
          List<String> values = entry.value;
          if (data[house][key] == '') {
                List<String> used = data.where((row) => row[key] != '').map((row) => row[key]!).toList();
                List<String> free = values.where((value) => !used.contains(value)).toList();
                if (free.length > 0) {
                    for(String attempt in free) {
                        data[house][key] = attempt;
                        undo_stack.add((house, key));
                        int stack_pointer = undo_stack.length;
                        bool success = populate(undo_stack);
                        if (!success) {
                            undo(undo_stack, stack_pointer);
                        } else {
                          success = fill_puzzle(undo_stack);
                          if (!success) {
                            undo(undo_stack, stack_pointer);
                          } else {
                            break;
                          }
                        }
                    }
                }
          }
        }
        if (data[house]['color'] == '' ||
          data[house]['nationality'] == '' ||
          data[house]['drink'] == '' ||
          data[house]['hobby'] == '' ||
          data[house]['pet'] == '') {
          return false;
        }
      
        if (is_full()) {
          return true;
        }
    }
    
    return populate(undo_stack) && is_full();
  }

  // Run through all the rules (except the givens -- can be filled in without futher data)
  // if a rule fails the tests return false, if no errors found return true.
  // @param List<(int, String> undo_stack: keep track of moves taken in case we need to undo a wrong series of guesses.
  bool populate(List<(int, String)> undo_stack) {
    // 1 There are five houses
    if (this.data.length != 5) {
      return false;
    }
    
    // 2 Englishman lives in the red house
    if (!populate_pair(undo_stack, 'nationality', 'Englishman', 'color', 'red')) {
      return false;
    }
    
    // 3 Spaniard owns a dog
    if (!populate_pair(undo_stack, 'nationality', 'Spainiard', 'pet', 'dog')) {
      return false;
    }
    
    // 4 Green house drinks coffee
    if (!populate_pair(undo_stack, 'color', 'green', 'drink', 'coffee')) {
      return false;
    }
    
    // 5 Ukranian drinks tea
    if (!populate_pair(undo_stack, 'nationality', 'Ukranian', 'drink', 'tea')) {
      return false;
    }
    
    // 6 - Green house right of Ivory house
    if (!populate_pair_right(undo_stack, 'color', 'ivory', 'color', 'green')) {
      return false;
    }
    
    // 7 Snail owner goes dancing
    if (!populate_pair(undo_stack, 'pet', 'snail', 'hobby', 'dancing')) {
      return false;
    }
    
    // 8 Yellow house likes painting
    if (!populate_pair(undo_stack, 'color', 'yellow', 'hobby', 'painting')) {
      return false;
    }
    
    // 9 Middle house drinks milk is a given
    // 10 1st house is Norwegian is a given
    // 11 - Reading next to fox
    if (!populate_pair_neighbor(undo_stack, 'hobby', 'reading', 'pet', 'fox')) {
      return false;
    }
    
    // 12 - Painter next to horse
    if (!populate_pair_neighbor(undo_stack, 'hobby', 'painting', 'pet', 'horse')) {
      return false;
    }
    
    // 13 Football drinks orange juice
    if (!populate_pair(undo_stack, 'hobby', 'football', 'drink', 'orange juice')) {
      return false;
    }
    
    // 14 Japanese plays chess
    if (!populate_pair(undo_stack, 'nationality', 'Japanese', 'hobby', 'chess')) {
      return false;
    }
    
    // 15 is also a given Norwegian (1st house) is next to blue house where 2 is only neighbor 
    
    return true;
  }

  // Populate if house[key] === value then house[otherKey] = otherValue
  // @param List<(int, String)> undo_stack - moves taken in case we need to undo
  // @param String key1, String value1: the first key, value pair
  // @param String key2, String value2: the second key, value pair
  // @returns bool:
  bool populate_pair(List<(int, String)> undo_stack, String key1, String value1, String key2, String value2) {
    int index = find(key1, value1);
    if (index >= 0) {
      if (this.data[index][key2] == '') {
        undo_stack.add((index, key2));
        this.data[index][key2] = value2;
        return true;
      }
      
      if (this.data[index][key2] != value2) {
        return false;
      }
    }
    
    index = find(key2, value2);
    if (index >= 0) {
      if (this.data[index][key1] == '') {
        undo_stack.add((index, key1));
        this.data[index][key1] = value1;
        return true;
      }
        
      if (this.data[index][key1] != value1) {
        return false;
      }
    }
    return true;
  }

  // Populate if house[key] === value then houseToRight[otherKey] = otherValue
  // @param List<(int, String)> undo_stack: moves taken in case we need to undo
  // @param String key1, String value1: first key, value pair to search/populate for
  // @param String key2, String value2: second key, value pair to search/populate for
  // @returns bool:
  bool populate_pair_right(List<(int, String)> undo_stack, String key1, String value1, String key2, String value2) {
    int index1 = find(key1, value1);
    int index2 = find(key2, value2);

    // if you have both they had better match
    if (index1 >= 0 && index2 >=0 && (index1 + 1) != index2) {
        return false;
    }

    if (index1 >= 0 && index1 <= data.length - 2) {
      if (this.data[index1 + 1][key2] == '') {
        undo_stack.add((index1 + 1, key2));
        this.data[index1 + 1][key2] = value2;
        return true;
      }
      if (this.data[index1 + 1][key2] != value2) {
        return false;
      }
    }

    if (index2 >= 1 && index2 < data.length) {
      if (this.data[index2 - 1][key1] == '') {
        undo_stack.add((index2 - 1, key1));
        this.data[index2 - 1][key1] = value1;
        return true;
      }
      if (this.data[index2 - 1][key1] != value1) {
        return false;
      }
    }
    return true;
  }

  // Absolute value of an integer value.
  // Why is this not in the match or standard libraries?
  // @param int value: Value to return as positive if negative
  // @returns int: value or -1 * value if negative.
  int abs(int value) {
    if (value < 0) {
      return -1 * value;
    }
    return value;
  }

  // Populate if house[key] === value then houseToLeftOrRight[otherKey] = otherValue
  // @param List<(int, String)> undo_stack: moves taken in case we need to undo
  // @param String key1, String value1: first key, value pair to search/populate for
  // @param String key2, String value2: second key, value pair to search/populate for
  // @returns bool
  bool populate_pair_neighbor(List<(int, String)> undo_stack, String key1, String value1, String key2, String value2) {
    int index1 = find(key1, value1);
    int index2 = find(key2, value2);
    // Both populated but more than one spot apart is an error
    if (index1 >= 0 && index2 >= 0) {
      if ((this.data[index1][key1] == value1 && this.data[index2][key2] == value2) ||
          (this.data[index2][key1] == value1 && this.data[index1][key2] == value2)) {
        return true;
      }
      if (abs(index2 - index1) > 1) {
        return false;
      }
    }

    if (!populate_pair_neighbor_step(undo_stack, key1, value1, key2, value2)) {
      return false;
    }

    if (!populate_pair_neighbor_step(undo_stack, key2, value2, key1, value1)) {
      return false;
    }

    return true;
  }

  // These searches are lengthy to write so I broke this one in two and
  // just call it with both possible combinations (should be redundant, really).
  // @param List<(int, String)> undo_stack: moves taken in case we need to undo
  // @param String key1, String value1: first key, value pair to search/populate for
  // @param String key2, String value2: second key, value pair to search/populate for
  // @returns bool:
  bool populate_pair_neighbor_step(List<(int, String)>undo_stack, String key1, String value1, String key2, String value2) {
    int index = find(key1, value1);

    if (index >= 0) {
        List<(int, String)> sides = [];
        if (index - 1 >= 0) {
            sides.add((index -1, this.data[index - 1][key2]!));
        }
        if (index + 1 < this.data.length) {
            sides.add((index + 1, this.data[index + 1][key2]!));
        }

        if (sides.length == 1 && sides[0].$2 != value2 && sides[0].$2 != '') {
            return false;
        }
        
        if (sides.length == 1 && sides[0].$2 == value2) {
            return true;
        }
        
        if (sides.length == 1 && sides[0].$2 == '') {
            // only one and it is empty, fill it
            undo_stack.add((sides[0].$1, key2));
            this.data[sides[0].$1][key2] = value2;
            return true;
        }
        
        if (sides.length == 2 && sides[0].$2 != '' && sides[1].$2 != '' && sides[0].$2 != value2 && sides[1].$2 != value2) {
            // both sides not target
            return false;
        }
        
        if (sides.length == 2 && (sides[0].$2 == value2 || sides[1].$2 == value2)) {
            // one side is target
            return true;
        }
        
        if (sides.length == 2 && sides[0].$1 == '' && sides[1].$2 != '' && sides[1].$2 != value2) {
            // left empty, right not empty not target
            undo_stack.add((sides[0].$1, key2));
            this.data[sides[0].$1][key2] = value2;
        } else if (sides.length == 2 && sides[0].$2 != '' && sides[1].$2 == '' && sides[0].$2 != value2) {
            // right empty, let not empty not target
            undo_stack.add((sides[1].$1, key2));
            this.data[sides[1].$1][key2] = value2;
        }
    }
    return true;
  }

  void solve() {
    this.data = [{ 'color': '', 'nationality': 'Norwegian', 'drink': '', 'pet': '', 'hobby': ''}
    , { 'color': 'blue', 'nationality': '', 'drink': '', 'pet': '', 'hobby': ''}
    , { 'color': '', 'nationality': '', 'drink': 'milk', 'pet': '', 'hobby': ''}
    , { 'color': '', 'nationality': '', 'drink': '', 'pet': '', 'hobby': ''}
    , { 'color': '', 'nationality': '', 'drink': '', 'pet': '', 'hobby': ''}
    ];

    if (!is_full()) {
        if (!fill_puzzle([])) {
            print('Fill failed');
        } /* else {
            print('Color, Nationality, Drink, Hobby, Pet');
            for (int i = 0; i < data.length; i++) {
                print("${data[i]['color']}, ${data[i]['nationality']}, ${data[i]['drink']}, ${data[i]['hobby']}, ${data[i]['pet']}");
            }
        } */
    }
  }

  // Undo moves down to a given stack pointer
  // @param List<(int, String)> undo_stack: the moves taken so far.
  // @param int stack_pointer: place on the stack to undo moves to.
  void undo(List<(int, String)> undo_stack, int stack_pointer) {
    (int, String) house;
    while (undo_stack.length >= stack_pointer) {
        house = undo_stack.removeLast();
        this.data[house.$1][house.$2] = '';
    }
  }

  String get drinksWater {
    return this.data[find('drink', 'water')]['nationality']!;
  }

  String get ownsZebra {
    return this.data[find('pet', 'zebra')]['nationality']!;
  }
}
