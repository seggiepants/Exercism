// Exercise: Grade School

// A school roster of students and their grade
class GradeSchool {
  // your code here ...
  Map<int, List<String>> gradeStudent = {};

  // Return a roster of all students in the school sorted first by grade then by student.
  // @return List<String>: The students sorted by grade then by name.
  List<String> roster() {
    List<int> grades = gradeStudent.keys.toList();
    grades.sort((a, b) => a.compareTo(b));
    List<String> result = [];
    for(int grade in grades) {
      List<String> students = gradeStudent[grade]!;
      students.sort((a, b) => a.compareTo(b));
      result.addAll(students);
    }
    return result;
  }

  // Add a list of students in a list of (Name, Grade) records to the roster.
  // @param List<(String, int)> newStudents: The students to add and the grades to add them to.
  // @return List<bool>: A list of true/false values where each entry says if the student was added sucessfully or not.
  List<bool> add(List<(String, int)> newStudents) {
    List<bool> result = [];
    for ((String, int) pair in newStudents) {
      if (roster().contains(pair.$1)) {
        result.add(false);
      } else {
        if (!gradeStudent.keys.contains(pair.$2)) {
          gradeStudent[pair.$2] = [];
        }
        gradeStudent[pair.$2]!.add(pair.$1);
        result.add(true);
      }
    }
    return result;
  }

  // Return the list of students in a given grade.
  // @param int gradeNum: The grade of students to extract
  // @return List<String>: A sorted list of students in the given grade.
  List<String> grade(int gradeNum) {
    List<String> result = [];
    if (gradeStudent.keys.contains(gradeNum)) {
      result = [...gradeStudent[gradeNum]!];
      result.sort((a, b) => a.compareTo(b));
    }
    return result;
  }
}
