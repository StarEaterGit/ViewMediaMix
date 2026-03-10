import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:visibility_detector/visibility_detector.dart';

class MediaPreview extends StatefulWidget {
  const MediaPreview({
    super.key,
    required this.posterUrl,
    required this.trailerUrl,
    required this.highlighted,
    this.parallax = 0,
  });

  final String posterUrl;
  final String? trailerUrl;
  final bool highlighted;
  final double parallax;

  @override
  State<MediaPreview> createState() => _MediaPreviewState();
}

class _MediaPreviewState extends State<MediaPreview> {
  VideoPlayerController? _controller;
  bool _initialized = false;
  bool _isVisibleEnough = true;

  bool get _hasTrailer =>
      widget.trailerUrl != null && widget.trailerUrl!.trim().isNotEmpty;

  bool get _shouldPlay => _hasTrailer && widget.highlighted && _isVisibleEnough;

  @override
  void initState() {
    super.initState();
    _initVideoIfNeeded();
  }

  @override
  void didUpdateWidget(covariant MediaPreview oldWidget) {
    super.didUpdateWidget(oldWidget);

    final oldTrailer = oldWidget.trailerUrl?.trim();
    final newTrailer = widget.trailerUrl?.trim();

    if (oldTrailer != newTrailer) {
      _disposeController();
      _initialized = false;
      _initVideoIfNeeded();
      return;
    }

    _syncPlayback();
  }

  Future<void> _initVideoIfNeeded() async {
    if (!_hasTrailer) return;

    final controller = VideoPlayerController.networkUrl(
      Uri.parse(widget.trailerUrl!.trim()),
    );

    _controller = controller;

    try {
      await controller.initialize();
      await controller.setLooping(true);
      await controller.setVolume(0);
      _initialized = true;

      if (mounted) {
        setState(() {});
      }

      await _syncPlayback();
    } catch (_) {
      _disposeController();
      if (mounted) {
        setState(() {});
      }
    }
  }

  Future<void> _syncPlayback() async {
    final controller = _controller;
    if (controller == null || !_initialized) return;

    if (_shouldPlay) {
      if (!controller.value.isPlaying) {
        await controller.play();
      }
    } else {
      if (controller.value.isPlaying) {
        await controller.pause();
      }
    }
  }

  void _disposeController() {
    final controller = _controller;
    _controller = null;
    if (controller != null) {
      controller.dispose();
    }
  }

  @override
  void dispose() {
    _disposeController();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: ValueKey(
        'media-preview-${widget.posterUrl}-${widget.trailerUrl}-${widget.highlighted}',
      ),
      onVisibilityChanged: (info) {
        final visibleEnough = info.visibleFraction > 0.55;

        if (visibleEnough == _isVisibleEnough) return;

        _isVisibleEnough = visibleEnough;
        _syncPlayback();
      },
      child: ClipRect(
        child: Transform.translate(
          offset: Offset(widget.parallax, 0),
          child: Transform.scale(
            scale: 1.08,
            child: _buildContent(context),
          ),
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    final controller = _controller;

    if (_hasTrailer &&
        controller != null &&
        _initialized &&
        controller.value.isInitialized) {
      return FittedBox(
        fit: BoxFit.cover,
        child: SizedBox(
          width: controller.value.size.width,
          height: controller.value.size.height,
          child: VideoPlayer(controller),
        ),
      );
    }

    return Image.network(
      widget.posterUrl,
      fit: BoxFit.cover,
      loadingBuilder: (context, child, progress) {
        if (progress == null) return child;

        return ColoredBox(
          color: Theme.of(context).colorScheme.surface,
          child: const Center(
            child: SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          ),
        );
      },
      errorBuilder: (_, __, ___) {
        return ColoredBox(
          color: Theme.of(context).colorScheme.surface,
          child: const Center(
            child: Icon(Icons.broken_image_outlined),
          ),
        );
      },
    );
  }
}