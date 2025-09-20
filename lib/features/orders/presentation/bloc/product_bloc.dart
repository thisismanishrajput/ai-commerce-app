import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_ecommerce/features/orders/domain/repo/product_repo.dart';
import 'package:smart_ecommerce/features/orders/presentation/bloc/product_event.dart';
import 'package:smart_ecommerce/features/orders/presentation/bloc/product_status.dart';

import '../../../../services/service_locator.dart';
import '../../../../utility/utility_function.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  ProductBloc() : super(const ProductState()) {
    on<GetAllProductEvent>(_getAllProduct);
  }

  final ProductRepo _productRepo = serviceLocator<ProductRepo>();

  FutureOr<void> _getAllProduct(GetAllProductEvent event, Emitter<ProductState> emit) async {
    emit(state.copyWith(productStatus: StateUpdateStatus.updating));
    final res = await _productRepo.getAllProducts();
    res.fold((left) {
      UtilityFunction.instance.showToast(left, level: ToastLevel.error);
      emit(state.copyWith(productStatus: StateUpdateStatus.failed));
    }, (orders) {
      emit(state.copyWith(
        productStatus: StateUpdateStatus.success,
        allProducts: orders,
      ));
    });
  }

}
