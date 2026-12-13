import 'dart:math' as math;

/// Strategy selectable by field technicians or sync policies.
enum ConflictStrategy {
  operationalTransform('operational_transform', 'Operational Transform'),
  lastWriteWins('last_write_wins', 'Last-Write-Wins');

  const ConflictStrategy(this.wireValue, this.label);

  final String wireValue;
  final String label;

  static ConflictStrategy fromWire(String value) {
    return ConflictStrategy.values.firstWhere(
      (s) => s.wireValue == value,
      orElse: () => ConflictStrategy.operationalTransform,
    );
  }
}

/// Output of a conflict resolution pass for auditing and visualization.
class ConflictResolutionResult {
  const ConflictResolutionResult({
    required this.resolvedPayload,
    required this.divergedFields,
    required this.strategy,
    required this.summary,
  });

  final Map<String, dynamic> resolvedPayload;
  final List<String> divergedFields;
  final ConflictStrategy strategy;
  final String summary;

  bool get hadDivergence => divergedFields.isNotEmpty;
}

/// 3-way Operational Transform (OT) and Last-Write-Wins (LWW) conflict resolver.
class ConflictResolver {
  const ConflictResolver();

  static const Map<String, int> _statusLattice = {
    'pending': 0,
    'en_route': 1,
    'in_progress': 2,
    'completed': 3,
  };

  ConflictResolutionResult resolve({
    required ConflictStrategy strategy,
    required Map<String, dynamic> base,
    required Map<String, dynamic> local,
    required Map<String, dynamic> remote,
    required DateTime localTimestamp,
    required DateTime remoteTimestamp,
  }) {
    final diverged = _findDivergedFields(local, remote);

    if (strategy == ConflictStrategy.lastWriteWins) {
      final useLocal = !localTimestamp.isBefore(remoteTimestamp);
      final chosen = Map<String, dynamic>.from(useLocal ? local : remote);
      chosen['version'] = _nextVersion(local, remote);
      return ConflictResolutionResult(
        resolvedPayload: chosen,
        divergedFields: diverged,
        strategy: strategy,
        summary: useLocal
            ? 'LWW selected local client state (${diverged.length} diverged fields).'
            : 'LWW selected remote server state (${diverged.length} diverged fields).',
      );
    }

    // Operational Transform 3-way merge across all keys present in base, local, remote.
    final allKeys = <String>{...base.keys, ...local.keys, ...remote.keys};

    final resolved = <String, dynamic>{};

    for (final key in allKeys) {
      if (key == 'version') continue;

      final b = base[key];
      final l = local[key];
      final r = remote[key];

      if (key == 'completedTaskIds' || key == 'checklist') {
        resolved[key] = _mergeChecklist(b, l, r);
      } else if (key == 'status') {
        resolved[key] = _mergeStatus(b, l, r, localTimestamp, remoteTimestamp);
      } else if (key == 'notes') {
        resolved[key] = _mergeNotes(b, l, r, localTimestamp, remoteTimestamp);
      } else {
        resolved[key] = _mergeScalar(b, l, r, localTimestamp, remoteTimestamp);
      }
    }

    resolved['version'] = _nextVersion(local, remote);

    return ConflictResolutionResult(
      resolvedPayload: resolved,
      divergedFields: diverged,
      strategy: ConflictStrategy.operationalTransform,
      summary:
          'OT 3-way merge preserved concurrent operations across ${diverged.length} field(s).',
    );
  }

  List<String> _findDivergedFields(
    Map<String, dynamic> local,
    Map<String, dynamic> remote,
  ) {
    final keys = <String>{...local.keys, ...remote.keys}
      ..remove('version')
      ..remove('updatedAt');
    final diverged = <String>[];
    for (final key in keys) {
      if (!_deepEquals(local[key], remote[key])) {
        diverged.add(key);
      }
    }
    diverged.sort();
    return diverged;
  }

  List<dynamic> _mergeChecklist(dynamic base, dynamic local, dynamic remote) {
    final baseSet = _toStringSet(base);
    final localSet = _toStringSet(local);
    final remoteSet = _toStringSet(remote);

    final localAdded = localSet.difference(baseSet);
    final localRemoved = baseSet.difference(localSet);
    final remoteAdded = remoteSet.difference(baseSet);
    final remoteRemoved = baseSet.difference(remoteSet);

    final merged = <String>{...baseSet, ...localAdded, ...remoteAdded}
      ..removeAll(localRemoved.difference(remoteAdded))
      ..removeAll(remoteRemoved.difference(localAdded));

    final sorted = merged.toList()..sort();
    return sorted;
  }

  String _mergeStatus(
    dynamic base,
    dynamic local,
    dynamic remote,
    DateTime localTs,
    DateTime remoteTs,
  ) {
    final l = local?.toString() ?? base?.toString() ?? 'pending';
    final r = remote?.toString() ?? base?.toString() ?? 'pending';
    if (l == r) return l;

    final lRank = _statusLattice[l] ?? -1;
    final rRank = _statusLattice[r] ?? -1;

    if (lRank > rRank) return l;
    if (rRank > lRank) return r;
    return !localTs.isBefore(remoteTs) ? l : r;
  }

  String _mergeNotes(
    dynamic base,
    dynamic local,
    dynamic remote,
    DateTime localTs,
    DateTime remoteTs,
  ) {
    final b = (base ?? '').toString().trim();
    final l = (local ?? '').toString().trim();
    final r = (remote ?? '').toString().trim();

    if (l == r) return l;
    if (l == b) return r;
    if (r == b) return l;

    // Both diverged independently: compute additive lines without losing edits.
    final rLines = r.split('\n').where((e) => e.trim().isNotEmpty).toList();
    final lLines = l.split('\n').where((e) => e.trim().isNotEmpty).toList();
    final baseLines = b.split('\n').where((e) => e.trim().isNotEmpty).toSet();

    final mergedLines = <String>[
      ...rLines,
      for (final line in lLines)
        if (!baseLines.contains(line) && !rLines.contains(line))
          '[OT Field Delta] $line',
    ];

    if (mergedLines.isEmpty) {
      return !localTs.isBefore(remoteTs) ? l : r;
    }
    return mergedLines.join('\n');
  }

  dynamic _mergeScalar(
    dynamic base,
    dynamic local,
    dynamic remote,
    DateTime localTs,
    DateTime remoteTs,
  ) {
    if (_deepEquals(local, remote)) return local;
    if (_deepEquals(local, base)) return remote;
    if (_deepEquals(remote, base)) return local;
    return !localTs.isBefore(remoteTs) ? local : remote;
  }

  int _nextVersion(Map<String, dynamic> local, Map<String, dynamic> remote) {
    final lv = (local['version'] as num?)?.toInt() ?? 1;
    final rv = (remote['version'] as num?)?.toInt() ?? 1;
    return math.max(lv, rv) + 1;
  }

  Set<String> _toStringSet(dynamic raw) {
    if (raw is Iterable) {
      return raw.map((e) => e.toString()).toSet();
    }
    return <String>{};
  }

  bool _deepEquals(dynamic a, dynamic b) {
    if (a is List && b is List) {
      if (a.length != b.length) return false;
      for (var i = 0; i < a.length; i++) {
        if (!_deepEquals(a[i], b[i])) return false;
      }
      return true;
    }
    if (a is Map && b is Map) {
      if (a.length != b.length) return false;
      for (final key in a.keys) {
        if (!b.containsKey(key) || !_deepEquals(a[key], b[key])) return false;
      }
      return true;
    }
    return a == b;
  }
}
