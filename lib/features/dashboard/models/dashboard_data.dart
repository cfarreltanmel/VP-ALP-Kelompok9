import 'package:alp_mobile_app/core/models/food_item.dart';

class Statistics {
  const Statistics({required this.donationsDistributed, required this.peopleHelped});

  final int donationsDistributed;
  final int peopleHelped;

  factory Statistics.fromJson(Map<String, dynamic> json) => Statistics(
    donationsDistributed: (json['donations_distributed'] as num?)?.toInt() ?? 0,
    peopleHelped: (json['people_helped'] as num?)?.toInt() ?? 0,
  );
}

class PantiNews {
  const PantiNews({required this.newsId, required this.title, required this.summary});

  final int newsId;
  final String title;
  final String summary;

  factory PantiNews.fromJson(Map<String, dynamic> json) => PantiNews(
    newsId: (json['news_id'] as num?)?.toInt() ?? 0,
    title: json['title'] as String? ?? '',
    summary: json['summary'] as String? ?? '',
  );
}

class PantiMessage {
  const PantiMessage({required this.messageId, required this.title, required this.message});

  final int messageId;
  final String title;
  final String message;

  factory PantiMessage.fromJson(Map<String, dynamic> json) => PantiMessage(
    messageId: (json['message_id'] as num?)?.toInt() ?? 0,
    title: json['title'] as String? ?? '',
    message: json['message'] as String? ?? '',
  );
}

/// Item riwayat di recent_donations. Hanya terisi jika X-Donor-Token valid.
class RecentDonation {
  const RecentDonation({
    required this.trackingCode,
    required this.donationDate,
    required this.summary,
    required this.status,
  });

  final String trackingCode;
  final DateTime? donationDate;
  final String summary;
  final String status;

  factory RecentDonation.fromJson(Map<String, dynamic> json) => RecentDonation(
    trackingCode: json['tracking_code'] as String? ?? '',
    donationDate: DateTime.tryParse(json['donation_date'] as String? ?? ''),
    summary: json['summary'] as String? ?? '',
    status: json['status'] as String? ?? '',
  );
}

/// Gabungan seluruh respons GET /dashboard (#2).
class DashboardData {
  const DashboardData({
    required this.statistics,
    required this.donationItems,
    required this.pantiNews,
    required this.pantiMessages,
    required this.recentDonations,
  });

  final Statistics statistics;
  final List<FoodItem> donationItems; // pakai FoodItem dari core
  final List<PantiNews> pantiNews;
  final List<PantiMessage> pantiMessages;
  final List<RecentDonation> recentDonations;

  factory DashboardData.fromJson(Map<String, dynamic> json) => DashboardData(
    statistics: Statistics.fromJson(json['statistics'] as Map<String, dynamic>? ?? {}),
    donationItems: (json['donation_items'] as List? ?? [])
        .map((e) => FoodItem.fromJson(e as Map<String, dynamic>))
        .toList(),
    pantiNews: (json['panti_news'] as List? ?? [])
        .map((e) => PantiNews.fromJson(e as Map<String, dynamic>))
        .toList(),
    pantiMessages: (json['panti_messages'] as List? ?? [])
        .map((e) => PantiMessage.fromJson(e as Map<String, dynamic>))
        .toList(),
    recentDonations: (json['recent_donations'] as List? ?? [])
        .map((e) => RecentDonation.fromJson(e as Map<String, dynamic>))
        .toList(),
  );
}