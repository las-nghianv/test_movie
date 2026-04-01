import 'package:movie_test/repo/dio.dart';

abstract class ApiRepo {
  Future<Map<String, dynamic>> getTvTrending(String timeWindow);
  Future<Map<String, dynamic>> getTvDetails(int id);
  Future<Map<String, dynamic>> getTvVideos(int id);
}

class ApiRepoImpl implements ApiRepo {
  final ApiService _apiService;

  ApiRepoImpl(this._apiService);

  @override
  Future<Map<String, dynamic>> getTvDetails(int id) async {
    final response = await _apiService.get('$id');
    return response.data;
  }

  @override
  Future<Map<String, dynamic>> getTvVideos(int id) async {
    final response = await _apiService.get('$id/videos');
    return response.data;
  }
  
  @override
  Future<Map<String, dynamic>> getTvTrending(String timeWindow) {
    // TODO: implement getTvTrending
    throw UnimplementedError();
  }
}