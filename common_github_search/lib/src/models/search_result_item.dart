import 'package:common_github_search/src/models/github_users.dart';

class SearchResultItem {
  final String htmlUrl;
  final String fullName;
  final GithubUsers owner;

  SearchResultItem({
    required this.htmlUrl,
    required this.fullName,
    required this.owner,
  });

  factory SearchResultItem.fromJson(Map<String, dynamic> json) {
    return SearchResultItem(
      htmlUrl: json['html_url'],
      fullName: json['full_name'],
      owner: GithubUsers.fromJson(json['owner'] as Map<String, dynamic>),
    );
  }
}
