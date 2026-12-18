import 'package:fallah_core/fallah_core.dart';
import 'package:fallah_ui/fallah_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:demo_app/core/auth/can.dart';
import 'package:demo_app/core/error/failure_message.dart';
import 'package:demo_app/core/l10n/l10n_extension.dart';

import '../../domain/entities/product.dart';
import '../product_routes.dart';
import '../providers/product_providers.dart';
import '../widgets/product_card.dart';

class ProductListScreen extends ConsumerWidget {
  const ProductListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final state = ref.watch(productListProvider);
    final canCreate = ref.can('product:create');

    return Scaffold(
      appBar: AppBar(title: Text(l10n.productsTitle)),
      floatingActionButton: canCreate
          ? FloatingActionButton(
              tooltip: l10n.add,
              onPressed: () => context.push(ProductRoutes.create),
              child: const Icon(Icons.add),
            )
          : null,
      body: state.when(
        loading: () => const AppSkeleton.list(),
        error: (error, _) {
          final failure =
              error is Failure ? error : UnknownFailure('$error', error);
          return AppErrorView(
            failure: failure,
            message: failureMessage(l10n, failure),
            retryLabel: l10n.retry,
            onRetry: () => ref.invalidate(productListProvider),
          );
        },
        data: (list) => list.items.isEmpty
            ? AppEmptyView(message: l10n.productsEmpty)
            : AppPagedList<Product>(
                items: list.items,
                hasMore: list.hasMore,
                isLoadingMore: list.isLoadingMore,
                onLoadMore: () =>
                    ref.read(productListProvider.notifier).loadMore(),
                onRefresh: () => ref.refresh(productListProvider.future),
                itemBuilder: (context, item) => ProductCard(
                  item: item,
                  onTap: () => context.push(ProductRoutes.detail(item.id)),
                ),
              ),
      ),
    );
  }
}
