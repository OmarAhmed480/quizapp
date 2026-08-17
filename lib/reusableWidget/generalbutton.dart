
import 'package:flutter/material.dart';
class GeneralButton extends StatelessWidget {
  GeneralButton({
    super.key,
    this.onPressed,
    this.backgroundColor,
    this.child,
    this.radiusCircular,
    this.sideColor,
    this.width,
  });

  final Widget? child;
  final VoidCallback? onPressed;
  final Color? backgroundColor;
  final double? radiusCircular;
  final Color? sideColor;
  final double? width;

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.symmetric(vertical: height * 0.02),
          backgroundColor: backgroundColor,
          shape: RoundedRectangleBorder(
            side: BorderSide(
              color: sideColor ?? Colors.transparent,
              width: width ?? 1,
            ),
            borderRadius: BorderRadius.circular(radiusCircular ?? 16),
          ),
        ),
        child: child,
      ),
    );
  }
}
