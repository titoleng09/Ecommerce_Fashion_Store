import 'package:ecommerce_fashion_store/components/ImageURL.dart';
import 'package:ecommerce_fashion_store/components/btn_cus.dart';
import 'package:ecommerce_fashion_store/const/app_color.dart';
import 'package:flutter/material.dart';


class Profilescreen extends StatelessWidget {
  const Profilescreen({super.key});
  static const double horizontalPadding = 16.0;
  static const double verticalPadding = 10.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteColor,
      appBar:PreferredSize(
        preferredSize: const Size.fromHeight(75),
        child: Padding(
          padding: const EdgeInsets.only(top: 15),
          child: _buildAppbar(),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(
              horizontal: horizontalPadding,
              vertical: verticalPadding
          ),
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 10),
                _buildGreeting("Hello Romania!"),
                const SizedBox(height: 20),
                _buildAnnouncement(),
                const SizedBox(height: 20),
                _buildGreeting("Recently Viewed", size:30),
                _buildRecentlyView(),



              ]

          ),
        ),
      )

    );
  }

  AppBar _buildAppbar() {
    return AppBar(
      backgroundColor: Colors.white,
      titleSpacing: horizontalPadding,
      title: _buildTitle(),
      actions: [
        BtnCus(icon: Icons.qr_code, isGlow: true),
        BtnCus(icon: Icons.list, isGlow: false),
        BtnCus(icon: Icons.settings, isGlow: true),
      ],

    );
  }

  Widget _buildTitle() {
    return Row(
      children: [
        Container(
          width: 45,
          height: 45,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: whiteColor,
          ),
          padding: const EdgeInsets.all(4.0),
          child: ClipOval(
            child: Imageurl(
              imageURL:
              'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRzL99mWw2U-xVBXFIHld6n4TcZxvX1Ny4alb1vGUqbCw&s=10',
              height: 30,
              width: 30,
            ),
          ),
        ),

        Container(
          padding: const EdgeInsets.all(4.0),
          margin: const EdgeInsets.all(8.0),
          width: 125,
          height: 45,
          decoration: BoxDecoration(
            color: mainColor,
            borderRadius: BorderRadius.circular(20.0),
          ),
          alignment: Alignment.center,
          child: const Text(
            "My Activity",
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
            ),
          ),
        ),

        const Spacer(),
      ],
    );
  }

  Widget _buildGreeting(String name, {double size = 32}) {
    return SizedBox(
      width: double.infinity,
      child: Text(
        "$name",
        textAlign: TextAlign.start,
        style: TextStyle(
          fontSize: size,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildAnnouncement() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(25),
      ),

      child: Row(

        children: [
          Expanded(
            child: Column(

              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(width: 12),
                const Text(
                  "Announcement",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                const Text(
                  "Lorem ipsum dolor sit amet, consectetur adipiscing elit. "
                      "Maecenas hendrerit luctus libero ac vulputate.",
                  style: TextStyle(
                    fontSize: 16,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 12),

          Container(
            width: 55,
            height: 55,
            decoration: const BoxDecoration(
              color: Color(0xFF1455F5),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.arrow_forward,
              color: Colors.white,
              size: 32,
            ),
          ),
        ],
      ),
    );
  }
  Widget _buildRecentlyView() {
    final profile = [
      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRfHJbbLHxrFEakMmKgCm7tlTR_MccXdEb877NW4SRHfQ&s=10",
      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTYK6xmq4CKAwFgYZgerPdEcDmFqHHlp5tQjtA8I2vB3Q&s=10",
      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSMDHPdqBSgaRMggQCkM9T0AWCDn27fO40WwSeKumm1bA&s=10",
      "https://i.pravatar.cc/300?img=1",
      "https://i.pravatar.cc/300?img=2",
      "https://i.pravatar.cc/300?img=3",
      "https://i.pravatar.cc/300?img=4",
      "https://i.pravatar.cc/300?img=5",
    ];
    return Container(
      width: double.infinity,
      height: 100,
      decoration: BoxDecoration(
        color: whiteColor,
        borderRadius: BorderRadius.circular(20),
      ),
      padding: const EdgeInsets.all(4.0),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: profile.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(right: 15),
            child: ClipOval(
              child: Imageurl(
                imageURL: profile[index],
                height: 85,
                width: 85,
              ),
            ),
          );
        },
      ),
    );


  }
}
