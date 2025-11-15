import 'package:dartz/dartz.dart';
import '../../models/product_model.dart';
import '../../utils/backend_endpoints.dart';
import '../../entities/product_entity.dart';
import '../../errors/failures.dart';
import '../../services/database_service.dart';
import 'products_repo.dart';

class ProductsRepoImpl extends ProductsRepo {
  ProductsRepoImpl(this.databaseService);
  final DatabaseService databaseService;

  @override
  Future<Either<Failures, List<ProductEntity>>> getProducts() async {
    try {
      var data = await databaseService.getData(
          path: BackendEndpoints.getProducts) as List<Map<String, dynamic>>;
      List<ProductEntity> products =
          data.map((e) => ProductModel.fromJson(e).toEntity()).toList();
      return right(products);
    } catch (e) {
      return left(ServerFailure('Failed to get products'));
    }
  }

  @override
  Future<Either<Failures, List<ProductEntity>>> getBestSellingProducts() async {
    try {
      var data = await databaseService.getData(
        path: BackendEndpoints.getProducts,
        query: {
          'limit': 10,
          'orderBy': 'sellingCount',
          'descending': true,
        },
      ) as List<Map<String, dynamic>>;
      List<ProductEntity> products =
          data.map((e) => ProductModel.fromJson(e).toEntity()).toList();
      return right(products);
    } catch (e) {
      return left(ServerFailure('Failed to get products'));
    }
  }
}
