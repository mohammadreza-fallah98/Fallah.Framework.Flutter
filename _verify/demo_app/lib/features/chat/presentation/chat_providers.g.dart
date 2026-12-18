// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Messages of one thread, newest first (the UI shows them bottom-up).

@ProviderFor(ChatMessages)
const chatMessagesProvider = ChatMessagesFamily._();

/// Messages of one thread, newest first (the UI shows them bottom-up).
final class ChatMessagesProvider
    extends $AsyncNotifierProvider<ChatMessages, PagedState<Chat>> {
  /// Messages of one thread, newest first (the UI shows them bottom-up).
  const ChatMessagesProvider._({
    required ChatMessagesFamily super.from,
    required ChatThreadKey super.argument,
  }) : super(
         retry: null,
         name: r'chatMessagesProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$chatMessagesHash();

  @override
  String toString() {
    return r'chatMessagesProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  ChatMessages create() => ChatMessages();

  @override
  bool operator ==(Object other) {
    return other is ChatMessagesProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$chatMessagesHash() => r'babd7cdc91e41aed3f8e2c27dd1767020596e239';

/// Messages of one thread, newest first (the UI shows them bottom-up).

final class ChatMessagesFamily extends $Family
    with
        $ClassFamilyOverride<
          ChatMessages,
          AsyncValue<PagedState<Chat>>,
          PagedState<Chat>,
          FutureOr<PagedState<Chat>>,
          ChatThreadKey
        > {
  const ChatMessagesFamily._()
    : super(
        retry: null,
        name: r'chatMessagesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Messages of one thread, newest first (the UI shows them bottom-up).

  ChatMessagesProvider call(ChatThreadKey thread) =>
      ChatMessagesProvider._(argument: thread, from: this);

  @override
  String toString() => r'chatMessagesProvider';
}

/// Messages of one thread, newest first (the UI shows them bottom-up).

abstract class _$ChatMessages extends $AsyncNotifier<PagedState<Chat>> {
  late final _$args = ref.$arg as ChatThreadKey;
  ChatThreadKey get thread => _$args;

  FutureOr<PagedState<Chat>> build(ChatThreadKey thread);
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build(_$args);
    final ref =
        this.ref as $Ref<AsyncValue<PagedState<Chat>>, PagedState<Chat>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<PagedState<Chat>>, PagedState<Chat>>,
              AsyncValue<PagedState<Chat>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
