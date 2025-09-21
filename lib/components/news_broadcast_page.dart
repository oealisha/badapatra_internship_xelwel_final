import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:marquee/marquee.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Hide DEBUG banner here
      title: 'News Broadcast',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const NewsBroadcastPage(),
    );
  }
}

class NewsBroadcastPage extends StatefulWidget {
  const NewsBroadcastPage({Key? key}) : super(key: key);

  @override
  _NewsBroadcastPageState createState() => _NewsBroadcastPageState();
}

class _NewsBroadcastPageState extends State<NewsBroadcastPage> {
  final AudioPlayer _audioPlayer = AudioPlayer();
  VideoPlayerController? _videoController;
  final Random _random = Random();

  final List<String> _texts = [
    'Breaking: Market hits all-time high!',
    'Weather Alert: Heavy rain expected tomorrow.',
    'Sports: Home team wins championship!',
    'Technology: New smartphone released today.',
  ];

  final List<String> _audioAssets = ['assets/audio/nepali.mp3'];

  final List<String> _videoUrls = [
    'https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4',
    // Replaced with a direct mp4 link for easier testing
  ];

  String _currentText = '';
  String? _currentAudio;
  String? _currentVideo;

  @override
  void initState() {
    super.initState();
    _pickRandom();
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    _videoController?.dispose();
    super.dispose();
  }

  void _pickRandom() {
    _videoController?.dispose();
    final text = _texts[_random.nextInt(_texts.length)];
    final audio = _audioAssets[_random.nextInt(_audioAssets.length)];
    final video = _videoUrls[_random.nextInt(_videoUrls.length)];

    _videoController = VideoPlayerController.network(video)
      ..initialize().then((_) {
        setState(() {});
        _videoController?.setLooping(true);
        _videoController?.play();
      });

    setState(() {
      _currentText = text;
      _currentAudio = audio;
      _currentVideo = video;
    });
  }

  Future<void> _playAudio() async {
    if (_currentAudio != null) {
      await _audioPlayer.play(AssetSource(_currentAudio!));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: const Text('News Broadcast'), centerTitle: true),
      body: Column(
        children: [
          Container(
            color: Colors.blueAccent,
            height: 40,
            child: Marquee(
              text: _currentText,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
              velocity: 50.0,
              blankSpace: 80,
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min, // shrink to fit children
                    children: [
                      if (_videoController != null &&
                          _videoController!.value.isInitialized)
                        AspectRatio(
                          aspectRatio: _videoController!.value.aspectRatio,
                          child: VideoPlayer(_videoController!),
                        ),
                      const SizedBox(height: 16),
                      ElevatedButton.icon(
                        onPressed: _playAudio,
                        icon: const Icon(Icons.play_arrow),
                        label: const Text('Play Audio'),
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: _pickRandom,
                        child: const Text('Next Broadcast'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
