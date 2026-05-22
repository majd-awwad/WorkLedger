import 'dart:convert';

class BackupManifest {
  const BackupManifest({
    required this.schemaVersion,
    required this.appVersion,
    required this.profileId,
    required this.timestampUtc,
    required this.dbFileName,
    required this.attachmentChecksums,
  });

  final int schemaVersion;
  final String appVersion;
  final int profileId;
  final String timestampUtc;
  final String dbFileName;
  final Map<String, String> attachmentChecksums;

  Map<String, dynamic> toJson() {
    return {
      'schema_version': schemaVersion,
      'app_version': appVersion,
      'profile_id': profileId,
      'timestamp': timestampUtc,
      'db_file': dbFileName,
      'attachment_checksums': attachmentChecksums,
    };
  }

  String toJsonString() {
    return jsonEncode(toJson());
  }

  factory BackupManifest.fromJson(Map<String, dynamic> json) {
    return BackupManifest(
      schemaVersion: json['schema_version'] as int,
      appVersion: json['app_version'] as String,
      profileId: json['profile_id'] as int,
      timestampUtc: json['timestamp'] as String,
      dbFileName: json['db_file'] as String,
      attachmentChecksums: Map<String, String>.from(
        json['attachment_checksums'] as Map,
      ),
    );
  }
}

class BackupEnvelope {
  const BackupEnvelope({
    required this.version,
    required this.salt,
    required this.nonce,
    required this.cipherText,
    required this.mac,
  });

  final int version;
  final String salt;
  final String nonce;
  final String cipherText;
  final String mac;

  Map<String, dynamic> toJson() {
    return {
      'version': version,
      'salt': salt,
      'nonce': nonce,
      'cipher_text': cipherText,
      'mac': mac,
    };
  }

  factory BackupEnvelope.fromJson(Map<String, dynamic> json) {
    return BackupEnvelope(
      version: json['version'] as int,
      salt: json['salt'] as String,
      nonce: json['nonce'] as String,
      cipherText: json['cipher_text'] as String,
      mac: json['mac'] as String,
    );
  }
}

class BackupExportPayload {
  const BackupExportPayload({
    required this.bytes,
    required this.fileName,
    required this.manifest,
  });

  final List<int> bytes;
  final String fileName;
  final BackupManifest manifest;
}

class BackupRestoreResult {
  const BackupRestoreResult({
    required this.profileId,
    required this.restoredAttachments,
    required this.skippedAttachments,
  });

  final int profileId;
  final int restoredAttachments;
  final List<String> skippedAttachments;
}
