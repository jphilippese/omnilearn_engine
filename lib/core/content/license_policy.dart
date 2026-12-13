import '../database/enums.dart';

/// Levée lorsqu'un contenu porte une licence incompatible (Section 8).
class BlockedLicenseException implements Exception {
  const BlockedLicenseException(this.licenseCode, this.reason);

  final String licenseCode;
  final String reason;

  @override
  String toString() => 'BlockedLicenseException($licenseCode): $reason';
}

/// Politique de licences d'OmniLearn V0.
abstract final class LicensePolicy {
  /// Licences strictement bloquées : « share-alike » et, depuis le 13 déc.
  /// 2026, « non commercial » (règle de licence de `TASKS.md`).
  static const blockedCodes = {'CC_BY_SA', 'CC_BY_NC_SA', 'CC_BY_NC'};

  /// Convertit un code de licence en [LicenseType] autorisé, ou lève
  /// [BlockedLicenseException] (licence bloquée ou inconnue).
  static LicenseType parse(String code) {
    final normalized = code.trim().toUpperCase().replaceAll('-', '_');
    if (blockedCodes.contains(normalized)) {
      throw BlockedLicenseException(
        normalized,
        normalized == 'CC_BY_NC'
            ? 'licence non commerciale refusée dans OmniLearn'
            : 'licence share-alike interdite dans OmniLearn',
      );
    }
    for (final license in LicenseType.values) {
      if (license.code == normalized) return license;
    }
    throw BlockedLicenseException(
      normalized,
      'licence inconnue ou non vérifiée',
    );
  }

  static bool isAllowed(String code) {
    try {
      parse(code);
      return true;
    } on BlockedLicenseException {
      return false;
    }
  }
}
