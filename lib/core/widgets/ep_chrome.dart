import 'package:eventpass_poc/core/theme/app_theme.dart';
import 'package:eventpass_poc/core/theme/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class EventPassLogo extends StatelessWidget {
  const EventPassLogo({this.size = 22, super.key});

  final double size;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final style = context.text.headline.copyWith(fontSize: size, letterSpacing: -0.3);
    return Semantics(
      label: 'EventPass',
      excludeSemantics: true,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _LogoMark(size: size * 1.45),
          const SizedBox(width: 6),
          Text('Event', style: style),
          Text('Pass', style: style.copyWith(color: c.brandIndigo)),
        ],
      ),
    );
  }
}

class _LogoMark extends StatelessWidget {
  const _LogoMark({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return SizedBox.square(
      dimension: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            top: size * 0.06,
            child: Transform.rotate(
              angle: -0.35,
              child: Container(
                width: size * 0.62,
                height: size * 0.26,
                decoration: BoxDecoration(
                  color: c.primary.withValues(alpha: 0.75),
                  borderRadius: BorderRadius.circular(size * 0.06),
                ),
              ),
            ),
          ),
          Positioned(
            bottom: size * 0.08,
            child: Container(
              width: size * 0.9,
              height: size * 0.6,
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [c.primary, c.brandIndigo]),
                borderRadius: BorderRadius.circular(size * 0.12),
              ),
              child: Icon(Icons.play_arrow_rounded, color: Colors.white, size: size * 0.42),
            ),
          ),
        ],
      ),
    );
  }
}

class EpAppHeader extends StatelessWidget implements PreferredSizeWidget {
  const EpAppHeader({
    this.onBack,
    this.onCart,
    this.onMenu,
    this.cartCount = 0,
    super.key,
  });

  final VoidCallback? onBack;
  final VoidCallback? onCart;
  final VoidCallback? onMenu;
  final int cartCount;

  @override
  Size get preferredSize => const Size.fromHeight(EpSizes.headerHeight);

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Material(
      color: c.surface,
      child: SafeArea(
        bottom: false,
        child: Container(
          height: EpSizes.headerHeight,
          padding: const EdgeInsets.symmetric(horizontal: EpSpacing.sm),
          decoration: BoxDecoration(
            border: Border(bottom: BorderSide(color: c.divider)),
          ),
          child: Row(
            children: [
              if (onBack != null)
                IconButton(
                  tooltip: 'Back',
                  onPressed: onBack,
                  icon: Icon(LucideIcons.arrowLeft, color: c.textSecondary),
                )
              else
                const SizedBox(width: EpSpacing.sm),
              const Expanded(
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: FittedBox(fit: BoxFit.scaleDown, child: EventPassLogo()),
                ),
              ),
              if (onCart != null)
                IconButton(
                  tooltip: 'Cart',
                  onPressed: onCart,
                  icon: Badge(
                    isLabelVisible: cartCount > 0,
                    backgroundColor: c.primary,
                    label: Text('$cartCount'),
                    child: Icon(LucideIcons.shoppingCart, color: c.textSecondary),
                  ),
                ),
              if (onMenu != null)
                IconButton(
                  tooltip: 'Menu',
                  onPressed: onMenu,
                  icon: Icon(LucideIcons.menu, color: c.textSecondary),
                )
              else
                const SizedBox(width: EpSpacing.sm),
            ],
          ),
        ),
      ),
    );
  }
}

class EpNavItem {
  const EpNavItem({required this.icon, required this.label});

  final IconData icon;
  final String label;
}

class EpBottomNav extends StatelessWidget {
  const EpBottomNav({
    required this.items,
    required this.currentIndex,
    required this.onTap,
    super.key,
  });

  static const defaultItems = [
    EpNavItem(icon: LucideIcons.compass, label: 'Discover'),
    EpNavItem(icon: LucideIcons.messageSquare, label: 'Community'),
  ];

  final List<EpNavItem> items;
  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: c.surface,
        border: Border(top: BorderSide(color: c.divider)),
        boxShadow: const [BoxShadow(color: Color(0x0A000000), blurRadius: 8, offset: Offset(0, -2))],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: EpSizes.bottomNavHeight,
          child: Row(
            children: [
              for (var i = 0; i < items.length; i++)
                Expanded(
                  child: _NavButton(
                    item: items[i],
                    selected: i == currentIndex,
                    onTap: () => onTap(i),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavButton extends StatelessWidget {
  const _NavButton({required this.item, required this.selected, required this.onTap});

  final EpNavItem item;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final color = selected ? c.primary : c.textPrimary;
    return Semantics(
      selected: selected,
      button: true,
      child: InkResponse(
        onTap: onTap,
        containedInkWell: true,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(item.icon, size: EpSizes.iconNav, color: color),
            const SizedBox(height: EpSpacing.xs),
            Text(
              item.label,
              style: context.text.caption.copyWith(color: color, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}
