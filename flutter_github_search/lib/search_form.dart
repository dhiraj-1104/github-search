import 'package:common_github_search/common_github_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:url_launcher/url_launcher.dart';

class SearchForm extends StatelessWidget {
  const SearchForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(children: <Widget>[_SearchBar(), _SearchBody()]);
  }
}

class _SearchBar extends StatefulWidget {
  const _SearchBar();

  @override
  State<_SearchBar> createState() => _SearchBarState();
}

class _SearchBarState extends State<_SearchBar> {
  final _textEditingController = TextEditingController();
  late GithubSearchBloc _githubSearchBloc;

  @override
  void initState() {
    _githubSearchBloc = context.read<GithubSearchBloc>();
    super.initState();
  }

  @override
  void dispose() {
    _textEditingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: _textEditingController,
      autocorrect: false,
      onChanged: (text) {
        _githubSearchBloc.add(TextChanged(text: text));
      },
      decoration: InputDecoration(
        prefixIcon: const Icon(Icons.search),
        suffixIcon: GestureDetector(
          onTap: _onClearTapped,
          child: const Icon(Icons.clear),
        ),
        border: InputBorder.none,
        hintText: 'Enter a search term',
      ),
    );
  }

  void _onClearTapped() {
    _textEditingController.text = '';
    _githubSearchBloc.add(TextChanged(text: ''));
  }
}

class _SearchBody extends StatelessWidget {
  const _SearchBody();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GithubSearchBloc, GithubSearchState>(
      builder: (context, state) {
        return switch (state) {
          GithubSearchEmptyState() => SizedBox(
            child: const Text("Please enter a term to begin"),
          ),
          GithubSearchLoadingState() =>
            const CircularProgressIndicator.adaptive(),
          GithubSearchSuccessState() =>
            state.items.isEmpty
                ? const Text("No Results")
                : Expanded(child: _SearchResult(items: state.items)),
          GithubSearchErrorState() => Text(state.errorMessage),
        };
      },
    );
  }
}

class _SearchResult extends StatelessWidget {
  const _SearchResult({required this.items});

  final List<SearchResultItem> items;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: items.length,
      itemBuilder: (context, index) {
        return _SearchResultItem(item: items[index]);
      },
    );
  }
}

class _SearchResultItem extends StatelessWidget {
  const _SearchResultItem({required this._item});

  final SearchResultItem _item;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: ListTile(
        leading: CircleAvatar(child: Image.network(_item.owner.avatarUrl)),
        title: Text(_item.fullName),
        onTap: () => launchUrl(Uri.parse(_item.htmlUrl)),
      ),
    );
  }
}
