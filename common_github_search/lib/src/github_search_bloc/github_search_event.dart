import 'package:equatable/equatable.dart';

sealed class GithubSearchEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class TextChanged extends GithubSearchEvent {
  final String text;

  TextChanged({required this.text});

  @override
  List<Object?> get props => [text];

  @override
  String toString() {
    return "TextChanged { text : $text}";
  }
}
