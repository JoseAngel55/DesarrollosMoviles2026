import 'package:dio/dio.dart';
import 'package:dman2026/models/series_model.dart';
import 'package:dman2026/utils/strings_app.dart';
import 'package:async/async.dart';

class ApiCatholic {
  Dio dio = Dio();
  Future<List<SeriesDao>> getSeries(int idSerie) async{
    final response = await dio.get('${StringsApp.url_base}json/categories/$idSerie.json');
    final res = response.data['series'] as List;
    return res.map((series)=> SeriesDao.fromMap(series)).toList();
  }

  Future<List<List<SeriesDao>>> getAllCategories() async{
    final FutureGroup<List<SeriesDao>> futureGroup = FutureGroup();
    futureGroup.add(getSeries(2));
    futureGroup.add(getSeries(3));
    futureGroup.add(getSeries(4));
    futureGroup.add(getSeries(5));
    futureGroup.close();

    return await futureGroup.future;
  }
}