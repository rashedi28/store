import 'package:dartz/dartz.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/services/database_service.dart';
import '../../../../core/utils/backend_endpoints.dart';
import '../../domain/entities/data/models/all_orders_entity.dart';
import '../../domain/repos/all_orders_repo.dart';
import '../models/all_orders_model.dart';

class AllOrdersRepoImpl implements AllOrdersRepo {
  final DatabaseService _dataService;

  AllOrdersRepoImpl(this._dataService);

  @override
  Stream<Either<Failure, List<AllOrdersEntity>>> fetchOrders() async* {
    try {
      await for (var data
          in _dataService.streamData(path: BackendEndpoints.getOrders)) {
        List<AllOrdersEntity> orders = (data as List<dynamic>)
            .map<AllOrdersEntity>((e) => AllOrdersModel.fromJson(e).toEntity())
            .toList();
        yield Right(orders);
      }
    } catch (e) {
      yield Left(ServerFailure('Failed to fetch orders'));
    }
  }
}
