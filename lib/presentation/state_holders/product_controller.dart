import 'package:get/get.dart';
import 'package:product_dashboard/data/services/network_caller.dart';
import 'package:product_dashboard/data/model/network_response.dart';
import 'package:product_dashboard/data/model/product_model.dart';
import 'package:product_dashboard/data/utils/urls.dart';

class ProductController extends GetxController {
  bool _inProgress = false;
  bool get inProgress => _inProgress;
  String? _errorMessage;
  String? get errorMessage => _errorMessage;
  List<ProductModel> _productList = [];
  List<ProductModel> _filteredProductList = [];

  List<ProductModel> get productList => _filteredProductList;

  String _searchQuery = '';
  String _selectedCategory = 'All';

  Future<bool> getProducts() async {
    _inProgress = true;
    bool isSuccess = false;
    update();
    NetworkResponse response = await NetworkCaller().getRequest(
      url: Urls.productsUrl,
    );
    if (response.isSuccess) {
      isSuccess = true;
      _errorMessage = null;
      if (response.responseData is List) {
        _productList = (response.responseData as List)
            .map((e) => ProductModel.fromJson(e))
            .toList();
        _filteredProductList = _productList;
      } else {
        _productList = [];
        _filteredProductList = [];
      }
    } else {
      _errorMessage = response.errorMessage;
    }
    _inProgress = false;
    update();
    return isSuccess;
  }

  void searchProducts(String query) {
    _searchQuery = query.toLowerCase();
    _applyFilters();
  }

  void filterByCategory(String category) {
    _selectedCategory = category;
    _applyFilters();
  }

  void _applyFilters() {
    _filteredProductList = _productList.where((product) {
      final matchesSearch =
          product.title?.toLowerCase().contains(_searchQuery) ?? false;
      final matchesCategory = _selectedCategory == 'All'
          ? true
          : product.category?.toLowerCase() == _selectedCategory.toLowerCase();
      return matchesSearch && matchesCategory;
    }).toList();
    update();
  }
}
