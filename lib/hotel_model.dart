class Hotel {
  final String name;     
  final String location; 
  final String price;     
  final String rating;    
  final String imagePath; 
  final String category; 

 
  Hotel({
    required this.name,
    required this.location,
    required this.price,
    required this.rating,
    required this.imagePath,
    required this.category,
  });
}
List<Hotel> hotelList = [
  // --- 1. RESORTS ---
  Hotel(
    name: "Grand Azure Resort",
    location: "Kochi, Kerala",
    price: "₹7500",
    rating: "4.8",
    imagePath: "assets/kochiazuer.jpg",
    category: "Resorts",
  ),
  Hotel(
    name: "Ocean Blue Resort",
    location: "Varkala, Kerala",
    price: "₹8000",
    rating: "4.9",
    imagePath: "assets/blue.jpg",
    category: "Resorts",
  ),
  Hotel(
    name: "Green Valley Resort",
    location: "Munnar, Kerala",
    price: "₹6500",
    rating: "4.7",
    imagePath: "assets/green.jpg",
    category: "Resorts",
  ),
  Hotel(
    name: "Zuri Kumarakom Resort",
    location: "Kottayam, Kerala",
    price: "₹15000",
    rating: "4.9",
    imagePath: "assets/zuri.jpg",
    category: "Resorts",
  ),
  Hotel(
    name: "Vythiri Resort",
    location: "Wayanad, Kerala",
    price: "₹12000",
    rating: "4.8",
    imagePath: "assets/vythiri.jpg",
    category: "Resorts",
  ),

  // --- 2. VILLAS ---
  Hotel(
    name: "Luxe Villa",
    location: "Munnar, Kerala",
    price: "₹12000",
    rating: "4.9",
    imagePath: "assets/villamunnar.jpg",
    category: "Villas",
  ),
  Hotel(
    name: "Cloud9 Villa",
    location: "Vagamon, Kerala",
    price: "₹10000",
    rating: "4.8",
    imagePath: "assets/cloud9.jpg",
    category: "Villas",
  ),
  Hotel(
    name: "The Heritage Villa",
    location: "Thrissur, Kerala",
    price: "₹9500",
    rating: "4.7",
    imagePath: "assets/the.jpg",
    category: "Villas",
  ),
  Hotel(
    name: "Private Pool Villa",
    location: "Marari, Kerala",
    price: "₹15000",
    rating: "5.0",
    imagePath: "assets/private.jpg",
    category: "Villas",
  ),
  Hotel(
    name: "Sunset Villa",
    location: "Kovalam, Kerala",
    price: "₹11000",
    rating: "4.8",
    imagePath: "assets/lam.jpg",
    category: "Villas",
  ),

  // --- 3. BUDGET ---
  Hotel(
    name: "Backpackers Inn",
    location: "Fort Kochi, Kerala",
    price: "₹1200",
    rating: "4.2",
    imagePath: "assets/inn.jpg",
    category: "Budget",
  ),
  Hotel(
    name: "Travelers Lodge",
    location: "Calicut, Kerala",
    price: "₹1500",
    rating: "4.0",
    imagePath: "assets/lodge.jpg",
    category: "Budget",
  ),
  Hotel(
    name: "City Stay Hotel",
    location: "Trivandrum, Kerala",
    price: "₹1800",
    rating: "4.3",
    imagePath: "assets/sity.jpg",
    category: "Budget",
  ),
  Hotel(
    name: "Green Leaf Stay",
    location: "Idukki, Kerala",
    price: "₹2000",
    rating: "4.4",
    imagePath: "assets/leaf.jpg",
    category: "Budget",
  ),
  Hotel(
    name: "Lavender Stay",
    location: "Palakkad, Kerala",
    price: "₹1500",
    rating: "4.1",
    imagePath: "assets/lavander.jpg",
    category: "Budget",
  ),
];