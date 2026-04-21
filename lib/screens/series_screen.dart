import 'package:dman2026/network/api_catholic.dart';
import 'package:flutter/material.dart';

class SeriesScreen extends StatefulWidget {
  const SeriesScreen({super.key});

  @override
  State<SeriesScreen> createState() => _SeriesScreenState();
}
ApiCatholic ? apiCatholic;
class _SeriesScreenState extends State<SeriesScreen> {
  void initState(){
    super.initState();
    apiCatholic = ApiCatholic();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Lista de series'),),
      body: FutureBuilder(
        future: apiCatholic!.getAllCategories(),
        builder: (context, snapshot){
          if(snapshot.hasData){
            return Container();
          }else{
            if(snapshot.hasError){
              return Center(child: Text('Ocurrio un error'),);
            }else{
              return Center(child: CircularProgressIndicator(),);
            }
          }
        }),
    );
  }
}