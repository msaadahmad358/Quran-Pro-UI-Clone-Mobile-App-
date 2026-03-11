import 'dart:ui';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:pro/utils/text.dart';

class SleepAudio extends ConsumerStatefulWidget {
  final String imagePath;
  final String titlePath;

  const SleepAudio({
    super.key,
    required this.imagePath,
    required this.titlePath,
  });

  @override
  ConsumerState<SleepAudio> createState() => _SleepAudioState();
}

class _SleepAudioState extends ConsumerState<SleepAudio> {
  late AudioPlayer _player;
  bool isPlaying = false;
  bool _isLoading = true;
  bool _hasError = false;
  String _errorMessage = '';

  Duration _duration = Duration.zero;
  Duration _position = Duration.zero;

  final String audioUrl = 'https://softfingersofficial.site/pro/sample.mp3';

  @override
  void initState() {
    super.initState();
    _player = AudioPlayer();
    _initAudio();
  }

  Future<void> _initAudio() async {
    try {
      setState(() {
        _isLoading = true;
        _hasError = false;
      });

      // Listeners for audio events
      _player.onDurationChanged.listen((Duration d) {
        if (mounted) {
          setState(() => _duration = d);
        }
      });

      _player.onPositionChanged.listen((Duration p) {
        if (mounted) {
          setState(() => _position = p);
        }
      });

      _player.onPlayerStateChanged.listen((PlayerState state) {
        if (mounted) {
          setState(() {
            isPlaying = state == PlayerState.playing;
          });
        }
      });

      _player.onPlayerComplete.listen((_) {
        if (mounted) {
          setState(() {
            _position = Duration.zero;
            isPlaying = false;
          });
        }
      });

      // Set audio source
      await _player.setSourceUrl(audioUrl);

      setState(() {
        _isLoading = false;
      });
    } catch (e) {
      if (mounted) {
        setState(() {
          _hasError = true;
          _errorMessage = 'Failed to load audio: $e';
          _isLoading = false;
        });
      }
    }
  }

  // Play/Pause function
  Future<void> playPause() async {
    if (_hasError) {
      await _initAudio();
      return;
    }

    try {
      if (isPlaying) {
        await _player.pause();
      } else {
        await _player.resume();
      }
    } catch (e) {
      print('Error in playPause: $e');
    }
  }

  // Seek backward by 10 seconds
  void seekBackward() {
    final newPosition = _position - const Duration(seconds: 10);
    _player.seek(newPosition > Duration.zero ? newPosition : Duration.zero);
  }

  // Seek forward by 10 seconds
  void seekForward() {
    final newPosition = _position + const Duration(seconds: 10);
    if (newPosition < _duration) {
      _player.seek(newPosition);
    } else {
      _player.seek(_duration);
    }
  }

  // Seek to specific position
  Future<void> seekToPosition(double value) async {
    await _player.seek(Duration(seconds: value.toInt()));
  }

  // Format duration to MM:SS
  String _format(Duration d) {
    String two(int n) => n.toString().padLeft(2, '0');
    return "${two(d.inMinutes)}:${two(d.inSeconds.remainder(60))}";
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(26),
      child: Container(
        padding: EdgeInsets.only(top: 90, bottom: 10),
        height: MediaQuery.of(context).size.height * 0.95,
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(widget.imagePath),
            fit: BoxFit.cover,
          ),
        ),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 200, sigmaY: 200),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                const SizedBox(height: 40),

                /// Image
                Container(
                  height: 350,
                  width: 350,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    image: DecorationImage(
                      image: AssetImage(widget.imagePath),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                const SizedBox(height: 50),

                /// Title
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          widget.titlePath,
                          style: NormalText(context).copyWith(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 10),
                      const CircleAvatar(
                        radius: 12,
                        backgroundColor: Colors.white,
                        child: Icon(CupertinoIcons.ellipsis, size: 16),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),

                /// Slider
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.9,
                  child: Slider(
                    min: 0,
                    max: _duration.inSeconds > 0
                        ? _duration.inSeconds.toDouble()
                        : 1.0,
                    value: _position.inSeconds
                        .clamp(
                          0,
                          _duration.inSeconds > 0 ? _duration.inSeconds : 1,
                        )
                        .toDouble(),
                    onChanged: (v) async {
                      await seekToPosition(v);
                    },
                    activeColor: Colors.white,
                    inactiveColor: Colors.white24,
                  ),
                ),

                /// Time
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _format(_position),
                        style: NormalText(
                          context,
                        ).copyWith(color: Colors.white),
                      ),
                      Text(
                        _format(_duration),
                        style: NormalText(
                          context,
                        ).copyWith(color: Colors.white),
                      ),
                    ],
                  ),
                ),

                /// Loading/Error States
                if (_isLoading)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Text(
                      'Loading audio...',
                      style: NormalText(
                        context,
                      ).copyWith(color: Colors.white70, fontSize: 14),
                    ),
                  ),

                if (_hasError)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Text(
                      _errorMessage,
                      style: NormalText(
                        context,
                      ).copyWith(color: Colors.red, fontSize: 14),
                      textAlign: TextAlign.center,
                    ),
                  ),
                const SizedBox(height: 30),

                /// Controls
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      icon: const Icon(
                        CupertinoIcons.backward_fill,
                        size: 36,
                        color: Colors.white,
                      ),
                      onPressed: _isLoading ? null : seekBackward,
                    ),

                    const SizedBox(width: 30),

                    _isLoading
                        ? const SizedBox(
                            width: 24,
                            height: 24,
                            child: CircularProgressIndicator(
                              valueColor: AlwaysStoppedAnimation<Color>(
                                Colors.white,
                              ),
                              strokeWidth: 2,
                            ),
                          )
                        : IconButton(
                            icon: Icon(
                              isPlaying
                                  ? CupertinoIcons.pause_fill
                                  : CupertinoIcons.play_fill,
                              size: 58,
                              color: Colors.white,
                            ),
                            onPressed: playPause,
                          ),

                    const SizedBox(width: 30),

                    IconButton(
                      icon: const Icon(
                        CupertinoIcons.forward_fill,
                        size: 36,
                        color: Colors.white,
                      ),
                      onPressed: _isLoading ? null : seekForward,
                    ),
                  ],
                ),
                Spacer(),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 80,
                    vertical: 30,
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Column(
                        children: [
                          Icon(
                            CupertinoIcons.globe,
                            color: CupertinoColors.systemGrey4,
                          ),
                          Text(
                            'English',
                            style: NormalText(
                              context,
                            ).copyWith(color: CupertinoColors.systemGrey4),
                          ),
                        ],
                      ),
                      Column(
                        children: [
                          Icon(
                            Icons.connected_tv_rounded,
                            color: CupertinoColors.systemGrey4,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
