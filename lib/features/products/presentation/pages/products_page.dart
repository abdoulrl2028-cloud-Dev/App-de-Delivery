import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:app_delivery/features/products/presentation/widgets/product_card.dart';
import 'package:app_delivery/features/products/presentation/providers/products_provider.dart';
import 'package:app_delivery/features/auth/presentation/providers/auth_provider.dart';

class ProductsPage extends ConsumerWidget {
  const ProductsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productsState = ref.watch(productsProvider);
    final authState = ref.watch(authProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Produtos'),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () => context.go('/cart'),
          ),
          PopupMenuButton(
            itemBuilder: (context) => [
              PopupMenuItem(
                child: const Text('Pedidos'),
                onTap: () => context.go('/orders'),
              ),
              PopupMenuItem(
                child: const Text('Sair'),
                onTap: () {
                  ref.read(authProvider.notifier).logout();
                },
              ),
            ],
          ),
        ],
      ),
      body: productsState.isLoading
        ? const Center(child: CircularProgressIndicator())
        : productsState.error != null
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(productsState.error ?? 'Erro ao carregar produtos'),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      ref.read(productsProvider.notifier).loadProducts();
                    },
                    child: const Text('Tentar novamente'),
                  ),
                ],
              ),
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Categories
                  if (productsState.categories.isNotEmpty)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Categorias',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        SizedBox(
                          height: 100,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: productsState.categories.length,
                            itemBuilder: (context, index) {
                              final category = productsState.categories[index];
                              return Padding(
                                padding: const EdgeInsets.only(right: 12),
                                child: Column(
                                  children: [
                                    Container(
                                      width: 80,
                                      height: 80,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: Colors.grey.shade200,
                                        image: category.image != null
                                          ? DecorationImage(
                                              image: NetworkImage(category.image!),
                                              fit: BoxFit.cover,
                                            )
                                          : null,
                                      ),
                                      child: category.image == null
                                        ? Icon(Icons.category, color: Colors.grey.shade400)
                                        : null,
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      category.name,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(fontSize: 12),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: 24),
                      ],
                    ),
                  // Products
                  const Text(
                    'Produtos',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.7,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                    ),
                    itemCount: productsState.products.length,
                    itemBuilder: (context, index) {
                      final product = productsState.products[index];
                      return ProductCard(
                        id: product.id,
                        name: product.name,
                        price: product.price,
                        discountPrice: product.discountPrice,
                        image: product.image,
                        rating: product.rating,
                        reviews: product.reviews,
                        onTap: () => context.go('/products/${product.id}'),
                      );
                    },
                  ),
                ],
              ),
            ),
    );
  }
}
