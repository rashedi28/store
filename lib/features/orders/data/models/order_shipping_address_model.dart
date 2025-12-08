import '../../domain/entities/data/models/order_shipping_address_entity.dart';

class OrderShippingAddressModel {
  String? name;
  String? phone;
  String? address;
  String? city;
  String? email;
  String? floor;

  OrderShippingAddressModel({
    this.name,
    this.phone,
    this.address,
    this.floor,
    this.city,
    this.email,
  });

  @override
  String toString() {
    return '$address $floor $city';
  }

  factory OrderShippingAddressModel.fromJson(Map<String, dynamic> json) {
    return OrderShippingAddressModel(
      name: json['name'],
      phone: json['phone'],
      address: json['address'],
      floor: json['floor'],
      city: json['city'],
      email: json['email'],
    );
  }
  toJson() {
    return {
      'name': name,
      'phone': phone,
      'address': address,
      'floor': floor,
      'city': city,
      'email': email,
    };
  }

  toEntity() {
    return OrderShippingAddressEntity(
      name: name,
      phone: phone,
      address: address,
      floor: floor,
      city: city,
      email: email,
    );
  }
}
