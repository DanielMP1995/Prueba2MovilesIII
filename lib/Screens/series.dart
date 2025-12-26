import 'package:flutter/material.dart';
import '../services/api_service.dart';
import 'app_drawer.dart';

class SeriesScreen extends StatelessWidget {
  const SeriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final api = ApiService();

    return Scaffold(
      appBar: AppBar(title: const Text('Series')),
      drawer: const AppDrawer(),
      body: FutureBuilder<List<dynamic>>(
        future: api.getSeries(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final series = snapshot.data!;

          return ListView.builder(
            itemCount: series.length,
            itemBuilder: (context, index) {
              final s = series[index];

              return Card(
                margin: const EdgeInsets.all(8),
                child: ListTile(
                  leading: Image.network(s['info']['imagen']),
                  title: Text(s['titulo']),
          subtitle: Text(s['descripcion']),
                  onTap: () {
        showDialog(
            context: context,
               builder: (_) => AlertDialog(
               title: Text(s['titulo']),
            content: Column(
              mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
             children: [
                            Text("Año: ${s['anio']}"),
                Text("Temporadas: ${s['metadata']['temporadas']}"),
                 Text("Creador: ${s['metadata']['creador']}"),
                            TextButton(
                              onPressed: () {
                Navigator.pop(context);
            },          child: const Text("Cerrar"),
               )
                 ],
               ),
            ),
         );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
