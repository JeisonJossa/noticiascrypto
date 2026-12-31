class Noticia {
  int tipo;
  String mensaje;
  List<ItemNoticia> datos;

  Noticia({
    required this.tipo,
    required this.mensaje,
    required this.datos,
  });

  factory Noticia.fromJson(Map<String, dynamic> json) {
    List<dynamic> dataList = json['Data'] ?? [];
    List<ItemNoticia> itemsNoticia =
        dataList.map((item) => ItemNoticia.fromJson(item)).toList();

    return Noticia(
      tipo: json['Type'],
      mensaje: json['Message'],
      datos: itemsNoticia,
    );
  }
}

class ItemNoticia {
  String id;
  String guid;
  int publicadoEn;
  String imageUrl;
  String titulo;
  String url;
  String cuerpo;
  String etiquetas;
  String idioma;
  int votosPositivos;
  int votosNegativos;
  String categorias;
  InformacionFuente infoFuente;
  String fuente;

  ItemNoticia({
    required this.id,
    required this.guid,
    required this.publicadoEn,
    required this.imageUrl,
    required this.titulo,
    required this.url,
    required this.cuerpo,
    required this.etiquetas,
    required this.idioma,
    required this.votosPositivos,
    required this.votosNegativos,
    required this.categorias,
    required this.infoFuente,
    required this.fuente,
  });

  factory ItemNoticia.fromJson(Map<String, dynamic> json) {
    return ItemNoticia(
      id: json['id'],
      guid: json['guid'],
      publicadoEn: json['published_on'],
      imageUrl: json['imageurl'],
      titulo: json['title'],
      url: json['url'],
      cuerpo: json['body'],
      etiquetas: json['tags'],
      idioma: json['lang'],
      votosPositivos: int.parse(json['upvotes']),
      votosNegativos: int.parse(json['downvotes']),
      categorias: json['categories'],
      infoFuente: InformacionFuente.fromJson(json['source_info']),
      fuente: json['source'],
    );
  }
}

class InformacionFuente {
  String nombre;
  String img;
  String idioma;

  InformacionFuente({
    required this.nombre,
    required this.img,
    required this.idioma,
  });

  factory InformacionFuente.fromJson(Map<String, dynamic> json) {
    return InformacionFuente(
      nombre: json['name'],
      img: json['img'],
      idioma: json['lang'],
    );
  }
}
