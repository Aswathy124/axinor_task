class LoginModel {
  String access;
  String refresh;
  String email;

  LoginModel({
    required this.access,
    required this.refresh,
    required this.email,
  });

  factory LoginModel.fromJson(Map<String, dynamic> json) {
    return LoginModel(
      access: json['access'],

      refresh: json['refresh'],

      email: json['email'],
    );
  }
}
