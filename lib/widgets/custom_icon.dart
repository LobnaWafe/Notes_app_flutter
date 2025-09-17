

import 'package:flutter/material.dart';

class Custom_Icon extends StatelessWidget {
  const Custom_Icon({
    super.key, required this.icon, this.onPressed,
  });
  final IconData icon;
  final void Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 45,
      width: 45,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: IconButton(onPressed: onPressed, icon: Icon(icon),iconSize: 25,),
    );
  }
}