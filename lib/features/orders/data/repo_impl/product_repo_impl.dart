import 'dart:async';
import 'package:fpdart/fpdart.dart';

import '../../../../api_integration/api_constants.dart';
import '../../../../api_integration/dio_client.dart';
import '../../../../services/service_locator.dart';
import '../../../../utility/constants/string_constants.dart';
import '../../domain/repo/product_repo.dart';
import '../model/product_model.dart';

class ProductRepoImpl extends ProductRepo {
  final DioClient _dio = serviceLocator<DioClient>();

  @override
  Future<Either<String, List<ProductEntity>?>> getAllProducts() async {
    try {
      final result = await _dio.get(
        APIEndPoints.allProduct,
      );

      return result.fold((l) {
        return Left(l);
      }, (data) {
        try {
          ProductResponse response = ProductResponse.fromJson(data);
          if (response.status == "success") {
            return Right(response.data);
          } else {
            return Left(kSomethingWentWrong);
          }
        } catch (e) {
          return Left(e.toString());
        }
      });
    } catch (e) {
      return Left(e.toString());
    }
  }


}
