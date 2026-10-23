// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'alert_checker.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(alertChecker)
final alertCheckerProvider = AlertCheckerProvider._();

final class AlertCheckerProvider
    extends $FunctionalProvider<AlertChecker, AlertChecker, AlertChecker>
    with $Provider<AlertChecker> {
  AlertCheckerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'alertCheckerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$alertCheckerHash();

  @$internal
  @override
  $ProviderElement<AlertChecker> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AlertChecker create(Ref ref) {
    return alertChecker(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AlertChecker value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AlertChecker>(value),
    );
  }
}

String _$alertCheckerHash() => r'9a1eb9ce866c5021f681be21f98acb8b1db42a24';
