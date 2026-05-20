import 'package:bloc/bloc.dart';
import 'package:dululu/src/features/products/repository/product_repository.dart';
import 'package:dululu/src/features/products/model/product.dart';
import 'package:equatable/equatable.dart';

part 'products_event.dart';
part 'products_state.dart';

class ProductsBloc extends Bloc<ProductsEvent, ProductsState> {
  ProductsBloc({required ProductRepository repository})
    : _repository = repository,
      super(const ProductsState()) {
    on<ProductsRequested>(_onProductsRequested);
    on<ProductsRefreshed>(_onProductsRefreshed);
  }

  final ProductRepository _repository;

  Future<void> _onProductsRequested(
    ProductsRequested event,
    Emitter<ProductsState> emit,
  ) async {
    emit(state.copyWith(status: ProductsStatus.loading, clearError: true));

    try {
      final products = await _repository.fetchProducts();
      emit(
        state.copyWith(
          status: ProductsStatus.success,
          products: products,
          clearError: true,
        ),
      );
    } on ProductException catch (error) {
      emit(
        state.copyWith(
          status: ProductsStatus.failure,
          errorMessage: error.message,
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          status: ProductsStatus.failure,
          errorMessage: 'Something went wrong while loading products.',
        ),
      );
    }
  }

  Future<void> _onProductsRefreshed(
    ProductsRefreshed event,
    Emitter<ProductsState> emit,
  ) async {
    try {
      final products = await _repository.fetchProducts();
      emit(
        state.copyWith(
          status: ProductsStatus.success,
          products: products,
          clearError: true,
        ),
      );
    } on ProductException catch (error) {
      emit(
        state.copyWith(
          status: ProductsStatus.failure,
          errorMessage: error.message,
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          status: ProductsStatus.failure,
          errorMessage: 'Something went wrong while refreshing products.',
        ),
      );
    }
  }
}
