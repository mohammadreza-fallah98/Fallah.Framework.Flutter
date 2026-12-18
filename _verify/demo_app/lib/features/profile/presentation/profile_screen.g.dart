// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_screen.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The signed-in user (`GET users/me`).

@ProviderFor(profile)
const profileProvider = ProfileProvider._();

/// The signed-in user (`GET users/me`).

final class ProfileProvider
    extends $FunctionalProvider<AsyncValue<User>, User, FutureOr<User>>
    with $FutureModifier<User>, $FutureProvider<User> {
  /// The signed-in user (`GET users/me`).
  const ProfileProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'profileProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$profileHash();

  @$internal
  @override
  $FutureProviderElement<User> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<User> create(Ref ref) {
    return profile(ref);
  }
}

String _$profileHash() => r'253a07cba07f8df2e86bab229b812539ac2f976c';
