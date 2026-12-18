// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'role_scopes_screen.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// All scopes of one role.

@ProviderFor(roleScopes)
const roleScopesProvider = RoleScopesFamily._();

/// All scopes of one role.

final class RoleScopesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<RoleScope>>,
          List<RoleScope>,
          FutureOr<List<RoleScope>>
        >
    with $FutureModifier<List<RoleScope>>, $FutureProvider<List<RoleScope>> {
  /// All scopes of one role.
  const RoleScopesProvider._({
    required RoleScopesFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'roleScopesProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$roleScopesHash();

  @override
  String toString() {
    return r'roleScopesProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<RoleScope>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<RoleScope>> create(Ref ref) {
    final argument = this.argument as int;
    return roleScopes(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is RoleScopesProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$roleScopesHash() => r'd4690506c7432fc6d2ad78af8527914de21b32b1';

/// All scopes of one role.

final class RoleScopesFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<RoleScope>>, int> {
  const RoleScopesFamily._()
    : super(
        retry: null,
        name: r'roleScopesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// All scopes of one role.

  RoleScopesProvider call(int roleId) =>
      RoleScopesProvider._(argument: roleId, from: this);

  @override
  String toString() => r'roleScopesProvider';
}
