import 'package:intl/intl.dart';

var onlyDateF = DateFormat("yy-MM-dd"); // 20-04-03
var date = DateFormat.yMd(); // 7/10/2020
var monthNameDate = DateFormat.yMMMMd('en_US'); // July 10, 1996
var dayMonthYear = DateFormat.yMMMEd(); // Fri, Apr 3, 2020
var onlyDay = DateFormat('EEEE'); // Sunday
var onlyMonth = DateFormat("MMMM"); // March
var onlyMonthThree = DateFormat("MMM"); // March
var onlyDate = DateFormat("dd"); // 03
var onlyDayThree = DateFormat('EEE'); // Sun
var onlyTime = DateFormat('h:mm a'); // 10:10 AM
var dateAndTime = DateFormat.yMd().add_jm(); // 7/10/1996 5:08 PM
var onlyHrs = DateFormat.Hm(); // 17:08

var monthYear = DateFormat("yMMM"); // Apr 2022
var dayMonth = DateFormat('EEEE, dd MMMM'); // Sunday, 07 July
var dateTime = DateFormat('d:MMM:y h:mm a');

/// 12:aug:2023 2:34 pm
