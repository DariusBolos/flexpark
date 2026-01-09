import 'package:flutter/material.dart';
import '../models/car.dart';

class Review {
  final String id;
  final String bookingId;
  final String itemId; // car id or parking spot id
  final String itemName;
  final ListingType itemType;
  final int rating;
  final String comment;
  final DateTime createdAt;

  Review({
    required this.id,
    required this.bookingId,
    required this.itemId,
    required this.itemName,
    required this.itemType,
    required this.rating,
    required this.comment,
    required this.createdAt,
  });
}

class ReviewService extends ChangeNotifier {
  static final ReviewService _instance = ReviewService._internal();
  factory ReviewService() => _instance;
  ReviewService._internal();

  final List<Review> _reviews = [];

  List<Review> getReviewsForItem(String itemId) =>
      _reviews.where((r) => r.itemId == itemId).toList(growable: false);

  void addReview(Review review) {
    _reviews.add(review);
    notifyListeners();
  }

  void clear() {
    _reviews.clear();
    notifyListeners();
  }
}
