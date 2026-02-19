import 'package:flutter/foundation.dart';
import 'package:freerasp/freerasp.dart';

/// Centralized security configuration using freeRASP.
///
/// Detects: root/jailbreak, emulators, debuggers, hooking frameworks,
/// app tampering, unofficial stores, device binding changes,
/// developer mode, ADB, and system VPN.
class AppSecurity {
  AppSecurity._();

  static final AppSecurity instance = AppSecurity._();

  final List<String> _threats = [];

  List<String> get detectedThreats => List.unmodifiable(_threats);
  bool get isCompromised => _threats.isNotEmpty;

  Future<void> initialize() async {
    final config = TalsecConfig(
      androidConfig: AndroidConfig(
        packageName: 'com.example.user_management_system',
        signingCertHashes: ['PLACEHOLDER_HASH'],
        supportedStores: ['com.android.vending'],
      ),
      iosConfig: IOSConfig(
        bundleIds: ['com.example.userManagementSystem'],
        teamId: 'PLACEHOLDER_TEAM_ID',
      ),
      watcherMail: 'security@example.com',
      isProd: kReleaseMode,
    );

    final callback = ThreatCallback(
      onPrivilegedAccess: () => _onThreat('privileged_access'),
      onDebug: () => _onThreat('debugger'),
      onSimulator: () => _onThreat('emulator'),
      onAppIntegrity: () => _onThreat('app_integrity'),
      onUnofficialStore: () => _onThreat('unofficial_store'),
      onHooks: () => _onThreat('hooks'),
      onDeviceBinding: () => _onThreat('device_binding'),
      onPasscode: () => _onThreat('passcode_not_set'),
      onSecureHardwareNotAvailable: () => _onThreat('no_secure_hardware'),
      onSystemVPN: () => _onThreat('system_vpn'),
      onObfuscationIssues: () => _onThreat('obfuscation_issues'),
      onDevMode: () => _onThreat('developer_mode'),
      onADBEnabled: () => _onThreat('adb_enabled'),
    );

    Talsec.instance.attachListener(callback);
    await Talsec.instance.start(config);

    if (kReleaseMode) {
      await Talsec.instance.blockScreenCapture(enabled: true);
    }
  }

  void _onThreat(String threat) {
    if (!_threats.contains(threat)) {
      _threats.add(threat);
    }
    debugPrint('[AppSecurity] Threat detected: $threat');
  }
}
