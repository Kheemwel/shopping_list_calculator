// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shopping_list_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ShoppingLists)
final shoppingListsProvider = ShoppingListsProvider._();

final class ShoppingListsProvider
    extends $StreamNotifierProvider<ShoppingLists, List<ShoppingList>> {
  ShoppingListsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'shoppingListsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$shoppingListsHash();

  @$internal
  @override
  ShoppingLists create() => ShoppingLists();
}

String _$shoppingListsHash() => r'fe8dbec2336ae477aba38a124bd5d406de6f6e0b';

abstract class _$ShoppingLists extends $StreamNotifier<List<ShoppingList>> {
  Stream<List<ShoppingList>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<List<ShoppingList>>, List<ShoppingList>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<ShoppingList>>, List<ShoppingList>>,
              AsyncValue<List<ShoppingList>>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
