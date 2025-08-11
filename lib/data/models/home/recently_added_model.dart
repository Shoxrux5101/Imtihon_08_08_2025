class RecentlyAddedModel {
  final int id;
  final int categoryId;
  final String title;
  final String description;
  final String photo;
  final int timeRequired;
  final double rating;

  RecentlyAddedModel({
    required this.id,
    required this.categoryId,
    required this.title,
    required this.description,
    required this.photo,
    required this.timeRequired,
    required this.rating,
  });

  factory RecentlyAddedModel.fromJson(Map<String, dynamic> json) {
    return RecentlyAddedModel(
      id: json['id'],
      categoryId: json['categoryId'],
      title: json['title'],
      description: json['description'],
      photo: json['photo'],
      timeRequired: json['timeRequired'],
      rating:( json['rating']as num).toDouble(),
    );
  }
}
