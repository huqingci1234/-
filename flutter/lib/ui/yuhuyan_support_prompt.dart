import 'package:flutter/material.dart';

/// A dismissible, launch-time support card for the 尤湖沿影视 distribution.
class YuhuyanSupportPrompt extends StatefulWidget {
  final Widget child;

  const YuhuyanSupportPrompt({super.key, required this.child});

  @override
  State<YuhuyanSupportPrompt> createState() => _YuhuyanSupportPromptState();
}

class _YuhuyanSupportPromptState extends State<YuhuyanSupportPrompt> {
  bool _shown = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future<void>.delayed(const Duration(milliseconds: 1800), _showPrompt);
    });
  }

  void _showPrompt() {
    if (!mounted || _shown) return;
    _shown = true;
    showDialog<void>(
      context: context,
      barrierDismissible: true,
      builder: (dialogContext) {
        final width = MediaQuery.sizeOf(dialogContext).width;
        return AlertDialog(
          title: const Text(
            '支持尤湖沿影视',
            textAlign: TextAlign.center,
            style: TextStyle(fontWeight: FontWeight.w800),
          ),
          content: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: width > 700 ? 440 : 360),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    '如果这款播放器给您带来了方便，欢迎扫码支持尤湖沿影视持续维护与更新。每一份支持，都是我们继续完善软件的动力。',
                    textAlign: TextAlign.center,
                    style: TextStyle(height: 1.55),
                  ),
                  const SizedBox(height: 14),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      'assets/branding/reward.png',
                      fit: BoxFit.contain,
                      height: width < 500 ? 220 : 280,
                      errorBuilder: (_, __, ___) => const SizedBox(
                        height: 100,
                        child: Center(child: Text('赞赏码暂时无法显示')),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '感谢您支持尤湖沿影视！',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Theme.of(dialogContext).colorScheme.secondary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
          actionsAlignment: MainAxisAlignment.center,
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('稍后再说'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('我已支持'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
