// Business logic entity for User
class User {
  final int id;
  final String name;
  final String email;
  final int age;
  final String gender;
  final double weight;
  final double height;
  final String? token;
  
  User({
    required this.id,
    required this.name,
    required this.email,
    required this.age,
    required this.gender,
    required this.weight,
    required this.height,
    this.token,
  });
}
