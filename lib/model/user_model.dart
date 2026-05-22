class UserModel {
  String? userid;
  final String name;
  final String email;
  final String? pass;

  UserModel({
    required this.email,
    this.pass,
    this.userid,
    required this.name
  });

  factory UserModel.fromMap(Map<String, dynamic> document){
    return UserModel(
        email:document['email'],
        name: document['name'],
            userid: document['uid']
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'email': email,
      'pass': pass,
      'userid':userid
    };
  }
}