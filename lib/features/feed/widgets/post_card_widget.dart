import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/hover_builder.dart';
import '../models/post_model.dart';
import '../providers/feed_provider.dart';

/// Post Card Widget displaying a school announcement post.
class PostCardWidget extends StatelessWidget {
  final PostModel post;

  const PostCardWidget({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    final feedProvider = context.read<FeedProvider>();

    return HoverBuilder(
      builder: (context, isHovered) {
        return AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: const EdgeInsets.only(bottom: 20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: post.isPinned
                ? const Border(
                    left: BorderSide(
                      color: AppColors.primaryOrange,
                      width: 4.5,
                    ),
                  )
                : null,
            gradient: post.isPinned
                ? const LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0xFFFFFDFB), Color(0xFFFFFFFF)],
                  )
                : null,
            boxShadow: post.isPinned
                ? const [
                    BoxShadow(
                      color: Color(0x14FF5A00),
                      blurRadius: 22,
                      offset: Offset(0, 6),
                    ),
                  ]
                : [
                    BoxShadow(
                      color: isHovered
                          ? const Color(0x0D000000)
                          : const Color(0x08000000),
                      blurRadius: isHovered ? 24 : 18,
                      offset: Offset(0, isHovered ? 8 : 4),
                    ),
                  ],
          ),
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Post Author Header Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        // School Crest Logo Frame
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 250),
                          width: 48,
                          height: 48,
                          padding: const EdgeInsets.all(3),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: isHovered
                                  ? AppColors.primaryOrange
                                  : const Color(0xFFE2E8F0),
                              width: 1.5,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: isHovered
                                    ? const Color(0x26FF5A00)
                                    : const Color(0x0D000000),
                                blurRadius: isHovered ? 12 : 8,
                                offset: Offset(0, isHovered ? 4 : 2),
                              ),
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.asset(
                              post.schoolLogo,
                              fit: BoxFit.contain,
                              errorBuilder: (context, error, stackTrace) =>
                                  const Icon(
                                    Icons.school,
                                    color: AppColors.primaryOrange,
                                  ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),

                        // School Name & Meta
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                post.schoolName,
                                style: GoogleFonts.montserrat(
                                  fontSize: 15.6,
                                  fontWeight: FontWeight.w700,
                                  color: const Color(0xFF111111),
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 2),
                              Text(
                                post.authorMeta,
                                style: GoogleFonts.inter(
                                  fontSize: 12.0,
                                  color: const Color(0xFF888888),
                                  fontWeight: FontWeight.w600,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  // 3-Dots Popup Menu Button
                  HoverBuilder(
                    cursor: SystemMouseCursors.click,
                    builder: (context, isMoreHovered) {
                      return Container(
                        decoration: BoxDecoration(
                          color: isMoreHovered
                              ? const Color(0xFFF3F4F6)
                              : Colors.transparent,
                          shape: BoxShape.circle,
                        ),
                        child: Theme(
                          data: Theme.of(context).copyWith(
                            highlightColor: Colors.transparent,
                            splashColor: Colors.transparent,
                            hoverColor: Colors.transparent,
                          ),
                          child: PopupMenuButton<String>(
                            icon: Icon(
                              Icons.more_vert,
                              color: isMoreHovered
                                  ? const Color(0xFF111111)
                                  : const Color(0xFF888888),
                              size: 20,
                            ),
                            padding: EdgeInsets.zero,
                            position: PopupMenuPosition.under,
                            offset: const Offset(0, 4),
                            color: Colors.white,
                            surfaceTintColor: Colors.transparent,
                            shadowColor: const Color(0x33000000),
                            elevation: 10,
                            constraints: const BoxConstraints(
                              minWidth: 190,
                              maxWidth: 230,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                              side: const BorderSide(
                                color: Color(0x14000000),
                                width: 1,
                              ),
                            ),
                            onSelected: (action) {
                              switch (action) {
                                case 'pin':
                                  feedProvider.togglePin(post.id);
                                  break;
                                case 'copy':
                                  feedProvider.copyPostLink(post.title);
                                  break;
                                case 'mute':
                                  feedProvider.toggleMute(post.schoolName);
                                  break;
                                case 'report':
                                  feedProvider.reportPost(post.id);
                                  break;
                              }
                            },
                            itemBuilder: (context) => [
                              _menuItem(
                                'pin',
                                '📌',
                                post.isPinned
                                    ? 'Unpin from Top'
                                    : 'Pin to Top of Feed',
                              ),
                              _menuItem('copy', '🔗', 'Copy Notice Link'),
                              _menuItem(
                                'mute',
                                post.isMuted ? '🔔' : '🔕',
                                post.isMuted
                                    ? 'Unmute School Alerts'
                                    : 'Mute School Alerts',
                              ),
                              const PopupMenuItem<String>(
                                enabled: false,
                                height: 17,
                                padding: EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 8,
                                ),
                                child: Divider(
                                  height: 1,
                                  thickness: 1,
                                  color: Color(0xFFF0F1F3),
                                ),
                              ),
                              _menuItem(
                                'report',
                                '🚩',
                                'Report Announcement',
                                color: const Color(0xFFEF4444),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // Category Badges & Pinned Badge
              Wrap(
                spacing: 8,
                runSpacing: 4,
                children: [
                  if (post.isPinned)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFFFF6000), Color(0xFFFF4500)],
                        ),
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x40FF5A00),
                            blurRadius: 8,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      child: const Text(
                        '📌 PINNED ANNOUNCEMENT',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.3,
                        ),
                      ),
                    ),
                  _buildBadge(post),
                ],
              ),

              const SizedBox(height: 10),

              // Post Title
              Text(
                post.title,
                style: GoogleFonts.montserrat(
                  fontSize: 18.8,
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF111111),
                  letterSpacing: -0.2,
                ),
              ),
              const SizedBox(height: 8),

              // Post Text
              _ExpandableText(
                text: post.content,
                style: GoogleFonts.inter(
                  fontSize: 14.7,
                  color: const Color(0xFF4B5563),
                  fontWeight: FontWeight.w400,
                  height: 1.52,
                ),
              ),

              // PDF Attachment Card
              if (post.attachmentName != null) ...[
                const SizedBox(height: 16),
                HoverBuilder(
                  cursor: SystemMouseCursors.click,
                  builder: (context, isAttachmentHovered) {
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: isAttachmentHovered
                            ? const Color(0xFFFFF8F3)
                            : const Color(0xFFFAFAFA),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: isAttachmentHovered
                              ? const Color(0xFFFFB380)
                              : const Color(0xFFE5E7EB),
                          width: 1,
                        ),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              color: const Color(0xFFFFEADF),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Center(
                              child: Icon(
                                Icons.description_outlined,
                                color: AppColors.primaryOrange,
                                size: 22,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  post.attachmentName!,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: GoogleFonts.inter(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700,
                                    color: const Color(0xFF111111),
                                  ),
                                ),
                                if (post.attachmentSize != null)
                                  Text(
                                    post.attachmentSize!,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: GoogleFonts.inter(
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w400,
                                      color: const Color(0xFF6B7280),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 12),
                          HoverBuilder(
                            cursor: SystemMouseCursors.click,
                            builder: (context, isDownloadHovered) {
                              return GestureDetector(
                                onTap: () {
                                  feedProvider.showToast(
                                    '📥 Downloading ${post.attachmentName}...',
                                  );
                                },
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 200),
                                  transform: isDownloadHovered
                                      ? Matrix4.translationValues(0, -2, 0)
                                      : Matrix4.identity(),
                                  width: 36,
                                  height: 36,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: isDownloadHovered
                                        ? AppColors.primaryOrange
                                        : Colors.white,
                                    border: Border.all(
                                      color: isDownloadHovered
                                          ? AppColors.primaryOrange
                                          : const Color(0xFFE5E7EB),
                                    ),
                                  ),
                                  child: Center(
                                    child: Icon(
                                      Icons.download_rounded,
                                      size: 18,
                                      color: isDownloadHovered
                                          ? Colors.white
                                          : AppColors.primaryOrange,
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],

              const SizedBox(height: 16),
              const Divider(height: 1, color: Color(0xFFF3F4F6)),
              const SizedBox(height: 14),

              // Post Footer Action Bar
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      // Like Action Button
                      HoverBuilder(
                        cursor: SystemMouseCursors.click,
                        builder: (context, isLikeHovered) {
                          return GestureDetector(
                            onTap: () => feedProvider.toggleLike(post.id),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 180),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: post.isLiked
                                    ? const Color(0xFFFFF0E6)
                                    : (isLikeHovered
                                          ? const Color(0xFFFFF5ED)
                                          : Colors.transparent),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    post.isLiked
                                        ? Icons.thumb_up
                                        : Icons.thumb_up_alt_outlined,
                                    size: 18,
                                    color: post.isLiked || isLikeHovered
                                        ? AppColors.primaryOrange
                                        : const Color(0xFF6B7280),
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    '${post.likesCount}',
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: post.isLiked
                                          ? FontWeight.w700
                                          : FontWeight.w600,
                                      color: post.isLiked || isLikeHovered
                                          ? AppColors.primaryOrange
                                          : const Color(0xFF6B7280),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                      const SizedBox(width: 14),

                      // Share Action Button
                      HoverBuilder(
                        cursor: SystemMouseCursors.click,
                        builder: (context, isShareHovered) {
                          return GestureDetector(
                            onTap: () => feedProvider.sharePost(post.title),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 180),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: isShareHovered
                                    ? const Color(0xFFFFF5ED)
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Icon(
                                Icons.share_outlined,
                                size: 18,
                                color: isShareHovered
                                    ? AppColors.primaryOrange
                                    : const Color(0xFF6B7280),
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),

                  // Bookmark Action Button
                  HoverBuilder(
                    cursor: SystemMouseCursors.click,
                    builder: (context, isBookmarkHovered) {
                      return GestureDetector(
                        onTap: () => feedProvider.toggleBookmark(post.id),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 180),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: post.isBookmarked
                                ? const Color(0xFFFFF0E6)
                                : (isBookmarkHovered
                                      ? const Color(0xFFFFF5ED)
                                      : Colors.transparent),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(
                            post.isBookmarked
                                ? Icons.bookmark
                                : Icons.bookmark_border,
                            size: 20,
                            color: post.isBookmarked || isBookmarkHovered
                                ? AppColors.primaryOrange
                                : const Color(0xFF6B7280),
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  PopupMenuItem<String> _menuItem(
    String value,
    String emoji,
    String label, {
    Color color = const Color(0xFF1F2937),
  }) {
    return PopupMenuItem<String>(
      value: value,
      height: 42,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          SizedBox(
            width: 22,
            child: Text(emoji, style: const TextStyle(fontSize: 15)),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              label,
              style: GoogleFonts.inter(
                fontSize: 13.5,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBadge(PostModel post) {
    Color bg;
    Color fg;

    switch (post.badgeType) {
      case 'urgent':
        bg = AppColors.urgentBg;
        fg = AppColors.urgentText;
        break;
      case 'homework':
        bg = AppColors.homeworkBg;
        fg = AppColors.homeworkText;
        break;
      case 'events':
        bg = AppColors.eventsBg;
        fg = AppColors.eventsText;
        break;
      case 'fees':
        bg = AppColors.feesBg;
        fg = AppColors.feesText;
        break;
      case 'announcement':
      default:
        bg = AppColors.announcementBg;
        fg = AppColors.announcementText;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        post.badgeText,
        style: GoogleFonts.inter(
          color: fg,
          fontSize: 12,
          fontWeight: FontWeight.w800,
          letterSpacing: 0.3,
        ),
      ),
    );
  }
}

class _ExpandableText extends StatefulWidget {
  final String text;
  final TextStyle style;
  final int collapsedLines;

  const _ExpandableText({required this.text, required this.style})
    : collapsedLines = 1;

  @override
  State<_ExpandableText> createState() => _ExpandableTextState();
}

class _ExpandableTextState extends State<_ExpandableText> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Check if the text actually exceeds the collapsed line count
        final painter = TextPainter(
          text: TextSpan(text: widget.text, style: widget.style),
          maxLines: widget.collapsedLines,
          textDirection: TextDirection.ltr,
        )..layout(maxWidth: constraints.maxWidth);

        final isOverflowing = painter.didExceedMaxLines;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AnimatedSize(
              duration: const Duration(milliseconds: 200),
              alignment: Alignment.topLeft,
              child: Text(
                widget.text,
                style: widget.style,
                maxLines: _expanded ? null : widget.collapsedLines,
                overflow: _expanded
                    ? TextOverflow.visible
                    : TextOverflow.ellipsis,
              ),
            ),
            if (isOverflowing) ...[
              const SizedBox(height: 4),
              MouseRegion(
                cursor: SystemMouseCursors.click,
                child: GestureDetector(
                  onTap: () => setState(() => _expanded = !_expanded),
                  child: Text(
                    _expanded ? 'Show less' : 'Read more',
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primaryOrange,
                    ),
                  ),
                ),
              ),
            ],
          ],
        );
      },
    );
  }
}
