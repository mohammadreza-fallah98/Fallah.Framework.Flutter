import 'package:fallah_core/fallah_core.dart';
import 'package:fallah_network/fallah_network.dart';

import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';
import '../datasources/product_remote_data_source.dart';
import '../models/product_model.dart';

class ProductRepositoryImpl implements ProductRepository {
  const ProductRepositoryImpl(this._remote);

  final ProductRemoteDataSource _remote;

  @override
  Future<Result<PagedList<Product>>> getList(PageQuery query) => apiCall(
        () async => (await _remote.getList(query)).map((m) => m.toEntity()),
      );

  @override
  Future<Result<Product>> getById(int id) =>
      apiCall(() async => (await _remote.getById(id)).toEntity());

  @override
  Future<Result<int>> add(Product product) => apiCall(
        () => _remote.add(ProductModel.fromEntity(product)),
      );

  @override
  Future<Result<void>> edit(Product product) => apiCall(
        () => _remote.edit(ProductModel.fromEntity(product)),
      );

  @override
  Future<Result<void>> remove(int id) => apiCall(() => _remote.remove(id));
}
