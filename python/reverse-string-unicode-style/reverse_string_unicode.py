import unicodedata

def reverse(text):
    """
    Reverse a unicode string which may have multi-byte characters
    @param string text: The text to reverse
    @return: The reversed text
    """
    chars = [str(segment) for segment in unicodedata.iter_graphemes(text)]
    chars.reverse()
    return ''.join(chars)

