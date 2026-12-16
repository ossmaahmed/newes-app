import 'package:dio/dio.dart';
import 'package:news_app/models/news_model.dart';

class NewsService{
  // Get a free key at https://newsapi.org and pass it at build time:
  //   flutter run --dart-define=NEWS_API_KEY=<your_key>
  static const String _apiKey = String.fromEnvironment('NEWS_API_KEY');
  Dio dio = Dio();

  Future<List<NewsModel>> getHttp({required String category }) async {
    Response response = await dio.get('https://newsapi.org/v2/top-headlines?country=us&apiKey=$_apiKey&category=$category');
    Map<String , dynamic> jsonData = response.data;
    List<dynamic> articles = jsonData['articles'];
    List<NewsModel> newsList = [];
    for(var article in articles ){
      NewsModel newsModel = NewsModel.fromJson(article);
      newsList.add(newsModel);

    }
    return newsList;
  }

  Future<List<NewsModel>> getHttpSearch({required String search}) async {
    Response response = await dio.get('https://newsapi.org/v2/everything?q=$search&apiKey=$_apiKey');
    Map<String , dynamic> jsonData = response.data;
    List<dynamic> articles = jsonData['articles'];
    List<NewsModel> newsList = [];
    for(var article in articles ){
      NewsModel newsModel = NewsModel.fromJson(article);
      newsList.add(newsModel);

    }
    return newsList;
  }
}