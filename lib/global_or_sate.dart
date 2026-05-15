import 'dart:convert';
import 'package:azure_luxe/saved_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
List<SavedModel> savedPlaces = [];

Future<void> saveData() async {
  final prefs = await SharedPreferences.getInstance();
  List<String> jsonList = savedPlaces.map((item) => jsonEncode(item.toMap())).toList();
  await prefs.setStringList('saved_items', jsonList);
}


Future<void> loadData() async {
  final prefs = await
   SharedPreferences.getInstance();
  List<String>? jsonList =
   prefs.getStringList('saved_items');
  if (jsonList != null) {
    savedPlaces =jsonList.map((item)=>
    SavedModel .fromMap (jsonDecode(item)))
    .toList()
    .cast<SavedModel>();
  }
}