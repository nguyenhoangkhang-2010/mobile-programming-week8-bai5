import 'package:flutter/material.dart';
import '../models/song.dart';
import '../services/audio_service.dart';

class MusicProvider extends ChangeNotifier {
  final AudioService _audioService = AudioService();
  
  final List<Song> _playlist = [
    Song(
      id: '1', 
      title: 'Có hẹn với thanh xuân', 
      artist: 'MONSTAR', 
      audioUrl: 'music/cohenvoithanhxuan.mp3',
      imageUrl: 'assets/images/cohenvoithanhxuan.jpg'
    ),
    Song(
      id: '2', 
      title: 'Suýt nữa thì', 
      artist: 'Andiez', 
      audioUrl: 'music/cohenvoithanhxuan.mp3',
      imageUrl: 'assets/images/suytnuathi.jpg'
    ),
    Song(
      id: '3', 
      title: 'Cheating on you', 
      artist: 'Charlie Puth', 
      audioUrl: 'music/cheatingonyou.mp3',
      imageUrl: 'assets/images/cheatingonyou.jpg'
    ),
  ];

  int _currentIndex = -1;
  bool _isPlaying = false;
  Duration _position = Duration.zero;
  Duration _duration = Duration.zero;

  MusicProvider() {
    _audioService.positionStream.listen((p) { _position = p; notifyListeners(); });
    _audioService.durationStream.listen((d) { _duration = d; notifyListeners(); });
    _audioService.onComplete.listen((_) => next());
  }

  List<Song> get playlist => _playlist;
  Song? get currentSong => _currentIndex != -1 ? _playlist[_currentIndex] : null;
  bool get isPlaying => _isPlaying;
  Duration get position => _position;
  Duration get duration => _duration;

  void play(int index) {
    _currentIndex = index;
    _audioService.play(_playlist[index].audioUrl);
    _isPlaying = true;
    notifyListeners();
  }

  void togglePlay() {
    if (_isPlaying) _audioService.pause(); else _audioService.resume();
    _isPlaying = !_isPlaying;
    notifyListeners();
  }

  void next() {
    if (_currentIndex < _playlist.length - 1) play(_currentIndex + 1);
  }

  void previous() {
    if (_currentIndex > 0) play(_currentIndex - 1);
  }

  void seek(double seconds) => _audioService.seek(Duration(seconds: seconds.toInt()));
}