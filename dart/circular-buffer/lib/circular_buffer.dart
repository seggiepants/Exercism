import 'dart:math';
// Exercise: Circular Buffer

/* These implementation definitions enable zero-argument contructors:
 *    throw EmptyBufferException();
 */

// Empty Buffer Exception - Thrown when attempting to read from empty circular buffer
class EmptyBufferException implements Exception {}

// Full Buffer Exception - Thrown when attempting to write to a circular buffer that is full.
class FullBufferException implements Exception {}

// Circular buffer - Read and Write to a fixed sized buffer that wraps around when it reaches either end.
class CircularBuffer {
  // Put your code here
  late int index;
  late int buffer_size;
  late List<int> buffer;

  // Constructor make a circular buffer of the given maximum storage size
  // @param int maximumSize: The size to allocat to the fixed sized buffer.
  CircularBuffer(int maximumSize) {
    this.index = 0;
    this.buffer_size = 0;
    this.buffer = List<int>.filled(maximumSize, 0);    
  }

  // Write a value to the circular buffer.
  // @param int value: The value to write.
  // @param bool force: Default to false. If true write to the buffer even if it is full.
  // @raises FullBufferException: if force == false and the buffer is full.
  void write(int value, {bool force = false}) {
    if (!force && (this.buffer_size + 1 > this.buffer.length)) {
      throw FullBufferException();
    }
    buffer[this.index] = value;
    this.index = (this.index + 1) % this.buffer.length;
    this.buffer_size = min(this.buffer.length, buffer_size + 1);

  }

  // Read from the circular buffer (also removes the item from the buffer)
  // @returns: int the value at the read position.
  // @raises EmptyBufferException: Thrown when the buffer has no data saved.
  int read() {
    if (this.buffer_size == 0) {
      throw EmptyBufferException();
    }
    int result = this.buffer[(this.index + this.buffer.length - this.buffer_size) % this.buffer.length];
    this.buffer_size--;
    return result;
  }

  // Clear or reset the Circular buffer to default state.
  void clear() {
    this.index = 0;
    this.buffer_size = 0;
  }

}
