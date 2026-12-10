import 'package:ecommerce_frontend/core/l10n/generated/app_localizations.dart';
import 'package:ecommerce_frontend/features/login/views/login_page.dart';
import 'package:ecommerce_frontend/features/onbording/bloc/onbording_bloc.dart';
import 'package:ecommerce_frontend/features/onbording/bloc/onbording_event.dart';
import 'package:ecommerce_frontend/features/onbording/bloc/onbording_state.dart';
import 'package:ecommerce_frontend/features/onbording/widgets/dot_onbording.dart';
import 'package:ecommerce_frontend/features/onbording/widgets/next_onbording_button.dart';
import 'package:ecommerce_frontend/features/onbording/widgets/reusable_onbording.dart';
import 'package:ecommerce_frontend/features/onbording/widgets/skip_onbording.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OnbordingPage extends StatefulWidget {
  const OnbordingPage({super.key});

  @override
  State<OnbordingPage> createState() => _OnbordingPageState();
}

class _OnbordingPageState extends State<OnbordingPage> {
  final PageController pageController = PageController();

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocListener<OnbordingBloc, OnboardingState>(
        listener: (context, state) {
          // animate page
          pageController.animateToPage(
            state.currentIndex,
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeInOut,
          );
          // Navigate when completed
          if (state.isCompleted) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => LoginPage()),
            );
          }
        },
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final screenHeight = constraints.maxHeight;
              final isShortScreen = screenHeight < 600;
              return Stack(
                children: [
                  PageView(
                    controller: pageController,
                    onPageChanged: (index) {
                      context.read<OnbordingBloc>().add(
                        PageChangedEvent(index),
                      );
                    },
                    children: [
                      ReusableOnbording(
                        image: "assets/images/onbording/e2.jpg",
                        title: "Find What You Love",
                        subtitle:
                            "Explore a wide range of products, discover new styles, and find everything you need in one place.",
                      ),

                      ReusableOnbording(
                        image: "assets/images/onbording/e3.jpg",
                        title: "Simple & Secure Payments",
                        subtitle:
                            "Enjoy a smooth checkout experience with convenient payment options and secure transactions.",
                      ),

                      ReusableOnbording(
                        image: "assets/images/onbording/e1.jpg",
                        title: "Your Orders, Delivered",
                        subtitle:
                            "Shop with confidence and get your favorite products delivered right to your doorstep.",
                      ),
                    ],
                  ),

                  // Skip: top right, except last page
                  BlocBuilder<OnbordingBloc, OnboardingState>(
                    builder: (context, state) {
                      if (state.currentIndex == 2) {
                        return const SizedBox.shrink();
                      }

                      return const SkipOnbording();
                    },
                  ),
                  BlocBuilder<OnbordingBloc, OnboardingState>(
                    builder: ((context, state) {
                      if(state.currentIndex == 0){
                        return const SizedBox.shrink();
                      }
                      return Positioned(
                          bottom: 16,
                          left: 16,
                          child:TextButton(
                              onPressed: (){
                                context.read<OnbordingBloc>().add(
                                  PageChangedEvent(state.currentIndex - 1)
                                );
                              },
                              child: Text('Back')) );
                    }),
                  ),

                  /// Dot bottom left
                  DotOnbording(controller: pageController),

                  /// Next bottom right
                  const NextOnbordingButton(),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
