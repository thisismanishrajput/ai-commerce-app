import 'package:flutter/material.dart';
import 'package:smart_ecommerce/features/orders/data/model/product_model.dart';

import '../features/orders/presentation/view/product_details.dart';

class NavigationHelper {
  static void navigateToProductDetails(
      BuildContext context,
      ProductEntity product,
      ) {
    Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) {
          return ProductDetailsScreen(product: product);
        },
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          // Hero animation for smooth transition
          const begin = Offset(1.0, 0.0);
          const end = Offset.zero;
          const curve = Curves.easeInOutCubic;

          var tween = Tween(begin: begin, end: end).chain(
            CurveTween(curve: curve),
          );

          var offsetAnimation = animation.drive(tween);

          // Scale animation
          var scaleAnimation = Tween<double>(
            begin: 0.9,
            end: 1.0,
          ).animate(CurvedAnimation(
            parent: animation,
            curve: Curves.easeOut,
          ));

          return SlideTransition(
            position: offsetAnimation,
            child: ScaleTransition(
              scale: scaleAnimation,
              child: child,
            ),
          );
        },
        transitionDuration: const Duration(milliseconds: 400),
        reverseTransitionDuration: const Duration(milliseconds: 300),
      ),
    );
  }

  // Alternative navigation using named routes (if using GoRouter)
  static void navigateToProductDetailsNamed(
      BuildContext context,
      ProductEntity product,
      ) {
    Navigator.pushNamed(
      context,
      ProductDetailsScreen.routeName,
      arguments: product,
    );
  }
}