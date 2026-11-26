import 'package:flutter/material.dart';

const Color _green = Color(0xFF246B45);
const Color _lightGreen = Color(0xFFE6F2EA);

/// Round network picture with a green ring, a loading indicator and an
/// error fallback.
class UserAvatar extends StatelessWidget {
  const UserAvatar({super.key, required this.url, this.size = 120});

  final String url;
  final double size;

  Widget _icon() {
    return Center(
      child: Icon(Icons.person, size: size * 0.5, color: _green),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: _lightGreen,
        shape: BoxShape.circle,
        border: Border.all(color: _green, width: 1.5),
      ),
      child: url.isEmpty
          ? _icon()
          : Image.network(
              url,
              fit: BoxFit.cover,
              // On Chrome, fall back to a normal <img> so the picture is not
              // blocked by cross-origin rules.
              webHtmlElementStrategy: WebHtmlElementStrategy.prefer,
              loadingBuilder: (BuildContext context, Widget child,
                  ImageChunkEvent? progress) {
                if (progress == null) {
                  return child;
                }
                return const Center(
                  child: SizedBox(
                    width: 28,
                    height: 28,
                    child: CircularProgressIndicator(
                      strokeWidth: 3,
                      color: _green,
                    ),
                  ),
                );
              },
              errorBuilder: (BuildContext context, Object error,
                  StackTrace? stackTrace) {
                return _icon();
              },
            ),
    );
  }
}