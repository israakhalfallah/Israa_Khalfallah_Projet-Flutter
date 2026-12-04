class ApiException implements Exception {
  final String message;
  final int? statusCode;

  ApiException(this.message, {this.statusCode});

  @override
  String toString() => message;
}

class NetworkException extends ApiException {
  NetworkException([super.message = 'Impossible de contacter le serveur. Vérifiez que votre backend Spring Boot est démarré et accessible.'])
      : super(statusCode: 0);
}

class UnauthorizedException extends ApiException {
  UnauthorizedException([super.message = 'Session expirée ou identifiants incorrects. Veuillez vous reconnecter.'])
      : super(statusCode: 401);
}

class NotFoundException extends ApiException {
  NotFoundException([super.message = 'La ressource demandée est introuvable.'])
      : super(statusCode: 404);
}

class ServerException extends ApiException {
  ServerException([super.message = 'Erreur interne du serveur Spring Boot.'])
      : super(statusCode: 500);
}
