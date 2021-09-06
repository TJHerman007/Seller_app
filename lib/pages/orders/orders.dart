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

<<<<<<< HEAD
  

=======
>>>>>>> 6bd666f0e867ecbca5ae0f47ef34eab3d8c05e84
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
<<<<<<< HEAD
          Obx(
            () => Expanded(
=======
          Obx(() => Expanded(
>>>>>>> 6bd666f0e867ecbca5ae0f47ef34eab3d8c05e84
                child: ListView.builder(
              physics: BouncingScrollPhysics(),
              scrollDirection: Axis.vertical,
              itemCount: _o.orders.length,
              itemBuilder: (context, index) {
                final order = _o.orders[index];
<<<<<<< HEAD
                if (_o.orders[index].status == 'pending' ||
                    _o.orders[index].status == 'preparing') {
                  return Container(
                      color: Colors.white,
                      child: Card(
                          key: ValueKey(order.id),
                          margin: EdgeInsets.all(20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(order.status.toString()),
                              ListTile(title: Text(order.id.toString())),
                              orderItems(order.items),
                              ElevatedButton(
                                onPressed: () {
                                  setState(() {
                                    _o.changeStatus(
                                      index,
                                      order.orderId,
                                      order.status,
                                    );
                                  });
                                },
                                child: Text(order.status.toString()),
                              )
                              // CustomButton(
                              //     buttonText: order.status,
                              //     type: 'primary',
                              //     callback: () => ,
                              //     icon: Icon(Feather.anchor)),
                            ],
                          )));
                } else {
                  return Container(
                    color: Colors.greenAccent,
                    child: Card(
                        key: ValueKey(order.id),
                        margin: EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(order.status.toString()),
                            ListTile(title: Text(order.id.toString())),
                            orderItems(order.items),
                            ElevatedButton(
                              onPressed: () {
                                setState(() {
                                  _o.changeStatus(
                                    index,
                                    order.id,
                                    order.status,
                                  );
                                });
                              },
                              child: Text(
                                order.status.toString(),
                              ),
                            ),
                            // CustomButton(
                            //     buttonText: order.status,
                            //     type: 'primary',
                            //     callback: () => ,
                            //     icon: Icon(Feather.anchor)),
                          ],
                        )),
                  );
                }
=======
                if (_o.orders[index].status == 'pending' || _o.orders[index].status == 'preparing'){
                  return Container(
                    color: Colors.white,
                    child: Card(
                    key: ValueKey(order.id),
                    margin: EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(order.status.toString()),
                        ListTile(title: Text(order.id.toString())),
                        orderItems(order.items),
                        ElevatedButton(onPressed: () => _o.changeStatus(index, order.orderId, order.status), child: Text(order.status.toString()))
                        // CustomButton(
                        //     buttonText: order.status,
                        //     type: 'primary',
                        //     callback: () => ,
                        //     icon: Icon(Feather.anchor)),
                      ],
                    ))
                  );
                }
                else {
                return Container(
                  color: Colors.greenAccent,
                  child: Card(
                      key: ValueKey(order.id),
                      margin: EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(order.status.toString()),
                          ListTile(title: Text(order.id.toString())),
                          orderItems(order.items),
                          ElevatedButton(onPressed: () => _o.changeStatus(index, order.id, order.status), child: Text(order.status.toString()))
                          // CustomButton(
                          //     buttonText: order.status,
                          //     type: 'primary',
                          //     callback: () => ,
                          //     icon: Icon(Feather.anchor)),
                        ],
                      )),
                );
                }
>>>>>>> 6bd666f0e867ecbca5ae0f47ef34eab3d8c05e84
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
              print('${item.id} ${item.name}');
              return Card(
                key: ValueKey(item.id),
                child: Text(item.name),
              );
            }));
  }
}
