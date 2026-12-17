import unicodedata
# Exercise: Micro Blog.

TRUNCATE_LEN = 5

# Truncate a unicode string to TRUNCATE_LEN characters (each character may be multiple bytes)
# @param string text: Unicode string to truncate.
# @returns string: of up to TRUNCATE_LEN characters with leading/trailing spaces removed.
def truncate(text):
    ret = ''
    count = 0
    for char in unicodedata.iter_graphemes(text):
        ret += str(char)
        count += 1
        if count >= TRUNCATE_LEN:
            break
    return ret.strip()
