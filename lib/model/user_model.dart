class UserModel {
  final String name;
  final String email;
  final String? pass;

  UserModel({
    required this.email,
    this.pass,
    required this.name
  });

  factory UserModel.fromMap(Map<String, dynamic> document){
    return UserModel(
        email:document['email'],
        name: document['name']
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'email': email,
      'pass': pass
    };
  }
}