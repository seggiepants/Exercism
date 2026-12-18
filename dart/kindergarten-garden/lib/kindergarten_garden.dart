// Exercise: Kindergarten Garden

enum Plant {
  radishes,
  clover,
  violets,
  grass,
}

enum Student {
  Alice,
  Bob,
  Charlie,
  David,
  Eve,
  Fred,
  Ginny,
  Harriet,
  Ileana,
  Joseph,
  Kincaid,
  Larry,
}

// Model a Kindergarten two row windowsill garden
class KindergartenGarden {
  // your code here
  late List<String> garden;

  // Initialize the kindergarten garden
  // @param String layout: The garden layout with \n between rows.
  KindergartenGarden(String layout) {
    this.garden = layout.split('\n');
  }

  // Return a list of plants for a given student.
  // @param Student student: The student to lookup plants for.
  // @return List<Plant>: A list of the student's plants (if any).
  List<Plant> plants(Student student) {
    List<Plant> plants = [];

    Map<String, Plant> lookup = {
      'R': Plant.radishes,
      'C': Plant.clover,
      'V': Plant.violets,
      'G': Plant.grass,
    };

    for (String row in this.garden) {      
      int index = student.index * 2;
      for(String plant in row.substring(index, index + 2).split('')) {
        Plant? current = lookup[plant];
        if (current != null) {
          plants.add(current);        
        }
      }
    }

    return plants;
  }
}
