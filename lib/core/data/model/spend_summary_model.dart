// To parse this JSON data, do
//
//     final spendSummaryModel = spendSummaryModelFromJson(jsonString);

import 'dart:convert';

SpendSummaryModel spendSummaryModelFromJson(String str) => SpendSummaryModel.fromJson(json.decode(str));

String spendSummaryModelToJson(SpendSummaryModel data) => json.encode(data.toJson());

class SpendSummaryModel {
    final String? range;
    final Summary? summary;

    SpendSummaryModel({
        this.range,
        this.summary,
    });

    factory SpendSummaryModel.fromJson(Map<String, dynamic> json) => SpendSummaryModel(
        range: json["range"],
        summary: json["summary"] == null ? null : Summary.fromJson(json["summary"]),
    );

    Map<String, dynamic> toJson() => {
        "range": range,
        "summary": summary?.toJson(),
    };
}

class Summary {
    final int? totalSpend;
    final int? totalImpressions;
    final int? totalClicks;
    final double? overallCtr;
    final List<ByChannel>? byChannel;
    final List<TopCampaign>? topCampaigns;

    Summary({
        this.totalSpend,
        this.totalImpressions,
        this.totalClicks,
        this.overallCtr,
        this.byChannel,
        this.topCampaigns,
    });

    factory Summary.fromJson(Map<String, dynamic> json) => Summary(
        totalSpend: json["total_spend"],
        totalImpressions: json["total_impressions"],
        totalClicks: json["total_clicks"],
        overallCtr: json["overall_ctr"]?.toDouble(),
        byChannel: json["by_channel"] == null ? [] : List<ByChannel>.from(json["by_channel"]!.map((x) => ByChannel.fromJson(x))),
        topCampaigns: json["top_campaigns"] == null ? [] : List<TopCampaign>.from(json["top_campaigns"]!.map((x) => TopCampaign.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "total_spend": totalSpend,
        "total_impressions": totalImpressions,
        "total_clicks": totalClicks,
        "overall_ctr": overallCtr,
        "by_channel": byChannel == null ? [] : List<dynamic>.from(byChannel!.map((x) => x.toJson())),
        "top_campaigns": topCampaigns == null ? [] : List<dynamic>.from(topCampaigns!.map((x) => x.toJson())),
    };
}

class ByChannel {
    final String? channel;
    final int? spend;
    final int? impressions;
    final int? clicks;

    ByChannel({
        this.channel,
        this.spend,
        this.impressions,
        this.clicks,
    });

    factory ByChannel.fromJson(Map<String, dynamic> json) => ByChannel(
        channel: json["channel"],
        spend: json["spend"],
        impressions: json["impressions"],
        clicks: json["clicks"],
    );

    Map<String, dynamic> toJson() => {
        "channel": channel,
        "spend": spend,
        "impressions": impressions,
        "clicks": clicks,
    };
}

class TopCampaign {
    final String? id;
    final String? name;
    final double? ctr;
    final int? spend;

    TopCampaign({
        this.id,
        this.name,
        this.ctr,
        this.spend,
    });

    factory TopCampaign.fromJson(Map<String, dynamic> json) => TopCampaign(
        id: json["id"],
        name: json["name"],
        ctr: json["ctr"]?.toDouble(),
        spend: json["spend"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "ctr": ctr,
        "spend": spend,
    };
}
