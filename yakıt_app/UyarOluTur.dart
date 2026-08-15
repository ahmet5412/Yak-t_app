import 'package:flutter/material.dart';

class FuelAlertScreen extends StatefulWidget {
  const FuelAlertScreen({super.key});

  @override
  State<FuelAlertScreen> createState() => _FuelAlertScreenState();
}

class _FuelAlertScreenState extends State<FuelAlertScreen> {
  String _location = 'İstanbul';
  String _fuelType = 'Motorin';
  String _changeDirection = 'İndirim';
  double _threshold = 0.5;
  bool _instantNotifications = true;

  BorderRadius get _radius => BorderRadius.circular(16);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        bottom: false,
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
              sliver: SliverToBoxAdapter(
                child: _Header(colors: colors),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 140),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  _NoticeCard(colors: colors),
                  const SizedBox(height: 16),
                  _SelectionCard(
                    title: 'Nerede takip edelim?',
                    subtitle: 'Fiyat değişikliklerini şehir bazında izle',
                    icon: Icons.location_on_outlined,
                    colors: colors,
                    child: Row(
                      children: [
                        Expanded(
                          child: _ChoiceButton(
                            label: 'İstanbul',
                            selected: _location == 'İstanbul',
                            onPressed: () => setState(() => _location = 'İstanbul'),
                            colors: colors,
                            trailing: _location == 'İstanbul'
                                ? Icons.check
                                : null,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: _ChoiceButton(
                            label: 'Tüm Türkiye',
                            selected: _location == 'Tüm Türkiye',
                            onPressed: () =>
                                setState(() => _location = 'Tüm Türkiye'),
                            colors: colors,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  _SelectionCard(
                    title: 'Yakıt türü',
                    subtitle: 'Hangi fiyatı takip edelim?',
                    icon: Icons.local_gas_station_outlined,
                    colors: colors,
                    child: Row(
                      children: [
                        for (final fuel in ['Benzin', 'Motorin', 'LPG']) ...[
                          Expanded(
                            child: _ChoiceButton(
                              label: fuel,
                              selected: _fuelType == fuel,
                              onPressed: () =>
                                  setState(() => _fuelType = fuel),
                              colors: colors,
                              trailing:
                                  _fuelType == fuel ? Icons.check : null,
                            ),
                          ),
                          if (fuel != 'LPG') const SizedBox(width: 8),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  _SelectionCard(
                    title: 'Ne olduğunda bildirelim?',
                    subtitle: 'Değişim yönünü seç',
                    icon: Icons.swap_vert,
                    colors: colors,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: colors.surfaceContainerHighest,
                        borderRadius: _radius,
                      ),
                      child: Row(
                        children: [
                          for (final direction in [
                            'Zam',
                            'İndirim',
                            'Her ikisi'
                          ])
                            Expanded(
                              child: _SegmentButton(
                                label: direction,
                                selected: _changeDirection == direction,
                                onPressed: () => setState(
                                  () => _changeDirection = direction,
                                ),
                                colors: colors,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  _SelectionCard(
                    title: 'Değişim eşiği',
                    subtitle: 'Bu tutara ulaştığında haber ver',
                    icon: Icons.trending_down,
                    colors: colors,
                    trailing: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: colors.tertiaryContainer,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        'TL/L',
                        style: theme.textTheme.labelSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                          color: colors.onTertiaryContainer,
                        ),
                      ),
                    ),
                    child: _ThresholdControl(
                      value: _threshold,
                      colors: colors,
                      onDecrease: _threshold > 0.1
                          ? () => setState(
                                () => _threshold =
                                    (_threshold - 0.1).clamp(0.1, 5.0),
                              )
                          : null,
                      onIncrease: () => setState(
                        () => _threshold =
                            (_threshold + 0.1).clamp(0.1, 5.0),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  _DeliveryCard(
                    enabled: _instantNotifications,
                    colors: colors,
                    onToggle: (value) =>
                        setState(() => _instantNotifications = value),
                  ),
                  const SizedBox(height: 16),
                  _PrivacyNote(colors: colors),
                ]),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _SaveBar(colors: colors),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.colors});

  final ColorScheme colors;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _RoundButton(
              icon: Icons.arrow_back,
              colors: colors,
              onPressed: () => Navigator.maybePop(context),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: colors.secondaryContainer,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                'Yeni bildirim',
                style: theme.textTheme.labelSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: colors.onSecondaryContainer,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 28),
        Text(
          'Kişisel uyarın',
          style: theme.textTheme.labelLarge?.copyWith(
            color: colors.primary,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Sana haber verelim',
          style: theme.textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.w800,
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: 10),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 340),
          child: Text(
            'Akaryakıt fiyatındaki değişiklikleri senin için takip edelim.',
            style: theme.textTheme.bodyMedium?.copyWith(
              height: 1.6,
              color: colors.onSurfaceVariant,
            ),
          ),
        ),
      ],
    );
  }
}

class _NoticeCard extends StatelessWidget {
  const _NoticeCard({required this.colors});

  final ColorScheme colors;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return _CardShell(
      colors: colors,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _IconCircle(
            icon: Icons.chat_bubble_outline,
            background: colors.tertiary,
            foreground: colors.onTertiary,
            size: 44,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "İstanbul'da motorin 0,50 TL/L veya daha fazla indiğinde bildirim alacaksın.",
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    height: 1.55,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Seçimlerini aşağıdan istediğin zaman değiştirebilirsin.',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: colors.onSurfaceVariant,
                    fontWeight: FontWeight.w600,
                    height: 1.5,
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

class _SelectionCard extends StatelessWidget {
  const _SelectionCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.colors,
    required this.child,
    this.trailing,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final ColorScheme colors;
  final Widget child;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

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
                      title,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: colors.onSurfaceVariant,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              trailing ?? Icon(icon, color: colors.primary, size: 23),
            ],
          ),
          const SizedBox(height: 16),
          child,
        ],
      ),
    );
  }
}

class _DeliveryCard extends StatelessWidget {
  const _DeliveryCard({
    required this.enabled,
    required this.colors,
    required this.onToggle,
  });

  final bool enabled;
  final ColorScheme colors;
  final ValueChanged<bool> onToggle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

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
                      'Bildirim teslimi',
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Uyarılarını nasıl alacaksın?',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: colors.onSurfaceVariant,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.notifications_none, color: colors.primary, size: 23),
            ],
          ),
          const SizedBox(height: 16),
          _DeliveryOption(
            icon: Icons.smartphone,
            title: 'Anlık bildirim',
            subtitle: 'Fiyat değişince telefonuna gelsin',
            background: colors.secondaryContainer,
            foreground: colors.primary,
            trailing: Switch(
              value: enabled,
              onChanged: onToggle,
              activeColor: colors.onPrimary,
              activeTrackColor: colors.primary,
            ),
            colors: colors,
          ),
          Divider(height: 28, color: colors.outlineVariant),
          _DeliveryOption(
            icon: Icons.nights_stay_outlined,
            title: 'Sessiz saatler',
            subtitle: 'Bu saatlerde bildirim gönderme',
            background: colors.surfaceContainerHighest,
            foreground: colors.onSurfaceVariant,
            trailing: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
              decoration: BoxDecoration(
                color: colors.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Row(
                children: [
                  Text(
                    '23:00–07:00',
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: colors.onSurfaceVariant,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(width: 5),
                  Icon(
                    Icons.chevron_right,
                    size: 17,
                    color: colors.onSurfaceVariant,
                  ),
                ],
              ),
            ),
            colors: colors,
          ),
        ],
      ),
    );
  }
}

class _DeliveryOption extends StatelessWidget {
  const _DeliveryOption({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.background,
    required this.foreground,
    required this.trailing,
    required this.colors,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Color background;
  final Color foreground;
  final Widget trailing;
  final ColorScheme colors;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: [
        _IconCircle(
          icon: icon,
          background: background,
          foreground: foreground,
          size: 40,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: theme.textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: colors.onSurfaceVariant,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        trailing,
      ],
    );
  }
}

class _ThresholdControl extends StatelessWidget {
  const _ThresholdControl({
    required this.value,
    required this.colors,
    required this.onDecrease,
    required this.onIncrease,
  });

  final double value;
  final ColorScheme colors;
  final VoidCallback? onDecrease;
  final VoidCallback onIncrease;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: colors.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _RoundButton(
            icon: Icons.remove,
            colors: colors,
            foreground: colors.primary,
            onPressed: onDecrease,
          ),
          Column(
            children: [
              Text(
                value.toStringAsFixed(2).replaceAll('.', ','),
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              Text(
                'TL/L ve üzeri',
                style: theme.textTheme.labelSmall?.copyWith(
                  color: colors.onSurfaceVariant,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          _RoundButton(
            icon: Icons.add,
            colors: colors,
            background: colors.primary,
            foreground: colors.onPrimary,
            onPressed: onIncrease,
          ),
        ],
      ),
    );
  }
}

class _ChoiceButton extends StatelessWidget {
  const _ChoiceButton({
    required this.label,
    required this.selected,
    required this.onPressed,
    required this.colors,
    this.trailing,
  });

  final String label;
  final bool selected;
  final VoidCallback onPressed;
  final ColorScheme colors;
  final IconData? trailing;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        alignment: Alignment.centerLeft,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        backgroundColor:
            selected ? colors.secondaryContainer : theme.scaffoldBackgroundColor,
        foregroundColor:
            selected ? colors.onSecondaryContainer : colors.onSurfaceVariant,
        side: BorderSide(
          color: selected ? colors.primary : colors.outlineVariant,
          width: selected ? 2 : 1,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            child: Text(
              label,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodySmall?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          if (trailing != null)
            Icon(trailing, size: 18, color: colors.primary),
        ],
      ),
    );
  }
}

class _SegmentButton extends StatelessWidget {
  const _SegmentButton({
    required this.label,
    required this.selected,
    required this.onPressed,
    required this.colors,
  });

  final String label;
  final bool selected;
  final VoidCallback onPressed;
  final ColorScheme colors;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 11),
        backgroundColor: selected ? colors.primary : Colors.transparent,
        foregroundColor:
            selected ? colors.onPrimary : colors.onSurfaceVariant,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      child: Text(
        label,
        style: theme.textTheme.bodySmall?.copyWith(
          fontWeight: selected ? FontWeight.w800 : FontWeight.w700,
        ),
      ),
    );
  }
}

class _CardShell extends StatelessWidget {
  const _CardShell({required this.colors, required this.child});

  final ColorScheme colors;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colors.outlineVariant),
        boxShadow: [
          BoxShadow(
            color: colors.shadow.withValues(alpha: 0.06),
            blurRadius: 10,
            offset: const Offset(0, 3),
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
    return SizedBox(
      width: size,
      height: size,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: background,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: foreground, size: size * 0.5),
      ),
    );
  }
}

class _RoundButton extends StatelessWidget {
  const _RoundButton({
    required this.icon,
    required this.colors,
    required this.onPressed,
    this.background,
    this.foreground,
  });

  final IconData icon;
  final ColorScheme colors;
  final VoidCallback? onPressed;
  final Color? background;
  final Color? foreground;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: background ?? colors.surface,
      shape: const CircleBorder(),
      elevation: 1,
      child: InkWell(
        onTap: onPressed,
        customBorder: const CircleBorder(),
        child: SizedBox(
          width: 40,
          height: 40,
          child: Icon(
            icon,
            color: foreground ?? colors.onSurface,
            size: 20,
          ),
        ),
      ),
    );
  }
}

class _PrivacyNote extends StatelessWidget {
  const _PrivacyNote({required this.colors});

  final ColorScheme colors;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.verified_user_outlined, color: colors.primary, size: 18),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              'Bildirimlerini yalnızca seçtiğin koşul gerçekleştiğinde göndeririz.',
              style: theme.textTheme.labelSmall?.copyWith(
                color: colors.onSurfaceVariant,
                fontWeight: FontWeight.w600,
                height: 1.65,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SaveBar extends StatelessWidget {
  const _SaveBar({required this.colors});

  final ColorScheme colors;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: colors.surface.withValues(alpha: 0.96),
      elevation: 12,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
          child: SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.notifications_active_outlined),
              label: const Text('Uyarıyı kaydet'),
              style: FilledButton.styleFrom(
                backgroundColor: colors.primary,
                foregroundColor: colors.onPrimary,
                padding: const EdgeInsets.symmetric(vertical: 16),
                textStyle: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}