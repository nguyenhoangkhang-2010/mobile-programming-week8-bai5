import 'package:audioplayers/audioplayers.dart';

class AudioService {
  final AudioPlayer _player = AudioPlayer();

  Stream<Duration> get positionStream => _player.onPositionChanged;
  Stream<Duration> get durationStream => _player.onDurationChanged;
  Stream<void> get onComplete => _player.onPlayerComplete;

  Future<void> play(String path) async {
    await _player.play(AssetSource(path)); 
  }
  Future<void> pause() async => await _player.pause();
  Future<void> resume() async => await _player.resume();
  Future<void> seek(Duration position) async => await _player.seek(position);
}