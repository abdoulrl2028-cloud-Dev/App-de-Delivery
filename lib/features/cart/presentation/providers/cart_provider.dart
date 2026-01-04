import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:app_delivery/features/cart/data/datasource/cart_local_datasource.dart';
import 'package:app_delivery/features/cart/data/repository/cart_repository_impl.dart';
import 'package:app_delivery/features/cart/domain/entities/cart_item.dart';
import 'package:app_delivery/features/cart/domain/repository/cart_repository.dart';
import 'package:app_delivery/features/cart/domain/usecases/add_to_cart.dart';
import 'package:app_delivery/features/cart/domain/usecases/remove_from_cart.dart';
import 'package:app_delivery/features/cart/domain/usecases/clear_cart.dart';
import 'package:app_delivery/features/cart/domain/usecases/get_cart.dart';

// DataSources
final cartLocalDataSourceProvider = Provider<CartLocalDataSource>((ref) {
  return CartLocalDataSourceImpl();
});

// Repository
final cartRepositoryProvider = Provider<CartRepository>((ref) {
  final localDataSource = ref.watch(cartLocalDataSourceProvider);
  return CartRepositoryImpl(localDataSource: localDataSource);
});

// UseCases
final addToCartUseCaseProvider = Provider<AddToCartUseCase>((ref) {
  final repository = ref.watch(cartRepositoryProvider);
  return AddToCartUseCase(repository: repository);
});

final removeFromCartUseCaseProvider = Provider<RemoveFromCartUseCase>((ref) {
  final repository = ref.watch(cartRepositoryProvider);
  return RemoveFromCartUseCase(repository: repository);
});

final clearCartUseCaseProvider = Provider<ClearCartUseCase>((ref) {
  final repository = ref.watch(cartRepositoryProvider);
  return ClearCartUseCase(repository: repository);
});

final getCartUseCaseProvider = Provider<GetCartUseCase>((ref) {
  final repository = ref.watch(cartRepositoryProvider);
  return GetCartUseCase(repository: repository);
});

// Cart State
class CartState {
  final List<CartItem> items;
  final bool isLoading;
  final String? error;

  CartState({
    this.items = const [],
    this.isLoading = false,
    this.error,
  });

  CartState copyWith({
    List<CartItem>? items,
    bool? isLoading,
    String? error,
  }) {
    return CartState(
      items: items ?? this.items,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }

  double get total => items.fold(0, (sum, item) => sum + item.total);
  int get itemCount => items.fold(0, (sum, item) => sum + item.quantity);
}

// Cart Notifier
class CartNotifier extends StateNotifier<CartState> {
  final GetCartUseCase getCartUseCase;
  final AddToCartUseCase addToCartUseCase;
  final RemoveFromCartUseCase removeFromCartUseCase;
  final ClearCartUseCase clearCartUseCase;

  CartNotifier({
    required this.getCartUseCase,
    required this.addToCartUseCase,
    required this.removeFromCartUseCase,
    required this.clearCartUseCase,
  }) : super(CartState()) {
    _init();
  }

  Future<void> _init() async {
    await loadCart();
  }

  Future<void> loadCart() async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final items = await getCartUseCase();
      state = state.copyWith(
        items: items,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  Future<void> addItem(CartItem item) async {
    try {
      await addToCartUseCase(item);
      await loadCart();
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }

  Future<void> removeItem(String itemId) async {
    try {
      await removeFromCartUseCase(itemId);
      await loadCart();
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }

  Future<void> clearAll() async {
    try {
      await clearCartUseCase();
      state = CartState();
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }

  void clearError() {
    state = state.copyWith(error: null);
  }
}

final cartProvider = StateNotifierProvider<CartNotifier, CartState>((ref) {
  final getCartUseCase = ref.watch(getCartUseCaseProvider);
  final addToCartUseCase = ref.watch(addToCartUseCaseProvider);
  final removeFromCartUseCase = ref.watch(removeFromCartUseCaseProvider);
  final clearCartUseCase = ref.watch(clearCartUseCaseProvider);

  return CartNotifier(
    getCartUseCase: getCartUseCase,
    addToCartUseCase: addToCartUseCase,
    removeFromCartUseCase: removeFromCartUseCase,
    clearCartUseCase: clearCartUseCase,
  );
});
