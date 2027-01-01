import 'package:dio/dio.dart';
import 'package:tarklo/api/assignments_api.dart';
import 'package:tarklo/api/auth_extras_api.dart';
import 'package:tarklo/api/banks_api.dart';
import 'package:tarklo/api/classes_api.dart';
import 'package:tarklo/api/doubts_api.dart';
import 'package:tarklo/api/notifications_api.dart';
import 'package:tarklo/api/papers_api.dart';
import 'package:tarklo/api/doodle_api.dart';
import 'package:tarklo/api/questions_api.dart';
import 'package:tarklo/api/reports_api.dart';
import 'package:tarklo/api/settings_api.dart';
import 'package:tarklo/api/uploads_api.dart';
import 'package:tarklo/api/folio_api.dart';
import 'package:tarklo/repositories/api_client.dart';

/// Entry point for the typed API: `TarkloApi.instance.classes.listClasses()`. Tests pass their own [Dio].
class TarkloApi {
  TarkloApi({Dio? dio}) : this._(dio ?? ApiClient.instance.dio);

  TarkloApi._(Dio dio)
    : banks = BanksApi(dio: dio),
      questions = QuestionsApi(dio: dio),
      classes = ClassesApi(dio: dio),
      assignments = AssignmentsApi(dio: dio),
      uploads = UploadsApi(dio: dio),
      papers = PapersApi(dio: dio),
      reports = ReportsApi(dio: dio),
      notifications = NotificationsApi(dio: dio),
      doubts = DoubtsApi(dio: dio),
      settings = SettingsApi(dio: dio),
      doodle = DoodleApi(dio: dio),
      folio = FolioApi(dio: dio),
      auth = AuthExtrasApi(dio: dio);

  static final TarkloApi instance = TarkloApi();

  final BanksApi banks;
  final QuestionsApi questions;
  final ClassesApi classes;
  final AssignmentsApi assignments;
  final UploadsApi uploads;
  final PapersApi papers;
  final ReportsApi reports;
  final NotificationsApi notifications;
  final DoubtsApi doubts;
  final SettingsApi settings;
  final DoodleApi doodle;
  final FolioApi folio;
  final AuthExtrasApi auth;
}
