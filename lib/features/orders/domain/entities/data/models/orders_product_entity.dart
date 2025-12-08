class OrdersProductEntity {
  final String name;
  final String code;
  final String imageUrl;
  final num price;
  final int quantity;

  OrdersProductEntity({
    required this.name,
    required this.code,
    required this.imageUrl,
    required this.price,
    required this.quantity,
  });
}
