import 'package:flutter_test/flutter_test.dart';
import 'package:tenminscl_notify/features/notices/data/models/mark_read_response_dto.dart';
import 'package:tenminscl_notify/features/notices/data/models/notice_dto.dart';
import 'package:tenminscl_notify/features/notices/data/models/notices_response_dto.dart';
import 'package:tenminscl_notify/features/notices/data/models/read_all_response_dto.dart';

void main() {
  group('Notice DTO JSON serialization and deserialization', () {
    test('NoticeDto round-trips JSON and maps to Notice domain entity', () {
      const json = <String, dynamic>{
        'id': 'n_001',
        'category': 'classes',
        'title_en': 'Class rescheduled',
        'title_bn': 'ক্লাসের সময় পরিবর্তন',
        'body_en': "Tomorrow's Math class moves from 4 PM to 5 PM.",
        'body_bn': 'আগামীকালের গণিত ক্লাস বিকাল ৪টার বদলে ৫টায় হবে।',
        'published_at': '09:45:00',
        'is_read': false,
      };

      final dto = NoticeDto.fromJson(json);
      expect(dto.id, 'n_001');
      expect(dto.category, 'classes');
      expect(dto.titleEn, 'Class rescheduled');
      expect(dto.titleBn, 'ক্লাসের সময় পরিবর্তন');
      expect(dto.publishedAt, '09:45:00');
      expect(dto.isRead, isFalse);
      expect(dto.toJson(), json);

      final entity = dto.toDomain(serverTime: DateTime.utc(2026, 12, 9, 12, 0));
      expect(entity.publishedAt, DateTime(2026, 12, 9, 9, 45));
      expect(entity.hasLink, isFalse);
      expect(entity.localizedTitle('en'), 'Class rescheduled');
      expect(entity.localizedTitle('bn'), 'ক্লাসের সময় পরিবর্তন');
      expect(
        entity.localizedBody('en'),
        "Tomorrow's Math class moves from 4 PM to 5 PM.",
      );
      expect(
        entity.localizedBody('bn'),
        'আগামীকালের গণিত ক্লাস বিকাল ৪টার বদলে ৫টায় হবে।',
      );

      final overridden = dto.toDomain(isReadOverride: true);
      expect(overridden.isRead, isTrue);
    });

    test('API response DTOs round-trip JSON', () {
      const noticesPayload = <String, dynamic>{
        'server_time': '2026-12-09T07:00:00Z',
        'notices': [
          {
            'id': 'n_001',
            'category': 'classes',
            'title_en': 'Title',
            'title_bn': 'শিরোনাম',
            'body_en': 'Body',
            'body_bn': 'বিস্তারিত',
            'published_at': '09:45:00',
            'is_read': false,
          },
        ],
      };

      final noticesResp = NoticesResponseDto.fromJson(noticesPayload);
      expect(noticesResp.serverTime, '2026-12-09T07:00:00Z');
      expect(noticesResp.notices, hasLength(1));
      expect(noticesResp.toJson()['server_time'], '2026-12-09T07:00:00Z');

      const markReadPayload = <String, dynamic>{'id': 'n_001', 'is_read': true};
      final markReadResp = MarkReadResponseDto.fromJson(markReadPayload);
      expect(markReadResp.id, 'n_001');
      expect(markReadResp.isRead, isTrue);
      expect(markReadResp.toJson(), markReadPayload);

      const readAllPayload = <String, dynamic>{'updated': 5};
      final readAllResp = ReadAllResponseDto.fromJson(readAllPayload);
      expect(readAllResp.updated, 5);
      expect(readAllResp.toJson(), readAllPayload);
    });
  });
}
