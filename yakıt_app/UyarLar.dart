import 'package:flutter/material.dart';
import 'theme.dart';

class AlertsScreen extends StatefulWidget {
  const AlertsScreen({super.key});

  @override
  State<AlertsScreen> createState() => _AlertsScreenState();
}

class _AlertsScreenState extends State<AlertsScreen> {
  int _selectedTab = 3;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colors.surface,
      body: Column(
        children: [
          _Header(colors: colors),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
              children: [
                Transform.translate(
                  offset: const Offset(0, -16),
                  child: const _ActiveAlertsCard(),
                ),
                const SizedBox(height: 0),
                _CreateAlertButton(colors: colors),
                const SizedBox(height: 28),
                const _RecentNotificationsCard(),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: _BottomNavigationBar(
        selectedIndex: _selectedTab,
        onSelected: (index) => setState(() => _selectedTab = index),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.colors});

  final ColorScheme colors;

  @override
  Widget build(BuildContext context) {
    final heading = Theme.of(context).textTheme.headlineSmall;

    return Container(
      width: double.infinity,
      color: colors.primary,
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
      child: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Bildirimlerin açık',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: colors.onPrimary.withValues(alpha: .75),
                              fontWeight: FontWeight.w700,
                            ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Bir sonraki değişikliği kaçırma',
                        style: heading?.copyWith(
                          color: colors.onPrimary,
                          fontSize: 29,
                          height: 1.12,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -.5,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Stack(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: colors.onPrimary.withValues(alpha: .15),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.notifications_active_outlined,
                        color: colors.onPrimary,
                        size: 25,
                      ),
                    ),
                    Positioned(
                      top: 2,
                      right: 2,
                      child: Container(
                        width: 13,
                        height: 13,
                        decoration: BoxDecoration(
                          color: colors.tertiary,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: colors.primary,
                            width: 2,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 16),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 310),
              child: Text(
                'Yaklaşan zam ve indirimleri zamanında öğren, depoyu daha doğru zamanda doldur.',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: colors.onPrimary.withValues(alpha: .8),
                      fontWeight: FontWeight.w600,
                      height: 1.45,
                    ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ActiveAlertsCard extends StatelessWidget {
  const _ActiveAlertsCard();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return _SurfaceCard(
      child: Column(
        children: [
          _SectionHeader(
            title: 'Aktif uyarıların',
            subtitle: '3 bildirim kuralı çalışıyor',
            icon: Icons.verified_user_outlined,
            iconBackground: colors.secondaryContainer,
            iconColor: colors.primary,
          ),
          const SizedBox(height: 16),
          const _AlertItem(
            icon: Icons.local_gas_station_outlined,
            title: 'İstanbul · Benzin',
            description: 'Her zam veya indirimde bildir',
            change: '15 Ağustos · +1,24 TL/L',
            changeLabelColor: AlertTone.negative,
            iconTone: AlertTone.warning,
          ),
          const SizedBox(height: 12),
          const _AlertItem(
            icon: Icons.local_shipping_outlined,
            title: 'Motorin · İndirim',
            description: '0,50 TL/L ve üzeri indirimlerde bildir',
            change: '16 Ağustos · −0,78 TL/L',
            changeLabelColor: AlertTone.positive,
            iconTone: AlertTone.positive,
          ),
          const SizedBox(height: 12),
          const _AlertItem(
            icon: Icons.local_fire_department_outlined,
            title: 'LPG · Zam',
            description: '0,30 TL/L ve üzeri artışlarda bildir',
            change: '19 Ağustos · +0,35 TL/L',
            changeLabelColor: AlertTone.warning,
            iconTone: AlertTone.warning,
          ),
        ],
      ),
    );
  }
}

enum AlertTone { positive, negative, warning }

class _AlertItem extends StatelessWidget {
  const _AlertItem({
    required this.icon,
    required this.title,
    required this.description,
    required this.change,
    required this.changeLabelColor,
    required this.iconTone,
  });

  final IconData icon;
  final String title;
  final String description;
  final String change;
  final AlertTone changeLabelColor;
  final AlertTone iconTone;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final tone = _toneColors(colors, changeLabelColor);
    final iconColors = _toneColors(colors, iconTone);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.surface,
        border: Border.all(color: colors.outlineVariant),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: iconColors.background,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(icon, color: iconColors.foreground, size: 22),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                title,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleSmall
                                    ?.copyWith(
                                      fontWeight: FontWeight.w800,
                                    ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                description,
                                style: Theme.of(context)
                                    .textTheme
                                    .labelSmall
                                    ?.copyWith(
                                      color: colors.onSurfaceVariant,
                                      fontWeight: FontWeight.w600,
                                    ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          width: 28,
                          height: 28,
                          decoration: BoxDecoration(
                            color: colors.secondaryContainer,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.notifications_active_outlined,
                            color: colors.primary,
                            size: 15,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: tone.background,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              'Sıradaki değişiklik',
                              style: Theme.of(context)
                                  .textTheme
                                  .labelSmall
                                  ?.copyWith(
                                    color: tone.foreground,
                                    fontWeight: FontWeight.w800,
                                  ),
                            ),
                          ),
                          Text(
                            change,
                            textAlign: TextAlign.end,
                            style: Theme.of(context)
                                .textTheme
                                .labelMedium
                                ?.copyWith(
                                  color: tone.valueColor,
                                  fontWeight: FontWeight.w800,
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
          const SizedBox(height: 12),
          Divider(height: 1, color: colors.outlineVariant),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              _AlertAction(
                icon: Icons.pause_outlined,
                label: 'Duraklat',
                color: colors.onSurfaceVariant,
              ),
              const SizedBox(width: 20),
              _AlertAction(
                icon: Icons.delete_outline,
                label: 'Sil',
                color: colors.error,
              ),
            ],
          ),
        ],
      ),
    );
  }

  _ToneColors _toneColors(ColorScheme colors, AlertTone tone) {
    switch (tone) {
      case AlertTone.positive:
        return _ToneColors(
          background: colors.secondaryContainer,
          foreground: colors.onSecondaryContainer,
          valueColor: colors.primary,
        );
      case AlertTone.negative:
        return _ToneColors(
          background: colors.errorContainer,
          foreground: colors.onErrorContainer,
          valueColor: colors.error,
        );
      case AlertTone.warning:
        return _ToneColors(
          background: colors.tertiaryContainer,
          foreground: colors.onTertiaryContainer,
          valueColor: colors.error,
        );
    }
  }
}

class _ToneColors {
  const _ToneColors({
    required this.background,
    required this.foreground,
    required this.valueColor,
  });

  final Color background;
  final Color foreground;
  final Color valueColor;
}

class _AlertAction extends StatelessWidget {
  const _AlertAction({
    required this.icon,
    required this.label,
    required this.color,
  });

  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          children: [
            Icon(icon, size: 16, color: color),
            const SizedBox(width: 6),
            Text(
              label,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: color,
                    fontWeight: FontWeight.w800,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CreateAlertButton extends StatelessWidget {
  const _CreateAlertButton({required this.colors});

  final ColorScheme colors;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: FilledButton.icon(
        onPressed: () {},
        icon: const Icon(Icons.add, size: 21),
        label: const Text('Yeni uyarı oluştur'),
        style: FilledButton.styleFrom(
          backgroundColor: colors.primary,
          foregroundColor: colors.onPrimary,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: Theme.of(context).textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w800,
              ),
        ),
      ),
    );
  }
}

class _RecentNotificationsCard extends StatelessWidget {
  const _RecentNotificationsCard();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return _SurfaceCard(
      child: Column(
        children: [
          _SectionHeader(
            title: 'Son bildirimler',
            subtitle: 'Yakın zamanda olanlar',
            icon: Icons.history,
            iconBackground: colors.surfaceContainerHighest,
            iconColor: colors.onSurfaceVariant,
          ),
          const SizedBox(height: 16),
          _NotificationRow(
            icon: Icons.arrow_downward,
            title: 'Motorinde indirim beklentisi eklendi',
            time: 'Bugün 08:30',
            iconBackground: colors.secondaryContainer,
            iconColor: colors.primary,
          ),
          Divider(height: 1, color: colors.outlineVariant),
          _NotificationRow(
            icon: Icons.arrow_upward,
            title: 'Benzin zammı güncellendi',
            time: 'Dün 19:10',
            iconBackground: colors.errorContainer,
            iconColor: colors.error,
          ),
        ],
      ),
    );
  }
}

class _NotificationRow extends StatelessWidget {
  const _NotificationRow({
    required this.icon,
    required this.title,
    required this.time,
    required this.iconBackground,
    required this.iconColor,
  });

  final IconData icon;
  final String title;
  final String time;
  final Color iconBackground;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: iconBackground,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: iconColor, size: 19),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        height: 1.4,
                      ),
                ),
                const SizedBox(height: 4),
                Text(
                  time,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: colors.onSurfaceVariant,
                        fontWeight: FontWeight.w600,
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

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.iconBackground,
    required this.iconColor,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color iconBackground;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: colors.onSurfaceVariant,
                      fontWeight: FontWeight.w700,
                    ),
              ),
            ],
          ),
        ),
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: iconBackground,
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: iconColor, size: 19),
        ),
      ],
    );
  }
}

class _SurfaceCard extends StatelessWidget {
  const _SurfaceCard({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLowest,
        border: Border.all(color: colors.outlineVariant),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: colors.shadow.withValues(alpha: .06),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: child,
    );
  }
}

class _BottomNavigationBar extends StatelessWidget {
  const _BottomNavigationBar({
    required this.selectedIndex,
    required this.onSelected,
  });

  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    const items = [
      (Icons.local_gas_station_outlined, 'Fiyatlar'),
      (Icons.calendar_month_outlined, 'Takvim'),
      (Icons.bar_chart_outlined, 'Karşılaştır'),
      (Icons.notifications_none, 'Uyarılar'),
    ];

    return SafeArea(
      top: false,
      child: Container(
        decoration: BoxDecoration(
          color: colors.surfaceContainerLowest,
          border: Border(top: BorderSide(color: colors.outlineVariant)),
          boxShadow: [
            BoxShadow(
              color: colors.shadow.withValues(alpha: .05),
              blurRadius: 18,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        padding: const EdgeInsets.fromLTRB(12, 8, 12, 6),
        child: Row(
          children: [
            for (var index = 0; index < items.length; index++)
              Expanded(
                child: _NavItem(
                  icon: items[index].$1,
                  label: items[index].$2,
                  selected: selectedIndex == index,
                  onTap: () => onSelected(index),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final color = selected ? colors.primary : colors.onSurfaceVariant;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 48,
            height: 32,
            decoration: BoxDecoration(
              color: selected ? colors.secondaryContainer : Colors.transparent,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Icon(icon, color: color, size: 21),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: color,
                  fontWeight: selected ? FontWeight.w800 : FontWeight.w700,
                ),
          ),
        ],
      ),
    );
  }
}