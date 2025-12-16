import 'package:dio/dio.dart';
import 'package:flutter_nhom2/model/product.dart';

class ApiService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: "https://fakestoreapi.com",
      connectTimeout: const Duration(seconds: 5),
      receiveTimeout: const Duration(seconds: 3),
    ),
  );

  Future<List<Product>> fetchAllProducts() async {
    try {
      final response = await _dio.get("/products");

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data as List<dynamic>;

        return data.map((json) => Product.fromJson(json)).toList();
      } else {
        throw Exception(
          "Lỗi: Không thể tải sản phẩm. Mã trạng thái: ${response.statusCode}",
        );
      }
    } on DioException catch (e) {
      print('Lỗi Dio trong fetchAllProducts: ${e.message}');
      throw Exception("Lỗi kết nối API: $e");
    } catch (e) {
      print('Lỗi không xác định trong fetchAllProducts: $e');
      rethrow;
    }
  }
}

final apiService = ApiService();
