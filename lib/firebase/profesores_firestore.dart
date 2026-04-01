import 'package:cloud_firestore/cloud_firestore.dart';

class ProfesoresFirestore {
  FirebaseFirestore _firestore = FirebaseFirestore.instance;

  CollectionReference ? profesoresCollection;

  ProfesoresFirestore() {
    profesoresCollection = _firestore.collection("profesores");
  }
  Future<bool> insertProfesor(Map<String, dynamic> data)async{
    try {
      await profesoresCollection!.doc().set(data);
      return true;
    } catch (e) {
      return false;
    }
  }

  updateProfesor(String id, Map<String, dynamic> data){
    try {
      profesoresCollection!.doc(id).update(data);
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> deleteProfesor(String id)async{
    try{
      profesoresCollection!.doc(id).delete();
      return true;
    } catch (e){
      return false;
    }
  }

  Stream<QuerySnapshot> getProfesores(){
    return profesoresCollection!.snapshots();
  }
}