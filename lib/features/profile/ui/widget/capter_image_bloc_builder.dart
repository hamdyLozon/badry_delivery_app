import 'package:badry_flutter_app/features/profile/logic/profile_cubit.dart';
import 'package:badry_flutter_app/features/profile/logic/profile_state.dart';
import 'package:badry_flutter_app/features/profile/ui/widget/capter_image_dialg.dart';
import 'package:badry_flutter_app/features/profile/ui/widget/profile_image_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CapterImageBlocBuilder extends StatefulWidget {
  final String netowrkImage;
  const CapterImageBlocBuilder({super.key, required this.netowrkImage});

  @override
  State<CapterImageBlocBuilder> createState() => _CapterImageBlocBuilderState();
}

class _CapterImageBlocBuilderState extends State<CapterImageBlocBuilder> {
  bool _hasShownDialog = false;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileCubit, ProfileState>(
      buildWhen: (previous, current) {
        if (current is CapturedImageChanging) {
          _hasShownDialog = false;
        }
        return current is CapturedImageChanging || current is UserDataSuccess;
      },
      builder: (context, state) {
        return state.maybeWhen(
          getUserDataSuccess: (authResponse) {
            return ProfileImageWidget(
                netowrkImage: authResponse.data.user!.image);
          },
          changeCapturedImage: (imageFile) {
            if (!_hasShownDialog) {
              _hasShownDialog = true;
              WidgetsBinding.instance.addPostFrameCallback((_) {
                showDialog(
                  context: context,
                  builder: (BuildContext dialogcontext) {
                    return CapterImageDialog(
                      imageFile: imageFile,
                      blocBuilderContext: context,
                    );
                  },
                );
              });
            }
            return ProfileImageWidget(
              fileImage: imageFile,
            );
          },
          orElse: () => ProfileImageWidget(netowrkImage: widget.netowrkImage),
        );
      },
    );
  }
}
