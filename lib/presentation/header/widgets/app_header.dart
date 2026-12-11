import 'package:flutter/material.dart';
import 'package:flutter_supabase_test/services/auth_service.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AppHeader extends StatelessWidget implements PreferredSizeWidget {
  final String title;

  const AppHeader({super.key, required this.title});

  User? get _currentUser => Supabase.instance.client.auth.currentUser;

  Future<void> _signOut(BuildContext context) async {
    try {
      await AuthService().signOut();
    } catch (error) {
      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No se pudo cerrar la sesión.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final user = _currentUser;
    final metadata = user?.userMetadata ?? {};

    final name = metadata['full_name'] ?? metadata['name'] ?? 'Usuario';
    final email = user?.email ?? '';
    final avatarUrl = metadata['avatar_url'] ?? metadata['picture'];

    final screenWidth = MediaQuery.sizeOf(context).width;
    final showEmail = screenWidth > 700;
    final showName = screenWidth > 450;

    return AppBar(
      backgroundColor: theme.colorScheme.surfaceContainer,
      foregroundColor: theme.colorScheme.onSurface,
      title: Text(title),
      leading: context.canPop()
          ? IconButton(
              onPressed: () => context.pop(),
              icon: const Icon(Icons.arrow_back),
              tooltip: 'Regresar',
            )
          : null,
      actions: [
        if (user != null)
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: PopupMenuButton<String>(
              tooltip: 'Opciones de usuario',
              onSelected: (value) {
                if (value == 'logout') {
                  _signOut(context);
                }
              },
              itemBuilder: (context) => [
                PopupMenuItem<String>(
                  value: 'logout',
                  child: const Row(
                    children: [
                      Icon(Icons.logout),
                      SizedBox(width: 12),
                      Text('Cerrar sesión'),
                    ],
                  ),
                ),
              ],
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (showName)
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 180),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            name.toString(),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: theme.colorScheme.onSurface,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          if (showEmail)
                            Text(
                              email,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.colorScheme.onPrimary,
                              ),
                            ),
                        ],
                      ),
                    ),
                  const SizedBox(width: 10),
                  CircleAvatar(
                    radius: 19,
                    backgroundColor: theme.colorScheme.surfaceContainer,
                    child: avatarUrl != null && avatarUrl.toString().isNotEmpty
                        ? ClipOval(
                            child: Image.network(
                              avatarUrl.toString(),
                              width: 38,
                              height: 38,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Icon(
                                  Icons.person,
                                  color: theme.colorScheme.primary,
                                );
                              },
                            ),
                          )
                        : Icon(Icons.person, color: theme.colorScheme.primary),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
