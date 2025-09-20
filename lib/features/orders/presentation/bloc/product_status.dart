
import 'package:smart_ecommerce/features/orders/data/model/product_model.dart';
enum StateUpdateStatus { none, updating, success, failed }

class ProductState  {
  final List<ProductEntity>? allProducts;
  final StateUpdateStatus productStatus;

  const ProductState({
    this.allProducts,
    this.productStatus = StateUpdateStatus.none,
  });

  ProductState copyWith({
    List<ProductEntity>? allProducts,
    StateUpdateStatus? productStatus,
  }) {
    return ProductState(
      allProducts: allProducts ?? this.allProducts,
      productStatus: productStatus ?? this.productStatus,
    );
  }

}
