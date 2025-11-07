import 'package:api20252/album.dart';
import 'package:api20252/api_service.dart';
import 'package:flutter/material.dart';

class Pag1 extends StatefulWidget {
  const Pag1({super.key});

  @override
  State<Pag1> createState() => _Pag1State();
}

class _Pag1State extends State<Pag1> {
  List<Album> albuns = [];
  ApiService apiService = ApiService();

  _loadData() async {
    List<Album> temp = await apiService.getAlbum();
    setState(() {
      albuns = temp;
    });
  }

  _createAlbum() async {
    Album? a =
        await apiService.createAlbum(Album(userId: 1, id: 2, title: "teste"));
  }

  _updateAlbum() async {
    Album? a = await apiService.updateAlbum(
        Album(userId: 1, id: 2, title: "teste"), 1);
  }

  _deleteAlbum() async {
    await apiService.deleteAlbum(1);
  }

  @override
  void initState() {
    _loadData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
        title: const Text("App API"),
      ),
      body: ListView.builder(
          itemCount: albuns.length,
          itemBuilder: (ctx, index) {
            return ListTile(
              title: Text(albuns[index].title),
            );
          }),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(onPressed: _createAlbum),
          const SizedBox(
            height: 10,
          ),
          FloatingActionButton(onPressed: _updateAlbum),
          const SizedBox(
            height: 10,
          ),
          FloatingActionButton(onPressed: _deleteAlbum),
        ],
      ),
    );
  }
}
