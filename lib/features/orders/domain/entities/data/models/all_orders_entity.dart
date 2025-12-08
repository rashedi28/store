import '../../../../../../core/enums/order_enum.dart';
import 'orders_product_entity.dart';
import 'order_shipping_address_entity.dart';

class AllOrdersEntity {
  final double totalPrice;
  final String uId;
  final String orderID;
  final OrderShippingAddressEntity shippingAddressModel;
  final List<OrdersProductEntity> orderProducts;
  final String paymentMethod;
  final OrderStatusEnum status;
  AllOrdersEntity(
      {required this.totalPrice,
      required this.uId,
      required this.orderID,
      required this.status,
      required this.shippingAddressModel,
      required this.orderProducts,
      required this.paymentMethod});
}

// payment method
