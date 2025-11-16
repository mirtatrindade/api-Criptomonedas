import 'package:api_criptomonedas/api_service.dart';
import 'package:api_criptomonedas/cripto.dart';
import 'package:flutter/material.dart';

class Pag1 extends StatefulWidget {
  const Pag1({super.key});

  @override
  State<Pag1> createState() => _Pag1State();
}

class _Pag1State extends State<Pag1> {
  List<Cripto> criptos = [];
  List<Cripto> filtradas = [];

  ApiService apiService = ApiService();
  String ordenSeleccionado = "ninguno";

  _loadData() async {
    List<Cripto> temp = await apiService.getCripto();
    setState(() {
      criptos = temp;
      filtradas = temp;
    });
  }

  @override
  void initState() {
    _loadData();
    super.initState();
  }

  void filtrar(String texto) {
    texto = texto.toLowerCase();
    setState(() {
      filtradas = criptos.where((c) {
        return c.nombre.toLowerCase().contains(texto) ||
            c.simbolo.toLowerCase().contains(texto);
      }).toList();
    });
    aplicarOrden();
  }

  void aplicarOrden() {
    setState(() {
      if (ordenSeleccionado == "asc") {
        filtradas.sort((a, b) => a.precio.compareTo(b.precio));
      } else if (ordenSeleccionado == "desc") {
        filtradas.sort((a, b) => b.precio.compareTo(a.precio));
      }
    });
  }

  @override
Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(
      title: const Text("CRIPTOMONEDAS"),
      centerTitle: true,
      backgroundColor: Colors.black,
      foregroundColor: Colors.white,
    ),
    body: Column(
      children: [
        // Campo de búsqueda
        Padding(
          padding: const EdgeInsets.all(16),
          child: TextField(
            decoration: const InputDecoration(
              labelText: "Buscar criptomoneda",
              border: OutlineInputBorder(),
            ),
            onChanged: filtrar,
          ),
        ),

        // Ordenar por precio
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              const Text("Ordenar por precio:", style: TextStyle(fontSize: 16)),
              const SizedBox(width: 10),
              DropdownButton<String>(
                value: ordenSeleccionado,
                items: const [
                  DropdownMenuItem(value: "ninguno", child: Text("Ninguno")),
                  DropdownMenuItem(value: "asc", child: Text("Menor a Mayor")),
                  DropdownMenuItem(value: "desc", child: Text("Mayor a Menor")),
                ],
                onChanged: (value) {
                  setState(() {
                    ordenSeleccionado = value!;
                  });
                  aplicarOrden();
                },
              ),
            ],
          ),
        ),

        const SizedBox(height: 10),

        // Titulos de la tabla
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: const [
              Expanded(flex: 2, child: Text("Nombre", style: TextStyle(fontWeight: FontWeight.bold))),
              Expanded(flex: 1, child: Text("Precio USD", style: TextStyle(fontWeight: FontWeight.bold))),
              Expanded(flex: 1, child: Text("Variación 24h", style: TextStyle(fontWeight: FontWeight.bold))),
            ],
          ),
        ),
        const Divider(),

        // Lista de criptos, scrollable
        Expanded(
          child: ListView.builder(
            itemCount: filtradas.length,
            itemBuilder: (ctx, index) {
              final c = filtradas[index];
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                child: Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Row(
                        children: [
                          Image.network(c.imagen, width: 40, height: 40),
                          const SizedBox(width: 8),
                          Text(c.nombre),
                        ],
                      ),
                    ),
                    Expanded(flex: 1, child: Text("USD ${c.precio.toStringAsFixed(2)}")),
                    Expanded(
                      flex: 1,
                      child: Text(
                        "${c.cambio24h.toStringAsFixed(2)}%",
                        style: TextStyle(color: c.cambio24h >= 0 ? Colors.green : Colors.red),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    ),
  );
}
}