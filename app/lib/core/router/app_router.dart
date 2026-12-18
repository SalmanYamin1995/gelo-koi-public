import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/accounts/presentation/accounts_manage_screen.dart';
import '../../features/analysis/presentation/analysis_screen.dart';
import '../../features/categories/presentation/categories_manage_screen.dart';
import '../../features/debts/presentation/debts_screen.dart';
import '../../features/debts/presentation/person_detail_screen.dart';
import '../../features/home/presentation/home_screen.dart';
import '../../features/onboarding/presentation/onboarding_screen.dart';
import '../../features/settings/presentation/settings_screen.dart';
import '../../features/subscriptions/presentation/subscription_detail_screen.dart';
import '../../features/subscriptions/presentation/subscriptions_screen.dart';
import '../../features/sync/presentation/cloud_sync_screen.dart';
import '../../features/transactions/presentation/transactions_screen.dart';
import '../../features/transport/presentation/transport_manage_screen.dart';

final initialRouteProvider = Provider<String>((ref) => '/home');

final appRouterProvider = Provider<GoRouter>((ref) {
  final initialRoute = ref.watch(initialRouteProvider);

  return GoRouter(
    initialLocation: initialRoute,
    routes: [
      GoRoute(
        path: '/onboarding',
        builder: (_, __) => const OnboardingScreen(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return _AppShellScaffold(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/home',
                builder: (_, __) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/transactions',
                builder: (_, __) => const TransactionsScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/analysis',
                builder: (_, __) => const AnalysisScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/debts',
                builder: (_, __) => const DebtsScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/subscriptions',
                builder: (_, __) => const SubscriptionsScreen(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: '/debts/:personId',
        builder: (_, state) => PersonDetailScreen(
          personId: state.pathParameters['personId']!,
        ),
      ),
      GoRoute(
        path: '/subscriptions/:subscriptionId',
        builder: (_, state) => SubscriptionDetailScreen(
          subscriptionId: state.pathParameters['subscriptionId']!,
        ),
      ),
      GoRoute(
        path: '/settings',
        builder: (_, __) => const SettingsScreen(),
      ),
      GoRoute(
        path: '/accounts',
        builder: (_, __) => const AccountsManageScreen(),
      ),
      GoRoute(
        path: '/categories',
        builder: (_, __) => const CategoriesManageScreen(),
      ),
      GoRoute(
        path: '/transport',
        builder: (_, __) => const TransportManageScreen(),
      ),
      GoRoute(
        path: '/cloud-sync',
        builder: (_, __) => const CloudSyncScreen(),
      ),
    ],
  );
});

class _AppShellScaffold extends StatelessWidget {
  const _AppShellScaffold({required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: (index) {
          navigationShell.goBranch(
            index,
            initialLocation: index == navigationShell.currentIndex,
          );
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.receipt_long_outlined),
            selectedIcon: Icon(Icons.receipt_long_rounded),
            label: 'Txns',
          ),
          NavigationDestination(
            icon: Icon(Icons.pie_chart_outline_rounded),
            selectedIcon: Icon(Icons.pie_chart_rounded),
            label: 'Analysis',
          ),
          NavigationDestination(
            icon: Icon(Icons.people_outline_rounded),
            selectedIcon: Icon(Icons.people_rounded),
            label: 'Debts',
          ),
          NavigationDestination(
            icon: Icon(Icons.subscriptions_outlined),
            selectedIcon: Icon(Icons.subscriptions_rounded),
            label: 'Subs',
          ),
        ],
      ),
    );
  }
}
