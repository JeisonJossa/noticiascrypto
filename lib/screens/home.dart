import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:noticiascrypto/models/noticia.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<ItemNoticia> noticias = [];
  int newsIndex = 0;

  @override
  void initState() {
    super.initState();
    cargarNoticias();
  }

  Future<void> cargarNoticias() async {
    final dio = Dio();
    try {
      final response = await dio
          .get('https://min-api.cryptocompare.com/data/v2/news/?lang=ES');
      if (response.statusCode == 200) {
        final noticia = Noticia.fromJson(response.data);

        setState(() {
          noticias = noticia.datos;
          noticias.sort((a, b) => b.publicadoEn.compareTo(a.publicadoEn));
        });
      } else {
        //print('Error en la solicitud de noticias');
      }
    } catch (e) {
      //print('Error en la solicitud de noticias: $e');
    }
  }

  String formatDateTime(int timestamp) {
    DateTime dateTime = DateTime.fromMillisecondsSinceEpoch(timestamp * 1000);
    String formattedDateTime =
        "${dateTime.day}/${dateTime.month}/${dateTime.year} ${dateTime.hour}:${dateTime.minute}";
    return formattedDateTime;
  }

  void showNextNews() {
    if (newsIndex < noticias.length - 1) {
      setState(() {
        newsIndex++;
      });
    }
  }

  void showPreviousNews() {
    if (newsIndex > 0) {
      setState(() {
        newsIndex--;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    ItemNoticia? noticia = noticias.isNotEmpty ? noticias[newsIndex] : null;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Noticias Crypto App'),
      ),
      body: Center(
        child: noticia != null
            ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Card(
                    margin: const EdgeInsets.all(8.0),
                    child: ListTile(
                      leading: Image.network(noticia.imageUrl),
                      title: Text(noticia.titulo),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(noticia.cuerpo),
                          Text(
                              "Publicado el: ${formatDateTime(noticia.publicadoEn)}"),
                          Text("URL: ${noticia.url}"),
                          Text("Etiquetas: ${noticia.etiquetas}"),
                          Text("Votos Positivos: ${noticia.votosPositivos}"),
                          Text("Votos Negativos: ${noticia.votosNegativos}"),
                          Text("Categorías: ${noticia.categorias}"),
                          Text("Fuente: ${noticia.fuente}"),
                        ],
                      ),
                      trailing: const Icon(Icons.arrow_forward),
                      onTap: () {
                        // Acción al hacer clic en una noticia
                        // print('Clic en noticia ${noticia.id}');
                      },
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton(
                        onPressed: showPreviousNews,
                        child: const Text('Noticia Anterior'),
                      ),
                      const SizedBox(width: 16.0), // Espacio entre botones
                      ElevatedButton(
                        onPressed: showNextNews,
                        child: const Text('Siguiente Noticia'),
                      ),
                    ],
                  ),
                ],
              )
            : const CircularProgressIndicator(),
      ),
    );
  }
}
