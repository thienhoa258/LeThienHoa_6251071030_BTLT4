class UserModel {
  String name;
  String email;
  String password;
  bool agreeToTerms;

  UserModel({
    this.name = '',
    this.email = '',
    this.password = '',
    this.agreeToTerms = false,
  });
}