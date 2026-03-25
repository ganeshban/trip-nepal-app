class User {
  String id;
  String userName;
  String fullName;
  String phone;
  String email;
  String status;
  DateTime createdAt;
  User({
    required this.id,
    required this.userName,
    required this.fullName,
    required this.phone,
    required this.email,
    required this.status,
    required this.createdAt,
  });

  factory User.fromJson(Map<String, dynamic> payload) {
    return User(
        id: payload["id"],
        userName: payload["user"],
        fullName: payload["user"],
        phone: payload["user"],
        email: payload["email"],
        status: payload["status"],
        createdAt: payload["createdAt"]);
  }

  @override
  String toString() {
    return """
{
    "id": $id,    
    "username": "$userName", 
    "fullname": "$fullName",
    "phone": "$phone",
    "email": "$email"
    }
""";
  }
}
