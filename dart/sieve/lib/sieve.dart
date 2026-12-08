// Exercise: Sieve of Eratosthenes

class Sieve {
  // Put your code here
  int maximum;

  // Constructor, just remember the maximum value.
  // @param int maximum: Where to stop at when looking for prime numbers.
  Sieve(this.maximum);

  // Property to get prime numbers up to and including the previously set maximum value.
  // @returns List<int>: Prime numbers calculated using the Sieve of Eratosthenes.
  List<int> get primes {
    List<int> primes = [];
    List<bool> candidates = List<bool>.filled(maximum + 1, true);
    candidates[0] = false;
    candidates[1] = false;

    for(int i = 0; i <= this.maximum; i++) {
      if (candidates[i]) {
        for(int j = i + i; j <= this.maximum; j += i) {
          candidates[j] = false;
        }
      }
    }
    for(int i = 0; i <= this.maximum; i++) {
      if (candidates[i]) {
        primes.add(i);
      }
    }
    return primes;
  }
}
