import 'package:flutter/material.dart';

import '../../../../core/utils/txt_manager.dart';

class SuccessProductUpdating extends StatelessWidget {
  const SuccessProductUpdating({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset("assets/icons/second_ok.png",width: 70,height: 70,),
              SizedBox(height: 16,),
              Text("تم تحديث المنتج بنجاح",
                style: TxtStyle.size26weight400blue,
              )

            ],
          )


      ),
    );
  }
}

