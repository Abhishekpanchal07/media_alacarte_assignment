// To parse this JSON data, do
//
//     final campaignsModel = campaignsModelFromJson(jsonString);

import 'dart:convert';

CampaignsModel campaignsModelFromJson(String str) => CampaignsModel.fromJson(json.decode(str));

String campaignsModelToJson(CampaignsModel data) => json.encode(data.toJson());

class CampaignsModel {
    final List<Campaign>? campaigns;
    final int? total;

    CampaignsModel({
        this.campaigns,
        this.total,
    });

    factory CampaignsModel.fromJson(Map<String, dynamic> json) => CampaignsModel(
        campaigns: json["campaigns"] == null ? [] : List<Campaign>.from(json["campaigns"]!.map((x) => Campaign.fromJson(x))),
        total: json["total"],
    );

    Map<String, dynamic> toJson() => {
        "campaigns": campaigns == null ? [] : List<dynamic>.from(campaigns!.map((x) => x.toJson())),
        "total": total,
    };
}

class Campaign {
    final String? id;
    final String? name;
    final String? status;
    final String? objective;
    final String? channel;
    final double? budget;
    final double? spend;
    final double? impressions;
    final double? clicks;
    final double? conversions;
    final double? costPerClick;
    final double? costPerConversion;
    final DateTime? startDate;
    final DateTime? endDate;
    final String? currency;
    final TargetAudience? targetAudience;
    final double? dailyBudget;
    final String? thumbnail;
    final double? ctr;
    final double? budgetUtilization;

    Campaign({
        this.id,
        this.name,
        this.status,
        this.objective,
        this.channel,
        this.budget,
        this.spend,
        this.impressions,
        this.clicks,
        this.conversions,
        this.costPerClick,
        this.costPerConversion,
        this.startDate,
        this.endDate,
        this.currency,
        this.targetAudience,
        this.dailyBudget,
        this.ctr,
        this.budgetUtilization, this.thumbnail,
    });

    factory Campaign.fromJson(Map<String, dynamic> json) => Campaign(
        id: json["id"],
        name: json["name"],
        status: json["status"],
        objective: json["objective"],
        channel: json["channel"],
        budget: parseDouble(json["budget"]),
        spend: parseDouble(json["spend"]),
        impressions: parseDouble(json["impressions"]),
        clicks: parseDouble(json["clicks"]),
        conversions: parseDouble(json["conversions"]),
        costPerClick: parseDouble(json["cost_per_click"]),
        costPerConversion: json["cost_per_conversion"]?.toDouble(),
        startDate: json["start_date"] == null ? null : DateTime.parse(json["start_date"]),
        endDate: json["end_date"] == null ? null : DateTime.parse(json["end_date"]),
        currency: json["currency"],
        targetAudience: json["target_audience"] == null ? null : TargetAudience.fromJson(json["target_audience"]),
        dailyBudget: parseDouble(json["daily_budget"]),
        ctr: parseDouble(json["ctr"]),
        budgetUtilization: parseDouble(json["budget_utilization"]),
        thumbnail: json["thumbnail"],
        
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "status": status,
        "objective": objective,
        "channel": channel,
        "budget": budget,
        "spend": spend,
        "impressions": impressions,
        "clicks": clicks,
        "conversions": conversions,
        "cost_per_click": costPerClick,
        "cost_per_conversion": costPerConversion,
        "start_date": "${startDate!.year.toString().padLeft(4, '0')}-${startDate!.month.toString().padLeft(2, '0')}-${startDate!.day.toString().padLeft(2, '0')}",
        "end_date": "${endDate!.year.toString().padLeft(4, '0')}-${endDate!.month.toString().padLeft(2, '0')}-${endDate!.day.toString().padLeft(2, '0')}",
        "currency": currency,
        "target_audience": targetAudience?.toJson(),
        "daily_budget": dailyBudget,
        "ctr": ctr,
        "budget_utilization": budgetUtilization,
        "thumbnail": thumbnail,
    };
}

class TargetAudience {
    final String? ageRange;
    final List<String>? regions;
    final List<String>? interests;

    TargetAudience({
        this.ageRange,
        this.regions,
        this.interests,
    });

    factory TargetAudience.fromJson(Map<String, dynamic> json) => TargetAudience(
        ageRange: json["age_range"],
        regions: json["regions"] == null ? [] : List<String>.from(json["regions"]!.map((x) => x)),
        interests: json["interests"] == null ? [] : List<String>.from(json["interests"]!.map((x) => x)),
    );

    Map<String, dynamic> toJson() => {
        "age_range": ageRange,
        "regions": regions == null ? [] : List<dynamic>.from(regions!.map((x) => x)),
        "interests": interests == null ? [] : List<dynamic>.from(interests!.map((x) => x)),
    };
}

double? parseDouble(dynamic value) {
  if (value == null) return null;
  if (value is num) return value.toDouble();
  if (value is int) return value.toDouble();
  if (value is String) return double.tryParse(value);
  return null;
}


/* class Campaign {
    final String? id;
    final String? name;
    final String? status;
    final String? objective;
    final String? channel;
    final int? budget;
    final int? spend;
    final int? impressions;
    final int? clicks;
    final DateTime? startDate;
    final DateTime? endDate;
    final String? currency;
    final String? thumbnail;
    final double? ctr;
    final double? budgetUtilization;

    Campaign({
        this.id,
        this.name,
        this.status,
        this.objective,
        this.channel,
        this.budget,
        this.spend,
        this.impressions,
        this.clicks,
        this.startDate,
        this.endDate,
        this.currency,
        this.thumbnail,
        this.ctr,
        this.budgetUtilization,
    });

    factory Campaign.fromJson(Map<String, dynamic> json) => Campaign(
        id: json["id"],
        name: json["name"],
        status: json["status"],
        objective: json["objective"],
        channel: json["channel"],
        budget: json["budget"],
        spend: json["spend"],
        impressions: json["impressions"],
        clicks: json["clicks"],
        startDate: json["start_date"] == null ? null : DateTime.parse(json["start_date"]),
        endDate: json["end_date"] == null ? null : DateTime.parse(json["end_date"]),
        currency: json["currency"],
        thumbnail: json["thumbnail"],
        ctr: json["ctr"]?.toDouble(),
        budgetUtilization: json["budget_utilization"]?.toDouble(),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "status": status,
        "objective": objective,
        "channel": channel,
        "budget": budget,
        "spend": spend,
        "impressions": impressions,
        "clicks": clicks,
        "start_date": "${startDate!.year.toString().padLeft(4, '0')}-${startDate!.month.toString().padLeft(2, '0')}-${startDate!.day.toString().padLeft(2, '0')}",
        "end_date": "${endDate!.year.toString().padLeft(4, '0')}-${endDate!.month.toString().padLeft(2, '0')}-${endDate!.day.toString().padLeft(2, '0')}",
        "currency": currency,
        "thumbnail": thumbnail,
        "ctr": ctr,
        "budget_utilization": budgetUtilization,
    };
} */
