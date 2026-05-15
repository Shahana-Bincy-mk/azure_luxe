class Offer {
  final String placeName;
  final String offerDetails;
  final String imagePath;
  final String originalPrice;
  final String discountedPrice;

  Offer({
    required this.placeName,
    required this.offerDetails,
    required this.imagePath,
    required this.originalPrice,
    required this.discountedPrice,
  });
}
final List<Offer>travelOffer=[
 Offer(
    placeName: "Fort Kochi",
    offerDetails: "Flat 20% Off on Heritage Walk Packages",
    imagePath: "assets/fort.jpg",
    originalPrice: "2500",
    discountedPrice: "2000",
  ),
  Offer(
    placeName: "Athirappally",
    offerDetails: "Save ₹500 on Rainforest Stay",
    imagePath: "assets/athira.jpg",
    originalPrice: "4500",
    discountedPrice: "4000",
  ),
  Offer(
    placeName: "Bekal Fort",
    offerDetails: "Buy 1 Get 1 Free on Guided Tours",
    imagePath: "assets/bekal.jpg",
    originalPrice: "1200",
    discountedPrice: "600",
  ),
  Offer(
    placeName: "Nelliyampathi",
    offerDetails: "15% Discount on Jeep Safari",
    imagePath: "assets/neya.jpg",
    originalPrice: "3000",
    discountedPrice: "2550",
  ),
  Offer(
    placeName: "Vagamon Hills",
    offerDetails: "Special Monsoon Offer: 10% Off",
    imagePath: "assets/vaga.jpg",
    originalPrice: "3500",
    discountedPrice: "3150",
  ),
  Offer(
    placeName: "Wayanad",
    offerDetails: "Exclusive Deal on Resort Booking",
    imagePath: "assets/waya.jpg",
    originalPrice: "5000",
    discountedPrice: "4200",
  ), 
];