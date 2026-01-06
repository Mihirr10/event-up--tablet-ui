import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DateUtilsHelper {
  static String formatDateDMY(String date) {
    try {
      final parsedDate = DateTime.parse(date);
      return DateFormat('dd-MM-yyyy').format(parsedDate);
    } catch (e) {
      return date;
    }
  }

  static String formatDateToDisplay(String dateString) {
    try {
      DateTime date = DateTime.parse(dateString);
      return DateFormat('dd MMM yyyy').format(date);
    } catch (e) {
      debugPrint("Error formatting date: $e");
      return '';
    }
  }
}
