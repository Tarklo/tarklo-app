import 'package:dio/dio.dart';
import 'package:tarklo/api/client.dart' show apiExceptionFrom;
import 'package:tarklo/repositories/api_exception.dart';

import 'sse_transport.dart';

SseTransport createSseTransport(Dio dio) => DioSseTransport(dio);

ApiException apiError(DioException error) => apiExceptionFrom(error);
