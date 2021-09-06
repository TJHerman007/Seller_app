import 'dart:convert';
import 'package:get/get.dart';
import 'package:komavo_seller/pages/orders/utils.dart';
import 'package:komavo_seller/utils/api.dart';
import 'package:komavo_seller/utils/shared_preferences.dart';
import 'dart:math';
import '../models/orderItem.dart';

class Orders extends GetxController {
  ApiController apiController = ApiController();

  // List<Order> _orders = <Order>[].obs;
  RxList<Order> _orders = <Order>[].obs;
  // List<Order> _orders = [];

  fetchOrders() async {
    var userId = await MySharedPreferences.instance.getStringValue('id');
    var response = await apiController.get('/business/order/list/$userId');
    print(response['data']);
    Iterable i = response['data'];
    _orders = RxList<Order>.from(i.map((model) => Order.fromJson(model)));
  }

  @override
  void onInit() {
    fetchOrders();
    // print('INIT $_orders');
    super.onInit();
  }

  // Use this to retrieve all products
  List<Order> get orders {
    fetchOrders();
    return _orders;
  }

  void changeStatus(index, orderId, status) async {
    var newStatus = '';
    switch (status) {
<<<<<<< HEAD
      case 'pending':
        {
          newStatus = 'preparing';
          break;
        }
      case 'preparing':
        {
          newStatus = 'completed';
          break;
        }
      default:
        newStatus = 'pending';
    }
    var body = <String, String>{
      'order_id': orderId.toString(),
      'status': newStatus
    };
    var response = await apiController.post('/business/order/update', body);
=======
      case 'pending' : {
        newStatus = 'preparing';
        break;
      }
      case 'preparing' : {
        newStatus = 'completed';
        break;
      }
      default: newStatus = 'pending';
    }
    var body = <String, String>{'order_id': orderId.toString(), 'status': newStatus};
    var response = apiController.post('/business/order/update', body);
>>>>>>> 6bd666f0e867ecbca5ae0f47ef34eab3d8c05e84
    fetchOrders();
    update();
  }

  // This will return the products that were added to wish list
  // List<OrderItem> get wishListItems {
  //   return _items.where((item) => item.inWishList.value == true).toList();
  // }

  // Add an item to the wish list
  // void addItem(int id) {
  //   final int index = _items.indexWhere((item) => item.id == id);
  //   _items[index].inWishList.value = true;
  // }

  // // Remove an item from the wish list
  // void removeItem(int id) {
  //   final int index = _items.indexWhere((item) => item.id == id);
  //   _items[index].inWishList.value = false;
  // }
}
