import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';

class ImageStorageService {
  static final ImageStorageService _instance = ImageStorageService._internal();
  factory ImageStorageService() => _instance;
  ImageStorageService._internal();

  Future<Directory> get _imageCacheDirectory async {
    final appDir = await getApplicationDocumentsDirectory();
    final imageDir = Directory('${appDir.path}/image_cache');
    if (!await imageDir.exists()) {
      await imageDir.create(recursive: true);
    }
    return imageDir;
  }

  Future<Directory> get _favouritesImageDirectory async {
    final appDir = await getApplicationDocumentsDirectory();
    final favouritesDir = Directory('${appDir.path}/favourites_images');
    if (!await favouritesDir.exists()) {
      await favouritesDir.create(recursive: true);
    }
    return favouritesDir;
  }

  String _getFileNameFromUrl(String imageUrl) {
    final uri = Uri.parse(imageUrl);
    final pathSegments = uri.pathSegments;
    final fileName = pathSegments.isNotEmpty ? pathSegments.last : 'image';

    return fileName;
  }

  Future<String?> downloadAndSaveImageToCache(String imageUrl) async {
    try {
      final response = await http.get(Uri.parse(imageUrl));

      if (response.statusCode == 200) {
        final imageDir = await _imageCacheDirectory;
        final fileName = _getFileNameFromUrl(imageUrl);
        final file = File('${imageDir.path}/$fileName');

        await file.writeAsBytes(response.bodyBytes);
        return file.path;
      }
    } catch (e) {
      rethrow;
    }
    return null;
  }

  Future<String?> downloadAndSaveToFavourites(String imageUrl) async {
    try {
      final response = await http.get(Uri.parse(imageUrl));

      if (response.statusCode == 200) {
        final favouritesDir = await _favouritesImageDirectory;
        final fileName = _getFileNameFromUrl(imageUrl);
        final file = File('${favouritesDir.path}/$fileName');

        await file.writeAsBytes(response.bodyBytes);
        return file.path;
      }
    } catch (e) {
      rethrow;
    }
    return null;
  }

  Future<void> clearImageCache() async {
    try {
      final imageDir = await _imageCacheDirectory;
      if (await imageDir.exists()) {
        await imageDir.delete(recursive: true);
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<void> deleteFromFavourites(String imageUrl) async {
    try {
      final favouritesDir = await _favouritesImageDirectory;
      final fileName = _getFileNameFromUrl(imageUrl);
      final file = File('${favouritesDir.path}/$fileName');

      if (await file.exists()) {
        await file.delete();
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<String?> copyToFavourites(String sourcePath) async {
    try {
      final sourceFile = File(sourcePath);
      if (!await sourceFile.exists()) {
        return null;
      }

      final favouritesDir = await _favouritesImageDirectory;
      final fileName = sourcePath.split('/').last;
      final destinationPath = '${favouritesDir.path}/$fileName';

      await sourceFile.copy(destinationPath);
      return destinationPath;
    } catch (e) {
      return null;
    }
  }
}
