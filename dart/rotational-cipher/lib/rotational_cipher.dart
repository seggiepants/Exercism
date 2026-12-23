// Exercise: Rotational Cipher

// Class to encode a string using the Rotational (Caeser) Cipher
class RotationalCipher {
  // your code here...
  final String alpha_lowercase = 'abcdefghijklmnopqrstuvwxyz';
  final String alpha_uppercase = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';

  // Perform the Rotational Chiper against the given text using the given shift size
  // @param String text: The text to encode
  // @param int shiftKey: How many places ro rotate to the right/left.
  // @return String: The encoded string. Non-alphabetic characters are left as-is.
  rotate({required String text, required int shiftKey}) {
    String result = '';
    text.runes.forEach((char) => result += rotateRune(char, shiftKey));
    return result;
  }

  // Rotate a single rune. If it is in capitals rotate based on the uppercase alphabet, if
  // it is a lower case letter rotate based on the lowercase alphabet. Otherwise let it pass
  // through unchanged.
  // @param int rune: The unicode rune to rotate.
  // @param int shiftKey: How many places to rotate around the alphabet.
  // @return String: The rotated character as a String
  String rotateRune(int rune, int shiftKey) {
    String ch = String.fromCharCode(rune);
    int index = alpha_lowercase.indexOf(ch);
    if (index != -1) {
      return alpha_lowercase[(index + shiftKey) % alpha_lowercase.length];
    } else {
      index = alpha_uppercase.indexOf(ch);
      if (index != -1) {
        return alpha_uppercase[(index + shiftKey) % alpha_uppercase.length];
      }        
    }
    return ch;
  }    
}
