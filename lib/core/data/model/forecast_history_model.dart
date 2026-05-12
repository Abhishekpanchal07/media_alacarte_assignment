// To parse this JSON data, do
//
//     final forecastHistoryModel = forecastHistoryModelFromJson(jsonString);

import 'dart:convert';

ForecastHistoryModel forecastHistoryModelFromJson(String str) => ForecastHistoryModel.fromJson(json.decode(str));

String forecastHistoryModelToJson(ForecastHistoryModel data) => json.encode(data.toJson());

class ForecastHistoryModel {
    final String? campaignId;
    final int? horizonDays;
    final String? model;
    final DateTime? generatedAt;
    final List<Forecast>? forecast;
    final Recommendation? recommendation;

    ForecastHistoryModel({
        this.campaignId,
        this.horizonDays,
        this.model,
        this.generatedAt,
        this.forecast,
        this.recommendation,
    });

    factory ForecastHistoryModel.fromJson(Map<String, dynamic> json) => ForecastHistoryModel(
        campaignId: json["campaign_id"],
        horizonDays: json["horizon_days"],
        model: json["model"],
        generatedAt: json["generated_at"] == null ? null : DateTime.parse(json["generated_at"]),
        forecast: json["forecast"] == null ? [] : List<Forecast>.from(json["forecast"]!.map((x) => Forecast.fromJson(x))),
        recommendation: json["recommendation"] == null ? null : Recommendation.fromJson(json["recommendation"]),
    );

    Map<String, dynamic> toJson() => {
        "campaign_id": campaignId,
        "horizon_days": horizonDays,
        "model": model,
        "generated_at": generatedAt?.toIso8601String(),
        "forecast": forecast == null ? [] : List<dynamic>.from(forecast!.map((x) => x.toJson())),
        "recommendation": recommendation?.toJson(),
    };
}

class Forecast {
    final DateTime? date;
    final double? predictedCtr;
    final double? lowerBound;
    final double? upperBound;

    Forecast({
        this.date,
        this.predictedCtr,
        this.lowerBound,
        this.upperBound,
    });

    factory Forecast.fromJson(Map<String, dynamic> json) => Forecast(
        date: json["date"] == null ? null : DateTime.parse(json["date"]),
        predictedCtr: json["predicted_ctr"]?.toDouble(),
        lowerBound: json["lower_bound"]?.toDouble(),
        upperBound: json["upper_bound"]?.toDouble(),
    );

    Map<String, dynamic> toJson() => {
        "date": "${date!.year.toString().padLeft(4, '0')}-${date!.month.toString().padLeft(2, '0')}-${date!.day.toString().padLeft(2, '0')}",
        "predicted_ctr": predictedCtr,
        "lower_bound": lowerBound,
        "upper_bound": upperBound,
    };
}

class Recommendation {
    final String? trend;
    final double? changePercent;
    final String? message;
    final int? suggestedDailyBudget;

    Recommendation({
        this.trend,
        this.changePercent,
        this.message,
        this.suggestedDailyBudget,
    });

    factory Recommendation.fromJson(Map<String, dynamic> json) => Recommendation(
        trend: json["trend"],
        changePercent: json["change_percent"]?.toDouble(),
        message: json["message"],
        suggestedDailyBudget: json["suggested_daily_budget"],
    );

    Map<String, dynamic> toJson() => {
        "trend": trend,
        "change_percent": changePercent,
        "message": message,
        "suggested_daily_budget": suggestedDailyBudget,
    };
}
