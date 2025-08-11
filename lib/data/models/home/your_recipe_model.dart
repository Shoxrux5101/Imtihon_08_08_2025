
class YourRecipeModel {
  final int id;
  final String title;
  final String photo;
  final num timeRequired;
  final num rating;

  YourRecipeModel({
    required this.id,
    required this.title,
    required this.photo,
    required this.timeRequired,
    required this.rating,
  });
  factory YourRecipeModel.fromJson(Map<String, dynamic> json) {
    return YourRecipeModel(
      id: json['id'],
      title: json['title'],
      photo: json['photo'] ,
      timeRequired: json['timeRequired'] ,
      rating: json['rating'] ,
    );
  }
  Map<String, dynamic> toJson() => {
    'title': title,
    'photo': photo,
    'timeRequired': timeRequired,
    'rating': rating,
  };
}
