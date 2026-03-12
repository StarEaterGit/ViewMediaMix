import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class DetailBackgroundMedia extends StatefulWidget {
  const DetailBackgroundMedia({
    super.key,
    required this.posterUrl,
    this.trailerUrl,
  });

  final String posterUrl;
  final String? trailerUrl;

  @override
  State<DetailBackgroundMedia> createState() => _DetailBackgroundMediaState();
}

class _DetailBackgroundMediaState extends State<DetailBackgroundMedia> {
  VideoPlayerController? _controller;
  bool _videoReady = false;

  @override
  void initState() {
    super.initState();
    _setupVideoIfPossible();
  }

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

  Future<void> _setupVideoIfPossible() async {
    final trailerUrl = widget.trailerUrl;
    if (!_looksLikeVideoUrl(trailerUrl)) return;

    try {
      final controller = VideoPlayerController.networkUrl(
        Uri.parse(trailerUrl!.trim()),
      );

      await controller.initialize();
      await controller.setLooping(true);
      await controller.setVolume(0);
      await controller.play();

      if (!mounted) {
        await controller.dispose();
        return;
      }

      setState(() {
        _controller = controller;
        _videoReady = true;
      });
    } catch (_) {
      // Fallback остаётся на poster.
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  Widget _buildPoster() {
    return Image.network(
      widget.posterUrl,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => const ColoredBox(
        color: Colors.black,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        _buildPoster(),
        if (_videoReady && _controller != null)
          AnimatedOpacity(
            duration: const Duration(milliseconds: 260),
            opacity: 1,
            child: FittedBox(
              fit: BoxFit.cover,
              child: SizedBox(
                width: _controller!.value.size.width,
                height: _controller!.value.size.height,
                child: VideoPlayer(_controller!),
              ),
            ),
          ),
      ],
    );
  }
}