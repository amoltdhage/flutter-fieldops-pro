// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Enterprise session notifier guarding `go_router` routes.
/// Defaults to an authenticated field technician in demo/field dispatch mode
/// and supports explicit sign-out / badge sign-in flows.

@ProviderFor(AuthController)
final authControllerProvider = AuthControllerProvider._();

/// Enterprise session notifier guarding `go_router` routes.
/// Defaults to an authenticated field technician in demo/field dispatch mode
/// and supports explicit sign-out / badge sign-in flows.
final class AuthControllerProvider
    extends $NotifierProvider<AuthController, AuthUser?> {
  /// Enterprise session notifier guarding `go_router` routes.
  /// Defaults to an authenticated field technician in demo/field dispatch mode
  /// and supports explicit sign-out / badge sign-in flows.
  AuthControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authControllerHash();

  @$internal
  @override
  AuthController create() => AuthController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AuthUser? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AuthUser?>(value),
    );
  }
}

String _$authControllerHash() => r'b08ec2bb81dbe3375fbc39667b3e4e1ef7b6d850';

/// Enterprise session notifier guarding `go_router` routes.
/// Defaults to an authenticated field technician in demo/field dispatch mode
/// and supports explicit sign-out / badge sign-in flows.

abstract class _$AuthController extends $Notifier<AuthUser?> {
  AuthUser? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AuthUser?, AuthUser?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AuthUser?, AuthUser?>,
              AuthUser?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
