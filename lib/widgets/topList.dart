import 'package:flutter/material.dart';
import 'package:playgroundflutter/data/apis/topList_api.dart';
import 'package:playgroundflutter/model/topList_Model.dart';

class Toplist extends StatefulWidget {
  Toplist({super.key});

  @override
  State<Toplist> createState() => _ToplistState();
}

class _ToplistState extends State<Toplist> {
  late Future<List<ToplistModel>> _future;

  @override
  void initState() {
    super.initState();
    _future = ApiService.fetchTopListModel();
  }

  Future<void> _reload() async {
    setState(() => _future = ApiService.fetchTopListModel());
    await _future; // para o RefreshIndicator saber quando terminou
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: _reload,
      child: FutureBuilder<List<ToplistModel>>(
        future: _future,
        builder: (context, snap) {
          if (snap.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snap.hasError) {
            return Center(
              child: Text('Falha: ${snap.error}'),
            );
          }
          final posts = snap.data!;
          if (posts.isEmpty) {
            return const Center(child: Text('Sem dados'));
          }

          return ListView.builder(
            itemCount: posts.length,
            itemBuilder: (context, i) {
              final movie = posts[i];

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                elevation: 4,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Poster do filme
                    ClipRRect(
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(12),
                        bottomLeft: Radius.circular(12),
                      ),
                      child: movie.posterPath.isNotEmpty
                          ? Image.network(
                              movie.fullPosterUrl,
                              width: 100,
                              height: 150,
                              fit: BoxFit.cover,
                            )
                          : Container(
                              width: 100,
                              height: 150,
                              color: Colors.grey,
                              child: const Icon(Icons.image_not_supported),
                            ),
                    ),

                    // Textos (título, overview, nota)
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // título
                            Text(
                              movie.title,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 8),

                            // overview (sinopse resumida)
                            Text(
                              movie.overview,
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 14,
                                color: Colors.grey,
                              ),
                            ),

                            const SizedBox(height: 8),

                            // nota
                            Row(
                              children: [
                                const Icon(Icons.star,
                                    color: Colors.amber, size: 18),
                                const SizedBox(width: 4),
                                Text(
                                  movie.voteAverage.toString(),
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
