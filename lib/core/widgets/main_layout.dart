import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:xeno_flutter_frontend/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:xeno_flutter_frontend/features/auth/presentation/bloc/auth_state.dart';
import 'package:xeno_flutter_frontend/features/auth/presentation/bloc/auth_event.dart';
import 'package:xeno_flutter_frontend/core/widgets/error_handler.dart';
import 'package:xeno_flutter_frontend/core/theme/app_theme.dart';

class MainLayout extends StatelessWidget {
  final Widget child;
  
  const MainLayout({super.key, required this.child});
  
  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthUnauthenticated) {
          context.go('/login');
        } else if (state is AuthError) {
          ErrorHandler.handleError(context, state.message);
        }
      },
      child: Scaffold(
        body: LayoutBuilder(
          builder: (context, constraints) {
            if (constraints.maxWidth < 768) {
              return _MobileLayout(child: child);
            } else {
              return _DesktopLayout(child: child);
            }
          },
        ),
      ),
    );
  }
}

class _DesktopLayout extends StatelessWidget {
  final Widget child;
  
  const _DesktopLayout({required this.child});
  
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const NavigationSidebar(),
        Expanded(
          child: Column(
            children: [
              const TopAppBar(),
              Expanded(child: child),
            ],
          ),
        ),
      ],
    );
  }
}

class _MobileLayout extends StatelessWidget {
  final Widget child;
  
  const _MobileLayout({required this.child});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_getPageTitle(GoRouterState.of(context).uri.path)),
        actions: [
          BlocBuilder<AuthBloc, AuthState>(
            builder: (context, state) {
              if (state is AuthAuthenticated) {
                return PopupMenuButton(
                  icon: const Icon(Icons.account_circle),
                  itemBuilder: (context) => [
                    PopupMenuItem(
                      child: Text(state.user.email),
                      onTap: () {},
                    ),
                    PopupMenuItem(
                      child: const Text('Logout'),
                      onTap: () {
                        context.read<AuthBloc>().add(AuthLogoutRequested());
                      },
                    ),
                  ],
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ],
      ),
      drawer: const MobileNavigationDrawer(),
      body: child,
    );
  }
  
  String _getPageTitle(String path) {
    switch (path) {
      case '/dashboard':
        return 'Dashboard';
      case '/orders':
        return 'Orders';
      case '/products':
        return 'Products';
      case '/customers':
        return 'Customers';
      case '/webhook-events':
        return 'Webhook Events';
      case '/system-health':
        return 'System Health';
      default:
        return 'Xeno FDE';
    }
  }
}

class NavigationSidebar extends StatelessWidget {
  const NavigationSidebar({super.key});
  
  @override
  Widget build(BuildContext context) {
    final currentLocation = GoRouterState.of(context).uri.path;
    
    return Container(
      width: 280,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          right: BorderSide(
            color: AppTheme.neutral200.withOpacity(0.5),
            width: 1,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: AppTheme.neutral200.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(2, 0),
          ),
        ],
      ),
      child: Column(
        children: [
          // Logo and Brand Section
          Container(
            padding: const EdgeInsets.all(32),
            child: Column(
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    gradient: AppTheme.primaryGradient,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: AppTheme.primaryColor.withOpacity(0.3),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.dashboard,
                    color: Colors.white,
                    size: 32,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Xeno FDE',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: AppTheme.neutral900,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Dashboard',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppTheme.neutral500,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          
          // Navigation Items
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                _NavigationItem(
                  icon: Icons.dashboard_outlined,
                  activeIcon: Icons.dashboard,
                  title: 'Dashboard',
                  path: '/dashboard',
                  isSelected: currentLocation == '/dashboard',
                ),
                _NavigationItem(
                  icon: Icons.shopping_cart_outlined,
                  activeIcon: Icons.shopping_cart,
                  title: 'Orders',
                  path: '/orders',
                  isSelected: currentLocation == '/orders',
                ),
                _NavigationItem(
                  icon: Icons.inventory_2_outlined,
                  activeIcon: Icons.inventory_2,
                  title: 'Products',
                  path: '/products',
                  isSelected: currentLocation == '/products',
                ),
                _NavigationItem(
                  icon: Icons.people_outline,
                  activeIcon: Icons.people,
                  title: 'Customers',
                  path: '/customers',
                  isSelected: currentLocation == '/customers',
                ),
                _NavigationItem(
                  icon: Icons.webhook_outlined,
                  activeIcon: Icons.webhook,
                  title: 'Webhook Events',
                  path: '/webhook-events',
                  isSelected: currentLocation == '/webhook-events',
                ),
                _NavigationItem(
                  icon: Icons.health_and_safety_outlined,
                  activeIcon: Icons.health_and_safety,
                  title: 'System Health',
                  path: '/system-health',
                  isSelected: currentLocation == '/system-health',
                ),
              ],
            ),
          ),
          
          // User Profile and Logout Section
          Container(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                // User Profile Card
                BlocBuilder<AuthBloc, AuthState>(
                  builder: (context, state) {
                    if (state is AuthAuthenticated) {
                      return Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppTheme.neutral50,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: AppTheme.neutral200.withOpacity(0.5),
                            width: 1,
                          ),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                gradient: AppTheme.primaryGradient,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Icon(
                                Icons.person,
                                color: Colors.white,
                                size: 20,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    state.user.email.split('@')[0],
                                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                      fontWeight: FontWeight.w600,
                                      color: AppTheme.neutral800,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Text(
                                    state.user.email,
                                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                      color: AppTheme.neutral500,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    }
                    return const SizedBox.shrink();
                  },
                ),
                const SizedBox(height: 16),
                
                // Logout Button
                Container(
                  width: double.infinity,
                  height: 48,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        AppTheme.errorColor.withOpacity(0.1),
                        AppTheme.errorColor.withOpacity(0.05),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: AppTheme.errorColor.withOpacity(0.2),
                      width: 1,
                    ),
                  ),
                  child: ElevatedButton.icon(
                    onPressed: () {
                      context.read<AuthBloc>().add(AuthLogoutRequested());
                    },
                    icon: const Icon(
                      Icons.logout_outlined,
                      color: AppTheme.errorColor,
                      size: 20,
                    ),
                    label: const Text(
                      'Logout',
                      style: TextStyle(
                        color: AppTheme.errorColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class MobileNavigationDrawer extends StatelessWidget {
  const MobileNavigationDrawer({super.key});
  
  @override
  Widget build(BuildContext context) {
    final currentLocation = GoRouterState.of(context).uri.path;
    
    return Drawer(
      child: Column(
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary,
            ),
            child: Center(
              child: Text(
                'Xeno FDE',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.onPrimary,
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView(
              children: [
                _NavigationItem(
                  icon: Icons.dashboard,
                  title: 'Dashboard',
                  path: '/dashboard',
                  isSelected: currentLocation == '/dashboard',
                  isMobile: true,
                ),
                _NavigationItem(
                  icon: Icons.shopping_cart,
                  title: 'Orders',
                  path: '/orders',
                  isSelected: currentLocation == '/orders',
                  isMobile: true,
                ),
                _NavigationItem(
                  icon: Icons.inventory,
                  title: 'Products',
                  path: '/products',
                  isSelected: currentLocation == '/products',
                  isMobile: true,
                ),
                _NavigationItem(
                  icon: Icons.people,
                  title: 'Customers',
                  path: '/customers',
                  isSelected: currentLocation == '/customers',
                  isMobile: true,
                ),
                _NavigationItem(
                  icon: Icons.webhook,
                  title: 'Webhook Events',
                  path: '/webhook-events',
                  isSelected: currentLocation == '/webhook-events',
                  isMobile: true,
                ),
                _NavigationItem(
                  icon: Icons.health_and_safety,
                  title: 'System Health',
                  path: '/system-health',
                  isSelected: currentLocation == '/system-health',
                  isMobile: true,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _NavigationItem extends StatefulWidget {
  final IconData icon;
  final IconData? activeIcon;
  final String title;
  final String path;
  final bool isSelected;
  final bool isMobile;
  
  const _NavigationItem({
    required this.icon,
    this.activeIcon,
    required this.title,
    required this.path,
    required this.isSelected,
    this.isMobile = false,
  });
  
  @override
  State<_NavigationItem> createState() => _NavigationItemState();
}

class _NavigationItemState extends State<_NavigationItem> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  bool _isHovered = false;
  
  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 1.02,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
  }
  
  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }
  
  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) {
        setState(() => _isHovered = true);
        _animationController.forward();
      },
      onExit: (_) {
        setState(() => _isHovered = false);
        _animationController.reverse();
      },
      child: AnimatedBuilder(
        animation: _animationController,
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnimation.value,
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: widget.isSelected
                    ? AppTheme.primaryColor.withOpacity(0.1)
                    : _isHovered
                        ? AppTheme.neutral100
                        : Colors.transparent,
                borderRadius: BorderRadius.circular(12),
                border: widget.isSelected
                    ? Border.all(
                        color: AppTheme.primaryColor.withOpacity(0.2),
                        width: 1,
                      )
                    : null,
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () {
                    if (widget.isMobile) {
                      Navigator.of(context).pop(); // Close drawer
                    }
                    context.go(widget.path);
                  },
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    child: Row(
                      children: [
                        // Icon
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: widget.isSelected
                                ? AppTheme.primaryColor
                                : _isHovered
                                    ? AppTheme.primaryColor.withOpacity(0.1)
                                    : Colors.transparent,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(
                            widget.isSelected 
                                ? (widget.activeIcon ?? widget.icon)
                                : widget.icon,
                            color: widget.isSelected
                                ? Colors.white
                                : _isHovered
                                    ? AppTheme.primaryColor
                                    : AppTheme.neutral500,
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 16),
                        
                        // Title
                        Expanded(
                          child: Text(
                            widget.title,
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: widget.isSelected
                                  ? AppTheme.primaryColor
                                  : _isHovered
                                      ? AppTheme.primaryColor
                                      : AppTheme.neutral700,
                              fontWeight: widget.isSelected 
                                  ? FontWeight.w600 
                                  : FontWeight.w500,
                            ),
                          ),
                        ),
                        
                        // Active indicator
                        if (widget.isSelected)
                          Container(
                            width: 6,
                            height: 6,
                            decoration: BoxDecoration(
                              color: AppTheme.primaryColor,
                              borderRadius: BorderRadius.circular(3),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class TopAppBar extends StatelessWidget {
  const TopAppBar({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      padding: const EdgeInsets.symmetric(horizontal: 32),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(
            color: AppTheme.neutral200.withOpacity(0.5),
            width: 1,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: AppTheme.neutral200.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Page Title Section
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  _getPageTitle(GoRouterState.of(context).uri.path),
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppTheme.neutral900,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  _getPageSubtitle(GoRouterState.of(context).uri.path),
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppTheme.neutral500,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          
          // Right Section with Notifications and User
          Row(
            children: [
              // Notifications
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppTheme.neutral50,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: AppTheme.neutral200.withOpacity(0.5),
                    width: 1,
                  ),
                ),
                child: IconButton(
                  onPressed: () {
                    // TODO: Implement notifications
                  },
                  icon: Icon(
                    Icons.notifications_outlined,
                    color: AppTheme.neutral600,
                    size: 20,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              
              // Settings
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppTheme.neutral50,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: AppTheme.neutral200.withOpacity(0.5),
                    width: 1,
                  ),
                ),
                child: IconButton(
                  onPressed: () {
                    // TODO: Implement settings
                  },
                  icon: Icon(
                    Icons.settings_outlined,
                    color: AppTheme.neutral600,
                    size: 20,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              
              // User Profile
              BlocBuilder<AuthBloc, AuthState>(
                builder: (context, state) {
                  if (state is AuthAuthenticated) {
                    return Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: AppTheme.neutral50,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: AppTheme.neutral200.withOpacity(0.5),
                          width: 1,
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              gradient: AppTheme.primaryGradient,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Icon(
                              Icons.person,
                              color: Colors.white,
                              size: 16,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                state.user.email.split('@')[0],
                                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: AppTheme.neutral800,
                                ),
                              ),
                              Text(
                                'Admin',
                                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: AppTheme.neutral500,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(width: 8),
                          Icon(
                            Icons.keyboard_arrow_down,
                            color: AppTheme.neutral500,
                            size: 16,
                          ),
                        ],
                      ),
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
  
  String _getPageTitle(String path) {
    switch (path) {
      case '/dashboard':
        return 'Dashboard';
      case '/orders':
        return 'Orders';
      case '/products':
        return 'Products';
      case '/customers':
        return 'Customers';
      case '/webhook-events':
        return 'Webhook Events';
      case '/system-health':
        return 'System Health';
      default:
        return 'Xeno FDE';
    }
  }
  
  String _getPageSubtitle(String path) {
    switch (path) {
      case '/dashboard':
        return 'Overview of your business metrics';
      case '/orders':
        return 'Manage and track all orders';
      case '/products':
        return 'Manage your product catalog';
      case '/customers':
        return 'View and manage customer data';
      case '/webhook-events':
        return 'Monitor webhook events and logs';
      case '/system-health':
        return 'Monitor system performance and health';
      default:
        return 'Welcome to Xeno FDE';
    }
  }
}

