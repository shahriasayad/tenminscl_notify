import 'package:flutter/material.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../domain/entities/notice.dart';
import 'notice_card.dart';

class NoticesListView extends StatelessWidget {
  const NoticesListView({
    super.key,
    required this.notices,
    required this.expandedNoticeId,
    required this.languageCode,
    required this.onNoticeTap,
  });

  final List<Notice> notices;
  final String? expandedNoticeId;
  final String languageCode;
  final ValueChanged<Notice> onNoticeTap;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.md,
        AppSpacing.xs,
        AppSpacing.md,
        AppSpacing.lg,
      ),
      itemCount: notices.length,
      separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
      itemBuilder: (context, index) {
        final notice = notices[index];
        return NoticeCard(
          key: ValueKey(notice.id),
          notice: notice,
          isExpanded: expandedNoticeId == notice.id,
          languageCode: languageCode,
          onTap: () => onNoticeTap(notice),
        );
      },
    );
  }
}
