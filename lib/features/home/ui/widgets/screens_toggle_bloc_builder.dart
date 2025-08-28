import 'package:badry_flutter_app/features/home/logic/home_cubit.dart';
import 'package:badry_flutter_app/features/home/logic/home_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ScreensToggleBlocBuilder extends StatelessWidget {
  const ScreensToggleBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      buildWhen: (previous, current) =>
          current is HomeStateChangeNavBarItem || current is Initial,
      builder: (context, state) {
        return FutureBuilder(
            future: context.read<HomeCubit>().getScreens(),
            builder: (context, snapshot) {
              if (snapshot.data == null) {
                return SizedBox.fromSize();
              }

              return state.maybeWhen(
                initial: () => snapshot.data![0],
                changeNavBarItem: (index) {
                  return snapshot.data![index];
                },
                orElse: () => SizedBox.shrink(),
              );
            });
      },
    );
  }
}
