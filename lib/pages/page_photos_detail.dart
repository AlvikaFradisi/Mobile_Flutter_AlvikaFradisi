import 'package:flutter/material.dart';
import 'package:tess/models/model_photos.dart';

class PagePhotosDetail extends StatelessWidget {
  final ModelPhotos photo;

  const PagePhotosDetail({super.key, required this.photo});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Photo Detail")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              photo.url,
              errorBuilder: (context, error, stackTrace) {
                return Image.network(photo.randomImage);
              },
            ),
            const SizedBox(height: 16),
            Text("Title: ${photo.title}", style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 8),
            Text("Album ID: ${photo.albumId}"),
            Text("Photo ID: ${photo.id}"),
            const SizedBox(height: 8),
            Image.network(
              photo.thumbnailUrl,
              errorBuilder: (context, error, stackTrace) {
                return const Icon(Icons.broken_image, size: 50, color: Colors.grey);
              },
            ),
          ],
        ),
      ),
    );
  }
}
