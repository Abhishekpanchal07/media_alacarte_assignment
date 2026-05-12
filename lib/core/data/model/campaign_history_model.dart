// To parse this JSON data, do
//
//     final campaignHistoryModel = campaignHistoryModelFromJson(jsonString);

import 'dart:convert';

CampaignHistoryModel campaignHistoryModelFromJson(String str) => CampaignHistoryModel.fromJson(json.decode(str));

String campaignHistoryModelToJson(CampaignHistoryModel data) => json.encode(data.toJson());

class CampaignHistoryModel {
    final String? campaignId;
    final int? dataPoints;
    final List<History>? history;

    CampaignHistoryModel({
        this.campaignId,
        this.dataPoints,
        this.history,
    });

    factory CampaignHistoryModel.fromJson(Map<String, dynamic> json) => CampaignHistoryModel(
        campaignId: json["campaign_id"],
        dataPoints: json["data_points"],
        history: json["history"] == null ? [] : List<History>.from(json["history"]!.map((x) => History.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "campaign_id": campaignId,
        "data_points": dataPoints,
        "history": history == null ? [] : List<dynamic>.from(history!.map((x) => x.toJson())),
    };
}

class History {
    final DateTime? date;
    final int? impressions;
    final int? clicks;
    final double? ctr;

    History({
        this.date,
        this.impressions,
        this.clicks,
        this.ctr,
    });

    factory History.fromJson(Map<String, dynamic> json) => History(
        date: json["date"] == null ? null : DateTime.parse(json["date"]),
        impressions: json["impressions"],
        clicks: json["clicks"],
        ctr: json["ctr"]?.toDouble(),
    );

    Map<String, dynamic> toJson() => {
        "date": "${date!.year.toString().padLeft(4, '0')}-${date!.month.toString().padLeft(2, '0')}-${date!.day.toString().padLeft(2, '0')}",
        "impressions": impressions,
        "clicks": clicks,
        "ctr": ctr,
    };
}
