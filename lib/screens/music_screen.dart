import 'package:flutter/material.dart';
import 'package:smart_yoga_mat_app/database/db_helper.dart';
import 'package:smart_yoga_mat_app/models/audio_file.dart';
import 'package:just_audio/just_audio.dart';

class MusicScreen extends StatefulWidget {
  const MusicScreen({Key? key}) : super(key: key);

  @override
  _MusicScreenState createState() => _MusicScreenState();
}

class _MusicScreenState extends State<MusicScreen> {
  List<AudioFile> audioFiles = [];
  late AudioPlayer _audioPlayer;

  @override
  void initState() {
    super.initState();
    _audioPlayer = AudioPlayer();
    _loadAudioFiles();
  }

  Future<void> _loadAudioFiles() async {
    final dbHelper = DatabaseHelper.instance;
    final audioData = await dbHelper.queryAllAudio();
    setState(() {
      audioFiles = audioData.map((data) => AudioFile.fromMap(data)).toList();
    });
  }

  void _playAudio(String url) async {
    await _audioPlayer.setUrl(url);  // Set URL for playback
    await _audioPlayer.play();  // Play audio
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Choose Music')),
      body: ListView.builder(
        itemCount: audioFiles.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(audioFiles[index].title),
            onTap: () => _playAudio(audioFiles[index].url),
          );
        },
      ),
    );
  }
}
