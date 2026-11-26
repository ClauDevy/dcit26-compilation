/// A typed view of one user from https://randomuser.me/api/.
///
/// Only profile fields are read. password, salt, md5, sha1 and sha256 are
/// deliberately NOT parsed or stored.
class RandomUser {
  const RandomUser({
    required this.title,
    required this.firstName,
    required this.lastName,
    required this.gender,
    required this.street,
    required this.city,
    required this.state,
    required this.country,
    required this.postcode,
    required this.timezone,
    required this.email,
    required this.dob,
    required this.age,
    required this.registered,
    required this.phone,
    required this.cell,
    required this.idName,
    required this.idValue,
    required this.nationality,
    required this.pictureLarge,
    required this.username,
    required this.uuid,
  });

  final String title;
  final String firstName;
  final String lastName;
  final String gender;
  final String street;
  final String city;
  final String state;
  final String country;
  final String postcode;
  final String timezone;
  final String email;
  final DateTime? dob;
  final int? age;
  final DateTime? registered;
  final String phone;
  final String cell;
  final String idName;
  final String idValue;
  final String nationality;
  final String pictureLarge;
  final String username;
  final String uuid;

  String get fullName {
    final String name = <String>[title, firstName, lastName]
        .where((String part) => part.isNotEmpty)
        .join(' ');
    return name.isEmpty ? 'Unknown user' : name;
  }

  factory RandomUser.fromJson(Map<String, dynamic> json) {
    Map<String, dynamic> asMap(dynamic value) =>
        value is Map<String, dynamic> ? value : <String, dynamic>{};
    String asText(dynamic value) => value == null ? '' : value.toString();

    final Map<String, dynamic> name = asMap(json['name']);
    final Map<String, dynamic> location = asMap(json['location']);
    final Map<String, dynamic> street = asMap(location['street']);
    final Map<String, dynamic> timezone = asMap(location['timezone']);
    final Map<String, dynamic> dob = asMap(json['dob']);
    final Map<String, dynamic> registered = asMap(json['registered']);
    final Map<String, dynamic> id = asMap(json['id']);
    final Map<String, dynamic> picture = asMap(json['picture']);
    final Map<String, dynamic> login = asMap(json['login']);

    final String streetText =
        '${asText(street['number'])} ${asText(street['name'])}'.trim();
    final String tzText =
        '${asText(timezone['offset'])} ${asText(timezone['description'])}'
            .trim();

    return RandomUser(
      title: asText(name['title']),
      firstName: asText(name['first']),
      lastName: asText(name['last']),
      gender: asText(json['gender']),
      street: streetText,
      city: asText(location['city']),
      state: asText(location['state']),
      country: asText(location['country']),
      // postcode can be a number or a string depending on the country.
      postcode: asText(location['postcode']),
      timezone: tzText,
      email: asText(json['email']),
      dob: DateTime.tryParse(asText(dob['date'])),
      age: dob['age'] is int ? dob['age'] as int : null,
      registered: DateTime.tryParse(asText(registered['date'])),
      phone: asText(json['phone']),
      cell: asText(json['cell']),
      idName: asText(id['name']),
      idValue: asText(id['value']), // may be null in the API
      nationality: asText(json['nat']),
      pictureLarge: asText(picture['large']),
      username: asText(login['username']),
      uuid: asText(login['uuid']),
    );
  }
}
