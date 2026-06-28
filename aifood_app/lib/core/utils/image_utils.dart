import 'dart:io';
import 'dart:typed_data';
import 'package:image/image.dart' as img;

class ImageUtils {
  static const int targetImageSize = 224;
  static const double normalizeMin = 0.0;
  static const double normalizeMax = 1.0;

  static Future<List<List<List<List<double>>>>> preprocessImage(String imagePath) async {
    try {
      // Read image file
      final imageFile = File(imagePath);
      final imageBytes = await imageFile.readAsBytes();

      // Decode image
      final originalImage = img.decodeImage(imageBytes);
      if (originalImage == null) {
        throw Exception('Failed to decode image');
      }

      // Resize to 224x224
      final resizedImage = img.copyResize(
        originalImage,
        width: targetImageSize,
        height: targetImageSize,
      );

      // Convert to tensor format [1, 224, 224, 3] with normalization
      final List<List<List<List<double>>>> tensor = [];
      final List<List<List<double>>> batch = [];

      for (int y = 0; y < targetImageSize; y++) {
        final row = <List<double>>[];
        for (int x = 0; x < targetImageSize; x++) {
          final pixel = resizedImage.getPixelSafe(x, y);
          final r = (pixel.r as int) / 255.0; // Normalize to [0, 1]
          final g = (pixel.g as int) / 255.0;
          final b = (pixel.b as int) / 255.0;
          row.add([r, g, b]);
        }
        batch.add(row);
      }

      tensor.add(batch);
      return tensor;
    } catch (e) {
      throw Exception('Image preprocessing failed: $e');
    }
  }

  static Future<Uint8List?> cropAndResizeImage(String imagePath) async {
    try {
      final imageFile = File(imagePath);
      final imageBytes = await imageFile.readAsBytes();
      final image = img.decodeImage(imageBytes);

      if (image == null) return null;

      // Resize to 224x224
      final resized = img.copyResize(
        image,
        width: targetImageSize,
        height: targetImageSize,
      );

      // Encode back to bytes
      return Uint8List.fromList(img.encodeJpg(resized));
    } catch (e) {
      throw Exception('Failed to crop and resize image: $e');
    }
  }

  static Future<String> getImageMimeType(String imagePath) async {
    try {
      final file = File(imagePath);
      final bytes = await file.readAsBytes();

      if (bytes.length > 3) {
        if (bytes[0] == 0xFF && bytes[1] == 0xD8) return 'image/jpeg';
        if (bytes[0] == 0x89 && bytes[1] == 0x50) return 'image/png';
      }

      return 'image/jpeg';
    } catch (e) {
      return 'image/jpeg';
    }
  }
}
