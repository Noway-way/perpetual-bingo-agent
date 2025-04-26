import 'package:awra_agent/ui/views/dashboard/dashboard_view.dart';
import 'package:awra_agent/ui/views/login/login_view.dart';
import 'package:awra_agent/ui/views/start_up/start_up_view.dart';
import 'package:stacked_services/stacked_services.dart';
import 'package:go_router/go_router.dart';

enum RouteNames { startup, login, dashboard, control, bingo }

final router = GoRouter(
  navigatorKey: StackedService.navigatorKey,
  observers: [StackedService.routeObserver],
  routes: [
    GoRoute(
      path: '/',
      name: RouteNames.startup.name,
      builder: (context, state) => const StartUpView(),
    ),
    GoRoute(
      path: '/login',
      name: RouteNames.login.name,
      builder: (context, state) => const LoginView(),
    ),
    GoRoute(
      path: '/dashboard',
      name: RouteNames.dashboard.name,
      builder: (context, state) => const DashboardView(),
    ),
  ],
);
