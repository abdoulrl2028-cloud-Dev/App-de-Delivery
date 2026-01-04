import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:app_delivery/core/network/dio_client.dart';
import 'package:app_delivery/features/products/data/datasource/products_remote_datasource.dart';
import 'package:app_delivery/features/products/data/repository/products_repository_impl.dart';
import 'package:app_delivery/features/products/domain/entities/product.dart';
import 'package:app_delivery/features/products/domain/repository/products_repository.dart';
import 'package:app_delivery/features/products/domain/usecases/get_products_usecase.dart';
import 'package:app_delivery/features/products/domain/usecases/get_categories_usecase.dart';

// DataSources
final productsRemoteDataSourceProvider = Provider<ProductsRemoteDataSource>((ref) {
  final dio = ref.watch(dioClientProvider);
  return ProductsRemoteDataSourceImpl(dio: dio);
});

// Repository
final productsRepositoryProvider = Provider<ProductsRepository>((ref) {
  final remoteDataSource = ref.watch(productsRemoteDataSourceProvider);
  return ProductsRepositoryImpl(remoteDataSource: remoteDataSource);
});

// UseCases
final getProductsUseCaseProvider = Provider<GetProductsUseCase>((ref) {
  final repository = ref.watch(productsRepositoryProvider);
  return GetProductsUseCase(repository: repository);
});

final getProductByIdUseCaseProvider = Provider<GetProductByIdUseCase>((ref) {
  final repository = ref.watch(productsRepositoryProvider);
  return GetProductByIdUseCase(repository: repository);
});

final getCategoriesUseCaseProvider = Provider<GetCategoriesUseCase>((ref) {
  final repository = ref.watch(productsRepositoryProvider);
  return GetCategoriesUseCase(repository: repository);
});

// Products State
class ProductsState {
  final List<Product> products;
  final List<Category> categories;
  final bool isLoading;
  final String? error;

  ProductsState({
    this.products = const [],
    this.categories = const [],
    this.isLoading = false,
    this.error,
  });

  ProductsState copyWith({
    List<Product>? products,
    List<Category>? categories,
    bool? isLoading,
    String? error,
  }) {
    return ProductsState(
      products: products ?? this.products,
      categories: categories ?? this.categories,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }
}

// Products Notifier
class ProductsNotifier extends StateNotifier<ProductsState> {
  final GetProductsUseCase getProductsUseCase;
  final GetCategoriesUseCase getCategoriesUseCase;

  ProductsNotifier({
    required this.getProductsUseCase,
    required this.getCategoriesUseCase,
  }) : super(ProductsState()) {
    _init();
  }

  Future<void> _init() async {
    await Future.wait([
      loadProducts(),
      loadCategories(),
    ]);
  }

  Future<void> loadProducts() async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final products = await getProductsUseCase();
      state = state.copyWith(
        products: products,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  Future<void> loadCategories() async {
    try {
      final categories = await getCategoriesUseCase();
      state = state.copyWith(categories: categories);
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }

  void clearError() {
    state = state.copyWith(error: null);
  }
}

final productsProvider = StateNotifierProvider<ProductsNotifier, ProductsState>((ref) {
  final getProductsUseCase = ref.watch(getProductsUseCaseProvider);
  final getCategoriesUseCase = ref.watch(getCategoriesUseCaseProvider);

  return ProductsNotifier(
    getProductsUseCase: getProductsUseCase,
    getCategoriesUseCase: getCategoriesUseCase,
  );
});

// Single Product Provider
final productDetailsProvider = FutureProvider.family<Product, String>((ref, productId) {
  final getProductByIdUseCase = ref.watch(getProductByIdUseCaseProvider);
  return getProductByIdUseCase(productId);
});
