import 'package:flutter/material.dart';

class InfoIcon extends StatelessWidget {
  const InfoIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 20,
      width: 20,

      child: const Center(
        child: Icon(Icons.info_outline, size: 14, color: Colors.white54),
      ),
    );
  }
}
