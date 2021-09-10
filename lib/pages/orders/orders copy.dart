import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_icons/flutter_icons.dart';
import 'package:komavo_seller/pages/menu/api.dart';
import 'package:komavo_seller/pages/orders/api.dart';
import 'package:http/http.dart' as http;
import 'package:komavo_seller/utils/providers.dart';
import 'package:provider/provider.dart';

import '../../utils/variables.dart';
import '../../utils/buttons.dart';
import '../../utils/api.dart';
import 'utils.dart';

class OrderListPage extends StatefulWidget {
  const OrderListPage({Key? key}) : super(key: key);

  @override
  _OrderListPageState createState() => _OrderListPageState();
}

class _OrderListPageState extends State<OrderListPage> {
  ApiController apiController = ApiController();


  void refresh() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<OrderProvider>(builder: (context, orderProvider, _) {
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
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
            Expanded(
                child: FutureBuilder<List<dynamic>>(
                    future: fetchOrders(),
                    builder: (BuildContext context, AsyncSnapshot snapshot) {
                      if (snapshot.hasData) {
                        if (snapshot.data.length == 0) {
                          return Container(
                              margin: EdgeInsets.only(top: 200),
                              child: Column(
                                children: [
                                  Image.asset('assets/images/no-order.png',
                                      width: 200),
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 80, vertical: 20),
                                    child: Center(
                                      child: Text('No orders yet',
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                              fontSize: 25, color: lightText)),
                                    ),
                                  )
                                ],
                              ));
                        }
                        return ListView.builder(
                            physics: BouncingScrollPhysics(),
                            scrollDirection: Axis.vertical,
                            padding: EdgeInsets.all(30),
                            itemCount: snapshot.data.length,
                            itemBuilder: (BuildContext context, int index) {
                              return Container(
                                  margin: EdgeInsets.only(bottom: 20),
                                  padding: EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(10)),
                                    color: snapshot.data[index]['status'] !=
                                            'completed'
                                        ? primaryColor
                                        : Color(0xff222222),
                                    boxShadow: [
                                      new BoxShadow(
                                        color: Colors.black,
                                        offset: Offset(0, 2),
                                        blurRadius: 10.0,
                                      )
                                    ],
                                  ),
                                  child: Container(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  'Order #' +
                                                      snapshot.data[index]
                                                          ['order_id'],
                                                  style: TextStyle(
                                                      color: lightText),
                                                ),
                                                Text(
                                                    'Order Total : ${snapshot.data[index]['total']}',
                                                    style: TextStyle(
                                                        color: lightText,
                                                        fontSize: 20)),
                                              ],
                                            ),
                                            Spacer(),
                                            StatusBadge(
                                                orderId: snapshot.data[index]
                                                    ['order_id'],
                                                status: snapshot.data[index]
                                                    ['status']),
                                          ],
                                        ),
                                        OrderItems(
                                            items: (snapshot.data[index]
                                                    ['items'] as List)
                                                .map((e) =>
                                                    e as Map<String, dynamic>)
                                                .toList()),
                                        StatusControl(
                                                snapshot.data[index]
                                                    ['order_id'],
                                                snapshot.data[index]['status'])
                                            .getButton(context, orderProvider),
                                      ],
                                    ),
                                  ));
                            });
                      }
                      return Container();
                    })),
          ],
        ),
      );
    });
  }
}
