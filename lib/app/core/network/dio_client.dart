import 'package:dio/dio.dart';
import 'api_response.dart';
import 'api_exception.dart';
import 'interceptors/auth_interceptor.dart';
import 'interceptors/logging_interceptor.dart';
import 'interceptors/error_interceptor.dart';

class DioClient {
  static DioClient? _instance;
  late Dio _dio;

  DioClient._internal() {
    _dio = Dio(
      BaseOptions(
        baseUrl: 'http://127.0.0.1:48080/admin-api', // 替换为实际 API 地址
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    // 添加拦截器
    _dio.interceptors.addAll([
      AuthInterceptor(),
      LoggingInterceptor(),
      ErrorInterceptor(),
    ]);
  }

  static DioClient get instance {
    _instance ??= DioClient._internal();
    return _instance!;
  }

  Dio get dio => _dio;

  /// 处理响应，自动解析到 data 层级
  T _handleResponse<T>(Response response, T Function(dynamic)? parser) {
    final apiResponse = ApiResponse.fromJson(
      response.data as Map<String, dynamic>,
      parser,
    );

    if (!apiResponse.isSuccess) {
      throw ApiException(
        code: apiResponse.code,
        message: apiResponse.msg,
      );
    }

    return apiResponse.data as T;
  }

  /// GET 请求 - 直接返回 data
  /// 
  /// [path] 请求路径
  /// [queryParameters] 查询参数
  /// [parser] 数据解析器，用于将 data 转换为指定类型
  /// 
  /// 示例：
  /// ```dart
  /// // 返回 Map
  /// final data = await DioClient.instance.get<Map<String, dynamic>>('/user/info');
  /// 
  /// // 返回自定义对象
  /// final user = await DioClient.instance.get<UserModel>(
  ///   '/user/info',
  ///   parser: (data) => UserModel.fromJson(data),
  /// );
  /// 
  /// // 返回分页数据
  /// final pageData = await DioClient.instance.get<PageData<CylinderModel>>(
  ///   '/cylinder/list',
  ///   parser: (data) => PageData.fromJson(data, CylinderModel.fromJson),
  /// );
  /// ```
  Future<T> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    T Function(dynamic)? parser,
  }) async {
    final response = await _dio.get(
      path,
      queryParameters: queryParameters,
      options: options,
    );
    return _handleResponse<T>(response, parser);
  }

  /// POST 请求 - 直接返回 data
  Future<T> post<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    T Function(dynamic)? parser,
  }) async {
    final response = await _dio.post(
      path,
      data: data,
      queryParameters: queryParameters,
      options: options,
    );
    return _handleResponse<T>(response, parser);
  }

  /// PUT 请求 - 直接返回 data
  Future<T> put<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    T Function(dynamic)? parser,
  }) async {
    final response = await _dio.put(
      path,
      data: data,
      queryParameters: queryParameters,
      options: options,
    );
    return _handleResponse<T>(response, parser);
  }

  /// DELETE 请求 - 直接返回 data
  Future<T> delete<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    T Function(dynamic)? parser,
  }) async {
    final response = await _dio.delete(
      path,
      data: data,
      queryParameters: queryParameters,
      options: options,
    );
    return _handleResponse<T>(response, parser);
  }

  /// 文件上传 - 直接返回 data
  Future<T> upload<T>(
    String path,
    FormData formData, {
    ProgressCallback? onSendProgress,
    T Function(dynamic)? parser,
  }) async {
    final response = await _dio.post(
      path,
      data: formData,
      onSendProgress: onSendProgress,
    );
    return _handleResponse<T>(response, parser);
  }

  /// 原始请求方法（不解析，返回完整 Response）
  Future<Response> request(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    String method = 'GET',
  }) async {
    return await _dio.request(
      path,
      data: data,
      queryParameters: queryParameters,
      options: options?.copyWith(method: method) ?? Options(method: method),
    );
  }
}
