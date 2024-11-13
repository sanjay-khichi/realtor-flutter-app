import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';

class DottedContainer extends StatelessWidget {
  final Widget child;
  const DottedContainer({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      height:  MediaQuery.of(context).size.height*0.2,
      decoration: ShapeDecoration(
        shape: RoundedRectangleBorder(
          side: BorderSide(
            width: 1,
            strokeAlign: BorderSide.strokeAlignCenter,
            color: Colors.grey,
            style: BorderStyle.none,
          ),
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      child: DottedBorder(
        borderType: BorderType.RRect,
        radius: const Radius.circular(8),
        color: Colors.grey,
        strokeWidth: 1,
        dashPattern: const [6, 3],
        child: Center(child: child),
      ),
    );
  }
}







class ContainerBGColor extends StatelessWidget {
  final Widget child;
  final Color? bgColor;
  final EdgeInsetsGeometry? padding;
  ContainerBGColor({required this.child,this.bgColor,this.padding});
  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      padding: padding??const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color:bgColor?? const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(4.0),
      ),
      child: child,
    );
  }
}

