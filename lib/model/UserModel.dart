class UserModel {
  final String uid;
  final String email;
  final String? name;
  final bool isAdmin;

  UserModel({required this.uid, required this.email, this.name, this.isAdmin = false});

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
    uid: json['uid'],
    email: json['email'],
    name: json['name'],
    isAdmin: json['isAdmin'] ?? false,
  );

  Map<String, dynamic> toJson() => {
    'uid': uid,
    'email': email,
    'name': name,
    'isAdmin': isAdmin,
  };
}
