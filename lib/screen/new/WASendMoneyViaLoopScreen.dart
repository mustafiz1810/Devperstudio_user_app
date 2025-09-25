import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';

import '../../utils/WAColors.dart';

class Recharge extends StatelessWidget {
  const Recharge({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
          resizeToAvoidBottomInset: false,
          extendBodyBehindAppBar: true,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            title: Text('Top Up to Card',
                style: boldTextStyle(color: Colors.black, size: 20)),
            leading: Container(
              margin: EdgeInsets.all(8),
              decoration: boxDecorationWithRoundedCorners(
                backgroundColor: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.withOpacity(0.2)),
              ),
              child: Icon(Icons.arrow_back),
            ).onTap(() {
              finish(context);
            }),
            centerTitle: true,
            elevation: 0.0,
          ),
          body: Container(
            height: context.height(),
            width: context.width(),
            padding: EdgeInsets.only(top: 60),
            decoration: BoxDecoration(
                image: DecorationImage(
                    image: AssetImage('assets/green_bg.jpg'),
                    fit: BoxFit.cover)),
            child: BodyWidget(),
          )),
    );
  }
}

class BodyWidget extends StatelessWidget {
  const BodyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: context.height(),
      child: Column(
        children: [
          NewOfferWidget(),
          OfferWidget(),
        ],
      ),
    );
  }
}

class NewOfferWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.transparent,
      width: Size.infinite.width,
      padding: EdgeInsets.only(
        left: 12.0,
        top: 12.0,
      ),
      margin: EdgeInsets.only(bottom: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 12.0),
            child: Text("What's new?",
                style: TextStyle(fontSize: 20.0, fontWeight: FontWeight.w600)),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                NewOfferWidgetItem(image: 'assets/offer2.jpg'),
                NewOfferWidgetItem(image: 'assets/offer1.jpg'),
                NewOfferWidgetItem(image: 'assets/offer3.jpg'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class NewOfferWidgetItem extends StatelessWidget {
  const NewOfferWidgetItem({required this.image});

  final String image;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.only(right: 16.0, bottom: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 280,
            height: 200,
            decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16)),
                image: DecorationImage(
                    image: AssetImage(image), fit: BoxFit.cover)),
          ),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Text("To get the offer",
                style: TextStyle(fontSize: 18.0, fontWeight: FontWeight.w600)),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 12.0, bottom: 12.0),
            child: Row(
              children: [
                Text("Click Now",
                    style: TextStyle(
                        color: Colors.blue,
                        fontSize: 18.0,
                        fontWeight: FontWeight.w600)),
                Icon(Icons.keyboard_arrow_right, color: Colors.blue),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class OfferWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 420,
      child: DefaultTabController(
        length: 2,
        child: Container(
          color: Colors.white,
          width: Size.infinite.width,
          padding: EdgeInsets.only(left: 12.0, right: 12.0, bottom: 4.0),
          margin: EdgeInsets.only(bottom: 8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text("Offers",
                  style:
                      TextStyle(fontSize: 20.0, fontWeight: FontWeight.w600)),
              TabBar(
                labelColor: Colors.blue,
                unselectedLabelColor: Colors.black,
                labelStyle:
                    TextStyle(fontSize: 16.0, fontWeight: FontWeight.w600),
                dividerColor: Colors.transparent,
                tabs: [
                  Tab(text: 'Popular'),
                  Tab(text: 'My Offers'),
                ],
              ),
              SizedBox(height: 12.0),
              Expanded(
                child: TabBarView(
                  children: [
                    SingleChildScrollView(
                      physics: BouncingScrollPhysics(),
                      child: Column(
                        children: [
                          OfferWidgetItem(
                              data: '5 GB',
                              bonus: '+512 MB Bonus',
                              percentage: '10% Bonus',
                              time: '7 Days',
                              point: '94',
                              price: '৳114'),
                          OfferWidgetItem(
                              data: '10 GB',
                              bonus: '+5 GB Bonus',
                              percentage: '50% Bonus',
                              time: '30 Days',
                              point: '328',
                              price: '৳399'),
                          OfferWidgetItem(
                              data: '8 GB',
                              bonus: '+2 GB Bonus',
                              percentage: '25% Bonus',
                              time: '7 Days',
                              point: '122',
                              price: '৳148'),
                          OfferWidgetItem(
                              data: '3.5 GB',
                              bonus: '+515 MB Bonus',
                              percentage: '14.3% Bonus',
                              time: '72 Hours',
                              point: '57',
                              price: '৳69'),
                          OfferWidgetItem(
                              data: '2.5 GB',
                              bonus: '+256 MB Bonus',
                              percentage: '10% Bonus',
                              time: '72 Hours',
                              point: '47',
                              price: '৳57'),
                          Center(
                            child: ElevatedButton(
                                onPressed: () {},
                                child: Text('View all Offers',
                                    style: TextStyle(
                                        color: Colors.blue, fontSize: 17.0))),
                          ),
                        ],
                      ),
                    ),
                    Column(
                      children: [
                        OfferWidgetItem(
                            data: '1 GB (MaxOnce)',
                            bonus: '0 Bonus',
                            percentage: '0 Bonus',
                            time: '7 Days',
                            point: '0',
                            price: '৳35'),
                        Center(
                          child: ElevatedButton(
                              onPressed: () {},
                              child: Text('View all Offers',
                                  style: TextStyle(
                                      color: Colors.blue, fontSize: 17.0))),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class OfferWidgetItem extends StatelessWidget {
  final String data;
  final String bonus;
  final String percentage;
  final String time;
  final String point;
  final String price;

  const OfferWidgetItem(
      {required this.data,
      required this.bonus,
      required this.percentage,
      required this.time,
      required this.point,
      required this.price});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1.0,
      margin: EdgeInsets.only(bottom: 16.0),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.public, color: Colors.blue),
            SizedBox(width: 12.0),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(data,
                          style: TextStyle(
                              fontSize: 18.0, fontWeight: FontWeight.w600)),
                      Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 6.0, vertical: 2.0),
                          margin: EdgeInsets.symmetric(horizontal: 8.0),
                          decoration: BoxDecoration(
                              color: Colors.green[100],
                              border:
                                  Border.all(color: Colors.green, width: 1.0),
                              borderRadius: BorderRadius.all(
                                Radius.circular(8.0),
                              )),
                          child: Text(bonus)),
                      Spacer(),
                      Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 6.0, vertical: 2.0),
                          margin: EdgeInsets.symmetric(horizontal: 8.0),
                          decoration: BoxDecoration(
                              color: WAPrimaryColor,
                              border:
                                  Border.all(color: WAPrimaryColor, width: 1.0),
                              borderRadius:
                                  BorderRadius.all(Radius.circular(3.0))),
                          child: Text(percentage,
                              style: TextStyle(color: Colors.white))),
                    ],
                  ),
                  SizedBox(height: 6.0),
                  Row(
                    children: [
                      Text(time,
                          style: TextStyle(
                              fontSize: 17.0, fontWeight: FontWeight.w400)),
                      SizedBox(width: 8.0),
                      Icon(Icons.star, color: Colors.grey, size: 18.0),
                      SizedBox(width: 8.0),
                      Text(point,
                          style: TextStyle(
                              fontSize: 16.0, fontWeight: FontWeight.w400)),
                      Spacer(),
                      Text(price,
                          style: TextStyle(
                              fontSize: 16.0, fontWeight: FontWeight.w600)),
                      Icon(Icons.keyboard_arrow_right, color: Colors.blue),
                    ],
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
