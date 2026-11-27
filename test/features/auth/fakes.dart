import 'package:tarklo/features/auth/state/auth_links.dart';
import 'package:tarklo/repositories/api_exception.dart';

/// Records every call and answers with [failWith] when set.
class FakeAuthLinks implements AuthLinks {
  final List<String> calls = [];
  Object? failWith;

  @override
  Future<void> register({required String name, required String email, required String password}) async {
    calls.add('register $name $email $password');
    final f = failWith;
    if (f != null) throw f;
  }

  @override
  Future<void> resendVerification(String email) async {
    calls.add('resend $email');
    final f = failWith;
    if (f != null) throw f;
  }

  @override
  Future<void> forgotPassword(String email) async {
    calls.add('forgot $email');
    final f = failWith;
    if (f != null) throw f;
  }
}

ApiException offline() => ApiException('The connection errored: refused');
