// Exercise: List Operations

extension ListOps on List {
  // Add the elements in another list to this one.
  // @param Iterable other: A sequence of T items to add to this List<T>
  void append<T>(Iterable<T> other) {
    // Add your implementation here.
    if (other.isNotEmpty) {
      this.addAll(other);
    }
  }

  // Flatten a list of lists into one list
  // @returns: A new list with each sub list of the original added in inline [[a, b, c], [d, e]] => [a, b, c, d, e]
  List<T> concat<T>() {
    // Add your implementation here.
    List<T> result = [];
    for (Iterable<T> element in this) {
      result.addAll(element);
    }
    return result;
  }

  // Return a new List that contains only the elements where predicate(element) = true
  // @param bool Function(T elem) predicate: Function to run on a element to see if it should be included
  // @returns List<T>: of the elements that return true when passed to predicate
  List<T> filter<T>(bool Function(T elem) predicate) {
    // Add your implementation here.
    List<T> result = [];
    for(T item in this) {
      if (predicate(item)) {
        result.add(item);
      }
    }
    return result;
  }

  // Return the number of elements in this List
  // @returns int: Count of elements (root-level no iterating over sub lists) of this list
  int count() {
    // Add your implementation here.
    return this.length;
  }

  // Return a list of results of running the function fn over each element in the list
  // @param T Function(T elem) fn: The function to run on each element
  // @returns List<T>: List with the result of each function call fn from passing in each element as a parameter
  List<T> myMap<T>(T Function(T elem) fn) {
    // Add your implementation here.
    List<T> result = [];
    for(T item in this) {
      result.add(fn(item));      
    }
    return result;
  }

  // Fold Left to Right an initial value iteratively combined with the result of a 
  // function call on each element.
  // @param U initial: Initial starting value for the accumulator.
  // @param U Function(U acc, T elem) fn: The function to pass in the current accumulated value and 
  // list item from each element in the list. Iterated Left to Right.
  // @returns U: The accumulated result.
  U foldl<T, U>(U initial, U Function(U acc, T elem) fn) {
    // Add your implementation here.
    U acc = initial;
    for(T elem in this) {
      acc = fn(acc, elem);
    }
    return acc;
  }

  // Fold Right to Left an initial value iteratively combined with the result of a 
  // function call on each element.
  // @param U initial: Initial starting value for the accumulator.
  // @param U Function(U acc, T elem) fn: The function to pass in the current accumulated value and 
  // list item from each element in the list. Iterated Right to Left.
  // @returns U: The accumulated result.
  U foldr<T, U>(U initial, U Function(T elem, U acc) fn) {
    // Add your implementation here.
    U acc = initial;
    for(int i = this.length - 1; i >= 0; i--) {
      acc = fn(this[i], acc);
    }
    return acc;
  }

  // Return a copy of this list but in reversed element order.
  // @returns: A copy of this list but in reversed element order. [1, 2, 3] to [3, 2, 1] for example.
  List<T> reverse<T>() {
    // Add your implementation here.
    List<T>result = [];
    for(int i = this.length - 1; i >= 0; i--) {
      result.add(this[i]);
    }
    return result;
  }
}
