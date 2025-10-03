import 'package:depi_app/core/utlis/colorsManager.dart';
import 'package:flutter/material.dart';

class AppButton extends StatelessWidget {
  AppButton({required this.ontap_func, required this.txt,  this.width });
  Function ontap_func;
  String txt;
  double? width;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () =>
        ontap_func()
      ,
      child: Container(
        width: width??double.infinity,
        height: 50,
        decoration: BoxDecoration(
          color: ColorsManager.primary,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(
          child: Text(
            txt,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
