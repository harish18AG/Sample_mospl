/// MOSPL - Premium AI-integrated leather commerce app.
/// Production Flutter source for the onlinemadras.com mobile experience.
/// Expanded implementation coverage for customer, admin, Firebase, and Jenny AI flows.
/// Keep Firebase-ready logic and dummy-data fallbacks compatible across environments.
/// Customer-facing commerce amounts should render in Indian Rupees (INR).

import 'package:flutter/foundation.dart';
import '../data/dummy_data.dart';
import '../models/models.dart';
import '../services/product_service.dart';

class ProductProvider extends ChangeNotifier {
  final ProductService _service;
  List<ProductModel> products = DummyData.products;
  List<CategoryModel> categories = DummyData.categories;
  ProductProvider(this._service);
  Future<void> load({String? categoryName}) async { products = await _service.products(categoryName: categoryName).first.timeout(const Duration(seconds: 2), onTimeout: () => DummyData.products); notifyListeners(); }
  List<ProductModel> featured() => products.where((p) => p.isFeatured).toList();
  Future<List<ProductModel>> search(String term) => _service.search(term);
}
