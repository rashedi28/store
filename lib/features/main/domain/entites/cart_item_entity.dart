import 'package:equatable/equatable.dart';

import '../../../../core/entities/product_entity.dart';

class CartItemEntity extends Equatable {
  final ProductEntity productEntity;
  int quanitty;

  CartItemEntity({required this.productEntity, this.quanitty = 0});

  num calculateTotalPrice() {
    return productEntity.price * quanitty;
  }

  num calculateTotalWeight() {
    return quanitty;
  }

  increasCount() {
    quanitty++;
  }

  decreasCount() {
    quanitty--;
  }

  @override
  List<Object?> get props => [productEntity];
}
