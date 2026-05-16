import 'package:flutter/material.dart';
import 'package:tess/models/model_photos.dart';
import 'package:tess/services/api_service.dart';
import 'package:tess/pages/page_photos_detail.dart';

class PagePhotosJson extends StatefulWidget {
  const PagePhotosJson({super.key});

  @override
  State<PagePhotosJson> createState() => _PagePhotosJsonState();
}

class _PagePhotosJsonState extends State<PagePhotosJson> {
  late Future<List<ModelPhotos>> futurePhotos;
  List<ModelPhotos> _photos = [];
  List<ModelPhotos> _filteredPhotos = [];

  @override
  void initState() {
    super.initState();
    futurePhotos = ApiService.fetchDataPhotos();
    futurePhotos.then((data) {
      setState(() {
        _photos = data;
        _filteredPhotos = data;
      });
    });
  }

  void _search(String query) {
    setState(() {
      _filteredPhotos = _photos.where((p) =>
          p.title.toLowerCase().contains(query.toLowerCase())
      ).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Photos Json"),
        backgroundColor: Colors.redAccent,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              onChanged: _search,
              decoration: const InputDecoration(
                labelText: "Search photo",
                border: OutlineInputBorder(),
              ),
            ),
          ),
          Expanded(
            child: FutureBuilder<List<ModelPhotos>>(
              future: futurePhotos,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return const Center(child: Text("Terjadi Kesalahan"));
                }

                return GridView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: _filteredPhotos.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    childAspectRatio: 3 / 4,
                  ),
                  itemBuilder: (context, index) {
                    final photo = _filteredPhotos[index];

                    return InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                PagePhotosDetail(photo: photo),
                          ),
                        );
                      },
                      child: Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        elevation: 4,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: ClipRRect(
                                borderRadius: const BorderRadius.vertical(
                                  top: Radius.circular(10),
                                ),
                                child: Image.network(
                                  photo.randomImage,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(10),
                              child: Text(
                                photo.title,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.redAccent,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
