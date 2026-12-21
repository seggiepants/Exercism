typedef Result = ({int moves, String goalBucket, int otherBucket});

class TwoBucket {
  // your code here...
  late int bucketOneMax;
  late int bucketTwoMax;
  int goal; 
  String startBucket;

  // Initialize the class to measure the best way to get to the desired goal value with two buckes of a given size.
  // @param int bucketOneMax: The size of the first bucket
  // @param int bucketTwoMax: The size of the second bucket
  // @param int goal: The amount we are trying to measure
  // @param String startBucket: Start with this bucket filled ('one', or 'two')
  TwoBucket({required int bucketOne, required int bucketTwo, required int this.goal, required String this.startBucket}) {
    this.bucketOneMax = bucketOne;  // Slightly different names so the code is less confusing.
    this.bucketTwoMax = bucketTwo;
  }

  // Find an optimal way to get a desired goal value with two buckets of a given size
  // @returns: Record of number of moves, the goal bucket, and the other bucket (typedef-ed as Result).
  // @raises ArgumentError: error if the goal is nonsense or a path to it could not be found.
  Result measure() {
    if (this.goal > intMax(this.bucketOneMax, this.bucketTwoMax)) {
      throw ArgumentError('impossible goal - larger than maximum possible.');
    }
    int bucketOneAmt = this.startBucket == 'one' ? this.bucketOneMax : 0;
    int bucketTwoAmt = this.startBucket == 'two' ? this.bucketTwoMax : 0;
    Result result = step([(bucketOneAmt, bucketTwoAmt)], bucketOneAmt, bucketTwoAmt, this.startBucket);
    if (result.goalBucket == 'n/a') {
        throw ArgumentError('impossible goal - no possible path.');
    }
    return result;
  }

  // Return min of two integers
  // @param int a: The first integer
  // @param int b: The second integer
  // @return int: The smaller of a and b
  int intMin(int a, int b) {
    if (a < b) {
      return a;
    }
    return b;
  }

  // Return max of two integers
  // @param int a: The first integer
  // @param int b: The second integer
  // @return int: The larger of a and b
  int intMax(int a, int b) {
    if (a > b) {
      return a;
    }
    return b;
  }

  // Solve the two bucket problem recursively. Try every possible move then reevaluate from that state
  // until you hit the goal. You can have multiple ways to the goal so return one with the shortest sequence
  // @param moveStack: Array of Bucket amount pairs. No use reevaluating a previous state
  // @param bucketOneAmt: How many liters bucket one currently contains
  // @param bucketTwoAmt: How many liters bucket two currently contains
  // @param originalBucket: What bucket did we start on for the illegal move checks
  // @return: The number of moves, bucket that ended up with the goal amount, and how much
  // was in the remaining bucket returned as an object expected by the test. On error moves will be -1
  // and goal_bucket will be n/a also other bucket will be 0.
  Result step(List<(int, int)> moveStack, int bucketOneAmt, int bucketTwoAmt, String originalBucket) {
    // Base state, return on goal
    if (bucketOneAmt == this.goal) {
        return (
            moves: moveStack.length,
            goalBucket: 'one',
            otherBucket: bucketTwoAmt);
    }

    if (bucketTwoAmt == this.goal) {
        return (
            moves: moveStack.length,
            goalBucket: 'two',
            otherBucket: bucketOneAmt);
    }

    // Three possible actions:
    // - fill one or two
    //  - pour one into two or two into one until other full or current empty
    // - empty one or two
    // Move is invalid if it leaves originalBucket = empty and other_bucket = filled
    List<Result> results = [];

    // Fill 1
    bool illegalFill = originalBucket == 'two' && bucketTwoAmt == 0;
    bool wasVisited = moveStack.any((pair) => pair.$1 == this.bucketOneMax && pair.$2 == bucketTwoAmt);
    if (!(illegalFill || wasVisited || bucketOneAmt == this.bucketOneMax)) {
      Result result = step([...moveStack, (this.bucketOneMax, bucketTwoAmt)],
            this.bucketOneMax,
            bucketTwoAmt,
            originalBucket);
      if (result.moves >= 0) {
        results.add(result);
      }
    }

    // Fill 2
    illegalFill = originalBucket == 'one' && bucketOneAmt == 0;
    wasVisited = moveStack.any((pair) => pair.$1 == bucketOneAmt && pair.$2 == this.bucketTwoMax);
    if (!(illegalFill || wasVisited || bucketTwoAmt == this.bucketTwoMax)){
      Result result = step([...moveStack, (bucketOneAmt, this.bucketTwoMax)],
            bucketOneAmt,
            this.bucketTwoMax,
            originalBucket);
      if (result.moves >= 0) {
        results.add(result);
      }
    }

    // Pour 1 to 2
    int amountToPour = intMin(bucketOneAmt, this.bucketTwoMax - bucketTwoAmt);
    bool illegalPour = (originalBucket == 'one' && bucketOneAmt - amountToPour == 0 && bucketTwoAmt + amountToPour == this.bucketTwoMax);
    wasVisited = moveStack.any((pair) => pair.$1 == bucketOneAmt - amountToPour && pair.$2 == bucketTwoAmt + amountToPour);
    if (!(illegalPour || wasVisited || amountToPour <= 0)) {
      Result result = step([...moveStack, (bucketOneAmt - amountToPour, bucketTwoAmt + amountToPour)],
            bucketOneAmt - amountToPour,
            bucketTwoAmt + amountToPour,
            originalBucket);
      if (result.moves >= 0) {
        results.add(result);
      }
    }

    // Pour 2 to 1
    amountToPour = intMin(bucketTwoAmt, this.bucketOneMax - bucketOneAmt);
    illegalPour = (originalBucket == 'two' && bucketTwoAmt - amountToPour == 0 && bucketOneAmt + amountToPour == this.bucketOneMax);
    wasVisited = moveStack.any((pair) => pair.$1 == bucketOneAmt + amountToPour && pair.$2 == bucketTwoAmt - amountToPour);
    if (!(illegalPour || wasVisited || amountToPour <= 0)) {
      Result result = step([...moveStack, (bucketOneAmt + amountToPour, bucketTwoAmt - amountToPour)],
            bucketOneAmt + amountToPour,
            bucketTwoAmt - amountToPour,
            originalBucket);
      if (result.moves >= 0) {
        results.add(result);
      }
    }

    // Empty 1
    bool illegalEmpty = (originalBucket == 'one' && bucketTwoAmt == this.bucketTwoMax);
    wasVisited = moveStack.any((pair) => pair.$1 == 0 && pair.$2 == bucketTwoAmt);
    if (!(illegalEmpty || wasVisited || bucketOneAmt == 0)) {
      Result result = step([...moveStack, (0, bucketTwoAmt)],
            0,
            bucketTwoAmt,
            originalBucket);
      if (result.moves >= 0) {
        results.add(result);
      }
    }

    // Empty 2
    illegalEmpty = originalBucket == 'two' && bucketOneAmt == this.bucketOneMax;
    wasVisited = moveStack.any((pair) => pair.$1 == bucketOneAmt && pair.$2 == 0);
    if (!(illegalEmpty || wasVisited || bucketTwoAmt == 0)) {
      Result result = step([...moveStack, (bucketOneAmt, 0)],
            bucketOneAmt,
            0,
            originalBucket);
      if (result.moves >= 0) {
        results.add(result);
      }
    }

    // Failure if we ran out of legal moves.
    if (results.length == 0) {
        return (
            moves: -1,
            goalBucket: 'n/a',
            otherBucket: 0
        );
    }

    // Return the result with the shortest path. Don't care
    // how a tie is sorted as we only really want the length.
    results.sort((a, b) => a.moves.compareTo(b.moves));
    return results[0];
  }
}
