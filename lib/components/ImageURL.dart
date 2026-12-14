import 'package:cached_network_image_ce/cached_network_image.dart';
import 'package:flutter/material.dart';

class Imageurl extends StatelessWidget {
  const Imageurl({super.key, required this.imageURL, this.height = 30, this.width = 30});

  final String imageURL;
  final double height;
  final double width;

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: imageURL,
      width: width,
      height: height,
      fit: BoxFit.cover,
      placeholder: (context, url) => CircularProgressIndicator(),
      errorWidget: (context, url, error) => Icon(Icons.error),
    );
  }
}
