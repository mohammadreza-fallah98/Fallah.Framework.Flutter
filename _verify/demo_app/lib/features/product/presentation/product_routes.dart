import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:demo_app/core/auth/auth_providers.dart';
import 'package:demo_app/core/router/app_routes.dart';
import 'package:fallah_auth/fallah_auth.dart';

import 'screens/product_detail_screen.dart';
import 'screens/product_form_screen.dart';
import 'screens/product_list_screen.dart';

/// Paths of this feature. `create` must stay registered before `detail`
/// (`/new` would otherwise match `:id`).
abstract final class ProductRoutes {
  static const list = '/products';
  static const create = '/products/new';
  static String detail(int id) => '/products/$id';
  static String edit(int id) => '/products/$id/edit';
}

/// Sends users without `permission` to the home page.
GoRouterRedirect _guard(String permission) => (context, state) {
      final session = ProviderScope.containerOf(context)
          .read(sessionManagerProvider)
          .state;
      return permissionRedirect(
        state: session,
        permission: permission,
        fallbackPath: AppRoutes.home,
      );
    };

/// Spread into `GoRouter.routes` (the generator does this for you).
List<RouteBase> productRoutes() => [
      GoRoute(
        path: ProductRoutes.list,
        redirect: _guard('product:read'),
        builder: (context, state) => const ProductListScreen(),
      ),
      GoRoute(
        path: ProductRoutes.create,
        redirect: _guard('product:create'),
        builder: (context, state) => const ProductFormScreen(),
      ),
      GoRoute(
        path: '/products/:id',
        redirect: _guard('product:read'),
        builder: (context, state) => ProductDetailScreen(
          id: int.parse(state.pathParameters['id']!),
        ),
      ),
      GoRoute(
        path: '/products/:id/edit',
        redirect: _guard('product:update'),
        builder: (context, state) => ProductFormScreen(
          id: int.parse(state.pathParameters['id']!),
        ),
      ),
    ];
