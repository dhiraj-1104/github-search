class GithubUsers {
  const GithubUsers({required this.login, required this.avatarUrl});

  final String login;
  final String avatarUrl;

  factory GithubUsers.fromJson(Map<String, dynamic> json) {
    return GithubUsers(login: json['login'], avatarUrl: json['avatar_url']);
  }
}
