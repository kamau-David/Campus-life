import 'package:flutter/material.dart';

class NetImage extends StatelessWidget {
  const NetImage(
    this.url, {
    super.key,
    this.height,
    this.width,
    this.fit = BoxFit.cover,
  });

  final String url;
  final double? height;
  final double? width;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Image.network(
      url,
      height: height,
      width: width,
      fit: fit,
      loadingBuilder: (context, child, progress) {
        if (progress == null) return child;
        return Container(
          height: height,
          width: width,
          color: cs.primaryContainer,
          alignment: Alignment.center,
          child: const SizedBox(
            width: 22,
            height: 22,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        );
      },
      errorBuilder: (context, error, stack) {
        return Container(
          height: height,
          width: width,
          color: cs.primaryContainer,
          alignment: Alignment.center,
          child: Icon(Icons.image_outlined, color: cs.onPrimaryContainer),
        );
      },
    );
  }
}
