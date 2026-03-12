import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:visibility_detector/visibility_detector.dart';

class MediaPreview extends StatefulWidget {
  const MediaPreview({
    super.key,
    required this.posterUrl,
    this.trailerUrl,
    this.highlighted = false,
    this.parallax = 0,
    this.enableVideo = true,
  });

  final String posterUrl;
  final String? trailerUrl;
  final bool highlighted;
  final double parallax;
  final bool enableVideo;

  @override
  State<MediaPreview> createState() => _MediaPreviewState();
}

class _MediaPreviewState extends State<MediaPreview> {
  VideoPlayerController? _controller;
  bool _videoReady = false;
  bool _videoFailed = false;
  bool _isInitializing = false;
  double _visibleFraction = 1;

  bool _looksLikeVideoUrl(String? value) {
    if (value == null || value.trim().isEmpty) return false;

    final uri = Uri.tryParse(value.trim());
    if (uri == null) return false;

    final path = uri.path.toLowerCase();

    return path.endsWith('.mp4') ||
        path.endsWith('.m4v') ||
        path.endsWith('.mov') ||
        path.endsWith('.webm') ||
        path.endsWith('.m3u8');
  }

  bool get _hasPlayableVideo =>
      widget.enableVideo && _looksLikeVideoUrl(widget.trailerUrl);

  bool get _shouldPlay =>
      _hasPlayableVideo &&
          widget.highlighted &&
          _visibleFraction > 0.65 &&
          !_videoFailed;

  @override
  void initState() {
    super.initState();
    _syncPlayback();
  }

  @override
  void didUpdateWidget(covariant MediaPreview oldWidget) {
    super.didUpdateWidget(oldWidget);

    final trailerChanged = oldWidget.trailerUrl != widget.trailerUrl;
    if (trailerChanged) {
      _disposeController();
      _videoReady = false;
      _videoFailed = false;
    }

    _syncPlayback();
  }

  Future<void> _ensureController() async {
    if (_controller != null || !_hasPlayableVideo || _isInitializing) return;

    final rawUrl = widget.trailerUrl?.trim();
    if (rawUrl == null || rawUrl.isEmpty) return;

    _isInitializing = true;

    try {
      final controller = VideoPlayerController.networkUrl(Uri.parse(rawUrl));

      await controller.initialize();
      await controller.setLooping(true);
      await controller.setVolume(0);

      if (!mounted) {
        await controller.dispose();
        return;
      }

      _controller = controller;
      _videoReady = true;

      if (_shouldPlay) {
        await controller.play();
      }

      if (mounted) {
        setState(() {});
      }
    } catch (_) {
      _videoFailed = true;
      if (mounted) {
        setState(() {});
      }
    } finally {
      _isInitializing = false;
    }
  }

  Future<void> _syncPlayback() async {
    if (_shouldPlay) {
      await _ensureController();
      if (_controller != null && _controller!.value.isInitialized) {
        await _controller!.play();
      }
    } else {
      if (_controller != null && _controller!.value.isInitialized) {
        await _controller!.pause();
      }
    }
  }

  Future<void> _disposeController() async {
    final controller = _controller;
    _controller = null;

    if (controller != null) {
      await controller.dispose();
    }
  }

  @override
  void dispose() {
    _disposeController();
    super.dispose();
  }

  Widget _buildPoster() {
    return Transform.translate(
      offset: Offset(widget.parallax, 0),
      child: Transform.scale(
        scale: 1.06,
        child: Image.network(
          widget.posterUrl,
          fit: BoxFit.cover,
          loadingBuilder: (context, child, progress) {
            if (progress == null) return child;

            return const ColoredBox(
              color: Colors.black12,
              child: Center(
                child: SizedBox(
                  width: 22,
                  height: 22,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              ),
            );
          },
          errorBuilder: (_, __, ___) {
            return const ColoredBox(
              color: Colors.black26,
              child: Center(
                child: Icon(Icons.broken_image_outlined),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildVideo() {
    final controller = _controller;
    if (!_videoReady || controller == null || !controller.value.isInitialized) {
      return const SizedBox.shrink();
    }

    return Transform.translate(
      offset: Offset(widget.parallax, 0),
      child: Transform.scale(
        scale: 1.06,
        child: FittedBox(
          fit: BoxFit.cover,
          child: SizedBox(
            width: controller.value.size.width,
            height: controller.value.size.height,
            child: VideoPlayer(controller),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: ValueKey(
        'media_preview_${widget.posterUrl}_${widget.trailerUrl}_${widget.highlighted}',
      ),
      onVisibilityChanged: (info) {
        _visibleFraction = info.visibleFraction;
        _syncPlayback();
      },
      child: Stack(
        fit: StackFit.expand,
        children: [
          _buildPoster(),
          if (_hasPlayableVideo)
            AnimatedOpacity(
              duration: const Duration(milliseconds: 220),
              opacity: _videoReady && _shouldPlay ? 1 : 0,
              child: IgnorePointer(
                child: _buildVideo(),
              ),
            ),
        ],
      ),
    );
  }
}