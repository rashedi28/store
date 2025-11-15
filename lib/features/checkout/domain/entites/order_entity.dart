import '../../../main/domain/entites/cart_entity.dart';
import 'shipping_address_entity.dart';

class OrderEntity {
  final String uID;
  final CartEntity cartEntity;
  bool? payWithCash;
  ShippingAddressEntity shippingAddressEntity;
  OrderEntity(
    this.cartEntity, {
    this.payWithCash,
    required this.shippingAddressEntity,
    required this.uID,
  });

  double calculateShippingCost() {
    // if (payWithCash!) {
    //   return 30;
    // } else {
    //   return 0;
    // }
    return 30;
  }

  double calculateTotalPriceWithShipping() {
    return cartEntity.calculateCartProductsTotalPrice() +
        calculateShippingCost();
  }

  double calcualteShippingDiscount() {
    return 0;
  }

  double calculateTotalPriceAfterShippingAndDiscount() {
    return calculateTotalPriceWithShipping() - calcualteShippingDiscount();
  }

  // @override
  // String toString() {
  //   return 'OrderEntity{uID: $uID, cartEntity: $cartEntity, payWithCash: $payWithCash, shippingAddressEntity: $shippingAddressEntity}';
  // }
}
