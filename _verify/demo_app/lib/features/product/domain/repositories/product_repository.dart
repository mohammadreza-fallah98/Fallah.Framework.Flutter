import 'package:fallah_core/fallah_core.dart';

import '../entities/product.dart';

abstract interface class ProductRepository {
  Future<Result<PagedList<Product>>> getList(PageQuery query);
  Future<Result<Product>> getById(int id);
  Future<Result<int>> add(Product product);
  Future<Result<void>> edit(Product product);
  Future<Result<void>> remove(int id);
}
