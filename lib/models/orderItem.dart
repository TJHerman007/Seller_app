import 'package:get/get.dart';

class OrderItem{
  int id;
  String image;
  String name;
  int price;
  String section; 
  int quantity;

  OrderItem({
    required this.id,
    required this.image,
    required this.name,
    required this.price,
    required this.section,
    required this.quantity,
  });

  factory OrderItem.fromJson(Map<String, dynamic> json){
    return OrderItem(
      id: json['id'],
      name: json['name'],
      image: json['image'],
      price: json['price'],
      section: json['section'], 
      quantity: json['quantity'],
    );
  }
}

class Order{
  int id;
  String orderId;
  String message;
  String status;
  int total;
  int deliveryCharge;
  String createdAt;
  String updatedAt;
  List<OrderItem> items = <OrderItem>[];
  // int businessId;
  // int consumerId;

  // RxBool inWishList; // Make inWishList observable by using the RxBool type and adding ".obs" (".obs" will be added in the Products class).
  Order(
      {required this.id,
      required this.orderId,
      required this.message,
      required this.status,
      required this.total,
      required this.deliveryCharge,
      required this.createdAt,
      required this.updatedAt,
      required this.items,
      // required this.inWishList
      });
  
  factory Order.fromJson(Map<String, dynamic> json){
    if (json['items'] != null) {
      var itemObjJson = json['items'] as List;
      List<OrderItem> _items = itemObjJson.map((tagJson) => OrderItem.fromJson(tagJson)).toList();
      return Order(
        id : json['id'],
        orderId : json['order_id'],
        message : json['message'],
        status : json['status'],
        total : json['total'],
        deliveryCharge : json['delivery_charge'],
        createdAt : json['created_at'],
        updatedAt : json['updated_at'],
        items: _items,
      );
    }
    else{
       return Order(
        id : json['id'],
        orderId : json['order_id'],
        message : json['message'],
        status : json['status'],
        total : json['total'],
        deliveryCharge : json['delivery_charge'],
        createdAt : json['created_at'],
        updatedAt : json['updated_at'],
        items: <OrderItem>[],
      );
    }
  } 
}
