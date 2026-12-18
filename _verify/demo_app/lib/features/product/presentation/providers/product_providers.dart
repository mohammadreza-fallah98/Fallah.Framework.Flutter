import 'dart:async';

import 'package:fallah_core/fallah_core.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:demo_app/core/network/dio_provider.dart';

import '../../data/datasources/product_remote_data_source.dart';
import '../../data/repositories/product_repository_impl.dart';
import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';
import '../../domain/usecases/add_product.dart';
import '../../domain/usecases/edit_product.dart';
import '../../domain/usecases/get_product.dart';
import '../../domain/usecases/get_products.dart';
import '../../domain/usecases/remove_product.dart';

part 'product_providers.g.dart';

@riverpod
ProductRemoteDataSource productRemoteDataSource(Ref ref) =>
    ProductRemoteDataSource(ref.watch(dioProvider));

@riverpod
ProductRepository productRepository(Ref ref) =>
    ProductRepositoryImpl(ref.watch(productRemoteDataSourceProvider));

@riverpod
GetProducts getProducts(Ref ref) =>
    GetProducts(ref.watch(productRepositoryProvider));

@riverpod
GetProduct getProduct(Ref ref) =>
    GetProduct(ref.watch(productRepositoryProvider));

@riverpod
AddProduct addProduct(Ref ref) =>
    AddProduct(ref.watch(productRepositoryProvider));

@riverpod
EditProduct editProduct(Ref ref) =>
    EditProduct(ref.watch(productRepositoryProvider));

@riverpod
RemoveProduct removeProduct(Ref ref) =>
    RemoveProduct(ref.watch(productRepositoryProvider));

/// Unwraps a [Result] for AsyncValue-based providers: the UI receives the
/// [Failure] as the error object.
T _unwrap<T>(Result<T> result) => switch (result) {
      Success(:final value) => value,
      Error(:final failure) => throw failure,
    };

/// Accumulated pages of the list plus the load-more flag.
class ProductListState {
  const ProductListState({required this.page, this.isLoadingMore = false});

  final PagedList<Product> page;
  final bool isLoadingMore;

  List<Product> get items => page.items;
  bool get hasMore => page.hasNext;
}

@riverpod
class ProductList extends _$ProductList {
  @override
  Future<ProductListState> build() async =>
      ProductListState(page: await _fetch(const PageQuery()));

  Future<PagedList<Product>> _fetch(PageQuery query) async =>
      _unwrap(await ref.read(getProductsProvider).call(query));

  /// Appends the next page. A failed page keeps the current list; pull to
  /// refresh to retry.
  Future<void> loadMore() async {
    final current = state.value;
    if (current == null || current.isLoadingMore || !current.hasMore) return;

    state = AsyncData(ProductListState(page: current.page, isLoadingMore: true));
    try {
      final next = await _fetch(
        PageQuery(page: current.page.page + 1, pageSize: current.page.pageSize),
      );
      state = AsyncData(
        ProductListState(
          page: PagedList(
            items: [...current.items, ...next.items],
            totalCount: next.totalCount,
            page: next.page,
            pageSize: next.pageSize,
          ),
        ),
      );
    } on Failure {
      state = AsyncData(ProductListState(page: current.page));
    }
  }
}

@riverpod
Future<Product> productDetail(Ref ref, int id) async =>
    _unwrap(await ref.watch(getProductProvider).call(id));

/// Create / edit / delete. `state.isLoading` drives the disabled submit
/// button. Each method returns the [Failure] (or null on success); on success
/// the affected providers are invalidated.
@riverpod
class ProductMutation extends _$ProductMutation {
  @override
  FutureOr<void> build() {}

  Future<Failure?> save(Product product, {required bool isNew}) async {
    state = const AsyncLoading();
    final Result<Object?> result = isNew
        ? await ref.read(addProductProvider).call(product)
        : await ref.read(editProductProvider).call(product);
    state = const AsyncData(null);

    return result.fold<Failure?>(
      (_) {
        ref.invalidate(productListProvider);
        if (!isNew) ref.invalidate(productDetailProvider(product.id));
        return null;
      },
      (failure) => failure,
    );
  }

  Future<Failure?> remove(int id) async {
    state = const AsyncLoading();
    final result = await ref.read(removeProductProvider).call(id);
    state = const AsyncData(null);

    return result.fold<Failure?>(
      (_) {
        ref.invalidate(productListProvider);
        return null;
      },
      (failure) => failure,
    );
  }
}
