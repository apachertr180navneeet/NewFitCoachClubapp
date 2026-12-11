import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:fitcoachclub/ui/login_page.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:logger/logger.dart';
import '../utils/pref_keys.dart';
import '../utils/shared_pref_service.dart';
import 'api_response.dart';

class ApiHelper {
  /// ===========================
  /// ðŸ”¹ RETRY DELAY WITH COUNTDOWN
  /// ===========================
  static Future<void> _handleRetryDelay({
    int? retryDelaySeconds,
    Function(int remainingSeconds)? onRetryCountdown,
  }) async {
    if (retryDelaySeconds == null || retryDelaySeconds <= 0) {
      await Future.delayed(const Duration(seconds: 2));
      return;
    }

    for (int i = retryDelaySeconds; i > 0; i--) {
      if (onRetryCountdown != null) {
        onRetryCountdown(i);
      }
      await Future.delayed(const Duration(seconds: 1));
    }
  }

  /// ===========================
  /// ðŸ”¹ POST REQUEST
  /// ===========================
  static Future<ApiResponse<T>> postRequest<T>({
    required String url,
    required Map<String, dynamic> body,
    required T Function(Map<String, dynamic>) fromJson,
    int maxRetries = 0,

    /// âœ… OPTIONAL
    int? retryDelaySeconds,
    Function(int remainingSeconds)? onRetryCountdown,
  }) async {
    int attempt = 0;

    while (true) {
      try {
        final token =
        await SharedPrefService.getString(PrefKeys.AUTH_TOKEN);

        final response = await http
            .post(
          Uri.parse(url),
          body: json.encode(body),
          headers: {
            "Content-Type": "application/json",
            "Authorization": "Bearer $token",
          },
        )
            .timeout(const Duration(seconds: 10)); // â± reduced timeout

        /// ===========================
        /// ðŸ”¹ SAFE JSON PARSE
        /// ===========================
        Map<String, dynamic>? decoded;

        try {
          decoded = json.decode(response.body);
        } catch (e) {
          debugPrint("âŒ Invalid JSON â†’ retrying...");

          if (attempt >= maxRetries) {
            return ApiResponse(
              statusCode: 500,
              data: null,
              errorMessage: "Invalid server response",
            );
          }

          attempt++;

          await _handleRetryDelay(
            retryDelaySeconds: retryDelaySeconds,
            onRetryCountdown: onRetryCountdown,
          );

          continue; // ðŸ”¥ retry again
        }

        /// ===========================
        /// ðŸ”¹ LOGGING
        /// ===========================
        String logData =
            "EndPoint=> $url\nToken=> $token\nparameter=> ${json.encode(body)} \nresponse=> $decoded";

        var logger =
        Logger(printer: PrettyPrinter(), output: LongLogOutput());
        logger.i("ApiResponse\n$logData");

        /// ===========================
        /// âœ… SUCCESS
        /// ===========================
        if (response.statusCode == 200 && decoded?['_status'] == true) {
          final model = fromJson(decoded!);
          return ApiResponse(
            statusCode: response.statusCode,
            data: model,
          );
        }

        /// ===========================
        /// ðŸ”´ TOKEN EXPIRED
        /// ===========================
        if (response.statusCode == 401) {
          await SharedPrefService.clearAll();
          Get.offAll(LoginPage());

          return ApiResponse(
            statusCode: response.statusCode,
            data: null,
            errorMessage: "Token Expired Please Login Again.",
          );
        }

        /// ===========================
        /// ðŸ” RETRY FOR BAD RESPONSE (OPTIONAL BUT IMPORTANT)
        /// ===========================
        if (attempt < maxRetries) {
          attempt++;

          debugPrint("âš ï¸ Bad response â†’ retrying... Attempt: $attempt");

          await _handleRetryDelay(
            retryDelaySeconds: retryDelaySeconds,
            onRetryCountdown: onRetryCountdown,
          );

          continue;
        }

        /// ðŸ”´ FINAL FAILURE
        return ApiResponse(
          statusCode: response.statusCode,
          data: null,
          errorMessage: decoded?['_message'] ?? 'Unknown error',
        );
      }

      /// ===========================
      /// ðŸ” TIMEOUT
      /// ===========================
      on TimeoutException catch (_) {
        if (attempt >= maxRetries) {
          return ApiResponse(
            statusCode: 408,
            data: null,
            errorMessage: "Timeout",
          );
        }

        attempt++;
        debugPrint("â± Timeout â†’ retrying... Attempt: $attempt");

        await _handleRetryDelay(
          retryDelaySeconds: retryDelaySeconds,
          onRetryCountdown: onRetryCountdown,
        );
      }

      /// ===========================
      /// ðŸ” NO INTERNET
      /// ===========================
      on SocketException catch (_) {
        if (attempt >= maxRetries) {
          return ApiResponse(
            statusCode: 503,
            data: null,
            errorMessage: "No Internet",
          );
        }

        attempt++;
        debugPrint("ðŸ“¡ No Internet â†’ retrying... Attempt: $attempt");

        await _handleRetryDelay(
          retryDelaySeconds: retryDelaySeconds,
          onRetryCountdown: onRetryCountdown,
        );
      }

      /// ===========================
      /// ðŸ” CLIENT ERROR
      /// ===========================
      on http.ClientException catch (_) {
        if (attempt >= maxRetries) {
          return ApiResponse(
            statusCode: 503,
            data: null,
            errorMessage: "Network error",
          );
        }

        attempt++;
        debugPrint("ðŸŒ ClientException â†’ retrying... Attempt: $attempt");

        await _handleRetryDelay(
          retryDelaySeconds: retryDelaySeconds,
          onRetryCountdown: onRetryCountdown,
        );
      }

      /// ===========================
      /// ðŸ”´ UNKNOWN ERROR
      /// ===========================
      catch (e) {
        debugPrint("ðŸ”¥ API ERROR: $e");

        return ApiResponse(
          statusCode: 500,
          data: null,
          errorMessage: e.toString(),
        );
      }
    }
  }

  /// ===========================
  /// ðŸ”¹ MULTIPART UPLOAD
  /// ===========================
  static Future<http.StreamedResponse> uploadMultipart({
    required String endpoint,
    String? fieldName,
    File? file,
    Map<String, String>? fields,
  }) async {
    Map<String, String> headers = {
      'Authorization':
      'Bearer ${await SharedPrefService.getString(PrefKeys.AUTH_TOKEN)}',
      'Accept': 'application/json',
    };

    final uri = Uri.parse(endpoint);
    var request = http.MultipartRequest('POST', uri);

    if (file != null && fieldName != null) {
      request.files.add(
        await http.MultipartFile.fromPath(fieldName, file.path),
      );
    }

    if (fields != null) {
      request.fields.addAll(fields);
    }

    request.headers.addAll(headers);

    var logger =
    Logger(printer: PrettyPrinter(), output: LongLogOutput());
    logger.i("Multipart Fields => $fields");

    return await request.send();
  }
}

class LongLogOutput extends LogOutput {
  static const int chunkSize = 800;

  @override
  void output(OutputEvent event) {
    for (var line in event.lines) {
      while (line.length > chunkSize) {
        debugPrint(line.substring(0, chunkSize));
        line = line.substring(chunkSize);
      }
      debugPrint(line); // print remaining part
    }
  }
}
