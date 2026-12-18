import 'package:fallah_core/fallah_core.dart';

import '../entities/product.dart';
import '../repositories/product_repository.dart';

class GetProducts {
  const GetProducts(this._repository);

  final ProductRepository _repository;

  Future<Result<PagedList<Product>>> call(PageQuery query) =>
      _repository.getList(query);
}
