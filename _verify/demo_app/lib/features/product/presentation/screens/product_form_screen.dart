import 'package:fallah_core/fallah_core.dart';
import 'package:fallah_ui/fallah_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:demo_app/core/error/failure_message.dart';
import 'package:demo_app/core/l10n/l10n_extension.dart';

import '../providers/product_providers.dart';
import '../widgets/product_form.dart';

/// Create (`id == null`) or edit screen.
class ProductFormScreen extends ConsumerWidget {
  const ProductFormScreen({super.key, this.id});

  final int? id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final id = this.id;

    return Scaffold(
      appBar: AppBar(
        title: Text(id == null ? l10n.productNew : l10n.productEditTitle),
      ),
      body: id == null
          ? const ProductForm()
          : ref.watch(productDetailProvider(id)).when(
                loading: () => const AppSkeleton.list(itemCount: 3),
                error: (error, _) {
                  final failure = error is Failure
                      ? error
                      : UnknownFailure('$error', error);
                  return AppErrorView(
                    failure: failure,
                    message: failureMessage(l10n, failure),
                    retryLabel: l10n.retry,
                    onRetry: () =>
                        ref.invalidate(productDetailProvider(id)),
                  );
                },
                data: (entity) => ProductForm(initial: entity),
              ),
    );
  }
}
