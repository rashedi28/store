import 'package:dartz/dartz.dart';
import '../../../../core/errors/failure.dart';
import '../entities/data/models/all_orders_entity.dart';

abstract class AllOrdersRepo {
  Stream<Either<Failure, List<AllOrdersEntity>>> fetchOrders();
}
