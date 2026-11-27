class TokenModel {
  final String userType;
  final String accessToken;
  final String refreshToken;
  final String tokenType;
  final int expiresIn;

  const TokenModel({
    this.userType = '',
    this.accessToken = '',
    this.refreshToken = '',
    this.tokenType = '',
    this.expiresIn = 0,
  });

  /// Login response result shape:
  /// { UserType: string, Token: { AccessToken, RefreshToken, TokenType, ExipresIn } }
  factory TokenModel.fromJson(Map<String, dynamic> json) {
    final token = json['Token'] as Map<String, dynamic>? ?? {};
    return TokenModel(
      userType: json['UserType']?.toString() ?? '',
      accessToken: token['AccessToken']?.toString() ?? '',
      refreshToken: token['RefreshToken']?.toString() ?? '',
      tokenType: token['TokenType']?.toString() ?? '',
      expiresIn: (token['ExipresIn'] as num?)?.toInt() ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
    'UserType': userType,
    'Token': {
      'AccessToken': accessToken,
      'RefreshToken': refreshToken,
      'TokenType': tokenType,
      'ExipresIn': expiresIn,
    },
  };
}