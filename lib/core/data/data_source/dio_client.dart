import 'package:dio/dio.dart';
import 'package:media_alacarte_assignment/core/data/data_source/api_endpoint_constants.dart';


class DioClient {
  DioClient._privateConstructor();
  static final DioClient instance = DioClient._privateConstructor();

  static final BaseOptions _baseOptions = BaseOptions(
    baseUrl: ApiEndpointConstants.baseUrl,
  );

  static final Dio _dio = Dio(_baseOptions);

  Dio get dio => _dio;
}
