import 'package:flutter/material.dart';

const Color _green = Color(0xFF246B45);

/// Dialog content: green header, image, scrollable text, CLOSE button.
class SampleModal extends StatelessWidget {
  const SampleModal({super.key});

  static const String _longText =
      'Long text in a scrollable area.\n'
      'The body continues beyond the visible section so users can scroll.\n'
      'Keep the close action below it.\n\n'
      'This dialog is a reusable widget kept in its own Dart file. It shows '
      'the supplied image at the top, a long block of text in the middle, and '
      'a CLOSE button underneath.\n\n'
      'Because the text is longer than the space available, it sits inside a '
      'SingleChildScrollView. The image and the CLOSE button stay visible '
      'while only the text scrolls, so the dialog never overflows the '
      'screen.\n\n'
      'The showDialog function pushes a modal route on top of the current '
      'screen. A modal blocks interaction with the content behind it until it '
      'is dismissed. Calling Navigator.pop closes the dialog and returns to '
      'the screen underneath.\n\n'
      'Keep scrolling to confirm that this last paragraph can be read '
      'without any overflow. When you are finished, press CLOSE.';

  @override
  Widget build(BuildContext context) {
    final double screenHeight = MediaQuery.of(context).size.height;
    final double dialogHeight =
        screenHeight * 0.75 > 460 ? 460 : screenHeight * 0.75;

    return Dialog(
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.transparent,
      clipBehavior: Clip.antiAlias,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: const BorderSide(color: Color(0xFFB7C7BD)),
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 380),
        child: SizedBox(
          height: dialogHeight,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Container(
                color: _green,
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                child: const Text(
                  'SampleModal',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.asset(
                          'assets/images/sample_modal_image.png',
                          height: 90,
                          fit: BoxFit.cover,
                          errorBuilder: (BuildContext context, Object error,
                              StackTrace? stackTrace) {
                            return const SizedBox(
                              height: 90,
                              child: Center(
                                child: Icon(Icons.broken_image, size: 40),
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 14),
                      const Expanded(
                        child: SingleChildScrollView(
                          child: Text(
                            _longText,
                            style: TextStyle(fontSize: 12, height: 1.5),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        height: 44,
                        child: ElevatedButton(
                          onPressed: () => Navigator.of(context).pop(),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: _green,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            textStyle: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          child: const Text('CLOSE'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}