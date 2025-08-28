import 'package:badry_flutter_app/core/helper/shared_pref_helper.dart';
import 'package:badry_flutter_app/core/helper/spacing.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/core/widgets/custom_app_bar.dart';
import 'package:badry_flutter_app/core/widgets/custom_button.dart';
import 'package:badry_flutter_app/core/widgets/user_header_widget.dart';
import 'package:badry_flutter_app/features/auth/data/model/auth_response.dart';
import 'package:badry_flutter_app/features/other_trainer_date/logic/other_trainer_data_cubit.dart';
import 'package:badry_flutter_app/features/other_trainer_date/ui/widgets/other_trainer_data_bloc_listener.dart';
import 'package:badry_flutter_app/features/other_trainer_date/ui/widgets/other_trainer_data_form_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OtherTrainerDataScreen extends StatefulWidget {
  const OtherTrainerDataScreen({
    super.key,
  });

  @override
  State<OtherTrainerDataScreen> createState() => _OtherTrainerDataScreenState();
}

class _OtherTrainerDataScreenState extends State<OtherTrainerDataScreen> {
  UserData? userData;

  @override
  void initState() {
    super.initState();
    loadUserData();
  }

  Future<void> loadUserData() async {
    final data = await SharedPrefHelper.getUser();
    print('data!.user!.image ${data!.user!.image}');
    print('data!.user!.image ${data.user!.name}');
    setState(() {
      userData = data.user;
    });
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OtherTrainerDataCubit>();
    return Scaffold(
      appBar: customAppBar(
        context,
        backgroundColor: ColorsManager.amber,
      ),
      body: Column(
        children: [
          UserHeaderWidget(
            netowkImage: userData?.image,
            onTap: () {
              cubit.loaduserImage.showOptionsDialog(
                context,
                (file) {
                  setState(() {
                    cubit.fileImage = file;
                  });
                },
              );
            },
          ),
          Expanded(
            child: Center(
              child: SingleChildScrollView(
                child: Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 20.w, vertical: 30.h),
                  margin: EdgeInsets.symmetric(horizontal: 20.w),
                  decoration: BoxDecoration(
                    color: ColorsManager.darkGray,
                    borderRadius: BorderRadius.circular(8.r),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 10,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      OtherTrainerDataFormWidget(),
                      verticalSpace(40.h),
                      CustomButton(
                        minWidth: double.infinity,
                        onPressed: () {
                          validateThenDoUplading(context);
                        },
                        shapeBorder: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16.r),
                        ),
                        child: Text(
                          'تأكيد',
                          style: TextStyles.font17DarkGrayBold,
                        ),
                      ),
                      OtherTrainerDataBlocListener()
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void validateThenDoUplading(BuildContext context) {
    if (context
        .read<OtherTrainerDataCubit>()
        .formKey
        .currentState!
        .validate()) {
      context.read<OtherTrainerDataCubit>().emitUserDataUploadingStates();
    }
  }
}
