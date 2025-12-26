import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';
import 'app_drawer.dart';

class ComentariosScreen extends StatefulWidget {
  const ComentariosScreen({super.key});
  @override
  State<ComentariosScreen> createState() => _ComentariosScreenState();
}

class _ComentariosScreenState extends State<ComentariosScreen> {
  var serie = TextEditingController();
  var comentario = TextEditingController();
  var db = FirebaseDatabase.instance.ref('comentarios');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Comentarios')),
      drawer: AppDrawer(),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(10),
            child: TextField(controller: serie, decoration: InputDecoration(labelText: 'Serie')),
          ),
          Padding(
            padding: EdgeInsets.all(10),
            child: TextField(controller: comentario, decoration: InputDecoration(labelText: 'Comentario')),
          ),
          ElevatedButton(
            onPressed: () async {
              if (serie.text=='' || comentario.text=='') {
                showDialog(context: context, builder: (_) => AlertDialog(content: Text('LLENA LOS CAMPOS')));
                return;
              }
              db.push().set({'serie': serie.text, 'comentario': comentario.text});
              showDialog(context: context, builder: (_) => AlertDialog(content: Text('Guardado!')));
              serie.clear();
              comentario.clear();
            },
            child: Text('Guardar'),
          ),
        ],
      ),
    );
  }
}
