import 'dart:io';

import 'package:dio/dio.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/constants/api_constants.dart';
import '../../../core/network/api_client.dart';

/// Builds the Khmer share message on the server (`api/units/{id}/share_message`: text + photo urls)
/// and opens the phone's share sheet (Telegram, WhatsApp, Facebook, Messenger...) with the photos attached.
class UnitShareRepository {
  final ApiClient _client = ApiClient.instance;

  Future<void> shareUnit(int unitId, {int maxPhotos = 3}) async {
    final response = await _client.get<Map<String, dynamic>>(
      '${ApiConstants.unitsPath}/$unitId/share_message',
    );
    final text = (response.data!['text'] ?? '').toString();
    final urls = ((response.data!['photos'] ?? []) as List)
        .map((e) => e.toString())
        .take(maxPhotos)
        .toList();
    final files = <XFile>[];
    final dir = await getTemporaryDirectory();
    final downloader = Dio();
    for (var i = 0; i < urls.length; i++) {
      try {
        final path = '${dir.path}/share_${unitId}_$i.jpg';
        await downloader.download(urls[i], path);
        if (await File(path).length() > 0) files.add(XFile(path));
      } catch (_) {
        // a photo that cannot be downloaded is skipped; the text still shares
      }
    }
    await SharePlus.instance.share(ShareParams(files: files, text: text));
  }
}
