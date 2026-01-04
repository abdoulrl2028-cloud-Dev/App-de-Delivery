import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:app_delivery/features/auth/presentation/pages/login_page.dart';
import 'package:app_delivery/features/auth/presentation/pages/register_page.dart';
import 'package:app_delivery/features/products/presentation/pages/products_page.dart';
import 'package:app_delivery/features/products/presentation/pages/product_details_page.dart';
import 'package:app_delivery/features/cart/presentation/pages/cart_page.dart';
import 'package:app_delivery/features/cart/presentation/pages/checkout_page.dart';
import 'package:app_delivery/features/orders/presentation/pages/orders_page.dart';
import 'package:app_delivery/features/orders/presentation/pages/order_details_page.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/login',
    routes: [
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterPage(),
      ),
      GoRoute(
        path: '/products',
        builder: (context, state) => const ProductsPage(),
      ),
      GoRoute(
        path: '/products/:id',
        builder: (context, state) => ProductDetailsPage(
          productId: state.pathParameters['id']!,
        ),
      ),
      GoRoute(
        path: '/cart',
        builder: (context, state) => const CartPage(),
      ),
      GoRoute(
        path: '/checkout',
        builder: (context, state) => const CheckoutPage(),
      ),
      GoRoute(
        path: '/orders',
        builder: (context, state) => const OrdersPage(),
      ),
      GoRoute(
        path: '/orders/:id',
        builder: (context, state) => OrderDetailsPage(
          orderId: state.pathParameters['id']!,
        ),
      ),
    ],
  );
});
