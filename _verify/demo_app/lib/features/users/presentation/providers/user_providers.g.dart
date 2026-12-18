// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(UserList)
const userListProvider = UserListProvider._();

final class UserListProvider
    extends $AsyncNotifierProvider<UserList, PagedState<User>> {
  const UserListProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'userListProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$userListHash();

  @$internal
  @override
  UserList create() => UserList();
}

String _$userListHash() => r'07b2aa516221faf904c92c0a63008fae4f03b9b5';

abstract class _$UserList extends $AsyncNotifier<PagedState<User>> {
  FutureOr<PagedState<User>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref as $Ref<AsyncValue<PagedState<User>>, PagedState<User>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<PagedState<User>>, PagedState<User>>,
              AsyncValue<PagedState<User>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(userDetail)
const userDetailProvider = UserDetailFamily._();

final class UserDetailProvider
    extends $FunctionalProvider<AsyncValue<User>, User, FutureOr<User>>
    with $FutureModifier<User>, $FutureProvider<User> {
  const UserDetailProvider._({
    required UserDetailFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'userDetailProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$userDetailHash();

  @override
  String toString() {
    return r'userDetailProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<User> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<User> create(Ref ref) {
    final argument = this.argument as int;
    return userDetail(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is UserDetailProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$userDetailHash() => r'684b221997ef3c7162e84b22a777aa96870c8628';

final class UserDetailFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<User>, int> {
  const UserDetailFamily._()
    : super(
        retry: null,
        name: r'userDetailProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  UserDetailProvider call(int id) =>
      UserDetailProvider._(argument: id, from: this);

  @override
  String toString() => r'userDetailProvider';
}

/// Create / edit / delete / activate. `state.isLoading` drives disabled
/// buttons; every method returns the [Failure] or null on success.

@ProviderFor(UserMutation)
const userMutationProvider = UserMutationProvider._();

/// Create / edit / delete / activate. `state.isLoading` drives disabled
/// buttons; every method returns the [Failure] or null on success.
final class UserMutationProvider
    extends $AsyncNotifierProvider<UserMutation, void> {
  /// Create / edit / delete / activate. `state.isLoading` drives disabled
  /// buttons; every method returns the [Failure] or null on success.
  const UserMutationProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'userMutationProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$userMutationHash();

  @$internal
  @override
  UserMutation create() => UserMutation();
}

String _$userMutationHash() => r'5bdc74c1c1591d0af6e5d80da079db5410c606c0';

/// Create / edit / delete / activate. `state.isLoading` drives disabled
/// buttons; every method returns the [Failure] or null on success.

abstract class _$UserMutation extends $AsyncNotifier<void> {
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
