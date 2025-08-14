class AuthModel {
  final String username;
  final String password;
  final String email;
  final String phoneNumber;
  final String firstName;
  final String birthDate;
  final String lastName;

  AuthModel({
    required this.username,
    required this.password,
    required this.email,
    required this.phoneNumber,
    required this.firstName,
    required this.birthDate,
    required this.lastName,
  });

  AuthModel copyWith({
    String? username,
    String? password,
    String? email,
    String? phoneNumber,
    String? firstName,
    String? birthDate,
    String? lastName,
  }) => AuthModel(
    username: username ?? this.username,
    password: password ?? this.password,
    email: email ?? this.email,
    phoneNumber: phoneNumber ?? this.phoneNumber,
    firstName: firstName ?? this.firstName,
    birthDate: birthDate ?? this.birthDate,
    lastName: lastName ?? this.lastName,
  );

  factory AuthModel.fromJson(Map<String, dynamic> json) => AuthModel(
    username: json["username"],
    password: json["password"],
    email: json["email"],
    phoneNumber: json["phoneNumber"],
    firstName: json["firstName"],
    birthDate: json["birthDate"],
    lastName: json["lastName"],
  );

  Map<String, dynamic> toMap() => {
    "username": username,
    "password": password,
    "email": email,
    "phoneNumber": phoneNumber,
    "firstName": firstName,
    "birthDate": birthDate,
    "lastName": lastName,
  };
}
