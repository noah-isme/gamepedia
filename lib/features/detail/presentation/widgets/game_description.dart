import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class GameDescription extends StatelessWidget {
  final String description;

  const GameDescription({super.key, required this.description});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'About This Game',
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        Gap(12.h),
        Text(
          description,
          style: TextStyle(
            fontSize: 14.sp,
            height: 1.5,
            color: Colors.white70,
          ),
        ),
      ],
    );
  }
}
