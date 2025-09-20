import 'package:fpdart/fpdart.dart';
import 'package:smart_ecommerce/features/orders/data/model/product_model.dart';

abstract class ProductRepo {
  Future<Either<String, List<ProductEntity>?>> getAllProducts();
}

