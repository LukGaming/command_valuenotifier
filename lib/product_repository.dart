import 'package:command_valuenotifier/result.dart';
import 'package:command_valuenotifier/viewmodel.dart';

class ProductRepository {
  Future<Result<List<Product>>> get() async {
    await Future.delayed(Duration(seconds: 2));
    return Result.ok(List.generate(
      20,
      (index) => Product(),
    ).toList());
  }
}
