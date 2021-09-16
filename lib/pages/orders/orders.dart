import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_icons/flutter_icons.dart';
import 'package:komavo_seller/pages/menu/api.dart';
import 'package:komavo_seller/pages/orders/api.dart';
import 'package:http/http.dart' as http;
import 'package:komavo_seller/utils/providers.dart';
import 'package:provider/provider.dart';
import 'package:get/get.dart';

import '../../utils/variables.dart';
import '../../utils/buttons.dart';
import '../../utils/api.dart';
import 'utils.dart';
import '../../state/orders.dart';

class OrderListPage extends StatefulWidget {
  const OrderListPage({Key? key}) : super(key: key);

  @override
  _OrderListPageState createState() => _OrderListPageState();
}

class _OrderListPageState extends State<OrderListPage> {
  ApiController apiController = ApiController();

  final Orders _o = Get.put(Orders());

  getButtonText(status) {
    switch (status) {
      case 'pending':
        return 'Confirm Order';
      case 'preparing':
        return 'Order Prepared';
      default:
        return 'Confirm Order';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(30),
              bottomRight: Radius.circular(30)),
          color: darkBGColor,
          boxShadow: [
            new BoxShadow(
              color: Colors.black,
              offset: Offset(0, 2),
              blurRadius: 15.0,
            )
          ],
        ),
        width: double.infinity,
        margin: EdgeInsets.only(bottom: 20),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          SizedBox(height: 50),
          Container(
            padding: EdgeInsets.symmetric(vertical: 20, horizontal: 30),
            child: Row(
              children: [
                Text('Orders',
                    style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: lightText)),
                Spacer(),
              ],
            ),
          ),
          Obx(
            () => Expanded(
                child: ListView.builder(
              physics: BouncingScrollPhysics(),
              scrollDirection: Axis.vertical,
              itemCount: _o.orders.length,
              itemBuilder: (context, index) {
                final order = _o.orders[index];
                if (_o.orders[index].status == 'pending' ||
                    _o.orders[index].status == 'preparing') {
                  return Container(
                      child: Container(
                    margin: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: primaryColor,
                    ),
                    padding: EdgeInsets.all(5),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text('#${order.orderId.toString()}',
                                style: TextStyle(color: lightText)),
                            Spacer(),
                            statusBadge(order.status, false),
                          ],
                        ),
                        Container(
                            padding: EdgeInsets.only(top: 10, left: 10),
                            child: Text('Items',
                                style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold))),
                        orderItems(order.items),
                        CustomButton(
                            buttonText: getButtonText(order.status.toString()),
                            type: order.status.toString() == 'pending'
                                ? 'secondary'
                                : 'success',
                            callback: () {
                              _o.changeStatus(index, order.orderId,
                                  order.status.toString());
                            },
                            icon: Icon(Feather.check)),
                      ],
                    ),
                  ));
                } else {
                  return Container(
                    margin: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: darkColor,
                    ),
                    padding: EdgeInsets.all(5),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text('#${order.orderId.toString()}',
                                style: TextStyle(color: lightText)),
                            Spacer(),
                            statusBadge(order.status, true),
                          ],
                        ),
                        Container(
                            padding: EdgeInsets.only(top: 10, left: 10),
                            child: Text('Items',
                                style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold))),
                        orderItems(order.items),
                      ],
                    ),
                  );
                }
              },
            )),
          )
        ]));
  }

  Widget orderItems(items) {
    return Container(
        child: ListView.builder(
            physics: NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.all(8),
            itemCount: items.length,
            shrinkWrap: true,
            itemBuilder: (context, index) {
              final item = items[index];
              print('${item.id} ${item.name} ${item.quantity}');
              return Row(
                children: [
                  Text(item.name, style: TextStyle(color: Colors.white)),
                  Spacer(),
                  Text(' x ', style: TextStyle(color: lightText)),
                  Text(' ${item.quantity}',
                      style: TextStyle(color: Colors.white)),
                ],
              );
            }));
  }

  Widget statusBadge(status, isCompleted) {
    return Container(
        padding: EdgeInsets.symmetric(vertical: 3, horizontal: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: isCompleted ? successColor : Colors.white,
        ),
        child: Text(status.toUpperCase(),
            style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                color: isCompleted ? lightText : darkText)));
  }
}
