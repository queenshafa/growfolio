import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';

class SlideToNextButton extends StatefulWidget {
  final String label;
  final VoidCallback onCompleted;

  const SlideToNextButton({
    super.key,
    required this.onCompleted,
    this.label = 'Lanjut',
  });

  @override
  State<SlideToNextButton> createState() => _SlideToNextButtonState();
}

class _SlideToNextButtonState extends State<SlideToNextButton>
    with TickerProviderStateMixin {
  static const double _height = 56;
  static const double _thumbWidth = 128;

  late final AnimationController _hint = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1100),
  )..repeat();

  late final AnimationController _slide = AnimationController.unbounded(
    vsync: this,
  );

  double _maxDrag = 0;
  bool _busy = false;

  @override
  void dispose() {
    _hint.dispose();
    _slide.dispose();
    super.dispose();
  }

  void _onDragUpdate(DragUpdateDetails d) {
    if (_busy) return;
    _slide.value = (_slide.value + d.delta.dx).clamp(0.0, _maxDrag);
  }

  Future<void> _onDragEnd(DragEndDetails d) async {
    if (_busy) return;
    if (_slide.value >= _maxDrag * 0.7) {
      await _complete();
    } else {
      _springBack();
    }
  }

  void _springBack() {
    _slide.animateTo(
      0,
      duration: const Duration(milliseconds: 450),
      curve: Curves.elasticOut,
    );
  }

  Future<void> _complete() async {
    _busy = true;
    await _slide.animateTo(
      _maxDrag,
      duration: const Duration(milliseconds: 180),
      curve: Curves.easeOut,
    );
    widget.onCompleted();
    await Future.delayed(const Duration(milliseconds: 250));
    if (!mounted) return;
    await _slide.animateTo(
      0,
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeOutCubic,
    );
    _busy = false;
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final trackColor = isDark ? AppColors.darkCardAlt : AppColors.lightSoftBlue;

    return LayoutBuilder(
      builder: (context, constraints) {
        _maxDrag = constraints.maxWidth - _thumbWidth;

        return Container(
          height: _height,
          decoration: BoxDecoration(
            color: trackColor,
            borderRadius: BorderRadius.circular(_height),
          ),
          child: Stack(
            children: [
              // Gradasi mengikuti posisi thumb
              AnimatedBuilder(
                animation: _slide,
                builder: (_, __) => Positioned.fill(
                  child: FractionallySizedBox(
                    alignment: Alignment.centerLeft,
                    widthFactor:
                        ((_slide.value + _thumbWidth) / constraints.maxWidth)
                            .clamp(0.0, 1.0),
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(_height),
                        gradient: LinearGradient(
                          colors: [
                            AppColors.primary.withValues(alpha: 0.35),
                            AppColors.primary.withValues(alpha: 0.10),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              // Panah petunjuk di sisi kanan track
              Positioned.fill(
                child: Align(
                  alignment: Alignment.centerRight,
                  child: Padding(
                    padding: const EdgeInsets.only(right: 22),
                    child: _Chevrons(
                      animation: _hint,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ),
              // Thumb
              AnimatedBuilder(
                animation: _slide,
                builder: (_, child) => Positioned(
                  left: _slide.value,
                  top: 0,
                  bottom: 0,
                  child: child!,
                ),
                child: GestureDetector(
                  onHorizontalDragUpdate: _onDragUpdate,
                  onHorizontalDragEnd: _onDragEnd,
                  onTap: () {
                    if (!_busy) _complete();
                  },
                  child: Container(
                    width: _thumbWidth,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(_height),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primary.withValues(alpha: 0.45),
                          blurRadius: 14,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    alignment: Alignment.center,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          widget.label,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: 15,
                          ),
                        ),
                        const SizedBox(width: 8),
                        _Chevrons(animation: _hint, color: Colors.white),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _Chevrons extends StatelessWidget {
  final Animation<double> animation;
  final Color color;

  const _Chevrons({required this.animation, required this.color});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: (_, __) => Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(3, (i) {
          // Tiap panah menyala bergantian
          final t = (animation.value - i * 0.18) % 1.0;
          final opacity = (1 - (t - 0.3).abs() * 2.2).clamp(0.25, 1.0);
          return Opacity(
            opacity: opacity,
            child: Icon(Icons.chevron_right_rounded, size: 18, color: color),
          );
        }),
      ),
    );
  }
}
