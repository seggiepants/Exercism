// Exercise: Relative Distance
class RelativeDistance {
  // Put your code here
  Map<String, List<String>> familyTree;
  RelativeDistance(this.familyTree);

  // Find parents, children, and siblings of a given name (one degree of separation)
  // @param Map<String, List<String>> tree: Map of family tree members. Key is name, and value is an array of their children.
  // @param String name: The name of the person you are finding direct relatives of.
  // @returns: An array containing the children, parents and siblings of name, not including name.
  List<String> oneDegree(Map<String, List<String>> tree,  String name)  {
    List<String> ret = [];
    
    // children
    List<String>? children = tree[name];
    if (children != null) {
      ret.addAll(children);
    }

    // Parents & siblings
    tree.forEach((person, children) {
      if (children.contains(name)) {
        ret.add(person);
        ret.addAll(children);
      }
    });
    return ret.where((element) => element != name).toList();
  }

  // Find the number of degrees of separation between two names in a family tree.
  // @param String personA: The first of the people you are trying to find a path between.
  // @param String personB: The second of the people you are trying to find a path between.
  // @returns: -1 if no relation in family tree. Otherwise the number of steps between person A and person B.
  int degreesOfSeparation(String personA, String personB) {
    List<String> familyA = [personA];
    List<String> familyB = [personB];
    List<String> newFamilyA = oneDegree(familyTree, personA);
    List<String> newFamilyB = oneDegree(familyTree, personB);
    int distance = 0;

    while (true) {
      distance++;
      familyA.addAll(newFamilyA);
      familyB.addAll(newFamilyB);

      if (familyA.contains(personB) && familyB.contains(personA)) {
        return distance;
      }

      // Get the next set of relatives from the new search set
      List<String> nextFamilyA = [];
      for(String person in newFamilyA) {
        nextFamilyA.addAll(oneDegree(familyTree, person));
      }

      List<String> nextFamilyB = [];
      for(String person in newFamilyB) {
        nextFamilyB.addAll(oneDegree(familyTree, person));
      }
    
      // set the new search list. Only include names we haven't searched yet.
      newFamilyA = nextFamilyA.where((element) => !familyA.contains(element)).toList();
      newFamilyB = nextFamilyB.where((element) => !familyB.contains(element)).toList();

      // if no new names they are not related
      if (newFamilyA.length + newFamilyB.length == 0) {
          return -1;
      }
    }
  }
}
