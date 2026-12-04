import 'package:flutter/material.dart';
import 'package:growfolio/features/shell/main_shell.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/theme/app_theme.dart';
import 'widgets/slide_to_next_button.dart';

class _OnboardingData {
  final String asset;
  final Color tint; // warna gradasi area maskot
  final String tag;
  final IconData tagIcon;
  final String title;
  final String desc;

  const _OnboardingData({
    required this.asset,
    required this.tint,
    required this.tag,
    required this.tagIcon,
    required this.title,
    required this.desc,
  });
}

const _pages = [
  _OnboardingData(
    asset: 'assets/images/mascot_yellow.png',
    tint: Color(0xFFFFE9A8),
    tag: 'Catat',
    tagIcon: Icons.edit_note_rounded,
    title: 'Catat Perjalananmu',
    desc:
        'Simpan semua pengalaman, prestasi, dan skill kamu dalam satu tempat.',
  ),
  _OnboardingData(
    asset: 'assets/images/mascot_blue.png',
    tint: Color(0xFFBFD9F5),
    tag: 'Journey',
    tagIcon: Icons.timeline_rounded,
    title: 'Lihat Perkembanganmu',
    desc: 'Pantau journey-mu dan lihat seberapa jauh kamu sudah tumbuh.',
  ),
  _OnboardingData(
    asset: 'assets/images/mascot_pink.png',
    tint: Color(0xFFFFC7E3),
    tag: 'Portofolio',
    tagIcon: Icons.layers_outlined,
    title: 'Bangun Portofoliomu',
    desc: 'Pilih pengalaman terbaikmu dan jadikan portofolio siap dibagikan.',
  ),
];

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  static const doneKey = 'onboarding_done';

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _controller = PageController();
  int _index = 0;

  bool get _isLast => _index == _pages.length - 1;

  Future<void> _finish() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(OnboardingScreen.doneKey, true);
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 500),
        pageBuilder: (_, __, ___) => const MainShell(),
        transitionsBuilder: (_, anim, __, child) =>
            FadeTransition(opacity: anim, child: child),
      ),
    );
  }

  void _next() {
    _controller.nextPage(
      duration: const Duration(milliseconds: 450),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final titleColor = isDark ? Colors.white : AppColors.primaryText;
    final descColor = isDark ? AppColors.darkMuted : AppColors.lightMuted;

    return Scaffold(
      body: Stack(
        children: [
          PageView.builder(
            controller: _controller,
            itemCount: _pages.length,
            onPageChanged: (i) => setState(() => _index = i),
            itemBuilder: (_, i) => _OnboardingPage(
              data: _pages[i],
              titleColor: titleColor,
              descColor: descColor,
              isDark: isDark,
            ),
          ),
          // Tombol lewati
          SafeArea(
            child: Align(
              alignment: Alignment.topRight,
              child: AnimatedOpacity(
                duration: const Duration(milliseconds: 200),
                opacity: _isLast ? 0 : 1,
                child: TextButton(
                  onPressed: _isLast ? null : _finish,
                  child: Text(
                    'Lewati',
                    style: TextStyle(
                      color: isDark ? Colors.white : AppColors.primaryText,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          ),
          // Indikator + tombol
          Positioned(
            left: 24,
            right: 24,
            bottom: 0,
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(_pages.length, (i) {
                        final active = i == _index;
                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          margin: const EdgeInsets.symmetric(horizontal: 3),
                          width: active ? 22 : 7,
                          height: 7,
                          decoration: BoxDecoration(
                            color: active
                                ? AppColors.primary
                                : AppColors.primary.withValues(alpha: 0.25),
                            borderRadius: BorderRadius.circular(7),
                          ),
                        );
                      }),
                    ),
                    const SizedBox(height: 20),
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 300),
                      switchInCurve: Curves.easeOutCubic,
                      transitionBuilder: (child, anim) => FadeTransition(
                        opacity: anim,
                        child: ScaleTransition(
                          scale: Tween<double>(
                            begin: 0.96,
                            end: 1,
                          ).animate(anim),
                          child: child,
                        ),
                      ),
                      child: _isLast
                          ? SizedBox(
                              key: const ValueKey('start'),
                              width: double.infinity,
                              child: FilledButton(
                                onPressed: _finish,
                                style: FilledButton.styleFrom(
                                  backgroundColor: AppColors.primary,
                                  minimumSize: const Size.fromHeight(56),
                                  shape: const StadiumBorder(),
                                ),
                                child: const Text(
                                  'Mulai',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 15,
                                  ),
                                ),
                              ),
                            )
                          : SlideToNextButton(
                              key: const ValueKey('slide'),
                              onCompleted: _next,
                            ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _OnboardingPage extends StatelessWidget {
  final _OnboardingData data;
  final Color titleColor;
  final Color descColor;
  final bool isDark;

  const _OnboardingPage({
    required this.data,
    required this.titleColor,
    required this.descColor,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    final bg = isDark ? AppColors.darkBg : AppColors.lightBg;

    return Column(
      children: [
        // Area maskot dengan gradasi lembut
        Expanded(
          flex: 11,
          child: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  data.tint.withValues(alpha: isDark ? 0.35 : 1),
                  bg,
                ],
              ),
            ),
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(40, 56, 40, 12),
                child: Image.asset(data.asset, fit: BoxFit.contain),
              ),
            ),
          ),
        ),
        // Teks
        Expanded(
          flex: 10,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(28, 8, 28, 0),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        data.tagIcon,
                        size: 15,
                        color: isDark
                            ? AppColors.primary
                            : AppColors.primaryDark,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        data.tag,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: isDark
                              ? AppColors.primary
                              : AppColors.primaryDark,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  data.title,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 28,
                    height: 1.2,
                    fontWeight: FontWeight.w800,
                    color: titleColor,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  data.desc,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14.5,
                    height: 1.5,
                    color: descColor,
                  ),
                ),
              ],
            ),
          ),
        ),
        // Ruang untuk indikator + tombol (posisinya di Stack)
        const SizedBox(height: 130),
      ],
    );
  }
}
