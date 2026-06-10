import 'package:flutter/material.dart';
import '../models/product.dart';
import '../services/api_service.dart';

class ProductProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<Product> _product = [];
  bool _isLoading = false;
  String? _errorMessage = '';
  String _selectedCategory = 'all';

  final List<Map<String, String>> categories = [
    {'key': 'all', 'label': 'Semua'},
    {'key': 'beauty', 'label': 'Cosmetics'},
    {'key': 'furniture', 'label': 'Furniture'},
    {'key': 'groceries', 'label': 'Food'},
  ];
  List<Product> get products => _product;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  String get selectedCategory => _selectedCategory;

  Future<void> fetchProducts(String category) async {
    _selectedCategory = category;
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _product = await _apiService.getProducts(category);
    } catch (e) {
      _errorMessage = ('gagal memuat produk');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
