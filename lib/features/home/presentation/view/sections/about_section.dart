import 'package:capital_heart/core/constant/assets/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/constant/colors/app_colors.dart';
import '../../../../../widgets/custom_button.dart';


import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AboutSection extends StatefulWidget {
  const AboutSection({super.key});

  @override
  State<AboutSection> createState() => _AboutSectionState();
}

class _AboutSectionState extends State<AboutSection> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  final List<String> _images = [
    AppAssets.home,
    AppAssets.home2,
    AppAssets.home3,
  ];

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), _autoSlide);
  }

  void _autoSlide() {
    if (!mounted) return;
    _currentPage = (_currentPage + 1) % _images.length;
    _pageController.animateToPage(
      _currentPage,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
    Future.delayed(const Duration(seconds: 2), _autoSlide);
  }

  void _nextImage() {
    setState(() {
      _currentPage = (_currentPage + 1) % _images.length;
      _pageController.animateToPage(
        _currentPage,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Container(
      color: isDarkMode ? Colors.black : Colors.white,
      padding: EdgeInsets.symmetric(vertical: 40.h),
      child: SizedBox(
        width: double.infinity,
        height: 0.5.sw,
        child: Stack(
          children: [
            // PageView للصور
            PageView.builder(
              controller: _pageController,
              itemCount: _images.length,
              onPageChanged: (index) {
                setState(() {
                  _currentPage = index;
                });
              },
              itemBuilder: (context, index) {
                return Image.asset(
                  _images[index],
                  fit: BoxFit.cover,
                  width: double.infinity,
                );
              },
            ),

            // الطبقة الشفافة
            Positioned.fill(
              child: Container(color: Colors.black.withOpacity(0.3)),
            ),

            // المحتوى
            SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.only(left: 130.w, top: 80.h, ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 100.h),
                    SizedBox(
                      width: 300.w,
                      child: Image.asset(AppAssets.review),
                    ),
                    SizedBox(height: 10.h),
                    Text(
                      "INSPIRING BETTER HEALTH",
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.8),
                        fontSize: 25.sp,
                        letterSpacing: 1.5,
                        fontFamily: 'Roboto',
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    SizedBox(height: 10.h),
                    Container(
                      height: 3.h,
                      width: 100.w,
                      color: Colors.orange,
                    ),
                    SizedBox(height: 10.h),
                    RichText(
                      text: TextSpan(
                        style: TextStyle(fontSize: 36.sp),
                        children: const [
                          TextSpan(
                            text: "A ",
                            style: TextStyle(
                                color: AppColors.white,
                                fontFamily: 'Playfair',
                                fontWeight: FontWeight.w800,
                                fontSize: 60),
                          ),
                          TextSpan(
                            text: "healthy heart",
                            style: TextStyle(
                                color: Colors.orange,
                                fontFamily: 'Playfair',
                                fontWeight: FontWeight.w800,
                                fontSize: 60),
                          ),
                          TextSpan(
                            text: " ,",
                            style: TextStyle(
                                color: AppColors.white,
                                fontFamily: 'Playfair',
                                fontWeight: FontWeight.w800,
                                fontSize: 60),
                          ),
                          TextSpan(
                            text: "\nhealthy family.",
                            style: TextStyle(
                                color: AppColors.white,
                                fontFamily: 'Playfair',
                                fontWeight: FontWeight.w800,
                                fontSize: 60),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 20.h),
                    const Text(
                      "Globally harness multimedia based collaboration and idea-sharing\n"
                          "with backend products. Continually whiteboard superior opportunities "
                          "via\ncovalent scenarios.",
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 20,
                        height: 1.5,
                        fontFamily: 'Roboto',
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    SizedBox(height: 30.h),
                    Row(
                      children: [
                        CustomButton(
                          text: "DISCOVER MORE",
                          backgroundColor:
                          isDarkMode ? Colors.black : Colors.grey[200]!,
                          textColor: isDarkMode ? Colors.white : Colors.black,
                          fontSize: 14.sp,
                          fontFamily: 'Roboto',
                          fontWeight: FontWeight.w700,
                          onPressed: () {},
                        ),
                        SizedBox(width: 10.w),
                        CustomButton(
                          text: "VIEW OUR SERVICES",
                          fontSize: 14.sp,
                          fontFamily: 'Roboto',
                          fontWeight: FontWeight.w700,
                          backgroundColor: AppColors.orange,
                          textColor: Colors.black,
                          onPressed: () {},
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // زر السهم
            Positioned(
              right: 50.w,
              bottom: 500.h,
              child: IconButton(
                onPressed: _nextImage,
                icon: Icon(Icons.arrow_forward_ios,
                    color: Colors.white, size: 30.sp),
              ),
            ),

            // Indicators
            Positioned(
              bottom: 20.h,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(_images.length, (index) {
                  return Container(
                    margin: EdgeInsets.symmetric(horizontal: 6.w),
                    width: 12.w,
                    height: 12.w,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: _currentPage == index
                          ? Colors.orange
                          : Colors.white.withOpacity(0.5),
                    ),
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }
}









