import '../../../../core/enums/order_enum.dart';
import '../../domain/entities/data/models/all_orders_entity.dart';
import 'orders_product_model.dart';
import 'order_shipping_address_model.dart';

class AllOrdersModel {
  final double totalPrice;
  final String uId;
  final OrderShippingAddressModel shippingAddressModel;
  final List<OrdersProductModel> orderProducts;
  final String paymentMethod;
  final String? status;
  final String orderID;
  AllOrdersModel(
      {required this.totalPrice,
      required this.uId,
      required this.status,
      required this.orderID,
      required this.shippingAddressModel,
      required this.orderProducts,
      required this.paymentMethod});

  factory AllOrdersModel.fromJson(Map<String, dynamic> json) => AllOrdersModel(
        totalPrice: json['totalPrice'],
        uId: json['uId'],
        status: json['status'],
        orderID: json['orderId'],
        shippingAddressModel:
            OrderShippingAddressModel.fromJson(json['shippingAddressModel']),
        orderProducts: List<OrdersProductModel>.from(
            json['orderProducts'].map((e) => OrdersProductModel.fromJson(e))),
        paymentMethod: json['paymentMethod'],
      );
  toJson() => {
        'totalPrice': totalPrice,
        'uId': uId,
        'status': 'pending',
        'date': DateTime.now().toString(),
        'shippingAddressModel': shippingAddressModel.toJson(),
        'orderProducts': orderProducts.map((e) => e.toJson()).toList(),
        'paymentMethod': paymentMethod,
      };

  toEntity() => AllOrdersEntity(
        orderID: orderID,
        totalPrice: totalPrice,
        status: fetchEnum(),
        uId: uId,
        shippingAddressModel: shippingAddressModel.toEntity(),
        orderProducts: orderProducts.map((e) => e.toEntity()).toList(),
        paymentMethod: paymentMethod,
      );

  OrderStatusEnum fetchEnum() {
    return OrderStatusEnum.values.firstWhere((e) {
      var enumStatus = e.name.toString();
      return enumStatus == (status ?? 'pending');
    });
  }
}

// payment method
