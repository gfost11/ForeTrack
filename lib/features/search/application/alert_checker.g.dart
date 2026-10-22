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

String _$alertCheckerHash() => r'654b808db50ddb4f0aafb675ce5f8860719bc214';
