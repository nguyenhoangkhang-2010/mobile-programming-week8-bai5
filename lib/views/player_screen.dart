import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/music_provider.dart';

class PlayerScreen extends StatelessWidget {
  const PlayerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<MusicProvider>(context);
    final song = provider.currentSong!;

    return Scaffold(
      backgroundColor: const Color(0xFF0F0F0F),
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0),
      body: Column(
        children: [
          const SizedBox(height: 20),
          Center(
            child: Container(
              width: 300, height: 300,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                boxShadow: [BoxShadow(color: Colors.cyanAccent.withOpacity(0.2), blurRadius: 30)],
                image: DecorationImage(image: AssetImage(song.imageUrl), fit: BoxFit.cover),
              ),
            ),
          ),
          const SizedBox(height: 50),
          Text(song.title, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white)),
          Text(song.artist, style: const TextStyle(fontSize: 18, color: Colors.grey)),
          const Spacer(),
          Slider(
            activeColor: Colors.cyanAccent,
            inactiveColor: Colors.white12,
            value: provider.position.inSeconds.toDouble(),
            max: provider.duration.inSeconds.toDouble() > 0 ? provider.duration.inSeconds.toDouble() : 1.0,
            onChanged: (val) => provider.seek(val),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(_formatTime(provider.position)),
                Text(_formatTime(provider.duration)),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              IconButton(icon: const Icon(Icons.skip_previous, size: 40), onPressed: () => provider.previous()),
              IconButton(
                icon: Icon(provider.isPlaying ? Icons.pause_circle_filled : Icons.play_circle_filled, size: 80, color: Colors.cyanAccent),
                onPressed: () => provider.togglePlay(),
              ),
              IconButton(icon: const Icon(Icons.skip_next, size: 40), onPressed: () => provider.next()),
            ],
          ),
          const SizedBox(height: 50),
        ],
      ),
    );
  }

  String _formatTime(Duration d) => d.toString().split('.').first.padLeft(8, "0").substring(3);
}