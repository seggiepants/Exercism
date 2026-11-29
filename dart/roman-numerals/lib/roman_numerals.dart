// Exercise: Roman Numerals
extension ConvertToRomanNumerals on int { 
  // Convert a number between 1 and 3999 to Roman Numerals.
  // @param num this: We are adding an extension to int so this is a num. This is the value we are generating Roman Numerals from.
  // @returns String: The generated Roman Numeral.
  String toRoman() {
    // Put your code here
    Map<num, String> lookup = {
      1: "I",     4: "IV",    5: "V",     6: "VI",    7: "VII", 
      8: "VIII",  9: "IX",    10: "X",    40: "XL",   50: "L",
      60: "LX",   70: "LXX",  80: "LXXX", 90: "XC",   100: "C",
      400: "CD",  500: "D",   600: "DC",  700: "DCC", 800: "DCCC", 
      900: "CM",  1000: "M",    
    };
    if (this < 1 || this > 3999) {
      throw ArgumentError("Number must be between 1 and 3999.");
    }
    num remaining = this + 0; // + 0 to make sure we don't modify the original
    String result = "";

    for(num key in lookup.keys.toList()..sort((a, b) => b.toInt() - a.toInt())) {
      while (remaining >= key) {
        result += lookup[key]!;
        remaining -= key;
      }
    }

    return result;
  }
}
