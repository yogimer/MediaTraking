import 'dart:async';
import 'dart:math';
import 'dart:ui';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';

import '../domain/models.dart';
import 'theme.dart';

/// Space the floating tab bar covers at the bottom of a scrolling page.
const tabBarSpace = 112.0;
const pagePadding = EdgeInsets.symmetric(horizontal: 20);

/// Lines up the text of [RowTile]s with the title of the sheet they are in.
const sheetRowPadding = EdgeInsets.symmetric(horizontal: 4);

String imageUrl(String path, {int width = 342}) =>
    'https://image.tmdb.org/t/p/w$width$path';

String formatMinutes(int minutes) {
  final h = minutes ~/ 60, m = minutes % 60;
  if (h == 0) return '${m}m';
  return m == 0 ? '${h}h' : '${h}h ${m}m';
}

/// Artwork for a title, or a tinted card with its name when there is none.
class Artwork extends StatelessWidget {
  const Artwork({
    super.key,
    required this.name,
    required this.path,
    this.width = 342,
    this.showName = true,
    this.alignment = Alignment.center,
  });

  final String name;
  final String? path;
  final int width;
  final bool showName;
  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    final fallback = _Placeholder(name: name, showName: showName);
    final path = this.path;
    if (path == null) return fallback;
    return CachedNetworkImage(
      imageUrl: imageUrl(path, width: width),
      fit: BoxFit.cover,
      alignment: alignment,
      width: double.infinity,
      height: double.infinity,
      placeholder: (_, _) => _Placeholder(name: name, showName: false),
      errorWidget: (_, _, _) => fallback,
    );
  }
}

class _Placeholder extends StatelessWidget {
  const _Placeholder({required this.name, required this.showName});
  final String name;
  final bool showName;

  /// Small enough that the longest word fits on one line.
  double _fontSize(BuildContext context, double width) {
    final size = min(20.0, (width + 20) / 7);
    final longest = TextPainter(
      text: TextSpan(
        // One word per line, so the width is that of the longest word.
        text: name.replaceAll(' ', '\n'),
        style: AppText.title.copyWith(fontSize: size),
      ),
      textDirection: TextDirection.ltr,
      textScaler: MediaQuery.textScalerOf(context),
    )..layout();
    final fits = min(1.0, width / longest.width);
    longest.dispose();
    // Rounded down a little, because glyph widths don't scale exactly.
    return fits == 1 ? size : size * fits * 0.98;
  }

  @override
  Widget build(BuildContext context) {
    final hue = (name.codeUnits.fold(7, (h, c) => h * 31 + c) * 137 % 360)
        .toDouble();
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            HSLColor.fromAHSL(1, hue, 0.38, 0.34).toColor(),
            HSLColor.fromAHSL(1, (hue + 30) % 360, 0.45, 0.13).toColor(),
          ],
        ),
      ),
      child: LayoutBuilder(
        builder: (context, box) => !showName || box.maxWidth < 60
            ? const SizedBox.expand()
            : Padding(
                // Leaves room for the progress bar on library posters.
                padding: const EdgeInsets.fromLTRB(10, 10, 10, 20),
                child: Align(
                  alignment: Alignment.bottomLeft,
                  child: ExcludeSemantics(
                    child: Text(
                      name,
                      maxLines: 4,
                      overflow: TextOverflow.ellipsis,
                      style: AppText.title.copyWith(
                        fontSize: _fontSize(context, box.maxWidth - 20),
                        color: const Color(0xCCFFFFFF),
                      ),
                    ),
                  ),
                ),
              ),
      ),
    );
  }
}

/// Fades artwork out towards the bottom, so it blends into the page glow.
class FadeOut extends StatelessWidget {
  const FadeOut({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) => ShaderMask(
    blendMode: BlendMode.dstIn,
    shaderCallback: (rect) => const LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [Colors.white, Colors.white, Color(0x00FFFFFF)],
      stops: [0, 0.35, 0.95],
    ).createShader(rect),
    child: child,
  );
}

class Poster extends StatelessWidget {
  const Poster({super.key, required this.name, required this.path, this.width});

  final String name;
  final String? path;

  /// Null fills the available width.
  final double? width;

  @override
  Widget build(BuildContext context) => Container(
    width: width,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular((width ?? 110) < 60 ? 10 : 14),
      boxShadow: const [
        BoxShadow(
          color: Color(0xB3000000),
          blurRadius: 20,
          offset: Offset(0, 10),
          spreadRadius: -8,
        ),
      ],
    ),
    clipBehavior: Clip.antiAlias,
    child: AspectRatio(
      aspectRatio: 2 / 3,
      child: Artwork(name: name, path: path),
    ),
  );
}

/// An [InkWell] that screen readers announce as a button.
class ButtonInk extends StatelessWidget {
  const ButtonInk({
    super.key,
    required this.onTap,
    required this.child,
    this.borderRadius,
    this.customBorder,
    this.selected,
  });
  final VoidCallback? onTap;
  final Widget child;
  final BorderRadius? borderRadius;
  final ShapeBorder? customBorder;
  final bool? selected;

  @override
  Widget build(BuildContext context) => Semantics(
    container: onTap != null,
    button: onTap != null,
    selected: selected,
    child: InkWell(
      onTap: onTap,
      borderRadius: borderRadius,
      customBorder: customBorder,
      child: child,
    ),
  );
}

/// The translucent card used across the app.
class GlassCard extends StatelessWidget {
  const GlassCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.onTap,
    this.tint,
  });

  final Widget child;
  final EdgeInsets padding;
  final VoidCallback? onTap;
  final Color? tint;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(20);
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: radius,
        border: Border.all(color: tint?.withAlpha(60) ?? AppColors.line),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: tint == null
              ? const [Color(0xF01D1D22), Color(0xF0141419)]
              : [tint!.withAlpha(48), tint!.withAlpha(22)],
        ),
      ),
      child: Material(
        type: MaterialType.transparency,
        child: ButtonInk(
          borderRadius: radius,
          onTap: onTap,
          child: Padding(padding: padding, child: child),
        ),
      ),
    );
  }
}

/// A card of rows with hairlines between them.
class CardGroup extends StatelessWidget {
  const CardGroup({super.key, required this.children, this.tint});
  final List<Widget> children;
  final Color? tint;

  @override
  Widget build(BuildContext context) => GlassCard(
    tint: tint,
    padding: EdgeInsets.zero,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (i, child) in children.indexed) ...[
          if (i > 0) const Divider(height: 1, color: AppColors.line),
          child,
        ],
      ],
    ),
  );
}

class RowTile extends StatelessWidget {
  const RowTile({
    super.key,
    required this.title,
    this.subtitle,
    this.value,
    this.icon,
    this.onTap,
    this.trailing,
    this.color,
    this.selected,
  });

  final String title;
  final String? subtitle;
  final String? value;
  final IconData? icon;
  final VoidCallback? onTap;
  final Widget? trailing;
  final Color? color;

  /// For rows that are one choice out of several.
  final bool? selected;

  @override
  Widget build(BuildContext context) => ButtonInk(
    onTap: onTap,
    selected: selected,
    borderRadius: BorderRadius.circular(20),
    child: ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 52),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Row(
          children: [
            if (icon != null) ...[
              Icon(icon, size: 20, color: color ?? AppColors.muted),
              const SizedBox(width: 14),
            ],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppText.strong.copyWith(fontSize: 14, color: color),
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 2),
                    Text(subtitle!, style: AppText.small),
                  ],
                ],
              ),
            ),
            if (value != null)
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 150),
                child: Text(
                  value!,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppText.small.copyWith(fontSize: 13),
                ),
              ),
            if (trailing != null)
              trailing!
            else if (onTap != null)
              const Padding(
                padding: EdgeInsets.only(left: 6),
                child: Icon(
                  Icons.chevron_right_rounded,
                  size: 20,
                  color: AppColors.muted,
                ),
              ),
          ],
        ),
      ),
    ),
  );
}

class SectionHeader extends StatelessWidget {
  const SectionHeader(
    this.text, {
    super.key,
    this.action,
    this.onAction,
    this.note,
  });
  final String text;
  final String? note;
  final String? action;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) => ConstrainedBox(
    constraints: const BoxConstraints(minHeight: 40),
    child: Row(
      children: [
        Expanded(
          child: Semantics(
            header: true,
            label: text,
            excludeSemantics: true,
            child: Text(text.toUpperCase(), style: AppText.label),
          ),
        ),
        if (note != null) Text(note!, style: AppText.small),
        if (action != null)
          TextButton(
            onPressed: onAction,
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              textStyle: const TextStyle(
                fontFamily: 'Inter',
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
            child: Text(action!),
          ),
      ],
    ),
  );
}

enum ButtonKind { amber, white, soft }

class AppButton extends StatelessWidget {
  const AppButton(
    this.label, {
    super.key,
    required this.onPressed,
    this.kind = ButtonKind.amber,
    this.icon,
    this.trailingIcon,
    this.expand = true,
  });

  final String label;
  final VoidCallback? onPressed;
  final ButtonKind kind;
  final IconData? icon;
  final IconData? trailingIcon;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final (colors, foreground) = switch (kind) {
      ButtonKind.amber => (
        const [Color(0xFFFFCB78), AppColors.amber, Color(0xFFF59E1B)],
        AppColors.onAmber,
      ),
      ButtonKind.white => (
        const [Colors.white, Color(0xFFE2E3E8)],
        AppColors.ink,
      ),
      ButtonKind.soft => (
        const [Color(0x1FFFFFFF), Color(0x1FFFFFFF)],
        AppColors.text,
      ),
    };
    final radius = BorderRadius.circular(24);
    return Semantics(
      button: true,
      enabled: onPressed != null,
      child: Opacity(
        opacity: onPressed == null ? 0.45 : 1,
        child: Material(
          type: MaterialType.transparency,
          child: Ink(
            decoration: BoxDecoration(
              borderRadius: radius,
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: colors,
              ),
            ),
            child: InkWell(
              onTap: onPressed,
              borderRadius: radius,
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 48),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 8,
                  ),
                  child: Row(
                    mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (icon != null) ...[
                        Icon(icon, size: 19, color: foreground),
                        const SizedBox(width: 8),
                      ],
                      Flexible(
                        child: Text(
                          label,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: foreground,
                          ),
                        ),
                      ),
                      if (trailingIcon != null) ...[
                        const SizedBox(width: 6),
                        Icon(trailingIcon, size: 19, color: foreground),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// A selectable pill. Filled white when it filters, tinted when it's a choice.
class ChoicePill extends StatelessWidget {
  const ChoicePill(
    this.label, {
    super.key,
    required this.selected,
    required this.onTap,
    this.color,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  /// Null draws a selected pill in white.
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final color = this.color;
    final foreground = !selected ? AppColors.text : color ?? AppColors.ink;
    return Semantics(
      button: true,
      selected: selected,
      child: Material(
        color: !selected
            ? const Color(0x0DFFFFFF)
            : color?.withAlpha(36) ?? AppColors.text,
        shape: StadiumBorder(
          side: BorderSide(
            color: selected && color != null ? color : AppColors.line,
          ),
        ),
        child: InkWell(
          customBorder: const StadiumBorder(),
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 40, minWidth: 44),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (selected && color != null) ...[
                    Icon(Icons.check_rounded, size: 16, color: foreground),
                    const SizedBox(width: 5),
                  ],
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: foreground,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// All, Series or Movies. Null means all.
class TypeFilter extends StatelessWidget {
  const TypeFilter({super.key, required this.value, required this.onChanged});
  final MediaType? value;
  final ValueChanged<MediaType?> onChanged;

  @override
  Widget build(BuildContext context) => Wrap(
    spacing: 8,
    children: [
      for (final (label, type) in const [
        ('All', null),
        ('Series', MediaType.series),
        ('Movies', MediaType.movie),
      ])
        ChoicePill(
          label,
          selected: value == type,
          onTap: () => onChanged(type),
        ),
    ],
  );
}

class Tag extends StatelessWidget {
  const Tag(this.text, {super.key, required this.color, this.filled = false});
  Tag.type(MediaType type, {super.key})
    : text = type == MediaType.series ? 'Series' : 'Movie',
      color = AppColors.of(type),
      filled = false;

  final String text;
  final Color color;
  final bool filled;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
    decoration: BoxDecoration(
      color: filled ? color : color.withAlpha(36),
      borderRadius: BorderRadius.circular(99),
    ),
    child: Text(
      text,
      style: TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w600,
        color: filled ? AppColors.onAmber : color,
      ),
    ),
  );
}

class ProgressLine extends StatelessWidget {
  const ProgressLine(
    this.value, {
    super.key,
    this.color = AppColors.series,
    this.height = 6,
  });
  final double value;
  final Color color;
  final double height;

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
    tween: Tween(end: value.clamp(0, 1).toDouble()),
    duration: MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : const Duration(milliseconds: 600),
    curve: Curves.easeOutCubic,
    builder: (context, v, _) => ClipRRect(
      borderRadius: BorderRadius.circular(height / 2),
      child: Container(
        height: height,
        color: const Color(0x1AFFFFFF),
        alignment: Alignment.centerLeft,
        child: FractionallySizedBox(
          widthFactor: v,
          heightFactor: 1,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(height / 2),
            ),
          ),
        ),
      ),
    ),
  );
}

class ProgressRing extends StatelessWidget {
  const ProgressRing({
    super.key,
    required this.value,
    required this.child,
    this.size = 88,
    this.stroke = 8,
    this.color = AppColors.amber,
  });

  final double value;
  final Widget child;
  final double size;
  final double stroke;
  final Color color;

  @override
  Widget build(BuildContext context) => SizedBox.square(
    dimension: size,
    child: TweenAnimationBuilder<double>(
      tween: Tween(end: value.clamp(0, 1).toDouble()),
      duration: MediaQuery.disableAnimationsOf(context)
          ? Duration.zero
          : const Duration(milliseconds: 800),
      curve: Curves.easeOutCubic,
      builder: (context, v, child) =>
          CustomPaint(painter: _RingPainter(v, color, stroke), child: child),
      child: Center(child: child),
    ),
  );
}

class _RingPainter extends CustomPainter {
  _RingPainter(this.value, this.color, this.stroke);
  final double value;
  final Color color;
  final double stroke;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = (Offset.zero & size).deflate(stroke / 2);
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(
      rect,
      0,
      2 * pi,
      false,
      paint..color = const Color(0x1AFFFFFF),
    );
    if (value > 0) {
      canvas.drawArc(
        rect,
        -pi / 2,
        2 * pi * value,
        false,
        paint..color = color,
      );
    }
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.value != value || old.color != color;
}

/// The round check that marks something watched.
class WatchCheck extends StatelessWidget {
  const WatchCheck({
    super.key,
    required this.checked,
    required this.onTap,
    required this.label,
    this.color = AppColors.series,
  });

  final bool checked;
  final VoidCallback? onTap;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) => Semantics(
    container: true,
    checked: checked,
    enabled: onTap != null,
    label: label,
    child: InkResponse(
      onTap: onTap,
      radius: 26,
      child: SizedBox.square(
        dimension: 48,
        child: Center(
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: checked ? color : Colors.transparent,
              border: Border.all(
                color: onTap == null ? const Color(0x33FFFFFF) : color,
                width: 2,
              ),
            ),
            child: checked
                ? const Icon(
                    Icons.check_rounded,
                    size: 19,
                    color: AppColors.ink,
                  )
                : null,
          ),
        ),
      ),
    ),
  );
}

class CircleIconButton extends StatelessWidget {
  const CircleIconButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
    this.badge = false,
  });
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool badge;

  @override
  Widget build(BuildContext context) => IconButton(
    onPressed: onTap,
    tooltip: label,
    style: IconButton.styleFrom(
      backgroundColor: const Color(0xD916161B),
      foregroundColor: AppColors.text,
      fixedSize: const Size(44, 44),
    ),
    icon: Badge(
      isLabelVisible: badge,
      smallSize: 8,
      backgroundColor: AppColors.amber,
      child: Icon(icon, size: 20),
    ),
  );
}

/// A soft glow behind a page, from its artwork or a plain colour.
class Ambient extends StatelessWidget {
  const Ambient({super.key, this.name, this.path, this.color});
  final String? name;
  final String? path;
  final Color? color;

  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: ExcludeSemantics(
      child: RepaintBoundary(
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (name != null)
              Align(
                alignment: Alignment.topCenter,
                child: FractionallySizedBox(
                  heightFactor: 0.6,
                  widthFactor: 1.4,
                  child: ImageFiltered(
                    imageFilter: ImageFilter.blur(sigmaX: 48, sigmaY: 48),
                    child: Opacity(
                      opacity: 0.5,
                      child: Artwork(
                        name: name!,
                        path: path,
                        width: 185,
                        showName: false,
                      ),
                    ),
                  ),
                ),
              )
            else if (color != null)
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: const Alignment(0.4, -1.1),
                    radius: 0.9,
                    colors: [color!.withAlpha(52), color!.withAlpha(0)],
                  ),
                ),
              ),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0x330A0A0C), Color(0xB00A0A0C), AppColors.ink],
                  stops: [0, 0.38, 0.68],
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

/// Fades a scrolling page out under the status bar. The page adds
/// [statusBarSpace] above its first item.
class TopFade extends StatelessWidget {
  const TopFade({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final top = statusBarSpace(context);
    return ShaderMask(
      blendMode: BlendMode.dstIn,
      shaderCallback: (rect) => LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: const [Color(0x00FFFFFF), Color(0x00FFFFFF), Colors.white],
        stops: [0, top * 0.6 / rect.height, (top + 6) / rect.height],
      ).createShader(rect),
      child: SafeArea(top: false, bottom: false, child: child),
    );
  }
}

double statusBarSpace(BuildContext context) =>
    MediaQuery.paddingOf(context).top;

/// Darkens the top of a page whose artwork runs under the status bar, once
/// [revealAt] pixels have scrolled past. Shows [title] when there is one.
class ScrollHeader extends StatefulWidget {
  const ScrollHeader({
    super.key,
    required this.revealAt,
    required this.child,
    this.title,
  });
  final double revealAt;
  final String? title;
  final Widget child;

  @override
  State<ScrollHeader> createState() => _ScrollHeaderState();
}

class _ScrollHeaderState extends State<ScrollHeader> {
  bool _shown = false;

  bool _onScroll(ScrollNotification n) {
    if (n.depth == 0 && n.metrics.axis == Axis.vertical) {
      final shown = n.metrics.pixels > widget.revealAt;
      if (shown != _shown) setState(() => _shown = shown);
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    final top = statusBarSpace(context);
    final title = widget.title;
    return Stack(
      children: [
        NotificationListener(onNotification: _onScroll, child: widget.child),
        IgnorePointer(
          child: ExcludeSemantics(
            child: AnimatedOpacity(
              opacity: _shown ? 1 : 0,
              duration: const Duration(milliseconds: 180),
              child: Container(
                height: top + (title == null ? 10 : 72),
                padding: EdgeInsets.fromLTRB(72, top + 8, 72, 0),
                alignment: Alignment.topCenter,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: const [
                      AppColors.ink,
                      AppColors.ink,
                      Color(0x000A0A0C),
                    ],
                    stops: [0, title == null ? 0.7 : 0.88, 1],
                  ),
                ),
                child: title == null
                    ? null
                    : SizedBox(
                        height: 44,
                        child: Center(
                          child: Text(
                            title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppText.title.copyWith(fontSize: 17),
                          ),
                        ),
                      ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// A pushed page with a back button, a heading and a scrolling body.
class SubPage extends StatelessWidget {
  const SubPage({
    super.key,
    required this.title,
    required this.children,
    this.color = AppColors.amber,
    this.trailing,
  });
  final String title;
  final List<Widget> children;
  final Color color;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) => Scaffold(
    body: Stack(
      children: [
        Positioned.fill(child: Ambient(color: color)),
        TopFade(
          child: ListView(
            padding: EdgeInsets.fromLTRB(
              20,
              statusBarSpace(context) + 8,
              20,
              tabBarSpace,
            ),
            children: [
              Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.of(context).maybePop(),
                    tooltip: 'Back',
                    padding: EdgeInsets.zero,
                    alignment: Alignment.centerLeft,
                    icon: const Icon(
                      Icons.arrow_back_ios_new_rounded,
                      size: 20,
                    ),
                  ),
                  Expanded(
                    child: Text(
                      title,
                      style: AppText.title.copyWith(fontSize: 26),
                    ),
                  ),
                  ?trailing,
                ],
              ),
              const SizedBox(height: 16),
              ...children,
            ],
          ),
        ),
      ],
    ),
  );
}

class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.action,
    this.onAction,
  });
  final IconData icon;
  final String title;
  final String message;
  final String? action;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 48, horizontal: 12),
    child: Column(
      children: [
        Icon(icon, size: 36, color: AppColors.muted),
        const SizedBox(height: 14),
        Text(
          title,
          style: AppText.title.copyWith(fontSize: 19),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 6),
        Text(message, style: AppText.body, textAlign: TextAlign.center),
        if (action != null) ...[
          const SizedBox(height: 18),
          AppButton(action!, onPressed: onAction, expand: false),
        ],
      ],
    ),
  );
}

void showToast(
  BuildContext context,
  String message, {
  Future<void> Function()? undo,
}) {
  final messenger = ScaffoldMessenger.of(context);
  messenger
    ..clearSnackBars()
    ..showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 4),
        persist: false,
        action: undo == null
            ? null
            : SnackBarAction(
                label: 'Undo',
                onPressed: () {
                  // Also drops a trophy message waiting behind this one.
                  messenger.clearSnackBars();
                  unawaited(undo());
                },
              ),
      ),
    );
}

/// Asks for one line or a paragraph of text. Returns null when cancelled.
Future<String?> askText(
  BuildContext context, {
  required String title,
  String initial = '',
  String hint = '',
  int lines = 1,
  TextInputType? keyboard,
}) => showModalBottomSheet<String>(
  context: context,
  useRootNavigator: true,
  isScrollControlled: true,
  builder: (context) => _TextSheet(title, initial, hint, lines, keyboard),
);

class _TextSheet extends StatefulWidget {
  const _TextSheet(
    this.title,
    this.initial,
    this.hint,
    this.lines,
    this.keyboard,
  );
  final String title;
  final String initial;
  final String hint;
  final int lines;
  final TextInputType? keyboard;

  @override
  State<_TextSheet> createState() => _TextSheetState();
}

class _TextSheetState extends State<_TextSheet> {
  late final _controller = TextEditingController(text: widget.initial);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _save() => Navigator.pop(context, _controller.text);

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.fromLTRB(
      20,
      0,
      20,
      20 +
          MediaQuery.viewInsetsOf(context).bottom +
          MediaQuery.paddingOf(context).bottom,
    ),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(widget.title, style: AppText.title),
        const SizedBox(height: 14),
        TextField(
          controller: _controller,
          autofocus: true,
          minLines: widget.lines,
          maxLines: widget.lines,
          keyboardType: widget.keyboard,
          decoration: InputDecoration(hintText: widget.hint),
          onSubmitted: widget.lines == 1 ? (_) => _save() : null,
        ),
        const SizedBox(height: 14),
        AppButton('Save', onPressed: _save),
      ],
    ),
  );
}

/// Picks one value from a list. Returns null when dismissed.
Future<T?> askChoice<T>(
  BuildContext context, {
  required String title,
  required List<(String, T)> options,
  T? selected,
}) => showModalBottomSheet<T>(
  context: context,
  useRootNavigator: true,
  isScrollControlled: true,
  constraints: BoxConstraints(
    maxHeight: MediaQuery.sizeOf(context).height * 0.75,
  ),
  builder: (context) => SafeArea(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: pagePadding,
          child: Text(title, style: AppText.title),
        ),
        const SizedBox(height: 8),
        Flexible(
          child: ListView(
            shrinkWrap: true,
            padding: sheetRowPadding,
            children: [
              for (final (label, value) in options)
                RowTile(
                  title: label,
                  selected: value == selected,
                  onTap: () => Navigator.pop(context, value),
                  trailing: value == selected
                      ? const Icon(Icons.check_rounded, color: AppColors.amber)
                      : const SizedBox(),
                ),
            ],
          ),
        ),
        const SizedBox(height: 8),
      ],
    ),
  ),
);
