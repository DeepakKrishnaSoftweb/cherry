import 'package:flutter/material.dart';

class ChatBubbleClipper extends CustomClipper<Path> {
  final bool isSender;

  ChatBubbleClipper({required this.isSender});

  @override
  Path getClip(Size size) {
    double radius = 12.0;
    double arrowSize = 8.0;

    Path path = Path();

    if (isSender) {
      // Right side bubble
      path.moveTo(radius, 0);
      path.lineTo(size.width - radius - arrowSize, 0);
      path.quadraticBezierTo(size.width - arrowSize, 0, size.width - arrowSize,
          radius); // top-right curve

      path.lineTo(size.width - arrowSize, size.height - radius - 4);
      path.quadraticBezierTo(
          size.width - arrowSize, size.height - 4, size.width, size.height);
      path.quadraticBezierTo(size.width - 6, size.height - 2,
          size.width - arrowSize - 4, size.height - 2);

      path.lineTo(radius, size.height - 2);
      path.quadraticBezierTo(0, size.height - 2, 0, size.height - radius - 2);
      path.lineTo(0, radius);
      path.quadraticBezierTo(0, 0, radius, 0);
      path.close();
    } else {
      // Left side bubble
      path.moveTo(radius + arrowSize, 0);
      path.lineTo(size.width - radius, 0);
      path.quadraticBezierTo(size.width, 0, size.width, radius);

      path.lineTo(size.width, size.height - radius - 2);
      path.quadraticBezierTo(size.width, size.height - 2,
          size.width - radius, size.height - 2);
      path.lineTo(arrowSize + 6, size.height - 2);

      // Tail (left side)
      path.quadraticBezierTo(
          arrowSize + 4, size.height - 2, arrowSize, size.height);
      path.quadraticBezierTo(arrowSize, size.height - 4, 0,
          size.height - radius - 4); // smooth curve tail

      path.lineTo(0, radius);
      path.quadraticBezierTo(0, 0, radius + arrowSize, 0);
      path.close();
    }

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => true;
}
