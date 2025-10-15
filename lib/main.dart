import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Music Playlist App',
      home: const MusicList(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MusicList extends StatelessWidget {
  const MusicList({super.key});

  final List<Map<String, String>> songs = const [
    {'title': 'Shape of You', 'artist': 'Ed Sheeran'},
    {'title': 'Blinding Lights', 'artist': 'The Weeknd'},
    {'title': 'Levitating', 'artist': 'Dua Lipa'},
    {'title': 'Uptown Funk', 'artist': 'Bruno Mars'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Music Playlist')),
      body: ListView.builder(
        itemCount: songs.length,
        itemBuilder: (context, index) {
          final song = songs[index];
          return Card(
            child: ListTile(
              leading: const Icon(Icons.music_note),
              title: Text(song['title']!),
              subtitle: Text(song['artist']!),
              trailing: TextButton(
                child: const Text('Play'),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Now playing ${song['title']}!'),
                    ),
                  );
                },
              ),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      'You selected ${song['title']} by ${song['artist']}.',
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
