import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return CarouselSlider(options: CarouselOptions(
      autoPlay: true,height: 40, viewportFraction: 1.0,
    ) , items: List.generate(3, (i)=>Container(
            width: double.infinity,
            height: 40,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: CachedNetworkImageProvider(
                  "https://plus.unsplash.com/premium_photo-1754254828698-12c96f89d7a2?q=80&w=870&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
                ),
                fit: BoxFit.cover, // or BoxFit.fill if needed
              ),
            ),
          ),), );
  }
}