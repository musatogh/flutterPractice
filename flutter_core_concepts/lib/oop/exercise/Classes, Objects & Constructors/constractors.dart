class User {
  final String name;
  final bool isGuest;

  User({required this.name, this.isGuest = false});

  // Named constructor #1
  User.guest() : name = 'Guest', isGuest = true;

  // Named constructor #2
  User.fromJson(Map<String, dynamic> json)
    : name = json['name'] as String,
      isGuest = false;
}

void main() {
  // 1. Using the standard generative constructor
  var regularUser = User(name: 'Alice');
  print('Regular: ${regularUser.name}, Guest: ${regularUser.isGuest}');

  // 2. Using Named constructor #1
  var guestUser = User.guest();
  print('Guest: ${guestUser.name}, Guest: ${guestUser.isGuest}');

  // 3. Using Named constructor #2 (simulating an API response)
  Map<String, dynamic> apiData = {'name': 'Bob', 'id': 101};
  var apiUser = User.fromJson(apiData);
  print('From JSON: ${apiUser.name}, Guest: ${apiUser.isGuest}');
}
