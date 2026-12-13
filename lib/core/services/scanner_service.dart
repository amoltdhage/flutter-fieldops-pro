/// Normalized scan result parsed from industrial QR/Barcodes.
class EquipmentScanPayload {
  const EquipmentScanPayload({
    required this.rawCode,
    required this.normalizedCode,
    this.linkedWorkOrderId,
  });

  final String rawCode;
  final String normalizedCode;
  final String? linkedWorkOrderId;
}

class ScannerService {
  const ScannerService();

  EquipmentScanPayload parseRawBarcode(String rawValue) {
    final trimmed = rawValue.trim();
    // Support structured QR payloads like "FIELDOPS|EQ-TURBINE-04|WO-9821-BC"
    if (trimmed.contains('|')) {
      final parts = trimmed.split('|');
      return EquipmentScanPayload(
        rawCode: trimmed,
        normalizedCode: parts.length > 1 ? parts[1].trim() : trimmed,
        linkedWorkOrderId: parts.length > 2 ? parts[2].trim() : null,
      );
    }

    return EquipmentScanPayload(
      rawCode: trimmed,
      normalizedCode: trimmed,
      linkedWorkOrderId: trimmed.startsWith('WO-') ? trimmed : null,
    );
  }
}
