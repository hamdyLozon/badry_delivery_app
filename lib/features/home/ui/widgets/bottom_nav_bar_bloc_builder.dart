import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/features/home/logic/home_cubit.dart';
import 'package:badry_flutter_app/features/home/logic/home_state.dart';
import 'package:badry_flutter_app/features/home/ui/widgets/bottom_nav_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BottomNavBarBlocBuilder extends StatelessWidget {
  final Size size;

  const BottomNavBarBlocBuilder({super.key, required this.size});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      buildWhen: (previous, current) => current is HomeStateChangeNavBarItem,
      builder: (context, state) {
        final selectedIndex = context.read<HomeCubit>().selectedIndex;

        return FutureBuilder(
            future: context.read<HomeCubit>().getNavBarIconCount(),
            builder: (context, snapshot) {
              if (snapshot.data == null) {
                return SizedBox.shrink();
              }
              int navBarIconCount = snapshot.data!;

              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: List.generate(
                  navBarIconCount,
                  (index) {
                    final isSelected = index == selectedIndex;
                    return GestureDetector(
                      onTap: () {
                        context.read<HomeCubit>().changeNavBarItem(index);
                      },
                      child: BottomNavBar(
                        hight: isSelected ? 4 : 0,
                        width: isSelected ? size.width * .14 : 0,
                        icon: navBarIconCount == 4
                            ? context.read<HomeCubit>().listOfIcons[index]
                            : context
                                .read<HomeCubit>()
                                .listOfIconsForAdmin[index],
                        colorFilter: ColorFilter.mode(
                          isSelected
                              ? ColorsManager.appPrimaryColor
                              : ColorsManager.mediumGray,
                          BlendMode.srcIn,
                        ),
                      ),
                    );
                  },
                ),
              );
            });
      },
    );
  }
}
