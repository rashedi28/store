import 'package:flutter/material.dart';
import 'package:store/core/helper_functions/get_user.dart';
import '../../../domain/entities/data/models/all_orders_entity.dart';
import 'order_item.dart';

class OrdersItemsListView extends StatelessWidget {
  const OrdersItemsListView({super.key, required this.orderEntity});

  final List<AllOrdersEntity> orderEntity;
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: orderEntity.length,
      itemBuilder: (context, index) {
        if (orderEntity[index].uId == getUser().uId) {
          return OrderItemWidget(orderEntity: orderEntity[index]);
        } else {
          return SizedBox();
        }
      },
    );
  }
}
