import "dart:math";
// Exercise: Knapsack

typedef Item = ({int weight, int value});

// Class to emulate a Knapsack of a limited size.
class Knapsack {
  // your code here ...
  int maxWeight;

  Knapsack({required this.maxWeight});


  // Find the set items you can carry that have the maximum value.
  // @param List<Item> items: list of objects that have weight and value numeric keys
  // @return int: the maximum value of items you can carry in the knapsack from the given items list
  int maxValue(List<Item> items) {
    Map<String, int> memo = {};
    items.sort((Item a, Item b) => a.weight == b.weight ? a.value.compareTo(b.value) : a.weight.compareTo(b.weight));
    return find_maximum_value(this.maxWeight, items.reversed.toList(), memo);
  }

  // Recursive helper function for maxValue. May also pull from memoized dictionary of previously computed values as well.
  // @param int maximum_weight: Maximum remaining weight that the knapsack can carry
  // @param List<(({int weight, int value})> items: list of objects that have weight and value numeric keys
  // @param memoized: dictionary of remaining items to values that have already been computed
  // @return: the maximum value of items you can carry in the knapsack from the given item list.
  int find_maximum_value(int maximum_weight, List<Item> items, Map<String, int> memoized) {
    List<int> scores = [];
    for (var pair in items.indexed) {
      int index = pair.$1;
      int weight = pair.$2.weight;
      int value = pair.$2.value;

      if (weight < maximum_weight) {
        List<(int, Item)> next_items = items.indexed.where(((int, Item) pair) => pair.$1 != index && pair.$2.weight <= maximum_weight).toList();
        if (next_items.length == 0) {
          scores.add(value);
          continue;
        }
        int next_weight = maximum_weight - weight;
        String item_key = next_items.map(((int, Item) pair) => '${pair.$2.weight}|${pair.$2.value}').join(',');
        int remaining_value = 0;
        String key = '${next_weight},[${item_key}]';
        if (memoized.containsKey(key)) {
          remaining_value = memoized[key]!;
        } else {
          remaining_value = find_maximum_value(next_weight, next_items.map(((int, Item) pair) => pair.$2).toList(), memoized);
          memoized[key] = remaining_value;
        }
        scores.add(value + remaining_value);
      } else if (weight == maximum_weight) {
        scores.add(value);
      }
    }
    if (scores.length == 0) {
        return 0;
    }
    return scores.reduce(max);
  }
}
