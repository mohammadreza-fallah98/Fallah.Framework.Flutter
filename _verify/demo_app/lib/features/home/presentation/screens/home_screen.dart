import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:demo_app/core/auth/auth_providers.dart';
import 'package:demo_app/core/auth/can.dart';
import 'package:demo_app/core/l10n/l10n_extension.dart';

/// One tile of the home menu; shown when the user holds [permission]
/// (always when null).
class _HomeEntry {
  const _HomeEntry(this.icon, this.label, this.path, {this.permission});

  final IconData icon;
  final String label;
  final String path;
  final String? permission;
}

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  /// Revokes the refresh token on the server (best effort), then signs out
  /// locally even when the server call fails.
  Future<void> _logout(WidgetRef ref) async {
    final tokens = await ref.read(tokenStoreProvider).read();
    if (tokens != null) {
      await ref.read(authApiProvider).logout(tokens.refreshToken);
    }
    await ref.read(sessionManagerProvider).signOut();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final entries = <_HomeEntry>[
      _HomeEntry(Icons.person_outline, l10n.profileTitle, '/profile'),
      _HomeEntry(Icons.people_outline, l10n.usersTitle, '/users', permission: 'user:read'),
      _HomeEntry(Icons.map_outlined, l10n.regionsTitle, '/regions', permission: 'province:read'),
      _HomeEntry(Icons.admin_panel_settings_outlined, l10n.rolesTitle, '/roles', permission: 'role:read'),
      _HomeEntry(Icons.history, l10n.auditTitle, '/audit-logs', permission: 'audit-log:read'),
      _HomeEntry(Icons.support_agent, l10n.supportTitle, '/support', permission: 'chat:read'),
      _HomeEntry(Icons.folder_outlined, l10n.attachmentsTitle, '/attachments', permission: 'attachment:read'),
      // fallah:home-entries
    ].where((e) => e.permission == null || ref.can(e.permission!)).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.homeTitle),
        actions: [
          IconButton(
            tooltip: l10n.logout,
            icon: const Icon(Icons.logout),
            onPressed: () => _logout(ref),
          ),
        ],
      ),
      body: entries.isEmpty
          ? Center(child: Text(l10n.homeTitle))
          : ListView(
              children: [
                for (final e in entries)
                  ListTile(
                    leading: Icon(e.icon),
                    title: Text(e.label),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => context.push(e.path),
                  ),
              ],
            ),
    );
  }
}
