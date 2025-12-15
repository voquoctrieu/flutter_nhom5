import 'package:dio/dio.dart';
import 'package:drawer_flutter/model/product.dart';

class API {
  API() : _dio = Dio(BaseOptions(baseUrl: 'https://fakestoreapi.com'));

  final Dio _dio;

  Future<List<Product>> getAllProduct() async {
    try {
      final response = await _dio.get('/products');
      if (response.statusCode == 200) {
        final data = response.data;
        if (data is List<dynamic>) {
          return data
              .map((item) =>
                  Product.fromJson(item as Map<String, dynamic>))
              .toList();
        }
        throw Exception('Định dạng dữ liệu không hợp lệ');
      }
      throw Exception('Máy chủ trả về mã lỗi ${response.statusCode}');
    } on DioException catch (error) {
      throw Exception(error.message ?? 'Không thể kết nối tới máy chủ');
    }
  }
}

final testAPI = API();