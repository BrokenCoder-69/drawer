import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

// Plays one audio file from a URL, with play/pause/stop controls.
class AudioScreen extends StatefulWidget {
  const AudioScreen({super.key});

  @override
  State<AudioScreen> createState() => _AudioScreenState();
}

class _AudioScreenState extends State<AudioScreen> {
  // AudioPlayer manages loading and playback — similar role to
  // VideoPlayerController, just without any video frames to draw.
  final AudioPlayer _audioPlayer = AudioPlayer();

  // Tracks what the player is currently doing (playing/paused/stopped),
  // so we know which icon and text to show.
  PlayerState _playerState = PlayerState.stopped;

  static const String _audioUrl =
      'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3';

  @override
  void initState() {
    super.initState();

    // onPlayerStateChanged is a Stream — it fires every time the player's
    // state changes (e.g. user pressed pause, or the song finished).
    // 'listen' attaches a callback that runs each time a new value arrives.
    _audioPlayer.onPlayerStateChanged.listen((state) {
      setState(() {
        _playerState = state;
      });
    });
  }

  @override
  void dispose() {
    // Same cleanup pattern as the video/text controllers — release resources.
    _audioPlayer.dispose();
    super.dispose();
  }

  Future<void> _playPause() async {
    if (_playerState == PlayerState.playing) {
      await _audioPlayer.pause();
    } else {
      // UrlSource tells the player where to stream the audio from.
      await _audioPlayer.play(UrlSource(_audioUrl));
    }
  }

  Future<void> _stop() async {
    await _audioPlayer.stop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Audio')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.music_note, size: 80, color: Colors.teal),
            const SizedBox(height: 16),
            Text(
              _playerState == PlayerState.playing ? 'Playing...' : 'Paused / Stopped',
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  iconSize: 48,
                  icon: Icon(
                    _playerState == PlayerState.playing ? Icons.pause_circle : Icons.play_circle,
                  ),
                  onPressed: _playPause,
                ),
                const SizedBox(width: 16),
                IconButton(
                  iconSize: 48,
                  icon: const Icon(Icons.stop_circle),
                  onPressed: _stop,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}