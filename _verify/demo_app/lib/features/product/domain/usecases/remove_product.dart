import 'package:fallah_core/fallah_core.dart';

import '../repositories/product_repository.dart';

class RemoveProduct {
  const RemoveProduct(this._repository);

  final ProductRepository _repository;

  Future<Result<void>> call(int id) => _repository.remove(id);
}
