class Failure {
  final String message;
  Failure(this.message);
}

class NetworkFailure extends Failure {
  NetworkFailure(super.message);
}

class MLFailure extends Failure {
  MLFailure(super.message);
}

class AuthFailure extends Failure {
  AuthFailure(super.message);
}
