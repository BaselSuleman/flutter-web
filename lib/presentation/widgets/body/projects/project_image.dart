import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../../core/utils/app_colors.dart';
import '../../../../core/widgets/lazy_image.dart';

/// One project screenshot, framed like a device screen. Bundled assets load
/// lazily as they approach the viewport; remote URLs go through the cache.
class ProjectImage extends StatelessWidget {
  const ProjectImage({
    super.key,
    required this.imageUrl,
    this.radius = 18,
    this.semanticLabel,
  });

  final String imageUrl;
  final double radius;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        boxShadow: const [
          BoxShadow(
            color: Color(0x99000000),
            blurRadius: 32,
            offset: Offset(0, 18),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: Stack(
          fit: StackFit.expand,
          children: [
            _buildImage(),
            // Hairline bezel.
            IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(radius),
                  border: Border.all(color: AppColors.borderStrong),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImage() {
    if (imageUrl.startsWith('http')) {
      return CachedNetworkImage(
        imageUrl: imageUrl,
        fit: BoxFit.cover,
        alignment: Alignment.topCenter,
        placeholder: (context, url) =>
            const ColoredBox(color: AppColors.surfaceHigh),
        errorWidget: (context, url, error) => const ColoredBox(
          color: AppColors.surfaceHigh,
          child: Icon(Icons.image_not_supported_outlined),
        ),
      );
    }
    return LazyAssetImage(
      asset: imageUrl,
      alignment: Alignment.topCenter,
      semanticLabel: semanticLabel,
    );
  }
}
