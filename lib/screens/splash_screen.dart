import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key, required this.child});

  final Widget child;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  bool _finished = false;

  void _openCatalog() {
    if (_finished) return;
    setState(() => _finished = true);
  }

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    return AnimatedSwitcher(
      duration: reduceMotion
          ? Duration.zero
          : const Duration(milliseconds: 400),
      child: _finished
          ? widget.child
          : Scaffold(
              key: const ValueKey('splash'),
              body: DecoratedBox(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFFFF913D), Color(0xFFED4B32)],
                  ),
                ),
                child: Stack(
                  children: [
                    Positioned(top: -110, right: -100, child: _circle(320)),
                    Positioned(bottom: -180, left: -120, child: _circle(400)),
                    SafeArea(
                      child: LayoutBuilder(
                        builder: (context, constraints) => SingleChildScrollView(
                          child: Center(
                            child: ConstrainedBox(
                              constraints: BoxConstraints(
                                minHeight: constraints.maxHeight,
                                maxWidth: 440,
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(28),
                                child: Column(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    const Text(
                                      'PILIHAN KECIL, CERITA BESAR',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 11,
                                        fontWeight: FontWeight.w700,
                                        letterSpacing: 2,
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 40,
                                      ),
                                      child: TweenAnimationBuilder<double>(
                                        tween: Tween(begin: 0, end: 1),
                                        duration: reduceMotion
                                            ? Duration.zero
                                            : const Duration(milliseconds: 700),
                                        curve: Curves.easeOutCubic,
                                        builder: (context, value, child) =>
                                            Opacity(
                                              opacity: value,
                                              child: Transform.translate(
                                                offset: Offset(
                                                  0,
                                                  24 * (1 - value),
                                                ),
                                                child: child,
                                              ),
                                            ),
                                        child: Column(
                                          children: [
                                            Container(
                                              padding: const EdgeInsets.all(30),
                                              decoration: BoxDecoration(
                                                color: const Color(0xFFFFF6EB),
                                                borderRadius:
                                                    BorderRadius.circular(40),
                                                boxShadow: const [
                                                  BoxShadow(
                                                    color: Color(0x26000000),
                                                    blurRadius: 40,
                                                    offset: Offset(0, 16),
                                                  ),
                                                ],
                                              ),
                                              child: const Icon(
                                                Icons.shopping_bag_outlined,
                                                size: 80,
                                                color: Color(0xFFED4B32),
                                              ),
                                            ),
                                            const SizedBox(height: 28),
                                            const Text(
                                              'KatalogKu',
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 42,
                                                fontWeight: FontWeight.w900,
                                                letterSpacing: -1.5,
                                              ),
                                            ),
                                            const SizedBox(height: 12),
                                            const Text(
                                              'Temukan yang kamu suka.\nSimpan yang paling istimewa.',
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 16,
                                                height: 1.6,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    Column(
                                      children: [
                                        SizedBox(
                                          width: double.infinity,
                                          child: FilledButton(
                                            style: FilledButton.styleFrom(
                                              backgroundColor: Colors.white,
                                              foregroundColor: const Color(
                                                0xFFB52E19,
                                              ),
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 24,
                                                    vertical: 18,
                                                  ),
                                            ),
                                            onPressed: _openCatalog,
                                            child: const Text(
                                              'Mulai jelajah  →',
                                            ),
                                          ),
                                        ),
                                        const SizedBox(height: 16),
                                        const Text(
                                          'Inspirasi belanja, dalam satu tempat.',
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }

  Widget _circle(double size) => Container(
    width: size,
    height: size,
    decoration: const BoxDecoration(
      shape: BoxShape.circle,
      color: Color(0x12FFFFFF),
    ),
  );
}
