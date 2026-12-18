// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'audit_logs_screen.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Audit log pages, optionally filtered by entity name (empty = all).

@ProviderFor(AuditLogList)
const auditLogListProvider = AuditLogListFamily._();

/// Audit log pages, optionally filtered by entity name (empty = all).
final class AuditLogListProvider
    extends $AsyncNotifierProvider<AuditLogList, PagedState<AuditLog>> {
  /// Audit log pages, optionally filtered by entity name (empty = all).
  const AuditLogListProvider._({
    required AuditLogListFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'auditLogListProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$auditLogListHash();

  @override
  String toString() {
    return r'auditLogListProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  AuditLogList create() => AuditLogList();

  @override
  bool operator ==(Object other) {
    return other is AuditLogListProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$auditLogListHash() => r'0e796ff62a2451dc12eb28ef477da9509828f0eb';

/// Audit log pages, optionally filtered by entity name (empty = all).

final class AuditLogListFamily extends $Family
    with
        $ClassFamilyOverride<
          AuditLogList,
          AsyncValue<PagedState<AuditLog>>,
          PagedState<AuditLog>,
          FutureOr<PagedState<AuditLog>>,
          String
        > {
  const AuditLogListFamily._()
    : super(
        retry: null,
        name: r'auditLogListProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Audit log pages, optionally filtered by entity name (empty = all).

  AuditLogListProvider call(String entityName) =>
      AuditLogListProvider._(argument: entityName, from: this);

  @override
  String toString() => r'auditLogListProvider';
}

/// Audit log pages, optionally filtered by entity name (empty = all).

abstract class _$AuditLogList extends $AsyncNotifier<PagedState<AuditLog>> {
  late final _$args = ref.$arg as String;
  String get entityName => _$args;

  FutureOr<PagedState<AuditLog>> build(String entityName);
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build(_$args);
    final ref =
        this.ref
            as $Ref<AsyncValue<PagedState<AuditLog>>, PagedState<AuditLog>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<PagedState<AuditLog>>,
                PagedState<AuditLog>
              >,
              AsyncValue<PagedState<AuditLog>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
