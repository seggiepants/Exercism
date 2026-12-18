class Meetup {
  // your code here...

  // Format a date in yyyy-mm-dd format.
  // @param DateTime date: The date to format.
  // @return: The date as a string in yyyy-mm-dd format where yyyy = four digit year, mm = two digit month and dd = two digit day of month.
  String FormatDate(DateTime date) {
    return '${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }

  // Calculate the date for a meetup. You pass in the month, year, week, and
  // day of the week, and the get the desired meetup date in yyyy-mm-dd format.
  // @param int year: An integer number that is a valid year 1900 - 9999 should work.
  // @param int month: A month number integer value betwen 1 (January) and 12 (December)
  // @param String week: Valid values are first, 1st, second, 2nd, third, 3rd, fourth, 4th,
  // fifth, 5th for a date on the first through fifth week of the month 
  // respectively. Last will give you a date during the last full week of the 
  // month. Each week starts on the first, and continues for seven days. It does
  // not restart on a Sunday. You also can pass in teenth to get a meeting 
  // scheduled for a specific date between the 13th and 19th of the month.    
  // day_of_week: Acceptable values are 'Monday', 'Tuesday', 'Wednesday', 
  // 'Thursday', 'Friday', 'Saturday', or 'Sunday' (case insensitive).
  String meetup({required int year, required int month, required String week, required String dayofweek}) {
    Duration one_day = Duration(days: 1);

    // Get the week formatted in lower case without trailing whitespace
    week = week.toLowerCase().trim();

    // Same with the day of the week
    dayofweek = dayofweek.toLowerCase().trim();
    DateTime day = DateTime.now();

    // Map string to output of weekday() 0 = Monday to Sunday == 6
    Map<String, int> day_of_week_map = {
        'monday': DateTime.monday
        , 'tuesday': DateTime.tuesday
        , 'wednesday': DateTime.wednesday
        , 'thursday': DateTime.thursday
        , 'friday': DateTime.friday
        , 'saturday': DateTime.saturday
        , 'sunday': DateTime.sunday
    };

    if (week == 'first' || week == '1st') {
      day = DateTime(year, month, 1);
      while (day.weekday != day_of_week_map[dayofweek]) {
        day = day.add(one_day);
      }
      return FormatDate(day);
    }
    
    if (week == 'second' || week == '2nd') {
      day = DateTime(year, month, 1).add(Duration(days: 7));
      while (day.weekday != day_of_week_map[dayofweek]) {
        day = day.add(one_day);
      }
      return FormatDate(day);
    }
    
    if (week == 'third' || week == '3rd') {
      day = DateTime(year, month, 1).add(Duration(days: 14));
      while (day.weekday != day_of_week_map[dayofweek]) {
        day = day.add(one_day);
      }
      return FormatDate(day);
    }
    
    if (week == 'fourth' || week == '4th'){
      day = DateTime(year, month, 1).add(Duration(days: 21));
      while (day.weekday != day_of_week_map[dayofweek]) {
        day = day.add(one_day);
      }
      return FormatDate(day);
    }
    
    if (week == 'fifth' || week == '5th') {
      day = DateTime(year, month, 1).add(Duration(days: 28));
      while (day.weekday != day_of_week_map[dayofweek]) {
        day = day.add(one_day);
        if (day.month != month) {
          return '';
        }
      }
      return FormatDate(day);
    }
    
    if (week == 'last') {
      if (month == 12) {
        day = DateTime(year + 1, 1, 1).add(Duration(days: -1));
      } else {
        day = DateTime(year, month + 1, 1).add(Duration(days: -1));
      }

      while (day.weekday != day_of_week_map[dayofweek]) {
        day = day.add(Duration(days: -1));
      }
      return FormatDate(day);
    }
    
    if (week == 'teenth') {
      day = DateTime(year, month, 13);
      while (day.weekday != day_of_week_map[dayofweek]) {
        day = day.add(one_day);
      }
      return FormatDate(day);
    }    
    return "";
  }  
}
