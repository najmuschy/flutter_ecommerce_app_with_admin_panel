class ProductRatingModel{
  final String userId;
  final double rating;

  //<editor-fold desc="Data Methods">
  const ProductRatingModel({
    required this.userId,
    required this.rating,
  });


  Map<String, dynamic> toMap() {
    return {
      'userId': this.userId,
      'rating': this.rating,
    };
  }

  factory ProductRatingModel.fromMap(Map<String, dynamic> map) {
    return ProductRatingModel(
      userId: map['userId'] as String,
      rating: (map['rating'] as num).toDouble(),
    );
  }


//</editor-fold>
}