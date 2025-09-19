// ignore_for_file: use_build_context_synchronously

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:picksapart/core/constant/app_images.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/constant/util.dart';
import 'package:picksapart/core/routing/route_enums.dart';
import 'package:picksapart/core/services/hive/hive.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/widgets/common/custom_button.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  Timer? _autoScrollTimer;

  final List<String> _images = [
    AppImages.browsCarDetails,
    AppImages.thirdSlide,
    AppImages.orderPickup,
  ];

  final List<String> _titles = [
    "Browse Car Parts",
    "Instant Inventory Access",
    "Order & Pick Up",
  ];

  final List<String> _subtitles = [
    "Easily search for affordable, high-quality used auto parts for your vehicle. Browse by make, model, or part type—100% verified listings from trusted suppliers.",
    "Access live inventory updates across multiple salvage yards. Know what’s in stock before you leave home—saving you time and hassle.",
    "Reserve parts online and pick them up at your convenience. Get directions, part details, and pickup instructions all in one place.",
  ];

  @override
  void initState() {
    super.initState();
    _startAutoScroll();
  }

  void _startAutoScroll() {
    _autoScrollTimer =
        Timer.periodic(const Duration(seconds: 3), (timer) async {
      if (_pageController.hasClients) {
        final currentPage = _pageController.page?.round() ?? 0;

        if (currentPage < _images.length - 1) {
          _pageController.animateToPage(
            currentPage + 1,
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeInOut,
          );
        } else {
          // Final page reached: stop timer and go to home
          _autoScrollTimer?.cancel();
          await _completeOnboarding();
        }
      }
    });
  }

  void _goToNextPage() async {
    if (_currentPage < _images.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _completeOnboarding();
    }
  }

  Future<void> _completeOnboarding() async {
    _autoScrollTimer?.cancel();
    await MainBoxMixin().addData(MainBoxKeys.isVisitOnbooarding, true);
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.light);
    context.goNamed(Routes.home.name);
  }

  @override
  void dispose() {
    _autoScrollTimer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light.copyWith(
        statusBarColor: Colors.black, // Set status bar color
        statusBarIconBrightness: Brightness.light, // Light icons (white)
      ),
      child: Scaffold(
        body: PageView.builder(
          controller: _pageController,
          itemCount: _images.length,
          onPageChanged: (index) {
            setState(() {
              _currentPage = index;
            });
          },
          itemBuilder: (context, index) {
            return Stack(
              fit: StackFit.expand,
              children: [
                // Background image
                Image.asset(
                  _images[index],
                  fit: BoxFit.cover,
                ),

                // Bottom overlay with content
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Container(
                    width: double.infinity,
                    height: MediaQuery.of(context).size.height * 0.5, // Was 0.4
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.7),
                          Colors.black,
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _titles[index],
                          style: AppTextStyle.bodyLarge.copyWith(
                            color: Colors.white,
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(_subtitles[index],
                            style: AppTextStyle.displayMedium14White),
                        Padding(
                          padding: AppSpacing.paddingV20,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: List.generate(_titles.length, (i) {
                              bool isActive = i == _currentPage;
                              return AnimatedContainer(
                                duration: const Duration(milliseconds: 300),
                                margin:
                                    const EdgeInsets.symmetric(horizontal: 4),
                                width: isActive ? 20 : 8,
                                height: 8,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                              );
                            }),
                          ),
                        ),
                        CustomButton(
                          width: double.infinity,
                          backgroundColor: tealSeaColor,
                          borderColor: tealSeaColor,
                          text: "Next",
                          textStyle: AppTextStyle.labelMedium,
                          onPressed: _goToNextPage,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
