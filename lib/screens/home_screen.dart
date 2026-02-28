import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:visibility_detector/visibility_detector.dart';

import '../models/portfolio_model.dart';
import '../services/portfolio_service.dart';
import '../utils/constants.dart';
import '../widgets/header_section.dart';
import '../widgets/skills_section.dart';
import '../widgets/projects_section.dart';
import '../widgets/contact_section.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Future<Portfolio> _portfolioFuture;
  final ScrollController _scrollController = ScrollController();

  /// Keys for each section — used for scroll-to and spy.
  final Map<String, GlobalKey> _sectionKeys = {
    for (final id in SectionId.all) id: GlobalKey(),
  };

  String _activeSection = SectionId.about;
  bool _showBackToTop = false;

  @override
  void initState() {
    super.initState();
    _portfolioFuture = PortfolioService.loadPortfolio();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    final show = _scrollController.offset > 300;
    if (show != _showBackToTop) {
      setState(() => _showBackToTop = show);
    }
  }

  void _onSectionVisible(String sectionId) {
    if (_activeSection != sectionId) {
      setState(() => _activeSection = sectionId);
    }
  }

  void _scrollToSection(String sectionId) {
    final key = _sectionKeys[sectionId];
    if (key?.currentContext != null) {
      Scrollable.ensureVisible(
        key!.currentContext!,
        duration: AppDurations.slow,
        curve: AppCurves.scroll,
      );
    }
  }

  void _scrollToTop() {
    _scrollController.animateTo(
      0,
      duration: AppDurations.slow,
      curve: AppCurves.scroll,
    );
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      body: FutureBuilder<Portfolio>(
        future: _portfolioFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return _ErrorView(
              error: '${snapshot.error}',
              onRetry: () {
                setState(() {
                  _portfolioFuture = PortfolioService.loadPortfolio();
                });
              },
            );
          }

          final portfolio = snapshot.data!;

          return Stack(
            children: [
              CustomScrollView(
                controller: _scrollController,
                physics: const BouncingScrollPhysics(
                  parent: AlwaysScrollableScrollPhysics(),
                ),
                slivers: [
                  // ── Sliver App Bar ──────────────────────────────────
                  SliverAppBar(
                    expandedHeight: 340,
                    pinned: true,
                    stretch: true,
                    backgroundColor: cs.primary,
                    flexibleSpace: FlexibleSpaceBar(
                      stretchModes: const [
                        StretchMode.zoomBackground,
                        StretchMode.blurBackground,
                      ],
                      background: _VisibilitySection(
                        sectionId: SectionId.about,
                        sectionKey: _sectionKeys[SectionId.about]!,
                        onVisible: _onSectionVisible,
                        child: HeaderSection(
                          info: portfolio.personalInfo,
                        ),
                      ),
                    ),
                  ),

                  // ── Section Navigation Bar ─────────────────────────
                  SliverPersistentHeader(
                    pinned: true,
                    delegate: _SectionNavDelegate(
                      activeSection: _activeSection,
                      onTap: _scrollToSection,
                      colorScheme: cs,
                    ),
                  ),

                  // ── Skills ─────────────────────────────────────────
                  SliverToBoxAdapter(
                    child: _VisibilitySection(
                      sectionId: SectionId.skills,
                      sectionKey: _sectionKeys[SectionId.skills]!,
                      onVisible: _onSectionVisible,
                      child: SkillsSection(skills: portfolio.skills),
                    ),
                  ),

                  // ── Projects ───────────────────────────────────────
                  SliverToBoxAdapter(
                    child: _VisibilitySection(
                      sectionId: SectionId.projects,
                      sectionKey: _sectionKeys[SectionId.projects]!,
                      onVisible: _onSectionVisible,
                      child: ProjectsSection(projects: portfolio.projects),
                    ),
                  ),

                  // ── Contact ────────────────────────────────────────
                  SliverToBoxAdapter(
                    child: _VisibilitySection(
                      sectionId: SectionId.contact,
                      sectionKey: _sectionKeys[SectionId.contact]!,
                      onVisible: _onSectionVisible,
                      child: ContactSection(info: portfolio.personalInfo),
                    ),
                  ),

                  // Bottom padding
                  const SliverToBoxAdapter(
                    child: SizedBox(height: AppSpacing.section),
                  ),
                ],
              ),

              // ── Floating Back-to-top ──────────────────────────────
              Positioned(
                right: AppSpacing.lg,
                bottom: AppSpacing.xxl,
                child: AnimatedScale(
                  scale: _showBackToTop ? 1.0 : 0.0,
                  duration: AppDurations.fast,
                  child: FloatingActionButton.small(
                    heroTag: 'backToTop',
                    onPressed: _scrollToTop,
                    backgroundColor: cs.primaryContainer,
                    child: Icon(Icons.arrow_upward_rounded,
                        color: cs.onPrimaryContainer),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
// Visibility wrapper — reports which section is in the viewport for scrollspy
// ═══════════════════════════════════════════════════════════════════════════════
class _VisibilitySection extends StatelessWidget {
  const _VisibilitySection({
    required this.sectionId,
    required this.sectionKey,
    required this.onVisible,
    required this.child,
  });

  final String sectionId;
  final GlobalKey sectionKey;
  final ValueChanged<String> onVisible;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: Key('section_$sectionId'),
      onVisibilityChanged: (info) {
        if (info.visibleFraction > 0.3) {
          onVisible(sectionId);
        }
      },
      child: Container(key: sectionKey, child: child),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
// Section navigation persistent header
// ═══════════════════════════════════════════════════════════════════════════════
class _SectionNavDelegate extends SliverPersistentHeaderDelegate {
  _SectionNavDelegate({
    required this.activeSection,
    required this.onTap,
    required this.colorScheme,
  });

  final String activeSection;
  final ValueChanged<String> onTap;
  final ColorScheme colorScheme;

  static const double _height = 56;

  @override
  double get minExtent => _height;

  @override
  double get maxExtent => _height;

  @override
  bool shouldRebuild(covariant _SectionNavDelegate old) =>
      old.activeSection != activeSection;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlaps) {
    return ClipRRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          height: _height,
          color: colorScheme.surface.withValues(alpha: 0.85),
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
          child: Center(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: SectionId.all.map((id) {
                  final isActive = id == activeSection;
                  return Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.xs),
                    child: FilterChip(
                      selected: isActive,
                      showCheckmark: false,
                      avatar: Icon(
                        SectionId.icon(id),
                        size: 16,
                        color: isActive
                            ? colorScheme.onPrimary
                            : colorScheme.onSurfaceVariant,
                      ),
                      label: Text(SectionId.label(id)),
                      labelStyle: TextStyle(
                        fontWeight:
                            isActive ? FontWeight.w700 : FontWeight.w500,
                        color: isActive
                            ? colorScheme.onPrimary
                            : colorScheme.onSurfaceVariant,
                      ),
                      selectedColor: colorScheme.primary,
                      backgroundColor: colorScheme.surfaceContainerHighest
                          .withValues(alpha: 0.5),
                      side: BorderSide.none,
                      onSelected: (_) => onTap(id),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
// Error state with retry
// ═══════════════════════════════════════════════════════════════════════════════
class _ErrorView extends StatelessWidget {
  const _ErrorView({required this.error, required this.onRetry});

  final String error;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xxl),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 64, color: Colors.red),
            const SizedBox(height: AppSpacing.lg),
            Text(
              'Failed to load portfolio data',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              error,
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey.shade600),
            ),
            const SizedBox(height: AppSpacing.xxl),
            ElevatedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
}
