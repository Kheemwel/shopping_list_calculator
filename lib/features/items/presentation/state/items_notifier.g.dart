// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'items_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ListItems)
final listItemsProvider = ListItemsFamily._();

final class ListItemsProvider
    extends $StreamNotifierProvider<ListItems, List<ShoppingItem>> {
  ListItemsProvider._({
    required ListItemsFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'listItemsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$listItemsHash();

  @override
  String toString() {
    return r'listItemsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  ListItems create() => ListItems();

  @override
  bool operator ==(Object other) {
    return other is ListItemsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$listItemsHash() => r'620188766c72418a675475391223883c77e9cccf';

final class ListItemsFamily extends $Family
    with
        $ClassFamilyOverride<
          ListItems,
          AsyncValue<List<ShoppingItem>>,
          List<ShoppingItem>,
          Stream<List<ShoppingItem>>,
          int
        > {
  ListItemsFamily._()
    : super(
        retry: null,
        name: r'listItemsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ListItemsProvider call(int listId) =>
      ListItemsProvider._(argument: listId, from: this);

  @override
  String toString() => r'listItemsProvider';
}

abstract class _$ListItems extends $StreamNotifier<List<ShoppingItem>> {
  late final _$args = ref.$arg as int;
  int get listId => _$args;

  Stream<List<ShoppingItem>> build(int listId);
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<List<ShoppingItem>>, List<ShoppingItem>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<ShoppingItem>>, List<ShoppingItem>>,
              AsyncValue<List<ShoppingItem>>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(_$args));
  }
}

@ProviderFor(listTotal)
final listTotalProvider = ListTotalFamily._();

final class ListTotalProvider
    extends $FunctionalProvider<double, double, double>
    with $Provider<double> {
  ListTotalProvider._({
    required ListTotalFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'listTotalProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$listTotalHash();

  @override
  String toString() {
    return r'listTotalProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<double> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  double create(Ref ref) {
    final argument = this.argument as int;
    return listTotal(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(double value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<double>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is ListTotalProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$listTotalHash() => r'1b0c2751bd89942e847e82511e376096d79049ff';

final class ListTotalFamily extends $Family
    with $FunctionalFamilyOverride<double, int> {
  ListTotalFamily._()
    : super(
        retry: null,
        name: r'listTotalProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ListTotalProvider call(int listId) =>
      ListTotalProvider._(argument: listId, from: this);

  @override
  String toString() => r'listTotalProvider';
}
