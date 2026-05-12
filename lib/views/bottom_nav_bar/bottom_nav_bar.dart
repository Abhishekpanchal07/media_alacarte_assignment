import 'package:flutter/material.dart';
import 'package:media_alacarte_assignment/core/constants/color_constants.dart';
import 'package:media_alacarte_assignment/core/constants/string_constants.dart';
import 'package:media_alacarte_assignment/core/data/model/bottom_nav_item_model.dart';
import 'package:media_alacarte_assignment/core/extension/build_context_ext_.dart';
import 'package:media_alacarte_assignment/core/viewmodel/bottom_nav_viewmodel.dart';
import 'package:media_alacarte_assignment/views/common_helper/responsive_text.dart';
import 'package:provider/provider.dart';

class BottomNavBar extends StatelessWidget {
  const BottomNavBar({super.key});

  static const List<BottomNavItemModel> items = [
    BottomNavItemModel(
      icon: Icons.campaign_outlined,
      title: StringConstants.campaigns,
    ),
    BottomNavItemModel(
      icon: Icons.bar_chart_rounded,
      title: StringConstants.spendSummary,
    ),
    BottomNavItemModel(
      icon: Icons.notifications_none_rounded,
      title: StringConstants.alerts,
    ),
    BottomNavItemModel(
      icon: Icons.person_outline_rounded,
      title: StringConstants.profile,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme;

    return Container(
      color: ColorConstants.backgroundDarkColor,
      child: SafeArea(
        top: false,
        child: IntrinsicHeight(
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 12,
            ),
            decoration: const BoxDecoration(
              color: ColorConstants.backgroundDarkColor,
              border: Border(
                top: BorderSide(
                  color: ColorConstants.borderDarkColor,
                  width: 1,
                ),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: List.generate(
                items.length,
                (index) {
                  return Expanded(
                    child: Selector<BottomNavViewmodel, int>(
                      selector: (_, provider) => provider.selectedIndex,
                      builder: (context, selectedIndex, child) {
                        final item = items[index];
                        final isSelected = selectedIndex == index;

                        return GestureDetector(
                          onTap: () {
                            context
                                .read<BottomNavViewmodel>()
                                .changeIndex(index);
                          },
                          behavior: HitTestBehavior.opaque,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                item.icon,
                                size: 30,
                                color: isSelected
                                    ? ColorConstants.cyanBlue
                                    : ColorConstants.silverGray,
                              ),

                              const SizedBox(height: 6),

                              ResponsiveText(
                                item.title,
                                textAlign: TextAlign.center,
                                maxLines: 2,
                                style: textTheme.bodySmall?.copyWith(
                                  fontSize: 12,
                                  color: isSelected
                                      ? ColorConstants.cyanBlue
                                      : ColorConstants.silverGray,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}