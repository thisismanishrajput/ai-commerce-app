import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../features/orders/data/model/product_model.dart';
import '../../features/orders/presentation/bloc/ai_chat_bloc.dart';
import '../../features/orders/presentation/bloc/ai_chat_bloc.dart';
import '../../features/orders/presentation/view/chat_screen.dart';
import '../../features/orders/presentation/view/product_details.dart';
import '../../features/orders/presentation/view/product_screen.dart';
import '../../utility/constants/color_constants.dart';
import 'route_observer.dart';

final RouteObserver<PageRoute> routeObserver = RouteObserver<PageRoute>();
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();


final router = GoRouter(
  routes: [
    // Product Home Route
    GoRoute(
      path: ProductHomeScreen.path,
      name: ProductHomeScreen.routeName,
      builder: (context, state) => const ProductHomeScreen(),
    ),

    // Product Details Route
    GoRoute(
      path: ProductDetailsScreen.path,
      name: ProductDetailsScreen.routeName,
      builder: (context, state) {
        final product = state.extra as ProductEntity;
        return ProductDetailsScreen(product: product);
      },
    ),

    // AI Chat Route
    GoRoute(
      path: AIChatScreen.path,
      name: AIChatScreen.routeName,
      builder: (context, state) => BlocProvider(
        create: (context) => AIChatBloc(),
        child: const AIChatScreen(),
      ),
    ),
  ],

  // Default route
  initialLocation: ProductHomeScreen.path,

  // Error handling
  errorBuilder: (context, state) => Scaffold(
    backgroundColor: ColorConst.background,
    body: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: ColorConst.error.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.error_outline,
              size: 64,
              color: ColorConst.error,
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Page Not Found',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: ColorConst.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'The page "${state.uri.toString()}" could not be found.',
            style: const TextStyle(
              fontSize: 16,
              color: ColorConst.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () => context.go(ProductHomeScreen.path),
            icon: const Icon(Icons.home),
            label: const Text('Go Home'),
            style: ElevatedButton.styleFrom(
              backgroundColor: ColorConst.colorPrimary,
              foregroundColor: ColorConst.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: 24,
                vertical: 12,
              ),
            ),
          ),
        ],
      ),
    ),
  ),
);

