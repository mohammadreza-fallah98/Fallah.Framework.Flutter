import 'package:fallah_core/fallah_core.dart';

import '../entities/product.dart';
import '../repositories/product_repository.dart';

class EditProduct {
  const EditProduct(this._repository);

  final ProductRepository _repository;

  Future<Result<void>> call(Product product) =>
      _repository.edit(product);
}
