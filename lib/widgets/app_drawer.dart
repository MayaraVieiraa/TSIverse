import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:get/get.dart';
import '../config/app_colors.dart';
import '../config/app_routes.dart';
import '../controllers/theme_controller.dart';
import '../controllers/auth_controller.dart';

class AppDrawer extends StatelessWidget {
  final bool isExpanded;
  
  const AppDrawer({Key? key, this.isExpanded = false}) : super(key: key);


    @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();
    final authController = Get.find<AuthController>();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final drawerContent = Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: AppColors.primaryGradient,
              color: AppColors.primary,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),
                Row(
                  children: [
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Center(
                        child: Text(
                          'TSI',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      'verse',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                // User Info
                Obx(() {
                  final user = authController.currentUser.value;
                  return user != null
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 50,
                              height: 50,
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.3),
                                shape: BoxShape.circle,
                              ),
                              child: Center(
                                child: Text(
                                  user.avatar,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              user.name,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              user.email,
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.8),
                                fontSize: 12,
                              ),
                            ),
                          ],
                        )
                      : const SizedBox.shrink();
                }),
              ],
            ),
          ),
          // Menu Items
          ListView(
            shrinkWrap: true,
            padding: const EdgeInsets.symmetric(vertical: 12),
            children: [
                _DrawerItem(
                  icon: Icons.home,
                  label: 'Início',
                  onTap: () {
                    context.go(AppRoutes.home);
                    Navigator.pop(context);
                  },
                ),
                _DrawerItem(
                  icon: Icons.explore,
                  label: 'Explorar',
                  onTap: () {
                    context.go(AppRoutes.explore);
                    Navigator.pop(context);
                  },
                ),
                _DrawerItem(
                  icon: Icons.library_books,
                  label: 'Biblioteca',
                  onTap: () {
                    context.go(AppRoutes.library);
                    Navigator.pop(context);
                  },
                ),
                _DrawerItem(
                  icon: Icons.edit,
                  label: 'Criar',
                  onTap: () {
                    context.go(AppRoutes.create);
                    Navigator.pop(context);
                  },
                ),
                _DrawerItem(
                  icon: Icons.person,
                  label: 'Perfil',
                  onTap: () {
                    context.go(AppRoutes.profile);
                    Navigator.pop(context);
                  },
                ),
              ],
            ),
          // Footer
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                Divider(color: isDark ? Colors.grey[700] : Colors.grey[300]),
                const SizedBox(height: 12),
                _DrawerItem(
                  icon: themeController.isDarkMode ? Icons.light_mode : Icons.dark_mode,
                  label: themeController.isDarkMode ? 'Modo Claro' : 'Modo Escuro',
                  onTap: () {
                    themeController.toggleTheme();
                  },
                ),
                _DrawerItem(
                  icon: Icons.logout,
                  label: 'Sair',
                  onTap: () {
                    authController.logout();
                    context.go(AppRoutes.home);
                    Navigator.pop(context);
                  },
                ),
                const SizedBox(height: 12),
                Text(
                  'TSIverse © 2026\nPlataforma Educacional',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 11,
                    color: isDark ? Colors.grey[400] : Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
        ],
      );
    
    if (isExpanded) {
      // Modo sidebar permanente (sem Drawer)
      return drawerContent;
    } else {
      // Modo drawer tradicional
      return Drawer(child: drawerContent);
    }
  }
}

class _DrawerItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _DrawerItem({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon),
      title: Text(label),
      onTap: onTap,
    );
  }
}
