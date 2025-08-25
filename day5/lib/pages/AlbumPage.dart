import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../models/Album.dart';

class AlbumPage extends StatefulWidget {
  const AlbumPage({super.key});

  @override
  State<AlbumPage> createState() => _AlbumPageState();
}

class _AlbumPageState extends State<AlbumPage> {
  Album? album;
  List<Album> albumList = [];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text("Aplbum Page"),
        ),
        body:
        albumList.isEmpty?Center(child: CircularProgressIndicator(),): ListView.builder(
            itemCount: albumList.length,
            itemBuilder: (context, i) {
              return Text(albumList[i].title??"-----");
            })
        // Center(child:album==null? CircularProgressIndicator(): Column(
        //   mainAxisSize: MainAxisSize.min,
        //   children: [
        //     Text(album!.title),
        //     Text("${album!.id}"),
        //     Text("${album!.userId}")
        //
        //   ],
        // ),)
        );
  }

  fetchAlbum() async {
    http.Response response = await http
        .get(Uri.parse("https://jsonplaceholder.typicode.com/albums/1"));
    if (response.statusCode == 200) {
      print(response.body);
      setState(() {
        album = Album.fromJson(jsonDecode(response.body));
      });
      print("album ${album!.title}");
    }
  }

  fetchAlbums() async {
    http.Response response = await http
        .get(Uri.parse("https://jsonplaceholder.typicode.com/albums"));
    if (response.statusCode == 200) {
      print(response.body);
      List res = jsonDecode(response.body);
      setState(() {
        for (int i = 0; i < res.length; i++) {
          albumList.add(Album.fromJson(res[i]));
        }
        // album=Album.fromJson(jsonDecode(response.body));
      });
    }
  }

  @override
  void initState() {
    fetchAlbums();
  }
}
