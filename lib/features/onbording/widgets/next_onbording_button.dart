import 'package:ecommerce_frontend/features/onbording/bloc/onbording_bloc.dart';
import 'package:ecommerce_frontend/features/onbording/bloc/onbording_event.dart';
import 'package:ecommerce_frontend/features/onbording/bloc/onbording_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NextOnbordingButton extends StatelessWidget {
  const NextOnbordingButton({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OnbordingBloc, OnboardingState>(
      builder: (context, state) {
        final isLastPAge = state.currentIndex == 2;
        return Positioned(
          bottom: 12,
          right: 16,
          child: ElevatedButton(
            onPressed: () {
              context.read<OnbordingBloc>().add(NextPageEvent());
            },
            style: ElevatedButton.styleFrom(
              shape: isLastPAge ? StadiumBorder() : const CircleBorder(),
              backgroundColor: Colors.blue.shade500,
              foregroundColor: Colors.white,
              padding: isLastPAge
                  ? EdgeInsets.symmetric(horizontal: 24, vertical: 14)
                  : const EdgeInsets.all(14),
            ),
            child: isLastPAge
                ? Text('Get Started')
                : const Icon(Icons.chevron_right),
          ),
        );
      },
    );
  }
}
