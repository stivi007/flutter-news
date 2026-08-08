
import 'package:flutter/material.dart';
import 'package:flutter_news/models/news_models.dart';
import 'package:http/http.dart' as http;

final _URL_NEWS = 'https://newsapi.org/v2';
final _APIKEY = '158e8bbc34734a33886e2307ab9f9e8a';

class NewsServices with ChangeNotifier{

  List<Article> headlines = [];
  List<Article> businessNews = []; 

  NewsServices() {
    getTopHeadlines();
    getBusinessNews(); 
  }
  
  Future<void> getTopHeadlines() async {
    final url = Uri.parse('$_URL_NEWS/top-headlines?country=us&apiKey=$_APIKEY');
    try {
      final resp = await http.get(url);

      if (resp.statusCode == 200) {
        final newResponse = reqResListadoFromJson(resp.body);
        headlines.addAll(newResponse.articles);
        notifyListeners();
      } else {
        debugPrint('Error al cargar las noticias ${resp.statusCode}');
      }

    } catch (e) {
      debugPrint('Excepcion al cargar las noticias $e');
    }
  }


  Future<void> getBusinessNews() async {
    final url = Uri.parse('$_URL_NEWS/top-headlines?country=us&category=business&apiKey=$_APIKEY');
    try {
      final resp = await http.get(url);

      if (resp.statusCode == 200) {
        final newResponse = reqResListadoFromJson(resp.body);
        businessNews.addAll(newResponse.articles);
        notifyListeners();
      } else {
        debugPrint('Error al cargar noticias de business ${resp.statusCode}');
      }

    } catch (e) {
      debugPrint('Excepcion al cargar noticias de business $e');
    }
  }

}