import 'dart:io';

import 'package:audioplayers/audioplayers.dart';
import 'package:dio/dio.dart';
import 'package:path_provider/path_provider.dart';

/// Plays the sound file of a book page. The file is saved on the phone first:
/// it then plays again without internet, and iPhone does not have to stream it.
class BookAudio {
  final _player = AudioPlayer();

  /// Waits until the page is read or stopped. False when it could not be played.
  Future<bool> play(String url, {required bool Function() stillWanted}) async {
    try {
      final file = await _saved(url);
      if (!stillWanted()) return true;
      final done = _player.onPlayerStateChanged.firstWhere(
        (state) =>
            state == PlayerState.completed || state == PlayerState.stopped,
        orElse: () => PlayerState.disposed,
      );
      await _player.play(DeviceFileSource(file.path));
      await done;
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<File> _saved(String url) async {
    // The server gives every new sound a new name, so the name is enough.
    final name = Uri.parse(url).pathSegments.last;
    final folder = await getTemporaryDirectory();
    final file = File('${folder.path}/book_audio_$name');
    if (await file.exists()) return file;
    final part = '${file.path}.part';
    await Dio().download(url, part);
    return File(part).rename(file.path);
  }

  Future<void> stop() => _player.stop();

  Future<void> dispose() => _player.dispose();
}
