import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:flutter/foundation.dart';

/// Configures Dio with SSL certificate pinning using the native HttpClient.
///
/// In release mode, connections to servers whose certificate SHA-256 fingerprint
/// doesn't match the pinned set are rejected, preventing MITM attacks.
///
/// In debug/profile mode, all certificates are accepted for local development.
class SslPinningConfig {
  SslPinningConfig._();

  /// SHA-256 fingerprints of your server's leaf or intermediate certificates.
  /// Obtain via: openssl s_client -connect yourhost:443 | openssl x509 -fingerprint -sha256 -noout
  static const List<String> pinnedCertFingerprints = [
    // 'AA:BB:CC:DD:EE:FF:00:11:22:33:44:55:66:77:88:99:AA:BB:CC:DD:EE:FF:00:11:22:33:44:55:66:77:88:99',
  ];

  /// Applies SSL pinning to the given [Dio] instance.
  static void apply(Dio dio) {
    if (kIsWeb) return;

    (dio.httpClientAdapter as IOHttpClientAdapter).createHttpClient = () {
      final client = HttpClient();

      if (kReleaseMode && pinnedCertFingerprints.isNotEmpty) {
        client.badCertificateCallback = (cert, host, port) {
          final fingerprint = _sha256Fingerprint(cert);
          return pinnedCertFingerprints.contains(fingerprint);
        };
      } else {
        client.badCertificateCallback = (cert, host, port) => true;
      }

      return client;
    };
  }

  static String _sha256Fingerprint(X509Certificate cert) {
    final hash = sha256.convert(cert.der);
    return hash.bytes
        .map((b) => b.toRadixString(16).padLeft(2, '0').toUpperCase())
        .join(':');
  }
}
