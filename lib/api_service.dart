import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:iris/user_model.dart';

class ApiService {
  final Dio dio = Dio();
  final FlutterSecureStorage storage = const FlutterSecureStorage();

  Future<UserModel> getMe() async {
    try {
      final token = await storage.read(key: "token");

      if (token == null || token.isEmpty) {
        throw Exception("Token not found. User is not logged in.");
      }

      final response = await dio.get(
        "https://accessories-eshop.runasp.net/api/Auth/me",
        options: Options(
          headers: {
            "Authorization": "Bearer $token",
            "Content-Type": "application/json",
          },
        ),
      );

      final data = response.data;

      final userJson = data is Map && data.containsKey("data")
          ? data["data"]
          : data;

      return UserModel.fromJson(userJson);
    } on DioException catch (e) {
      throw Exception("Dio error: ${e.message}");
    } catch (e) {
      throw Exception("Unexpected error: $e");
    }
  }
}
