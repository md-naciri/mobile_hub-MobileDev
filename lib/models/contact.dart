class Contact {
  final String name;
  final String email;
  final String phone;

  Contact({
    required this.name,
    required this.email,
    required this.phone,
  });

  String get initials {
    List<String> nameParts = name.split(' ');
    String firstInitial = nameParts.isNotEmpty ? nameParts[0][0] : '';
    String lastInitial = nameParts.length > 1 ? nameParts[1][0] : '';
    return (firstInitial + lastInitial).toUpperCase();
  }
}