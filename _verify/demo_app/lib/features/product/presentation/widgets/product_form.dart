import 'package:fallah_core/fallah_core.dart';
import 'package:fallah_ui/fallah_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:demo_app/core/error/failure_message.dart';
import 'package:demo_app/core/l10n/l10n_extension.dart';

import '../../domain/entities/product.dart';
import '../providers/product_providers.dart';

/// Create (`initial == null`) or edit form.
class ProductForm extends ConsumerStatefulWidget {
  const ProductForm({super.key, this.initial});

  final Product? initial;

  @override
  ConsumerState<ProductForm> createState() => _ProductFormState();
}

class _ProductFormState extends ConsumerState<ProductForm> {
  final _formKey = GlobalKey<FormState>();
  late final _title = TextEditingController(text: widget.initial?.title);
  String? _serverTitleError;

  @override
  void dispose() {
    _title.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    setState(() => _serverTitleError = null);
    if (!_formKey.currentState!.validate()) return;

    final initial = widget.initial;
    final entity = initial == null
        ? Product(id: 0, title: _title.text.trim())
        : initial.copyWith(title: _title.text.trim());

    final failure = await ref
        .read(productMutationProvider.notifier)
        .save(entity, isNew: initial == null);
    if (!mounted) return;

    final l10n = context.l10n;
    final messenger = ScaffoldMessenger.of(context);
    if (failure == null) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.saved)));
      context.pop();
      return;
    }
    if (failure is ValidationFailure) {
      setState(() => _serverTitleError = failure.errorsFor('title').firstOrNull);
    }
    messenger.showSnackBar(SnackBar(content: Text(failureMessage(l10n, failure))));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final isSaving = ref.watch(productMutationProvider).isLoading;

    return Form(
      key: _formKey,
      child: ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: [
          AppTextField(
            label: l10n.productFieldTitle,
            controller: _title,
            enabled: !isSaving,
            serverError: _serverTitleError,
            textInputAction: TextInputAction.done,
            onFieldSubmitted: (_) => _submit(),
            validator: (value) =>
                Validators.isNotBlank(value) ? null : l10n.requiredField,
          ),
          const SizedBox(height: AppSpacing.xl),
          AppButton(label: l10n.save, isLoading: isSaving, onPressed: _submit),
        ],
      ),
    );
  }
}
