import 'dart:ui';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../utlils/app_colors.dart';

/// A screen that shows info about the creator of the calculator app.
/// Styled with the same frosted glass/glassmorphism look.
class CreatorBioScreen extends StatelessWidget {
  const CreatorBioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // BACKGROUND GRADIENT
          Container(
            decoration: BoxDecoration(
              gradient: AppColors.bgGradient,
            ),
          ),

          // FROSTED OVERLAY
          BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
            child: Container(
              color: AppColors.frostedBackground,
            ),
          ),

          // MAIN CONTENT
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Cupertino Back Button
                  Align(
                    alignment: Alignment.centerLeft,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                        child: InkWell(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          borderRadius: BorderRadius.circular(20),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                            decoration: BoxDecoration(
                              color: AppColors.frostedBackground,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: AppColors.frostedBorder,
                                width: 1,
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  CupertinoIcons.back,
                                  color: AppColors.buttonText,
                                  size: 20,
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  "Back",
                                  style: TextStyle(
                                    color: AppColors.buttonText,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  // Profile Picture (frosted circle)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(100),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                      child: Container(
                        width: 150,
                        height: 150,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: AppColors.frostedBackground,
                          borderRadius: BorderRadius.circular(100),
                          border: Border.all(
                            color: AppColors.frostedBorder,
                            width: 1,
                          ),
                        ),
                        child: const CircleAvatar(
                          radius: 65,
                          backgroundImage: AssetImage("assets/images/profile.jpg"),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Creator Name
                  Text(
                    "Micah Okoh",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: AppColors.resultText,
                    ),
                  ),
                  const SizedBox(height: 15),

                  // About Me section in frosted card
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(25),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: AppColors.frostedBackground,
                            borderRadius: BorderRadius.circular(25),
                            border: Border.all(
                              color: AppColors.frostedBorder,
                              width: 1,
                            ),
                          ),
                          child: SingleChildScrollView(
                            child: Text(
                              "About Me\n\n"
                                  "Hi, I’m Micah Okoh, a passionate programmer and aspiring computer scientist. "
                                  "I started out with legacy Android development in Java using AIDE, and over time "
                                  "I’ve built and experimented with multiple apps, ranging from smart notification "
                                  "systems to Bible student management tools.\n\n"
                                  "Currently, I’m developing in Flutter, where I focus on creating smooth, modern "
                                  "UIs with animations and custom widgets. I’ve contributed to team projects like a "
                                  "flight booking agency app, and I’m also building personal projects such as this "
                                  "glass-themed calculator. Along the way, I’ve explored Firebase for authentication "
                                  "and real-time databases, as well as experimenting with Unity and Unreal Engine for games.\n\n"
                                  "My goal is to continue mastering mobile development, blending creativity with "
                                  "problem-solving to make apps that are not just functional but also delightful to use. "
                                  "This calculator project reflects my style — clean design, modern features, and a touch of flair.",
                              style: TextStyle(
                                fontSize: 16,
                                color: AppColors.expressionText,
                                height: 1.5,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}