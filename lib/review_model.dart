
import 'dart:convert';

class ReviewModel {
  final String id;
  
  final String comment;
  final double rating;
  

  ReviewModel({
    required this.id,
   
    required this.comment,
    required this.rating,
   
  });

  
  factory ReviewModel.fromMap(Map<String, dynamic> map) {
    return ReviewModel(
      id: map['id'] ?? '',
     
      comment: map['comment'] ?? '',
      rating: (map['rating'] ?? 0.0).toDouble(),
      
    );
  }

  
  Map<String, dynamic> toMap() {
    return {
      'id': id,
     
      'comment': comment,
      'rating': rating,
      
    };
  }

  
  String toJson() => json.encode(toMap());

 
  factory ReviewModel.fromJson(Map<String,dynamic> source) {
   return ReviewModel.fromMap(source);}
}