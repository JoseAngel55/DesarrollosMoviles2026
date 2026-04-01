import 'package:dman2026/firebase/profesores_firestore.dart';
import 'package:flutter/material.dart';

class ProfesoresScreen extends StatefulWidget {
  const ProfesoresScreen({super.key});

  @override
  State<ProfesoresScreen> createState() => _ProfesoresScreenState();
}
final space = SizedBox(height: 5,);
final conName = TextEditingController();
final conEdad = TextEditingController();

ProfesoresFirestore profesoresFirestore = ProfesoresFirestore();

class _ProfesoresScreenState extends State<ProfesoresScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profesores"),
      ),
      body: StreamBuilder(
        stream: profesoresFirestore.getProfesores(),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            return GridView.builder(
              itemCount: snapshot.data!.docs.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio: 0.8),
              itemBuilder: (context, index) {
                return Container(
                    color: Colors.grey,
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 50,
                          backgroundImage: NetworkImage(
                              snapshot.data!.docs[index].get('foto')),
                        ),
                        ListTile(
                          title: (snapshot.data!.docs[index].get('nombre')),
                          subtitle: (snapshot.data!.docs[index]
                              .get('edad'.toString())),
                        ),
                        Row(
                          children: [
                            IconButton(
                              onPressed: () {},
                              icon: Icon(Icons.edit),
                            ),
                            IconButton(
                                onPressed: () {
                                  var alert = AlertDialog(
                                    title: Text('Validar acción'),
                                    content: Text(
                                        'Deseas eliminar el registro ${snapshot.data!.docs[index].get('nombre')}?'),
                                    actions: [
                                      TextButton(
                                          onPressed: () {
                                            profesoresFirestore
                                                .deleteProfesor(snapshot
                                                    .data!.docs[index].id)
                                                .then((value) {
                                              if (value) {
                                                Navigator.pop(context);
                                              }
                                            });
                                          },
                                          child: Text('Si')),
                                      TextButton(
                                          onPressed: () {
                                            Navigator.pop(context);
                                          },
                                          child: Text('No'))
                                    ],
                                  );
                                  showDialog(
                                    context: context,
                                    builder: (context) => alert,
                                  );
                                },
                                icon: Icon(Icons.delete))
                          ],
                        )
                      ],
                    ));
              },
            );
          } else {
            if (snapshot.hasError) {
              return Text('Error: ${snapshot.error}');
            } else {
              return const CircularProgressIndicator();
            }
          }
        },
      ),
    );
    
  }
  void ShowAlert([int? id]){
    var alertDialog = AlertDialog(
      title: Text('Agregar actor'),
      content: Container(
        //height: 260,
        width: 200,
        child: ListView(
          shrinkWrap: true,
          children: [
            TextFormField(
              controller: conName,
              decoration: InputDecoration(
                border: OutlineInputBorder()
              ),
            ),
            space,
            TextFormField(
              readOnly: true,
              controller: conEdad,
              decoration: InputDecoration(
                border: OutlineInputBorder()
              ),
            ),
            space,
            ElevatedButton(
              onPressed: (){
                var data = {
                  "nombre" : conName.text,
                  "edad" : conEdad.text,
                  "foto" : ""
                };
                if(id == null){
                  profesoresFirestore.insertProfesor(data).then((value){
                    if(value){
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Registro Guardado'),)
                      );
                    }else{
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Ocurrió un problema'))
                      );
                    }
                    Navigator.pop(context);
                  }
                );
                }else{
                  data ["id"]= id.toString();
                  profesoresFirestore.updateProfesor(id.toString(), data).then((value){
                    if(value){
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Registro Actualizado'),)
                      );
                    }else{
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Ocurrió un problema'))
                      );
                      }
                  });
                }
              }, 
              child: Text('Guardar')
              )
          ],
        ),
      ),
    );
    showDialog(
      context: context, 
      builder: (context) => alertDialog,
    );
  }


}
