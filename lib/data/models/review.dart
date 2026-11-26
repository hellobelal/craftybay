class Review {
  final String name, comment;
  final int rating;
  Review({required this.name, required this.comment, this.rating = 5});
  factory Review.fromJson(Map<String, dynamic> j) => Review(
      name: j['reviewerName'] ?? 'User', comment: j['comment'] ?? '', rating: (j['rating'] ?? 5).toInt());
  Map<String, dynamic> toJson() => {'reviewerName': name, 'comment': comment, 'rating': rating};
}
