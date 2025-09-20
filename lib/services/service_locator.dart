import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:smart_ecommerce/features/orders/data/model/chat_model.dart';

import '../api_integration/dio_client.dart';
import '../api_integration/dio_client_x.dart';
import '../features/orders/data/repo_impl/product_repo_impl.dart';
import '../features/orders/domain/repo/product_repo.dart';


final serviceLocator = GetIt.instance;

Future<void> init() async {
  serviceLocator.registerLazySingleton<DioClient>(() => DioClient());
  serviceLocator.registerLazySingleton<Dio>(() => DioClientX().provideDio());
  serviceLocator.registerLazySingleton<ProductRepo>(() => ProductRepoImpl());
  serviceLocator.registerLazySingleton<AIChatRepo>(() => AIChatRepoImpl());
}
