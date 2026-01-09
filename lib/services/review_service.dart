import 'package:flutter/material.dart';

class ReviewService extends ChangeNotifier {
  void submitReview(String bookingId, int rating, String comments) {
    // In a real app this would call an API; here we just notify listeners.
    notifyListeners();
  }
}

