class ProfileFailure implements Exception{
  final String message;
  const ProfileFailure(this.message);

  @override
  String toString() => message;
}