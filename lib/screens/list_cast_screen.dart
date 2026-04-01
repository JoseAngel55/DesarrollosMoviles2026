import 'package:dman2026/database/cast_db.dart';
import 'package:dman2026/listeners/value_listener.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ListCastScreen extends StatefulWidget {
  const ListCastScreen({super.key});

  @override
  State<ListCastScreen> createState() => _ListCastScreenState();
}
final space = SizedBox(height: 5,);
final conName = TextEditingController();
final conBirth = TextEditingController();
final conGender = TextEditingController();

class _ListCastScreenState extends State<ListCastScreen> {
  CastDb? castDB;
  @override
  void initState() {
    super.initState();
    castDB = CastDb();
    
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Lista de actores'),
        actions: [
          IconButton(
            onPressed: ShowAlert, 
            icon: Icon(Icons.add)
            )
        ],
        ),
      body: ValueListenableBuilder(
        valueListenable: ValueListener.refreshList,
        builder: (context, value, _) {
          return FutureBuilder(
            future: castDB!.SELECT(), 
            builder: (context, snapshot){
              if(snapshot.hasData){
                return ListView.builder(
                  itemCount: snapshot.data!.length,
                  itemBuilder: (context, index) {
                    return Container(
                      margin: EdgeInsets.all(5),
                      height: MediaQuery.of(context).size.height*.1,
                      child: Row(
                        children: [
                          Expanded(child: Text(snapshot.data![index].nameCast!)),
                          InkWell(
                            onTap: (){
                              conName.text = snapshot.data![index].nameCast!;
                              conBirth.text = snapshot.data![index].birthCast!;
                              conGender.text = snapshot.data![index].gender!;
                              ShowAlert(snapshot.data![index].idCast!);
                            },
                            child: Image.asset("assets/editar.png", height: 30,)
                            ),
                          GestureDetector(
                            onTap: (){
                              var alert = AlertDialog(
                                title: Text('Validar acción'),
                                content: Text('Deseas eliminar el registro?'),
                                actions: [
                                  TextButton(onPressed: (){
                                    castDB!.DELETE(snapshot.data![index].idCast!).then((value) {
                                      if(value > 0){
                                        ValueListener.refreshList.value = !ValueListener.refreshList.value;
                                      }
                                    },);
                                    ValueListener.refreshList.value = !ValueListener.refreshList.value;
                                  }, child: Text('Si')),
                                  TextButton(onPressed: (){
                                    Navigator.pop(context);
                                  }, child: Text('No')),
                                ],
                              );
                            },
                           child : Image.asset("assets/delete.png", height: 30,),
                          ),
                        ],
                      ),
                      decoration: BoxDecoration(
                        color: Colors.green,
                        borderRadius: BorderRadius.circular(10)
                      ),
                    );
                  },
                );
              }else{
                if(snapshot.hasError){
                  return Text(snapshot.error.toString());
                }else{
                  return Center(child: CircularProgressIndicator(),);
                }
              }
            }
            );
        }
      ),
    );
  }
  void ShowAlert([int? idCast]){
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
              controller: conBirth,
              decoration: InputDecoration(
                border: OutlineInputBorder()
              ),
              onTap: () async{
                DateTime? birthDate = await showDatePicker(
                  context: context, 
                  firstDate: DateTime.now(), 
                  lastDate: DateTime(2100)
                  );
                  if(birthDate != null) {
                    String formattedDate = DateFormat('yyyy-MM-dd').format(birthDate);
                    setState(() {
                      conBirth.text = formattedDate;
                    });
                    }
              },
            ),
            space,
            TextFormField(
              controller: conGender,
              decoration: InputDecoration(
                border: OutlineInputBorder()
              ),
            ),
            space,
            ElevatedButton(
              onPressed: (){
                var data = {
                  "nameCast" : conName.text,
                  "birthCast" : conBirth.text,
                  "gender": conGender.text
                };
                if(idCast == null){
                  castDB!.INSERT(data).then(
                  (value){
                    if(value > 0){
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Registro Guardado'),)
                      );
                    }else{
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Ocurrió un problema'))
                      );
                      ValueListener.refreshList.value = !ValueListener.refreshList.value;
                    }
                    Navigator.pop(context);
                  }
                );
                }else{
                  data ["idCast"]= idCast.toString();
                  castDB!.UPDATE(data).then((value){
                    if(value > 0){
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Registro Guardado'),)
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