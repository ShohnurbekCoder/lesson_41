import 'dart:developer';
import 'package:recipe_login/data/models/auth_model.dart';

import '../../core/client.dart';
import '../../core/result/result.dart';

class AuthService {
  final ApiClient client;

  AuthService({required this.client});

  Future<Result<String>> register({required AuthModel authData}) async {
    final result = await client.post("/auth/register", data: authData.toMap());

    log("Result: $result");

    return result.fold(
      (error) {
        print("Repository ERROR: $error");
        return Result.error(error);
      },
      (success) {
        print("Repository SUCCESS: $success");
        return Result.ok(success["accessToken"]);
      },
    );
  }
}
