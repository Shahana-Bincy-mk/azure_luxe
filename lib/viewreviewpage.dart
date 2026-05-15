import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'review_model.dart'; 

class ViewReviewPage extends StatefulWidget {
  const ViewReviewPage({super.key});

  @override
  State<ViewReviewPage> createState() => _ViewReviewPageState();
}

class _ViewReviewPageState extends State<ViewReviewPage> {
  
  List<ReviewModel> reviewsList = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
   
    _fetchReviews();
  }

  Future<void> _fetchReviews() async {
    final prefs = await SharedPreferences.getInstance();
    
    
    List<String> reviewData = prefs.getStringList('all_reviews_data') ?? [];

    setState(() {
     
      reviewsList.clear(); 
      
      
      for (var item in reviewData) {
        try{
          Map<String,dynamic>reviewMap =jsonDecode(item);
          reviewsList.add(ReviewModel.fromJson(reviewMap));
        } catch (e){
          print("Error decoding review:$e");
        }
        
      }
     isLoading =false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("View Reviews",style: TextStyle(color: Colors.white),),
        backgroundColor: const Color(0xFF1B3A57), 
         iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : reviewsList.isEmpty
              ? const Center(child: Text("No reviews yet!"))
              : ListView.builder(
                  padding: const EdgeInsets.all(10),
                  itemCount: reviewsList.length,
                  itemBuilder: (context, index) {
                    
                    final review = reviewsList[reviewsList.length - 1 - index];
                    
                    return Card(
                      margin: const EdgeInsets.only(bottom: 10),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: Colors.amber,
                          child: Text(review.rating.toString(), 
                            style: const TextStyle(color: Colors.white)),
                        ),
                        title: const Text("Rating with Stars", 
                          style: TextStyle(fontWeight: FontWeight.bold)),
                        subtitle: Text(review.comment),
                        trailing: const Icon(Icons.star, color: Colors.amber),
                      ),
                    );
                  },
                ),
    );
  }
}