import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

class ConversationProfileAvatar extends StatelessWidget {
  final double size;
  final String? userImage;

  const ConversationProfileAvatar({
    super.key,
    required this.size,
    required this.userImage,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return GestureDetector(
      onTap: () => _showAvatarPreview(context),
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: theme.colorScheme.primaryContainer,
          image: userImage != null
              ? DecorationImage(
                  image: CachedNetworkImageProvider(userImage!),
                  fit: BoxFit.cover,
                )
              : null,
        ),
        alignment: Alignment.center,
        child: userImage == null
            ? Icon(
                IconsaxPlusBold.user,
                size: size * 0.5,
                color: theme.colorScheme.onPrimaryContainer,
              )
            : null,
      ),
    );
  }

  void _showAvatarPreview(BuildContext context) {
    final theme = Theme.of(context);
    showDialog(
      context: context,
      builder: (_) => Dialog(
        backgroundColor: Colors.transparent,
        child: userImage != null
            ? ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: CachedNetworkImage(
                  imageUrl: userImage!,
                  fit: BoxFit.cover,
                  errorWidget: (_, __, ___) => _noImageWidget(theme),
                ),
              )
            : _noImageWidget(theme),
      ),
    );
  }

  Widget _noImageWidget(ThemeData theme) {
    return Container(
      width: 200,
      height: 200,
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            IconsaxPlusLinear.image,
            size: 48,
            color: theme.colorScheme.onSurfaceVariant,
          ),
          const SizedBox(height: 8),
          Text(
            'No image to preview',
            style: TextStyle(
              color: theme.colorScheme.onSurfaceVariant,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}
