// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'objectbox_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(objectboxStore)
final objectboxStoreProvider = ObjectboxStoreProvider._();

final class ObjectboxStoreProvider
    extends $FunctionalProvider<AsyncValue<Store>, Store, FutureOr<Store>>
    with $FutureModifier<Store>, $FutureProvider<Store> {
  ObjectboxStoreProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'objectboxStoreProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$objectboxStoreHash();

  @$internal
  @override
  $FutureProviderElement<Store> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Store> create(Ref ref) {
    return objectboxStore(ref);
  }
}

String _$objectboxStoreHash() => r'330090e93b0d1227e67fb78bc139ea372c7fb2d8';
