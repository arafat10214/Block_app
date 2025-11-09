import 'package:flutter/material.dart';

class BookmarkProvider extends ChangeNotifier {
  final List<Map<String, String>> _bookmarks = [];

  List<Map<String, String>> get bookmarks => _bookmarks;

  // ---------- Add or Remove Bookmark ---------- //
  void toggleBookMarks(Map<String, String> blog) {
    final exists = _bookmarks.any((item) => item["title"] == blog["title"]);

    if (exists) {
      _bookmarks.removeWhere((item) => item["title"] == blog["title"]);
    } else {
      _bookmarks.add(blog);
    }

    notifyListeners();
  }

  // ---------- Check if a blog is already bookmarked ---------- //
  bool isBookMarked(String title) {
    return _bookmarks.any((item) => item["title"] == title);
  }
}
