import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../domain/auth_user.dart';

part 'auth_provider.g.dart';

/// Enterprise session notifier guarding `go_router` routes.
/// Defaults to an authenticated field technician in demo/field dispatch mode
/// and supports explicit sign-out / badge sign-in flows.
@Riverpod(keepAlive: true)
class AuthController extends _$AuthController {
  @override
  AuthUser? build() {
    return const AuthUser(
      technicianId: 'TECH-409',
      displayName: 'A. Dhage',
      role: 'Lead Field Engineer',
      activeSector: 'Sector 7 - Substation Alpha',
      badgeCode: 'SEC7-ENG-409',
    );
  }

  Future<bool> signIn({required String badgeCode, required String pin}) async {
    if (badgeCode.trim().isEmpty || pin.trim().length < 4) {
      return false;
    }
    state = AuthUser(
      technicianId: 'TECH-${badgeCode.trim().toUpperCase()}',
      displayName: 'Field Engineer',
      role: 'Senior Field Technician',
      activeSector: 'Sector 7 - Substation Alpha',
      badgeCode: badgeCode.trim().toUpperCase(),
    );
    return true;
  }

  void switchSector(String sector) {
    final current = state;
    if (current == null) return;
    state = current.copyWith(activeSector: sector);
  }

  void signOut() {
    state = null;
  }
}
