import 'dart:ui';
import 'package:flutter/material.dart';
import '../utlils/app_colors.dart';

/// A frosted glass calculator button.
/// Works in both dark and light mode automatically via AppColors.
class FrostedCalcButton extends StatelessWidget {
  final String? label;
  final IconData? icon;
  final VoidCallback onTap;
  final double width;
  final double height;
  final double borderRadius;

  const FrostedCalcButton({
    super.key,
    this.label,
    this.icon,
    required this.onTap,
    this.width = 70,
    this.height = 70,
    this.borderRadius = 25,
  }) : assert(label != null || icon != null,
  "You must provide either a label or an icon");

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(borderRadius),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(borderRadius),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
            child: Container(
              width: width,
              height: height,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: AppColors.frostedBackground,
                borderRadius: BorderRadius.circular(borderRadius),
                border: Border.all(
                  color: AppColors.frostedBorder,
                  width: 1,
                ),
              ),
              child: (icon != null)
                  ? Icon(
                icon,
                color: AppColors.buttonText,
                size: 26,
              )
                  : Text(
                label!,
                style: TextStyle(
                  fontSize: 24,
                  color: AppColors.buttonText,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}