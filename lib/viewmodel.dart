import 'package:command_valuenotifier/command_value_notifier.dart';
import 'package:command_valuenotifier/product_repository.dart';
import 'package:command_valuenotifier/result.dart';

class Viewmodel {
  final ProductRepository _productRepository;
  Viewmodel(this._productRepository);

  List<Product> _products = [];

  List<Product> get products => _products;

  late final command = Command0(_getValue);

  Future<Result<List<Product>>> _getValue() async {
    final result = await _productRepository.get();

    switch (result) {
      case Ok<List<Product>>():
        _products = result.value;
        return result;
      case Error():
        return result;
    }
  }
}

class Product {}
