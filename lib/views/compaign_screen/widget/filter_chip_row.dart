import 'package:flutter/material.dart';
import 'package:media_alacarte_assignment/core/viewmodel/campaign_viewmodel.dart';
import 'package:media_alacarte_assignment/views/compaign_screen/widget/filter_chip_widget.dart';
import 'package:provider/provider.dart';

class FilterChipRow extends StatelessWidget {
  const FilterChipRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<CampaignViewmodel>(
      builder: (context, viewModel, child) {
        final selectedFilter = viewModel.selectedFilter;

        final filters = [
          "All",
          "Active",
          "Paused",
          "Ended",
        ];

        return SizedBox(
          height: 46,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            scrollDirection: Axis.horizontal,
            itemCount: filters.length,
            separatorBuilder: (_, _) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final filter = filters[index];

              return FilterChipWidget(
                title: filter,
                isSelected: selectedFilter == filter,
                onTap: () {
                  viewModel.changeFilter(filter);
                },
              );
            },
          ),
        );
      },
    );
  }
}