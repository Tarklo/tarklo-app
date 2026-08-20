class AuthSession {
  AuthSession._();
  static final AuthSession instance = AuthSession._();

  String? accessToken;
  String? refreshToken;

  bool get hasAccessToken => accessToken != null && accessToken!.isNotEmpty;

  void setTokens({required String accessToken, required String refreshToken}) {
    this.accessToken = accessToken;
    this.refreshToken = refreshToken;
  }

  void clear() {
    accessToken = null;
    refreshToken = null;
  }
}
