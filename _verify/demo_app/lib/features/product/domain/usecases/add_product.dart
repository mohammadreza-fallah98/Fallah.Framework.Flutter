import 'package:fallah_core/fallah_core.dart';

import '../entities/product.dart';
import '../repositories/product_repository.dart';

class AddProduct {
  const AddProduct(this._repository);

  final ProductRepository _repository;

  /// Returns the new record id.
  Future<Result<int>> call(Product product) =>
      _repository.add(product);
}
