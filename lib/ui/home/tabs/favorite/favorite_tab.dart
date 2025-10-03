import 'package:eventlyproject/l10n/app_localizations.dart';
import 'package:eventlyproject/ui/home/widgets/custom_text_form_field.dart';
import 'package:eventlyproject/utils/app_colors.dart';
import 'package:eventlyproject/utils/app_routes.dart';
import 'package:eventlyproject/utils/app_styles.dart';
import 'package:flutter/material.dart';

import '../home/widget/event_item.dart';

class FavoriteTab extends StatelessWidget {
  FavoriteTab({super.key});

  TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return SafeArea(
      child: Padding(
        padding:EdgeInsets.symmetric(
            horizontal: width * 0.04
        ),
        child: Column(
          children: [
            CustomTextFormField(
              controller: searchController,
              borderSideColor: AppColors.primaryLight,
              hintText: AppLocalizations.of(context)!.search_event,
              hintStyle: AppStyles.bold14primary,
              prefixIcon: Icon(
                Icons.search, color: AppColors.primaryLight, size: 24,),
            ),
            Expanded(child: ListView.separated(
                padding: EdgeInsets.only(
                    top: height * 0.02
                ),
                itemBuilder: (context, index) {
                  return EventItem(
                    onTap: () {
                      Navigator.pushNamed(
                          context, AppRoutes.eventDetailsRouteName);
                    },
                  );
                },
                separatorBuilder: (context, index) {
                  return SizedBox(height: height * 0.02,);
                },
                itemCount: 20
            ))
          ],
        ),
      ),
    );
  }
}