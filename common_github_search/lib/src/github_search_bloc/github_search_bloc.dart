import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:common_github_search/src/github_repository.dart';
import 'package:common_github_search/src/github_search_bloc/github_search_event.dart';
import 'package:common_github_search/src/github_search_bloc/github_search_state.dart';
import 'package:common_github_search/src/models/models.dart';
import 'package:stream_transform/stream_transform.dart';

const _duration = Duration(milliseconds: 300);

EventTransformer<Event> debounce<Event>(Duration duration) {
  return (events, mapper) => events.debounce(duration).switchMap(mapper);
}

class GithubSearchBloc extends Bloc<GithubSearchEvent, GithubSearchState> {
  GithubSearchBloc({required this._githubRepository})
    : super(GithubSearchEmptyState()) {
    on<TextChanged>(_onTextChanged, transformer: debounce(_duration));
  }

  Future<void> _onTextChanged(
    TextChanged event,
    Emitter<GithubSearchState> emit,
  ) async {
    final searchTerm = event.text;

    if (searchTerm.isEmpty) {
      emit(GithubSearchEmptyState());
    }

    emit(GithubSearchLoadingState());

    try {
      final result = await _githubRepository.search(searchTerm);
      emit(GithubSearchSuccessState(result.items));
    } catch (e, s) {
      log(e.toString(), stackTrace: s);

      emit(
        e is SearchResultError
            ? GithubSearchErrorState(errorMessage: e.message)
            : GithubSearchErrorState(errorMessage: "Something Went Wrong"),
      );
    }
  }

  final GithubRepository _githubRepository;
}
