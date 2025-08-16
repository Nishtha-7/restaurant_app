class AuthRepository {
  Future<String> login(String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 500));
    if (email == "admin@restaurant.com" && password == "1234") {
      return "My Demo Restaurant";
    }
    throw Exception("Invalid credentials");
  }

  void logout() {}
}
