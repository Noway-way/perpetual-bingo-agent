// import 'package:awra_games/models/history_item.dart';

// class HelperFunctions {
//   /// Function to filter dates based on a given week
//   static List<DateTime> filterDatesByWeek(
//       List<DateTime> dates, DateTime targetDate) {
//     // Get the start of the week for the target date
//     DateTime targetWeekStart =
//         targetDate.subtract(Duration(days: targetDate.weekday));

//     // Filter the dates list for dates in the same week
//     return dates.where((date) {
//       return date.isAfter(targetWeekStart);
//     }).toList();
//   }

//   static int sumUsingLoop(List<int> numbers) {
//     int sum = 0;
//     for (int number in numbers) {
//       sum += number;
//     }
//     return sum;
//   }

//   static List<int> extractUniqueMonths(List<HistoryItem> histories) {
//     // Use a Set to keep track of unique month names
//     Set<int> monthsSet = {};

//     // Format months as strings and add them to the set
//     for (HistoryItem history in histories) {
//       monthsSet.add(history.date.month); // Full month name
//     }

//     // Convert the set to a sorted list and return
//     return monthsSet.toList()..sort();
//   }
// }
