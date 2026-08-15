import 'package:flutter/material.dart';

import 'theme.dart';

class FuelChangeDetailsScreen extends StatelessWidget {
  const FuelChangeDetailsScreen({super.key});

  static const _imageUrl =
      'https://fwtngjyirchhhysukjxi.supabase.co/storage/v1/object/public/project-images/b5db941d-0a0a-4c16-bcbe-d8fdabd65f07/cad71adc-8f8d-49f7-9e21-d046ca0ac9ad.png';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final heading = theme.textTheme.headlineSmall?.copyWith(
      fontFamily: 'Manrope',
      fontWeight: FontWeight.w800,
      color: colors.onSurface,
    );
    final body = theme.textTheme.bodyMedium?.copyWith(
      fontFamily: 'DM Sans',
      color: colors.onSurface,
    );

    return Scaffold(
      backgroundColor: colors.surface,
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: _HeroSection(
                  imageUrl: _imageUrl,
                  colors: colors,
                  theme: theme,
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 150),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    Transform.translate(
                      offset: const Offset(0, -16),
                      child: _EstimateCard(colors: colors, theme: theme),
                    ),
                    _SectionHeading(
                      title: 'İstanbul’a etkisi',
                      subtitle: 'Motorin litre fiyatı için tahmini görünüm',
                      headingStyle: heading,
                      bodyStyle: body,
                    ),
                    const SizedBox(height: 12),
                    _PriceImpactCard(colors: colors, theme: theme),
                    const SizedBox(height: 24),
                    _ProgressCard(colors: colors, theme: theme),
                    const SizedBox(height: 20),
                    _Disclaimer(colors: colors, theme: theme),
                  ]),
                ),
              ),
            ],
          ),
          _BottomAction(colors: colors, theme: theme),
        ],
      ),
    );
  }
}

class _HeroSection extends StatelessWidget {
  const _HeroSection({
    required this.imageUrl,
    required this.colors,
    required this.theme,
  });

  final String imageUrl;
  final ColorScheme colors;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 318,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.network(
            imageUrl,
            fit: BoxFit.cover,
            loadingBuilder: (context, child, progress) {
              if (progress == null) return child;
              return ColoredBox(
                color: colors.surfaceContainerHighest,
                child: Center(
                  child: CircularProgressIndicator(
                    color: colors.primary,
                    strokeWidth: 2,
                  ),
                ),
              );
            },
            errorBuilder: (context, error, stackTrace) => ColoredBox(
              color: colors.surfaceContainerHighest,
              child: Icon(
                Icons.image_not_supported_outlined,
                color: colors.onSurfaceVariant,
                size: 40,
              ),
            ),
          ),
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  colors.onSurface.withValues(alpha: .65),
                  colors.onSurface.withValues(alpha: .15),
                  colors.onSurface.withValues(alpha: .75),
                ],
              ),
            ),
          ),
          Positioned(
            top: 48,
            left: 20,
            child: Material(
              color: colors.surface.withValues(alpha: .88),
              shape: const CircleBorder(),
              elevation: 2,
              child: InkWell(
                customBorder: const CircleBorder(),
                onTap: () => Navigator.of(context).maybePop(),
                child: const SizedBox(
                  width: 44,
                  height: 44,
                  child: Icon(Icons.arrow_back_rounded),
                ),
              ),
            ),
          ),
          Positioned(
            left: 20,
            right: 20,
            bottom: 24,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: colors.secondary,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.local_shipping_outlined,
                          size: 16,
                          color: colors.onSecondary,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Motorin · İstanbul',
                          style: theme.textTheme.labelSmall?.copyWith(
                            fontFamily: 'DM Sans',
                            fontWeight: FontWeight.w800,
                            color: colors.onSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Motorinde indirim bekleniyor',
                  style: theme.textTheme.displaySmall?.copyWith(
                    fontFamily: 'Manrope',
                    fontSize: 30,
                    height: 1.08,
                    fontWeight: FontWeight.w800,
                    color: colors.onPrimary,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '16 Ağustos Cumartesi için güncel beklenti',
                  style: theme.textTheme.bodySmall?.copyWith(
                    fontFamily: 'DM Sans',
                    fontWeight: FontWeight.w600,
                    color: colors.onPrimary.withValues(alpha: .8),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _EstimateCard extends StatelessWidget {
  const _EstimateCard({required this.colors, required this.theme});

  final ColorScheme colors;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return _CardShell(
      colors: colors,
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _IconCircle(
                icon: Icons.arrow_downward_rounded,
                background: colors.secondary,
                foreground: colors.primary,
                size: 56,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _Label('Tahmini değişim', colors, theme),
                    const SizedBox(height: 4),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Text(
                          '−0,78',
                          style: _headingValue(theme, colors.primary, 32),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'TL/L',
                          style: _headingValue(theme, colors.primary, 16),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    _MutedText('İndirim yönünde beklenti', colors, theme),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: colors.secondaryContainer,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.nightlight_round, color: colors.onSecondaryContainer),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '16 Ağustos Cumartesi',
                        style: theme.textTheme.bodySmall?.copyWith(
                          fontFamily: 'DM Sans',
                          fontWeight: FontWeight.w800,
                          color: colors.onSecondaryContainer,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Gece yarısından itibaren geçerli olması bekleniyor.',
                        style: theme.textTheme.labelSmall?.copyWith(
                          fontFamily: 'DM Sans',
                          height: 1.65,
                          fontWeight: FontWeight.w600,
                          color: colors.onSecondaryContainer.withValues(alpha: .75),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PriceImpactCard extends StatelessWidget {
  const _PriceImpactCard({required this.colors, required this.theme});

  final ColorScheme colors;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return _CardShell(
      colors: colors,
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _Price(
                  label: 'MEVCUT ORTALAMA',
                  value: '55,86',
                  colors: colors,
                  theme: theme,
                ),
              ),
              Icon(Icons.arrow_forward_rounded, color: colors.onSurfaceVariant),
              Expanded(
                child: _Price(
                  label: 'TAHMİNİ YENİ',
                  value: '55,08',
                  colors: colors,
                  theme: theme,
                  alignEnd: true,
                  highlighted: true,
                ),
              ),
            ],
          ),
          Divider(height: 28, color: colors.outlineVariant),
          Row(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(99),
                  child: LinearProgressIndicator(
                    value: .72,
                    minHeight: 8,
                    backgroundColor: colors.surfaceContainerHighest,
                    color: colors.primary,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              _Pill('−0,78 TL/L', colors),
            ],
          ),
        ],
      ),
    );
  }
}

class _ProgressCard extends StatelessWidget {
  const _ProgressCard({required this.colors, required this.theme});

  final ColorScheme colors;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return _CardShell(
      colors: colors,
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Süreç nasıl ilerliyor?',
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontFamily: 'Manrope',
                        fontWeight: FontWeight.w800,
                        color: colors.onSurface,
                      ),
                    ),
                    const SizedBox(height: 4),
                    _MutedText('Beklentinin mevcut durumu', colors, theme),
                  ],
                ),
              ),
              _IconCircle(
                icon: Icons.multiline_chart_rounded,
                background: colors.tertiaryContainer,
                foreground: colors.onTertiaryContainer,
                size: 36,
              ),
            ],
          ),
          const SizedBox(height: 20),
          _TimelineItem(
            title: 'Beklenti paylaşıldı',
            description: 'Motorin için indirim beklentisi oluştu.',
            icon: Icons.check_rounded,
            background: colors.primary,
            foreground: colors.onPrimary,
            connectorColor: colors.outlineVariant,
            isLast: false,
            colors: colors,
            theme: theme,
          ),
          _TimelineItem(
            title: 'Piyasa takibi sürüyor',
            description: 'Fiyat hareketleri ve güncel veriler izleniyor.',
            icon: Icons.sync_rounded,
            background: colors.tertiaryContainer,
            foreground: colors.onTertiaryContainer,
            connectorColor: colors.outlineVariant,
            isLast: false,
            colors: colors,
            theme: theme,
          ),
          _TimelineItem(
            title: 'Kesinleşince bildirim gönderilecek',
            description: 'Değişiklik netleştiğinde seni haberdar edeceğiz.',
            icon: Icons.notifications_none_rounded,
            background: colors.surfaceContainerHighest,
            foreground: colors.onSurfaceVariant,
            isLast: true,
            colors: colors,
            theme: theme,
          ),
        ],
      ),
    );
  }
}

class _TimelineItem extends StatelessWidget {
  const _TimelineItem({
    required this.title,
    required this.description,
    required this.icon,
    required this.background,
    required this.foreground,
    required this.isLast,
    required this.colors,
    required this.theme,
    this.connectorColor,
  });

  final String title;
  final String description;
  final IconData icon;
  final Color background;
  final Color foreground;
  final bool isLast;
  final ColorScheme colors;
  final ThemeData theme;
  final Color? connectorColor;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 20,
            child: Column(
              children: [
                CircleAvatar(
                  radius: 10,
                  backgroundColor: background,
                  child: Icon(icon, size: 13, color: foreground),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 2,
                      color: connectorColor,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 20, top: 1),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontFamily: 'DM Sans',
                      fontWeight: FontWeight.w800,
                      color: colors.onSurface,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: theme.textTheme.bodySmall?.copyWith(
                      fontFamily: 'DM Sans',
                      height: 1.65,
                      fontWeight: FontWeight.w500,
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BottomAction extends StatelessWidget {
  const _BottomAction({required this.colors, required this.theme});

  final ColorScheme colors;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 0,
      right: 0,
      bottom: 0,
      child: SafeArea(
        top: false,
        child: Container(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          decoration: BoxDecoration(
            color: colors.surface.withValues(alpha: .95),
            border: Border(top: BorderSide(color: colors.outlineVariant)),
            boxShadow: [
              BoxShadow(
                color: colors.shadow.withValues(alpha: .08),
                blurRadius: 24,
                offset: const Offset(0, -8),
              ),
            ],
          ),
          child: Column(
            children: [
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.notifications_active_outlined),
                  label: const Text('Bu değişiklik için uyarı al'),
                  style: FilledButton.styleFrom(
                    backgroundColor: colors.primary,
                    foregroundColor: colors.onPrimary,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    textStyle: theme.textTheme.bodyLarge?.copyWith(
                      fontFamily: 'DM Sans',
                      fontWeight: FontWeight.w800,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Motorin · İstanbul · İndirim olduğunda',
                style: theme.textTheme.labelSmall?.copyWith(
                  fontFamily: 'DM Sans',
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Disclaimer extends StatelessWidget {
  const _Disclaimer({required this.colors, required this.theme});

  final ColorScheme colors;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(Icons.info_outline_rounded, size: 19, color: colors.onSurfaceVariant),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            'Bu değer bir piyasa tahminidir. İstasyon, ilçe ve dağıtıcıya göre gerçek fiyat farklılık gösterebilir.',
            style: theme.textTheme.bodySmall?.copyWith(
              fontFamily: 'DM Sans',
              height: 1.65,
              fontWeight: FontWeight.w500,
              color: colors.onSurfaceVariant,
            ),
          ),
        ),
      ],
    );
  }
}

class _SectionHeading extends StatelessWidget {
  const _SectionHeading({
    required this.title,
    required this.subtitle,
    required this.headingStyle,
    required this.bodyStyle,
  });

  final String title;
  final String subtitle;
  final TextStyle? headingStyle;
  final TextStyle? bodyStyle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: headingStyle),
        const SizedBox(height: 4),
        Text(
          subtitle,
          style: bodyStyle?.copyWith(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

class _Price extends StatelessWidget {
  const _Price({
    required this.label,
    required this.value,
    required this.colors,
    required this.theme,
    this.alignEnd = false,
    this.highlighted = false,
  });

  final String label;
  final String value;
  final ColorScheme colors;
  final ThemeData theme;
  final bool alignEnd;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    final color = highlighted ? colors.primary : colors.onSurface;
    return Column(
      crossAxisAlignment:
          alignEnd ? CrossAxisAlignment.end : CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: theme.textTheme.labelSmall?.copyWith(
            fontFamily: 'DM Sans',
            fontWeight: FontWeight.w700,
            letterSpacing: .7,
            color: colors.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 8),
        Text.rich(
          TextSpan(
            text: value,
            style: _headingValue(theme, color, 26),
            children: [
              TextSpan(
                text: ' TL/L',
                style: theme.textTheme.bodySmall?.copyWith(
                  fontFamily: 'Manrope',
                  fontWeight: FontWeight.w700,
                  color: color.withValues(alpha: .7),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _CardShell extends StatelessWidget {
  const _CardShell({
    required this.child,
    required this.colors,
    this.padding = const EdgeInsets.all(20),
  });

  final Widget child;
  final ColorScheme colors;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colors.outlineVariant),
        boxShadow: [
          BoxShadow(
            color: colors.shadow.withValues(alpha: .04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: child,
    );
  }
}

class _IconCircle extends StatelessWidget {
  const _IconCircle({
    required this.icon,
    required this.background,
    required this.foreground,
    required this.size,
  });

  final IconData icon;
  final Color background;
  final Color foreground;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: background,
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: foreground, size: size * .52),
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill(this.text, this.colors);

  final String text;
  final ColorScheme colors;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.secondary,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        child: Text(
          text,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                fontFamily: 'DM Sans',
                fontWeight: FontWeight.w800,
                color: colors.onSecondary,
              ),
        ),
      ),
    );
  }
}

Widget _Label(String text, ColorScheme colors, ThemeData theme) {
  return Text(
    text,
    style: theme.textTheme.bodySmall?.copyWith(
      fontFamily: 'DM Sans',
      fontWeight: FontWeight.w700,
      color: colors.onSurfaceVariant,
    ),
  );
}

Widget _MutedText(String text, ColorScheme colors, ThemeData theme) {
  return Text(
    text,
    style: theme.textTheme.bodySmall?.copyWith(
      fontFamily: 'DM Sans',
      fontWeight: FontWeight.w600,
      color: colors.onSurfaceVariant,
    ),
  );
}

TextStyle _headingValue(ThemeData theme, Color color, double size) {
  return theme.textTheme.headlineSmall!.copyWith(
    fontFamily: 'Manrope',
    fontSize: size,
    height: 1,
    fontWeight: FontWeight.w800,
    color: color,
  );
}