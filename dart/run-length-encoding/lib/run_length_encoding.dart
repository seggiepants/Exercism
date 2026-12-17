// Exercise: Run Length encoding

// Class to encode and decode messages
class RunLengthEncoder {
  // Put your code here

  // Encode a run-length encoded string.
  // @param String message: The message to be encoded
  // @return String: The encoded string
  String encode(String message) {
    int count = 0;
    int i = 0;
    String result = '';
    while (i < message.length) {
      String current = message[i];
      count = 1;
      while (i + count < message.length && message[i + count] == current) {
        count++;
      }
      if (count == 1) {
        result += current;
        i++;
      } else {
        i += count;
        result += '${count}${current}';
      }
    }
    return result;
  }

  // Decode a run-length encoded string.
  // @param String message: The message to be decoded
  // @return String: The decoded string
  String decode(String message) {
    int i = 0;
    String result = '';

    while (i < message.length) {
      String current = message[i];
      int? digit;
      int digits = 0;
      int count = 0;
      while (i + count < message.length) {
        digit = int.tryParse(message[i + count]);
        if (digit == null) {
          break;
        }
        digits = (10 * digits) + digit;
        count++;
      }
      if (digits > 0 && i + count <message.length) {
        i = i + count;
        current = message[i];
        result += current * digits;
      } else {
        result += current;
      }
      i++;
    }
    return result;
  }
}
