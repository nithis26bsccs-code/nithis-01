class LearningCentre {
  const LearningCentre({
    required this.id,
    required this.name,
    required this.location,
    required this.address,
    required this.phone,
    required this.email,
    this.isDemo = true,
  });

  final String id;
  final String name;
  final String location;
  final String address;
  final String phone;
  final String email;
  final bool isDemo;
}
