class Profile{
  final String id;
  final String fullName;

  const Profile({
    required this.id,
    required this.fullName,
  });

  factory Profile.fromMap(Map<String, dynamic> map){
    return Profile(
      id: map['id'] as String,
      fullName: map['full_name'] as String,
    );
  }
}