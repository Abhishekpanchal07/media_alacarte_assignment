import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class ImageView extends StatelessWidget {
  final String? path;
  final double? width;
  final double? height;
  final BoxFit fit;
  final Color? color;
  final double radius;
  final Alignment alignment;

  const ImageView({
    super.key,
    required this.path,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.color,
    this.radius = 0,
    this.alignment = Alignment.center,
  });

  bool get _isNetwork => path?.startsWith('http') ?? false;

  @override
  Widget build(BuildContext context) {
    if (path == null || path!.isEmpty) {
      return const Icon(Icons.error);
    }

    final Widget image = _isNetwork
        ? CachedNetworkImage(
            imageUrl: path!,
            width: width,
            height: height,
            fit: fit,
            alignment: alignment,
            errorWidget: (_, _, _) => const Icon(Icons.error),
            placeholder: (_, _) =>
                const Center(child: CircularProgressIndicator()),
          )
        : Image.asset(
            path!,
            width: width,
            height: height,
            fit: fit,
            alignment: alignment,
            color: color,
            errorBuilder: (_, _, _) => const Icon(Icons.error),
          );

    if (radius > 0) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: image,
      );
    }

    return image;
  }
}