// Exercise: Food Chain (I know an old lady who swallowed a fly)

// A link in the animal food chain.
class Link {
  String animal;
  String exclamation;
  String extra;

  // Initialize the data class  
  // @param String animal: The animal swallowed.
  // @param String exclamation: The reaction to swallowing the animal.
  // @param String extra: Extra flavor text when describing the animal in the chain (only used for the spider)
  Link(this.animal, this.exclamation, this.extra);
}

// Class to recite the nursery rhym "I know an old lady who swallowed a fly."
class FoodChain {
  // Put your code here

  // Recite a subset of lyrics to the nursery rhyme "I know an old lady who swallowed a fly".
  // To get the whole thing pass 1 and 8 as start and stop. Verses out of range are NOT handled.
  // @param int start: The verse to start with.
  // @param int end: The verse to end with.
  // @return List<String>: The lines of the nursery rhyme with a blank line between verses.
  List<String> recite(int start, int end) {
    List<String> result = [];

    List<Link> chain = [
      Link("fly", "", ""),
      Link("spider", "It wriggled and jiggled and tickled inside her.", " that wriggled and jiggled and tickled inside her"),
      Link("bird", "How absurd to swallow a bird!", ""),
      Link("cat", "Imagine that, to swallow a cat!", ""),
      Link("dog", "What a hog, to swallow a dog!", ""),
      Link("goat", "Just opened her throat and swallowed a goat!", ""),
      Link("cow", "I don't know how she swallowed a cow!", ""),
      Link("horse", "She's dead, of course!", ""),
    ];


    for(int i = start - 1; i < end; i++) {
      if (i >= start) {
        result.add("");
      }
      String animal = chain[i].animal;
      String exclamation = chain[i].exclamation;
      result.add("I know an old lady who swallowed a ${animal}.");
      if (exclamation.length > 0) {
        result.add(exclamation);
      }
      if (animal != "horse") {
        for(int n = i - 1; n >= 0; n--) {
          result.add("She swallowed the ${chain[n + 1].animal} to catch the ${chain[n].animal}${chain[n].extra}.");
        }
        result.add("I don't know why she swallowed the fly. Perhaps she'll die.");
      }
    }
    return result;
  }
}
