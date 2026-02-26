import '../../core/network/dio_client.dart';
import '../models/user_model.dart';

class UserProvider {
  final DioClient _dioClient = DioClient.instance;

  Future<UserModel> getUserInfo() async {
    final response = await _dioClient.get('/user/info');
    return UserModel.fromJson(response.data);
  }

  Future<List<UserModel>> getUserList({
    int page = 1,
    int pageSize = 20,
  }) async {
    final response = await _dioClient.get(
      '/users',
      queryParameters: {
        'page': page,
        'pageSize': pageSize,
      },
    );

    return (response.data['list'] as List)
        .map((json) => UserModel.fromJson(json))
        .toList();
  }
}
