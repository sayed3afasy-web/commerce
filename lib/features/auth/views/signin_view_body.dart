import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/widgets/custom_text_field.dart';
import '../../merchents/presentation/views/restaurant_view.dart';

class SigninViewBody extends StatefulWidget {
  const SigninViewBody({super.key});

  @override
  State<SigninViewBody> createState() => _SigninViewBodyState();
}

class _SigninViewBodyState extends State<SigninViewBody> {
  final TextEditingController studentCode = TextEditingController();
  final GlobalKey<FormState> fKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: EdgeInsets.only(top: 20.h, right: 20.w, left: 20.w),
        child: Form(
          key: fKey,
          child: Column(
            children: [
              SizedBox(height: 30.h),
              Image.asset(
                'assets/images/upload.png',
                height: 200.h,
                width: 220.w,
              ),
              SizedBox(height: 30.h),
              CustomTextField(
                controller: studentCode,
                labelText: 'كود الدخول',
                hintText: 'ادخل كود الدخول',
              ),
              SizedBox(height: 30.h),
              ElevatedButton(
                onPressed: () {
                  if (fKey.currentState!.validate()) {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) {
                          return RestaurantView(
                            restaurantCode: studentCode.text,
                          );
                        },
                      ),
                    );
                  }
                },
                child: Text('تسجيل'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
