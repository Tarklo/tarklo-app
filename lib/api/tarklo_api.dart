import 'package:dio/dio.dart';
import 'package:tarklo/api/assignments_api.dart';
import 'package:tarklo/api/auth_extras_api.dart';
import 'package:tarklo/api/banks_api.dart';
import 'package:tarklo/api/classes_api.dart';
import 'package:tarklo/api/notifications_api.dart';
import 'package:tarklo/api/papers_api.dart';
import 'package:tarklo/api/reports_api.dart';
import 'package:tarklo/api/zuro_api.dart';
import 'package:tarklo/repositories/api_client.dart';

/// Entry point for the typed API: `TarkloApi.instance.classes.listClasses()`. Tests pass their own [Dio].
class TarkloApi {
  TarkloApi({Dio? dio}) : this._(dio ?? ApiClient.instance.dio);

  TarkloApi._(Dio dio)
    : banks = BanksApi(dio: dio),
      classes = ClassesApi(dio: dio),
      assignments = AssignmentsApi(dio: dio),
      papers = PapersApi(dio: dio),
      reports = ReportsApi(dio: dio),
      notifications = NotificationsApi(dio: dio),
      zuro = ZuroApi(dio: dio),
      auth = AuthExtrasApi(dio: dio);

  static final TarkloApi instance = TarkloApi();

  final BanksApi banks;
  final ClassesApi classes;
  final AssignmentsApi assignments;
  final PapersApi papers;
  final ReportsApi reports;
  final NotificationsApi notifications;
  final ZuroApi zuro;
  final AuthExtrasApi auth;
}
