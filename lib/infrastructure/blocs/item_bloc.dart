import 'package:flutter/material.dart';
import 'package:shop_mall_afrik/index.dart';

class ItemBloc with ChangeNotifier {
  final List<Product> items = [];
  final List<Category> categories = [];
  final List<FeatureModel> features = [];
  final List<PurposeModel> purposes = [];
  Product selectedItem = Product();

  void updateItems(dynamic products) {
    try{
      debugPrint("Updating items with data: $products");
      items.clear();
      for (var product in products) {
        items.add(Product.fromJson(product));
      }
      debugPrint("Items updated successfully: ${items.map((e) => e.toJson()).toList()}");
    } catch (e) {
      debugPrint("Error updating items: $e");
    }
    notifyListeners();
  }

  void updateSelectedItem(dynamic item){
    try{
      selectedItem = Product.fromJson(item);
    } catch (e) {
      debugPrint("Error updating selected item: $e");
    }
    notifyListeners();
  }

  void updateCategories(dynamic categoriesData){
    try{
      categories.clear();
      for (var category in categoriesData) {
        categories.add(Category.fromJson(category));
      }
    } catch (e) {
      debugPrint("Error updating categories: $e");
    }
    notifyListeners();
  }

  void updateFeatures(dynamic featuresData){
    try{
      features.clear();
      for (var feature in featuresData) {
        features.add(FeatureModel.fromJson(feature));
      }
    } catch (e) {
      debugPrint("Error updating features: $e");
    }
    notifyListeners();
  }

  void updatePurposes(dynamic purposesData){
    try{
      purposes.clear();
      for (var purpose in purposesData) {
        purposes.add(PurposeModel.fromJson(purpose));
      }
    } catch (e) {
      debugPrint("Error updating purposes: $e");
    }
    notifyListeners();
  }

  void resetBloc(){
    categories.clear();
    items.clear();
    selectedItem = Product();
    notifyListeners();
  }
}