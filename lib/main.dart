// lib/main.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'bloc/auth/auth_bloc.dart';
import 'bloc/auth/auth_event.dart';
import 'bloc/auth/auth_state.dart';
import 'bloc/menu/menu_bloc.dart';

import 'bloc/orders/order_bloc.dart';
import 'data/repository/auth_repository.dart';
import 'data/repository/menu_repository.dart';
import 'data/repository/order_repository.dart';
import 'data/repository/profile_repository.dart';

import 'ui/screens/login_screen.dart';
import 'ui/screens/dashboard_screen.dart';
import 'ui/screens/orders_screen.dart';
import 'ui/screens/menu_screen.dart';
import 'ui/screens/profile_screen.dart';

void main() {
  runApp(const RestaurantApp());
}

class RestaurantApp extends StatelessWidget {
  const RestaurantApp({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = ThemeData(
      useMaterial3: true,
      colorSchemeSeed: const Color(0xFFFF2D55),
      textTheme: ThemeData.light().textTheme.apply(fontFamily: 'Roboto'),
    );

    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider(create: (_) => AuthRepository()),
        RepositoryProvider(create: (_) => MenuRepository()),
        RepositoryProvider(create: (_) => OrdersRepository()),
        RepositoryProvider(create: (_) => ProfileRepository()),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(create: (ctx) => AuthBloc(ctx.read<AuthRepository>())),
          BlocProvider(create: (ctx) => MenuBloc(ctx.read<MenuRepository>())),
          BlocProvider(create: (ctx) => OrdersBloc(ctx.read<OrdersRepository>())),
        ],
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Restaurant Console',
          theme: theme,
          routes: {
            '/': (c) => BlocBuilder<AuthBloc, AuthState>(
              builder: (context, state) =>
              state is AuthAuthenticated ? const DashboardScreen() : const LoginScreen(),
            ),
            '/dashboard': (c) => const DashboardScreen(),
            '/orders': (c) => const OrdersScreen(),
            '/menu': (c) => const MenuScreen(),
            '/profile': (c) => const ProfileScreen(),
          },
        ),
      ),
    );
  }
}
