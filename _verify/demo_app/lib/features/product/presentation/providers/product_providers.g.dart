// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(productRemoteDataSource)
const productRemoteDataSourceProvider = ProductRemoteDataSourceProvider._();

final class ProductRemoteDataSourceProvider
    extends
        $FunctionalProvider<
          ProductRemoteDataSource,
          ProductRemoteDataSource,
          ProductRemoteDataSource
        >
    with $Provider<ProductRemoteDataSource> {
  const ProductRemoteDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'productRemoteDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$productRemoteDataSourceHash();

  @$internal
  @override
  $ProviderElement<ProductRemoteDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ProductRemoteDataSource create(Ref ref) {
    return productRemoteDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ProductRemoteDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ProductRemoteDataSource>(value),
    );
  }
}

String _$productRemoteDataSourceHash() =>
    r'3824705f694109d19bc761b06ca2769ec7deaa7f';

@ProviderFor(productRepository)
const productRepositoryProvider = ProductRepositoryProvider._();

final class ProductRepositoryProvider
    extends
        $FunctionalProvider<
          ProductRepository,
          ProductRepository,
          ProductRepository
        >
    with $Provider<ProductRepository> {
  const ProductRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'productRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$productRepositoryHash();

  @$internal
  @override
  $ProviderElement<ProductRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ProductRepository create(Ref ref) {
    return productRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ProductRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ProductRepository>(value),
    );
  }
}

String _$productRepositoryHash() => r'7e65b7a9abd31c4bd93987f92325ed1b9f7d8ceb';

@ProviderFor(getProducts)
const getProductsProvider = GetProductsProvider._();

final class GetProductsProvider
    extends $FunctionalProvider<GetProducts, GetProducts, GetProducts>
    with $Provider<GetProducts> {
  const GetProductsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getProductsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getProductsHash();

  @$internal
  @override
  $ProviderElement<GetProducts> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  GetProducts create(Ref ref) {
    return getProducts(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetProducts value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetProducts>(value),
    );
  }
}

String _$getProductsHash() => r'6fda5cc44402187ec358d607a76f16d0a46623f0';

@ProviderFor(getProduct)
const getProductProvider = GetProductProvider._();

final class GetProductProvider
    extends $FunctionalProvider<GetProduct, GetProduct, GetProduct>
    with $Provider<GetProduct> {
  const GetProductProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getProductProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getProductHash();

  @$internal
  @override
  $ProviderElement<GetProduct> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  GetProduct create(Ref ref) {
    return getProduct(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetProduct value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetProduct>(value),
    );
  }
}

String _$getProductHash() => r'3752128ef66946eabe72a166ae76d756bbc93c0b';

@ProviderFor(addProduct)
const addProductProvider = AddProductProvider._();

final class AddProductProvider
    extends $FunctionalProvider<AddProduct, AddProduct, AddProduct>
    with $Provider<AddProduct> {
  const AddProductProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'addProductProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$addProductHash();

  @$internal
  @override
  $ProviderElement<AddProduct> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AddProduct create(Ref ref) {
    return addProduct(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AddProduct value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AddProduct>(value),
    );
  }
}

String _$addProductHash() => r'f8b17bc67c1ffb5a7eaf4f010f945e8d7d40d129';

@ProviderFor(editProduct)
const editProductProvider = EditProductProvider._();

final class EditProductProvider
    extends $FunctionalProvider<EditProduct, EditProduct, EditProduct>
    with $Provider<EditProduct> {
  const EditProductProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'editProductProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$editProductHash();

  @$internal
  @override
  $ProviderElement<EditProduct> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  EditProduct create(Ref ref) {
    return editProduct(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(EditProduct value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<EditProduct>(value),
    );
  }
}

String _$editProductHash() => r'b0cf127ef2c06ab03c103e071430e263e18bd758';

@ProviderFor(removeProduct)
const removeProductProvider = RemoveProductProvider._();

final class RemoveProductProvider
    extends $FunctionalProvider<RemoveProduct, RemoveProduct, RemoveProduct>
    with $Provider<RemoveProduct> {
  const RemoveProductProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'removeProductProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$removeProductHash();

  @$internal
  @override
  $ProviderElement<RemoveProduct> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  RemoveProduct create(Ref ref) {
    return removeProduct(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RemoveProduct value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RemoveProduct>(value),
    );
  }
}

String _$removeProductHash() => r'1bec7da470863fe590cf0f3d1d8b3bcd15a5a841';

@ProviderFor(ProductList)
const productListProvider = ProductListProvider._();

final class ProductListProvider
    extends $AsyncNotifierProvider<ProductList, ProductListState> {
  const ProductListProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'productListProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$productListHash();

  @$internal
  @override
  ProductList create() => ProductList();
}

String _$productListHash() => r'24b3520d44c38a23ffc523ca7fb40a1a933056e0';

abstract class _$ProductList extends $AsyncNotifier<ProductListState> {
  FutureOr<ProductListState> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref as $Ref<AsyncValue<ProductListState>, ProductListState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<ProductListState>, ProductListState>,
              AsyncValue<ProductListState>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(productDetail)
const productDetailProvider = ProductDetailFamily._();

final class ProductDetailProvider
    extends $FunctionalProvider<AsyncValue<Product>, Product, FutureOr<Product>>
    with $FutureModifier<Product>, $FutureProvider<Product> {
  const ProductDetailProvider._({
    required ProductDetailFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'productDetailProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$productDetailHash();

  @override
  String toString() {
    return r'productDetailProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Product> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Product> create(Ref ref) {
    final argument = this.argument as int;
    return productDetail(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ProductDetailProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$productDetailHash() => r'202d515a2d148e95f66405293ed469cdf0699b8f';

final class ProductDetailFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Product>, int> {
  const ProductDetailFamily._()
    : super(
        retry: null,
        name: r'productDetailProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ProductDetailProvider call(int id) =>
      ProductDetailProvider._(argument: id, from: this);

  @override
  String toString() => r'productDetailProvider';
}

/// Create / edit / delete. `state.isLoading` drives the disabled submit
/// button. Each method returns the [Failure] (or null on success); on success
/// the affected providers are invalidated.

@ProviderFor(ProductMutation)
const productMutationProvider = ProductMutationProvider._();

/// Create / edit / delete. `state.isLoading` drives the disabled submit
/// button. Each method returns the [Failure] (or null on success); on success
/// the affected providers are invalidated.
final class ProductMutationProvider
    extends $AsyncNotifierProvider<ProductMutation, void> {
  /// Create / edit / delete. `state.isLoading` drives the disabled submit
  /// button. Each method returns the [Failure] (or null on success); on success
  /// the affected providers are invalidated.
  const ProductMutationProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'productMutationProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$productMutationHash();

  @$internal
  @override
  ProductMutation create() => ProductMutation();
}

String _$productMutationHash() => r'd70ee29248c7c900f94928f179f93f8870466acf';

/// Create / edit / delete. `state.isLoading` drives the disabled submit
/// button. Each method returns the [Failure] (or null on success); on success
/// the affected providers are invalidated.

abstract class _$ProductMutation extends $AsyncNotifier<void> {
  FutureOr<void> build();
  @$mustCallSuper
  @override
  void runBuild() {
    build();
    final ref = this.ref as $Ref<AsyncValue<void>, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<void>, void>,
              AsyncValue<void>,
              Object?,
              Object?
            >;
    element.handleValue(ref, null);
  }
}
