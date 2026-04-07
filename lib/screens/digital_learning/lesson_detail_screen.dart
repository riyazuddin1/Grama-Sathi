import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:video_player/video_player.dart';

import '../../providers/app_settings_provider.dart';
import '../../providers/progress_provider.dart';
import '../../services/content/content_service.dart';
import '../../services/tts/tts_service.dart';
import '../../utils/app_localizations.dart';
import '../../widgets/gradient_scaffold.dart';
import '../../widgets/info_banner.dart';
import '../../widgets/primary_button.dart';

class LessonDetailScreen extends StatefulWidget {
  const LessonDetailScreen({super.key, required this.lessonId});

  final String lessonId;

  @override
  State<LessonDetailScreen> createState() => _LessonDetailScreenState();
}

class _LessonDetailScreenState extends State<LessonDetailScreen> {
  VideoPlayerController? _controller;
  bool _videoReady = false;
  String? _videoError;

  @override
  void initState() {
    super.initState();
    _initVideo();
  }

  Future<void> _initVideo() async {
    final content = context.read<ContentService>();
    final lesson = content.lessonById(widget.lessonId);
    final url = lesson.videoUrl;
    if (url == null || url.isEmpty) return;
    try {
      final c = VideoPlayerController.networkUrl(Uri.parse(url));
      await c.initialize();
      c.setLooping(true);
      setState(() {
        _controller = c;
        _videoReady = true;
      });
    } catch (e) {
      setState(() => _videoError = e.toString());
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final lesson = context.watch<ContentService>().lessonById(widget.lessonId);
    final progress = context.watch<ProgressProvider>();
    final settings = context.watch<AppSettingsProvider>();
    final tts = context.read<TtsService>();
    final completed = progress.lessonCompleted[lesson.id] == true;

    return GradientScaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(lesson.title),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.primaryContainer.withValues(alpha: 0.6),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Icon(lesson.icon, color: Theme.of(context).colorScheme.primary),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          lesson.shortDescription,
                          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Icon(
                        completed ? Icons.verified_rounded : Icons.school_rounded,
                        color: completed ? const Color(0xFF2E7D32) : Theme.of(context).colorScheme.primary,
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  if (_videoError != null) ...[
                    InfoBanner(text: _videoError!, icon: Icons.ondemand_video_rounded),
                    const SizedBox(height: 12),
                  ],
                  _LessonVideo(
                    controller: _controller,
                    ready: _videoReady,
                  ),
                  const SizedBox(height: 14),
                  Text(
                    lesson.body,
                    style: const TextStyle(fontSize: 14.5, height: 1.35, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    'Tips',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w900,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  ...lesson.tips.map((x) => _Bullet(text: x)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: PrimaryButton(
                  label: t.tr('lesson_audio'),
                  icon: Icons.volume_up_rounded,
                  onPressed: settings.ttsEnabled
                      ? () => tts.speak(
                            '${lesson.title}. ${lesson.body}. ${lesson.tips.join('. ')}',
                            languageCode: settings.locale?.languageCode,
                          )
                      : null,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: PrimaryButton(
                  label: completed ? 'Completed' : 'Mark done',
                  icon: completed ? Icons.check_circle_rounded : Icons.check_rounded,
                  onPressed: () async {
                    await progress.markLessonCompleted(lesson.id, !completed);
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _LessonVideo extends StatelessWidget {
  const _LessonVideo({required this.controller, required this.ready});

  final VideoPlayerController? controller;
  final bool ready;

  @override
  Widget build(BuildContext context) {
    final c = controller;
    if (c == null || !ready) {
      return Container(
        height: 190,
        decoration: BoxDecoration(
          color: const Color(0xFF111827),
          borderRadius: BorderRadius.circular(18),
        ),
        child: const Center(
          child: Icon(Icons.ondemand_video_rounded, color: Colors.white, size: 46),
        ),
      );
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: AspectRatio(
        aspectRatio: c.value.aspectRatio,
        child: Stack(
          alignment: Alignment.center,
          children: [
            VideoPlayer(c),
            Positioned(
              bottom: 8,
              left: 8,
              right: 8,
              child: VideoProgressIndicator(c, allowScrubbing: true, colors: VideoProgressColors(
                playedColor: Theme.of(context).colorScheme.primary,
                bufferedColor: Colors.white30,
                backgroundColor: Colors.white12,
              )),
            ),
            InkWell(
              onTap: () => c.value.isPlaying ? c.pause() : c.play(),
              child: Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.85),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Icon(
                  c.value.isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                  size: 34,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Bullet extends StatelessWidget {
  const _Bullet({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 6),
            child: Icon(Icons.check_circle_rounded, size: 18, color: Color(0xFF5B5FEF)),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontWeight: FontWeight.w600, height: 1.3),
            ),
          ),
        ],
      ),
    );
  }
}

