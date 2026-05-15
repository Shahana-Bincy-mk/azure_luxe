import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'review_model.dart'; 

class ReviewsPage extends StatefulWidget {
  @override
  _ReviewsPageState createState() => _ReviewsPageState();
}

class _ReviewsPageState extends State<ReviewsPage> {
  final TextEditingController _commentController = TextEditingController();
  double _currentRating = 1.0;

  
  Future<void> _submitReview() async {
    String comment = _commentController.text.trim();

    if (comment.isEmpty) return;

    final prefs = await SharedPreferences.getInstance();
    
   
    List<String> savedReviews = prefs.getStringList('all_reviews_data') ?? [];

    
    ReviewModel newReview = ReviewModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      comment: comment,
      rating: _currentRating,
    );

    
    savedReviews.add(newReview.toJson());
    await prefs.setStringList('all_reviews_data', savedReviews);

   
    _commentController.clear();
    setState(() {
      _currentRating = 1.0;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Review saved successfully!")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Reviews Page",
        style: TextStyle(color: Colors.white),),
        backgroundColor: Color(0xFF1E3A5F) ,
         iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            RatingBar.builder(
   initialRating: 3,
   minRating: 1,
   direction: Axis.horizontal,
   allowHalfRating: false, 
   itemCount: 5,
   itemPadding: EdgeInsets.symmetric(horizontal: 4.0),
   itemBuilder: (context, _) => Icon(
     Icons.star,
     color: Colors.amber,
   ),
   onRatingUpdate: (rating) {
     setState(() {
       _currentRating = rating; 
     });
   },
),
 SizedBox(height: 20),
            Text(
              "Write your review",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            TextField(
              controller: _commentController,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: "Leave a review...",
                border: OutlineInputBorder(),
              ),
            ),
           
           
            SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: _submitReview,
                style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF1E3A5F)),
                child: Text("Submit review", style: TextStyle(color: Colors.white,
                fontSize: 15)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}