import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../components/ImageURL.dart';
import '../components/btn_cus.dart';
import '../const/app_color.dart';


class profileScreen extends StatelessWidget {
  const profileScreen({super.key});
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
                const SizedBox(height: 20),
                _buildGreeting("My Orders", size:28),
                SizedBox(
                  width: double.infinity,
                  child: Row(
                      children: [
                        _customizeContainer("To Pay", fontSize:16, color: Color(0xFFE5EBFC), textColor: Color(0xFF0042E0)),
                    _customizeContainer("To Receive", fontSize:16, color: Color(0xFFE5EBFC), textColor: Color(0xFF0042E0), showBadge: false),
                    _customizeContainer("To Review", fontSize:16, color: Color(0xFFE5EBFC), textColor: Color(0xFF0042E0))])

                ),
                const SizedBox(height: 20,),
                _buildGreeting("Stories", size:28),
                _buildStories(),
                _buildGreeting("Stories", size:28),
                _buildStories(),

              ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),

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
        
        _customizeContainer("My Activity", textColor: Colors.white),

       

        const Spacer(),
      ],
    );
  }

  Widget _buildGreeting(String name, {double size = 32}) {
    return SizedBox(
      width: double.infinity,
      child: Text(
        name,
        textAlign: TextAlign.start,
        style: GoogleFonts.poppins(
          fontSize: size,
          fontWeight: FontWeight.w600,
          color: Colors.black,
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
      height: 70,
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
                height: 70,
                width: 70,
              ),
            ),
          );
        },
      ),
    );

  }
  Widget _customizeContainer(
      String title, {
        double fontSize = 16,
        double width = 120,
        Color? color,
        Color? textColor,
        bool showBadge = true
      }) {
    return Stack(
      children: [
        Container(
          margin: EdgeInsets.symmetric(
              vertical: 8.0,
              horizontal: 3.0
          ),
          width: width,
          height: 45,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: color ?? mainColor,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            title,
            style: TextStyle(
              color: textColor,
              fontSize: fontSize,
            ),
          ),
        ),
        Positioned(
          right: 0,
          child: Row(
            children: [
              if (!showBadge) const Icon(Icons.circle, color: Colors.green),
            ],
          ),
        )
      ]
    );
  }
  Widget _buildStories() {
    final List<String> profile = [
    "https://avatarfiles.alphacoders.com/367/thumb-1920-367252.jpg",
    "https://cdnb.artstation.com/p/assets/covers/images/079/721/109/large/krouya-krouya-yuji-copy.jpg?1725632563",
    "https://cdn.displate.com/artwork/270x380/2024-12-27/d884a44a6e7ddd693ecd590ff25c8b0d_09d76adb93dcc5dd4b92fea81f5c616d.jpg",
    "https://lensmate.co.uk/cdn/shop/files/Nobara-Kugisaki-woodland-brown.jpg?v=1718963985&width=1200",
    "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRfHJbbLHxrFEakMmKgCm7tlTR_MccXdEb877NW4SRHfQ&s=10",
    "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTYK6xmq4CKAwFgYZgerPdEcDmFqHHlp5tQjtA8I2vB3Q&s=10",
    "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSMDHPdqBSgaRMggQCkM9T0AWCDn27fO40WwSeKumm1bA&s=10",
    "https://i.pravatar.cc/300?img=1",
    "https://i.pravatar.cc/300?img=2",
    "https://i.pravatar.cc/300?img=3",
    "https://i.pravatar.cc/300?img=4",
    "https://i.pravatar.cc/300?img=5",
    ];

    // true = show Live badge, false = hide it
    final List<bool> liveStatus = [
      true,
      false,
      true,
      false,
      true,
      false,
      true,
      false,
      true,
      false,
      true,
      false,
    ];

    return Container(
      height: 175,
      width: double.infinity,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: whiteColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: profile.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: SizedBox(
              width: 104,
              height: 155,
              child: Stack(
                children: [
                  // Story image
                  Positioned.fill(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Imageurl(
                        imageURL: profile[index],
                        width: 104,
                      ),
                    ),
                  ),

                  // Live badge
                  if (liveStatus[index])
                    Positioned(
                      top: 8,
                      left: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          'LIVE',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }



  BottomNavigationBar _buildBottomNav() {
    int _selectedIndex = 0;
    return BottomNavigationBar(
      currentIndex: _selectedIndex,

      type: BottomNavigationBarType.fixed,
      backgroundColor: Colors.white,
      selectedItemColor: mainColor,
      unselectedItemColor: Colors.grey,
      selectedFontSize: 12,
      unselectedFontSize: 12,
      elevation: 8,

      items: [
        BottomNavigationBarItem(
          icon: Icon(Icons.home_outlined),
          activeIcon: Icon(Icons.home),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.search),
          label: 'Search',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.favorite_border),
          activeIcon: Icon(Icons.favorite),
          label: 'Favorites',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person_outline),
          activeIcon: Icon(Icons.person),
          label: 'Profile',
        ),
      ],
    );
  }

}
