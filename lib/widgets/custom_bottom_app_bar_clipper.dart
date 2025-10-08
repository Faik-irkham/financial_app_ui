import 'package:flutter/material.dart';

class CustomBottomAppBarClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    const fabRadius = 35.0;
    const fabMargin = 10.0;

    final Path path = Path();

    path.moveTo(0, 0);

    path.lineTo((size.width / 2) - fabRadius - fabMargin, 0);

    path.arcToPoint(
      Offset((size.width / 2) + fabRadius + fabMargin, 0),
      radius: const Radius.circular(fabRadius + fabMargin),
      clockwise: false,
    );

    path.lineTo(size.width, 0);

    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);

    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) {
    return false;
  }
}
