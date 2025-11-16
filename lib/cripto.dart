class Cripto {
  String id;
  String simbolo;
  String nombre;
  String imagen;
  double precio;
  double cambio24h;

  Cripto({
    required this.id, 
    required this.simbolo, 
    required this.nombre,
    required this.imagen,
    required this.precio,
    required this.cambio24h,
  });

    factory Cripto.fromMap(Map<String, dynamic> map) {
    return Cripto(
      id: map['id'],
      simbolo: map['symbol'],
      nombre: map['name'],
      imagen:map ['image'],
      precio: (map['current_price'] as num).toDouble(),
      cambio24h: (map['price_change_percentage_24h'] as num?)?.toDouble() ?? 0,
    );
  }
}
 