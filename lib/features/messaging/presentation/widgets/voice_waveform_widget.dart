import 'package:flutter/material.dart';

class VoiceWaveformWidget extends StatefulWidget {
  const VoiceWaveformWidget({
    super.key,
    required this.waveformData,
    required this.isActive,
    this.height = 40,
    this.barWidth = 2,
    this.barSpacing = 2,
    this.animationDuration = const Duration(milliseconds: 100),
  });

  final List<double> waveformData;
  final bool isActive;
  final double height;
  final double barWidth;
  final double barSpacing;
  final Duration animationDuration;

  @override
  State<VoiceWaveformWidget> createState() => _VoiceWaveformWidgetState();
}

class _VoiceWaveformWidgetState extends State<VoiceWaveformWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: widget.animationDuration,
      vsync: this,
    );
  }

  @override
  void didUpdateWidget(VoiceWaveformWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isActive && !oldWidget.isActive) {
      _animationController.forward();
    } else if (!widget.isActive && oldWidget.isActive) {
      _animationController.reverse();
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      height: widget.height,
      constraints: const BoxConstraints(
        minWidth: 100,
        maxWidth: 300,
      ),
      child: AnimatedBuilder(
        animation: _animationController,
        builder: (context, child) {
          return CustomPaint(
            painter: WaveformPainter(
              waveformData: widget.waveformData,
              color: widget.isActive
                  ? colorScheme.primary
                  : colorScheme.outline.withOpacity(0.5),
              barWidth: widget.barWidth,
              barSpacing: widget.barSpacing,
              animationProgress: _animationController.value,
              isActive: widget.isActive,
            ),
            child: Container(),
          );
        },
      ),
    );
  }
}

class WaveformPainter extends CustomPainter {
  final List<double> waveformData;
  final Color color;
  final double barWidth;
  final double barSpacing;
  final double animationProgress;
  final bool isActive;

  WaveformPainter({
    required this.waveformData,
    required this.color,
    required this.barWidth,
    required this.barSpacing,
    required this.animationProgress,
    required this.isActive,
  });

  @override
  void paint(Canvas canvas, Size size) {
    // Debug: Print waveform data to console
    print('🎨 WaveformPainter: Drawing ${waveformData.length} points, isActive: $isActive');
    if (waveformData.isNotEmpty) {
      print('🎨 WaveformPainter: Sample values: ${waveformData.take(5).toList()}...');
    }
    
    if (waveformData.isEmpty) {
      _drawEmptyState(canvas, size);
      return;
    }

    final paint = Paint()
      ..color = color
      ..strokeWidth = barWidth
      ..strokeCap = StrokeCap.round;

    final totalBarWidth = barWidth + barSpacing;
    final maxBars = (size.width / totalBarWidth).floor();
    final barsToShow = maxBars.clamp(0, waveformData.length);
    
    if (barsToShow == 0) return;

    final startIndex = waveformData.length > maxBars 
        ? waveformData.length - maxBars 
        : 0;
    
    final centerY = size.height / 2;
    final maxBarHeight = size.height * 0.8;

    for (int i = 0; i < barsToShow; i++) {
      final dataIndex = startIndex + i;
      final waveValue = waveformData[dataIndex].clamp(0.0, 1.0);
      
      // Add some animation effect for active state
      final animatedWaveValue = isActive
          ? waveValue + (animationProgress * 0.1 * (1.0 - waveValue))
          : waveValue;
      
      final barHeight = (animatedWaveValue * maxBarHeight).clamp(4.0, maxBarHeight);
      final x = i * totalBarWidth + barWidth / 2;

      canvas.drawLine(
        Offset(x, centerY - barHeight / 2),
        Offset(x, centerY + barHeight / 2),
        paint,
      );
    }
  }

  void _drawEmptyState(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color.withOpacity(0.3)
      ..strokeWidth = barWidth
      ..strokeCap = StrokeCap.round;

    final totalBarWidth = barWidth + barSpacing;
    final maxBars = (size.width / totalBarWidth).floor();
    final centerY = size.height / 2;
    final minBarHeight = 4.0;

    for (int i = 0; i < maxBars; i++) {
      final x = i * totalBarWidth + barWidth / 2;
      
      canvas.drawLine(
        Offset(x, centerY - minBarHeight / 2),
        Offset(x, centerY + minBarHeight / 2),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(WaveformPainter oldDelegate) {
    return waveformData != oldDelegate.waveformData ||
           color != oldDelegate.color ||
           animationProgress != oldDelegate.animationProgress ||
           isActive != oldDelegate.isActive;
  }
}

// Alternative waveform widget for different visualization styles
class VoiceWaveformProgressWidget extends StatelessWidget {
  const VoiceWaveformProgressWidget({
    super.key,
    required this.waveformData,
    required this.currentPosition,
    required this.totalDuration,
    this.onSeek,
    this.height = 40,
  });

  final List<double> waveformData;
  final Duration currentPosition;
  final Duration totalDuration;
  final Function(Duration)? onSeek;
  final double height;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    
    final progress = totalDuration.inMilliseconds > 0
        ? currentPosition.inMilliseconds / totalDuration.inMilliseconds
        : 0.0;

    return GestureDetector(
      onTapDown: onSeek != null ? (details) => _handleSeek(context, details) : null,
      child: Container(
        height: height,
        child: CustomPaint(
          painter: ProgressWaveformPainter(
            waveformData: waveformData,
            activeColor: colorScheme.primary,
            inactiveColor: colorScheme.outline.withOpacity(0.3),
            progress: progress.clamp(0.0, 1.0),
          ),
        ),
      ),
    );
  }

  void _handleSeek(BuildContext context, TapDownDetails details) {
    if (onSeek == null) return;
    
    final RenderBox renderBox = context.findRenderObject() as RenderBox;
    final localPosition = renderBox.globalToLocal(details.globalPosition);
    final progress = (localPosition.dx / renderBox.size.width).clamp(0.0, 1.0);
    final seekPosition = Duration(
      milliseconds: (progress * totalDuration.inMilliseconds).round(),
    );
    
    onSeek!(seekPosition);
  }
}

class ProgressWaveformPainter extends CustomPainter {
  final List<double> waveformData;
  final Color activeColor;
  final Color inactiveColor;
  final double progress;

  ProgressWaveformPainter({
    required this.waveformData,
    required this.activeColor,
    required this.inactiveColor,
    required this.progress,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (waveformData.isEmpty) return;

    const barWidth = 2.0;
    const barSpacing = 2.0;
    final totalBarWidth = barWidth + barSpacing;
    final maxBars = (size.width / totalBarWidth).floor();
    final barsToShow = maxBars.clamp(0, waveformData.length);
    
    if (barsToShow == 0) return;

    final centerY = size.height / 2;
    final maxBarHeight = size.height * 0.8;
    final progressX = size.width * progress;

    final activePaint = Paint()
      ..color = activeColor
      ..strokeWidth = barWidth
      ..strokeCap = StrokeCap.round;

    final inactivePaint = Paint()
      ..color = inactiveColor
      ..strokeWidth = barWidth
      ..strokeCap = StrokeCap.round;

    for (int i = 0; i < barsToShow; i++) {
      final dataIndex = i * waveformData.length ~/ barsToShow;
      final waveValue = waveformData[dataIndex].clamp(0.0, 1.0);
      final barHeight = (waveValue * maxBarHeight).clamp(4.0, maxBarHeight);
      final x = i * totalBarWidth + barWidth / 2;

      final paint = x <= progressX ? activePaint : inactivePaint;

      canvas.drawLine(
        Offset(x, centerY - barHeight / 2),
        Offset(x, centerY + barHeight / 2),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(ProgressWaveformPainter oldDelegate) {
    return waveformData != oldDelegate.waveformData ||
           activeColor != oldDelegate.activeColor ||
           inactiveColor != oldDelegate.inactiveColor ||
           progress != oldDelegate.progress;
  }
}