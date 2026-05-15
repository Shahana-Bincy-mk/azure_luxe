class SavedModel {
  final String name;
  final String image;
  final String location;
  final int Price; 

  
  SavedModel({
    required this.name,
    required this.image,
    required this.location,
    required this.Price,
  });

  
  Map<String, dynamic> toMap()  {
    return{
        'name': name,
        'image': image,
        'location': location,
        'Price': Price,
      };
  }

  
  factory SavedModel.fromMap(Map<String, dynamic> Map) {
    return SavedModel(
      name: Map['name'],
      image: Map['image'],
      location: Map['location'],
      Price: Map['Price'],
    );
  }
}