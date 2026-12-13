import 'package:dio/dio.dart';
import 'package:notice_101/features/notices/data/models/notice_dto.dart';

/// Remote data source communicating with the Notice REST API via [Dio].
class NoticeRemoteDataSource {
  NoticeRemoteDataSource(this._dio);

  final Dio _dio;

  /// Calls `GET /notices` (or `GET /notices?filter=unread`).
  Future<NoticesResponseDto> fetchNotices({bool unreadOnly = false}) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/notices',
      queryParameters: unreadOnly ? {'filter': 'unread'} : null,
    );
    return NoticesResponseDto.fromJson(response.data!);
  }

  /// Calls `POST /notices/{id}/read`.
  Future<void> markAsRead(String id) async {
    await _dio.post<Map<String, dynamic>>('/notices/$id/read');
  }

  /// Calls `POST /notices/{id}/unread`.
  Future<void> markAsUnread(String id) async {
    await _dio.post<Map<String, dynamic>>('/notices/$id/unread');
  }

  /// Calls `POST /notices/read-all` and returns the number of updated notices.
  Future<int> markAllAsRead() async {
    final response = await _dio.post<Map<String, dynamic>>('/notices/read-all');
    return (response.data?['updated'] as num?)?.toInt() ?? 0;
  }
}
