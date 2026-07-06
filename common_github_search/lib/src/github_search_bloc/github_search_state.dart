import 'package:common_github_search/src/models/models.dart';
import 'package:equatable/equatable.dart';

sealed class GithubSearchState extends Equatable {
  @override
  List<Object?> get props => [];
}

class GithubSearchEmptyState extends GithubSearchState {}

class GithubSearchLoadingState extends GithubSearchState {}

class GithubSearchSuccessState extends GithubSearchState {
  GithubSearchSuccessState(this.items);

  final List<SearchResultItem> items;

  @override
  List<Object> get props => [items];

  @override
  String toString() => 'SearchStateSuccess { items: ${items.length} }';
}

class GithubSearchErrorState extends GithubSearchState {
  final String errorMessage;

  GithubSearchErrorState({required this.errorMessage});

  @override
  List<Object?> get props => [errorMessage];
}
