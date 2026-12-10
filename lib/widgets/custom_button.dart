import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_text.dart';

// A reusable button.
// buttonType: 'elevated' (default), 'outlined', or 'text'.

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.buttonName,
    required this.onPressed,
    this.buttonType = 'elevated',
    this.fontColor = AppColors.white,
    this.backgroundColor = AppColors.primary,
    this.outlineColor = AppColors.grey,
    this.icon,
  });

  final String buttonName;
  final VoidCallback onPressed;
  final String buttonType;
  final Color fontColor;
  final Color backgroundColor;
  final Color outlineColor;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final padding = EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h);
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(10.r),
    );

    final child = Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (icon != null) ...[
          Icon(icon, size: 18.r, color: fontColor),
          SizedBox(width: 6.w),
        ],
        Flexible(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: CustomText(
              text: buttonName,
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: fontColor,
            ),
          ),
        ),
      ],
    );

    switch (buttonType.toLowerCase()) {
      case 'outlined':
        return OutlinedButton(
          onPressed: onPressed,
          style: OutlinedButton.styleFrom(
            padding: padding,
            shape: shape,
            side: BorderSide(color: outlineColor),
          ),
          child: child,
        );
      case 'text':
        return TextButton(
          onPressed: onPressed,
          style: TextButton.styleFrom(padding: padding, shape: shape),
          child: child,
        );
      default:
        return ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: backgroundColor,
            elevation: 0,
            padding: padding,
            shape: shape,
          ),
          child: child,
        );
    }
  }
}
