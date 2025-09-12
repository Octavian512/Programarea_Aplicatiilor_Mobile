import 'package:flutter/material.dart';

class BannerWidget extends StatelessWidget {
  final Widget image;
  final String title;

  const BannerWidget(this.image, {
    super.key,
    required this.title,
  });

  static const double bannerHeight = 200.0;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: bannerHeight,
      child: Stack(
        children: [

          SizedBox(
            width: double.infinity,
            height: double.infinity,
            child: image,
          ),

          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withOpacity(0.1),
                    Colors.black.withOpacity(0.4),
                  ],
                  stops: const [0.5, 1.0],
                ),
              ),
            ),
          ),


          Positioned(

            bottom: 30.0,
            left: 16.0,
            child: SizedBox(
              width: 238.0,
              height: 34.0,
              child: Text(
                title,
                style: const TextStyle(
                  fontFamily: 'Metropolis',
                  fontWeight: FontWeight.w900,
                  fontSize: 34.0,
                  color: Colors.white,
                ),
                maxLines: 1,
                overflow: TextOverflow.clip,
              ),
            ),
          ),
        ],
      ),
    );
  }
}