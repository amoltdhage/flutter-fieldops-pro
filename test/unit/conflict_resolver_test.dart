import 'package:fieldops_pro/core/services/conflict_resolver.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const resolver = ConflictResolver();

  group('ConflictResolver', () {
    test('OT merges concurrent checklist additions from local and remote', () {
      final result = resolver.resolve(
        strategy: ConflictStrategy.operationalTransform,
        base: {
          'status': 'pending',
          'completedTaskIds': <String>[],
          'notes': 'Dispatch issued.',
          'version': 1,
        },
        local: {
          'status': 'in_progress',
          'completedTaskIds': ['T1', 'T2'],
          'notes': 'Dispatch issued.\nVerified rotor LOTO.',
          'version': 2,
        },
        remote: {
          'status': 'en_route',
          'completedTaskIds': ['T3'],
          'notes': 'Dispatch issued.\nApproved grease spec.',
          'version': 3,
        },
        localTimestamp: DateTime.utc(2026, 12, 14, 10, 0),
        remoteTimestamp: DateTime.utc(2026, 12, 14, 10, 5),
      );

      expect(
        result.resolvedPayload['completedTaskIds'],
        equals(['T1', 'T2', 'T3']),
      );
      expect(result.resolvedPayload['status'], equals('in_progress'));
      expect(result.resolvedPayload['version'], equals(4));
      expect(
        result.resolvedPayload['notes'].toString(),
        contains('Approved grease spec.'),
      );
      expect(
        result.resolvedPayload['notes'].toString(),
        contains('Verified rotor LOTO.'),
      );
      expect(result.hadDivergence, isTrue);
    });

    test('OT advances status along workflow lattice without regression', () {
      final result = resolver.resolve(
        strategy: ConflictStrategy.operationalTransform,
        base: {'status': 'pending', 'version': 1},
        local: {'status': 'completed', 'version': 2},
        remote: {'status': 'in_progress', 'version': 2},
        localTimestamp: DateTime.utc(2026, 12, 14, 9, 0),
        remoteTimestamp: DateTime.utc(2026, 12, 14, 11, 0),
      );

      expect(result.resolvedPayload['status'], equals('completed'));
    });

    test('LWW picks newest timestamp payload deterministically', () {
      final result = resolver.resolve(
        strategy: ConflictStrategy.lastWriteWins,
        base: {'status': 'pending', 'notes': 'base', 'version': 1},
        local: {'status': 'in_progress', 'notes': 'local', 'version': 2},
        remote: {'status': 'completed', 'notes': 'remote', 'version': 2},
        localTimestamp: DateTime.utc(2026, 12, 14, 10, 0),
        remoteTimestamp: DateTime.utc(2026, 12, 14, 10, 30),
      );

      expect(result.resolvedPayload['status'], equals('completed'));
      expect(result.resolvedPayload['notes'], equals('remote'));
      expect(result.divergedFields, containsAll(['notes', 'status']));
    });
  });
}
