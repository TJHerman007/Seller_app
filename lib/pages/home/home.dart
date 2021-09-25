import 'dart:ui';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:komavo_seller/main.dart';
import 'package:komavo_seller/utils/shared_preferences.dart';
import 'package:shimmer/shimmer.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:toggle_switch/toggle_switch.dart';
import '../../utils/variables.dart';
import 'package:flutter_icons/flutter_icons.dart';
import 'api.dart';
import '../../utils/bottomNav.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String firstName = 'There';
  late Future<SelfDetails> selfDetails;
  @override
  void initState() {
    super.initState();
    selfDetails = fetchStoreDetails();
    MySharedPreferences.instance
        .getStringValue('first_name')
        .then((value) => setState(() {
              firstName = value;
            }));
  }

  late bool isOpen;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(30), bottomRight: Radius.circular(30)),
        // color: Color(0xffeeeeee),
        color: darkBGColor,
        boxShadow: [
          new BoxShadow(
            color: Colors.black,
            offset: Offset(0, 2),
            blurRadius: 15.0,
          )
        ],
      ),
      height: double.infinity,
      width: double.infinity,
      margin: EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 50),
          Container(
            padding: EdgeInsets.all(30),
            child: Row(
              children: [
                Text('Hi, ',
                    style: TextStyle(
                        fontSize: 20, fontFamily: 'Raleway', color: lightText)),
                Text(firstName,
                    style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: lightText)),
                Spacer(),
                Icon(
                  Feather.bell,
                  color: Colors.white60,
                )
              ],
            ),
          ),
          Expanded(
            child: Container(
              child: FutureBuilder<SelfDetails>(
                future: selfDetails,
                builder: (context, snapshot) {
                  if (snapshot.hasData) {
                    return Container(
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(30)),
                          color: Color(0xff222222),
                          boxShadow: [
                            new BoxShadow(
                              color: Color(0xff111111),
                              blurRadius: 20.0,
                            ),
                          ]),
                      margin: EdgeInsets.all(30),
                      padding: EdgeInsets.all(10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ClipRRect(
                              borderRadius: BorderRadius.circular(20),
                              child: CachedNetworkImage(
                                imageUrl:
                                    '$s3_prefix${snapshot.data!.storeImage}',
                                placeholder: (context, url) {
                                  return AspectRatio(
                                    aspectRatio: 16 / 9,
                                    child: Shimmer.fromColors(
                                        baseColor: Color(0xffdddddd),
                                        highlightColor: Color(0xffffffff),
                                        child: Container(
                                          height: double.infinity,
                                          width: double.infinity,
                                          decoration: BoxDecoration(
                                              color: Color(0xffdddddd)),
                                        )),
                                  );
                                },
                              )),
                          SizedBox(
                            height: 20,
                          ),
                          Container(
                            width: double.infinity,
                            child: Text(
                              snapshot.data!.storeName,
                              textAlign: TextAlign.left,
                              style: TextStyle(
                                  fontSize: 30,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xff666666)),
                            ),
                          ),
                          SizedBox(
                            height: 15,
                          ),
                          ToggleSwitch(
                            minWidth: 90.0,
                            cornerRadius: 20.0,
                            activeBgColors: [
                              [Colors.green[800]!],
                              [Colors.red[800]!]
                            ],
                            activeFgColor: Colors.white,
                            inactiveBgColor: Colors.grey,
                            inactiveFgColor: Colors.white,
                            initialLabelIndex:
                                snapshot.data!.isOpen == true ? 0 : 1,
                            totalSwitches: 2,
                            labels: ['Open', 'Closed'],
                            radiusStyle: true,
                            onToggle: (index) {
                              print(isOpen);
                              isOpen = index.isEven;
                              openStatus(isOpen);
                            },
                          ),
                        ],
                      ),
                    );
                  } else if (snapshot.hasError) {
                    return Text('${snapshot.error}');
                  }

                  // By default, show a loading spinner.
                  return Container();
                },
              ),
            ),
          ),
          SizedBox(height: 20),
        ],
      ),
    );
  }
}
