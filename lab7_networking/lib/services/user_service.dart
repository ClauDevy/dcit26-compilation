import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/random_user.dart';

/// A readable error that the UI can show directly.
class UserServiceException implements Exception {
  const UserServiceException(this.message);

  final String message;

  @override
  String toString() => message;
}

class UserService {
  static final Uri _endpoint = Uri.parse('https://randomuser.me/api/');

  /// Requests ONE random user. Tries once more automatically if the first
  /// attempt fails. Throws [UserServiceException] if both attempts fail.
  static Future<RandomUser> fetchUser() async {
    try {
      return await _fetchOnce();
    } on UserServiceException {
      return await _fetchOnce();
    }
  }

  static Future<RandomUser> _fetchOnce() async {
    try {
      final http.Response response =
          await http.get(_endpoint).timeout(const Duration(seconds: 20));

      // Check the status BEFORE decoding the body.
      if (response.statusCode != 200) {
        throw UserServiceException(
          'The server answered with status ${response.statusCode}. '
          'Please try again.',
        );
      }

      final dynamic decoded = jsonDecode(response.body);
      if (decoded is! Map<String, dynamic>) {
        throw const UserServiceException('The server sent unexpected data.');
      }
      final dynamic results = decoded['results'];
      if (results is! List<dynamic> || results.isEmpty) {
        throw const UserServiceException('The server returned no user data.');
      }
      final dynamic first = results.first;
      if (first is! Map<String, dynamic>) {
        throw const UserServiceException('The user data was not readable.');
      }
      return RandomUser.fromJson(first);
    } on UserServiceException {
      rethrow;
    } on TimeoutException {
      throw const UserServiceException(
        'The request took too long. Check your connection and try again.',
      );
    } on FormatException {
      throw const UserServiceException(
        'The server sent data that could not be read.',
      );
    } catch (_) {
      throw const UserServiceException(
        'Could not reach the server. Check your internet connection '
        'and try again.',
      );
    }
  }
}