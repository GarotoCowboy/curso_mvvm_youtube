// ignore_for_file: public_member_api_docs, sort_constructors_first
class LoginRequest {

  final String username;
  final String password;
  final int expireInMins;

  new({required this.username, required this.password, required this.expireInMins});

  

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'username': username,
      'password': password,
      'expireInMins': expireInMins,
    };
  }

  
}
