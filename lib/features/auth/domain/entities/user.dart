import 'package:equatable/equatable.dart';

class User extends Equatable {
  final String username;
  final String accessToken;

  const User({required this.username, required this.accessToken});

  @override
  List<Object> get props => [username, accessToken];
}
