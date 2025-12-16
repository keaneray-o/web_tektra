import 'dart:async';
import 'package:flutter/material.dart';

class BannerSlider extends StatefulWidget {
  const BannerSlider({super.key});

  @override
  State<BannerSlider> createState() => _BannerSliderState();
}

class _BannerSliderState extends State<BannerSlider> {
  late final PageController _controller;
  Timer? autoSlideTimer;
  int current = 0;

  final List<String> banners = [
    "assets/poster_tektra1.png",
    "assets/poster_tektra2.png",
  ];

  @override
  void initState() {
    super.initState();
    _controller = PageController();
    startAutoSlide();
  }

  void startAutoSlide() {
    autoSlideTimer?.cancel();
    autoSlideTimer = Timer.periodic(
      const Duration(seconds: 4),
      (_) {
        if (!mounted || !_controller.hasClients) return;

        current = (current + 1) % banners.length;
        _controller.animateToPage(
          current,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
      },
    );
  }

  @override
  void dispose() {
    autoSlideTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: PageView.builder(
          controller: _controller,
          itemCount: banners.length,
          itemBuilder: (context, index) {
            return Image.asset(
              banners[index],
              fit: BoxFit.cover,
            );
          },
        ),
      ),
    );
  }
}
