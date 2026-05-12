import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:media_alacarte_assignment/core/constants/color_constants.dart';
import 'package:media_alacarte_assignment/core/data/model/campaigns_model.dart';
import 'package:media_alacarte_assignment/views/compaign_screen/widget/compaign_name.dart';
import 'package:media_alacarte_assignment/views/compaign_screen/widget/compaign_objective.dart';
import 'package:media_alacarte_assignment/views/compaign_screen/widget/compaign_status.dart';

class CustomAppBar extends StatelessWidget {
  final Campaign? compaign;
  const CustomAppBar({super.key, this.compaign});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: ColorConstants.backgroundDarkColor
      ),
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16),
            child: Row(
              children: [
                GestureDetector(
                  onTap: () => context.pop(),
                  child: Icon(
                    Icons.arrow_back,
                    color: ColorConstants.whiteColor,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: .start,
                  children: [
                    CompaignName(
                      compaignName: compaign?.name ?? "",
                      width: 200,
                    ),
                    const SizedBox(height: 6),

                    Row(
                      children: [
                        CompaignStatus(
                          status: compaign?.status ?? "",
                          padding: EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 4,
                          ),
                          borderRadius: 5,
                        ),
                        const SizedBox(width: 6),
                        CompaignObjective(objective: compaign?.objective ?? ""),
                      ],
                    ),
                  ],
                ),
                Spacer(),
                Icon(
                  Icons.calendar_month,
                  color: ColorConstants.whiteColor,
                  size: 20,
                ),
              ],
            ),
          );
  }
}