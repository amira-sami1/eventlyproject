import 'package:eventlyproject/l10n/app_localizations.dart';
import 'package:eventlyproject/ui/home/add_event/widget/date_or_time_widget.dart';
import 'package:eventlyproject/ui/home/tabs/home/widget/event_tab_item.dart';
import 'package:eventlyproject/ui/home/widgets/custom_elevated_button.dart';
import 'package:eventlyproject/ui/home/widgets/custom_text_form_field.dart';
import 'package:eventlyproject/utils/app_assets.dart';
import 'package:eventlyproject/utils/app_colors.dart';
import 'package:eventlyproject/utils/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';

class EditEvent extends StatefulWidget {
  EditEvent({super.key});

  @override
  State<EditEvent> createState() => _EditEventState();
}

class _EditEventState extends State<EditEvent> {
  int selectedIndex = 0;
  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  DateTime? selectedDate;
  TimeOfDay? selectedTime;
  String formatTime = '';
  var formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    List<String> eventsNameList = [
      AppLocalizations.of(context)!.sport,
      AppLocalizations.of(context)!.birthday,
      AppLocalizations.of(context)!.meeting,
      AppLocalizations.of(context)!.gaming,
      AppLocalizations.of(context)!.workshop,
      AppLocalizations.of(context)!.book_club,
      AppLocalizations.of(context)!.exhibition,
      AppLocalizations.of(context)!.holiday,
      AppLocalizations.of(context)!.eating,
    ];
    List<String> eventImages = [
      AppAssets.sportImage,
      AppAssets.birthdayImageEvent,
      AppAssets.meetingImage,
      AppAssets.gamingImage,
      AppAssets.workshopImage,
      AppAssets.bookClubImage,
      AppAssets.exhibitionImage,
      AppAssets.holidayImage,
      AppAssets.eatingImage,
    ];
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.transparentColor,
        title: Text(
          AppLocalizations.of(context)!.edit_event,
          style: AppStyles.medium20primary,
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: width * 0.04),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.asset(eventImages[selectedIndex]),
                ),
                SizedBox(
                  height: height * 0.08,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      return InkWell(
                        onTap: () {
                          selectedIndex = index;
                          setState(() {});
                        },
                        child: EventTabItem(
                          selectedTextStyle: Theme.of(
                            context,
                          ).textTheme.titleMedium!,
                          unSelectedTextStyle: AppStyles.bold16primary,
                          borderColor: AppColors.primaryLight,
                          selectedBgColor: AppColors.primaryLight,
                          eventName: eventsNameList[index],
                          isSelected: selectedIndex == index,
                        ),
                      );
                    },
                    separatorBuilder: (context, index) {
                      return SizedBox(width: width * 0.02);
                    },
                    itemCount: eventsNameList.length,
                  ),
                ),
                Text(
                  AppLocalizations.of(context)!.title,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                SizedBox(height: height * 0.01),
                CustomTextFormField(
                  controller: titleController,
                  prefixIcon: Icon(
                    FontAwesome.pen_to_square,
                    color: Theme.of(context).indicatorColor,
                  ),
                  hintText: AppLocalizations.of(context)!.event_title,
                  hintStyle: Theme.of(context).textTheme.bodyMedium,
                  borderSideColor: Theme.of(context).splashColor,
                  validator: (text) {
                    if (text == null || text.trim().isEmpty) {
                      return 'Please enter title';
                    }
                    return null;
                  },
                ),
                SizedBox(height: height * 0.02),
                Text(
                  AppLocalizations.of(context)!.description,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                SizedBox(height: height * 0.01),
                CustomTextFormField(
                  controller: descriptionController,
                  hintText: AppLocalizations.of(context)!.event_description,
                  hintStyle: Theme.of(context).textTheme.bodyMedium,
                  borderSideColor: Theme.of(context).splashColor,
                  maxLines: 4,
                  validator: (text) {
                    if (text == null || text.trim().isEmpty) {
                      return 'Please enter description';
                    }
                    return null;
                  },
                ),
                SizedBox(height: height * 0.01),
                DateOrTimeWidget(
                  iconName: Icons.date_range,
                  dateOrTimeName: AppLocalizations.of(context)!.event_date,
                  onChooseEventOrDate: chooseDate,
                  chooseDateOrTimeName: selectedDate == null
                      ? AppLocalizations.of(context)!.choose_date
                      : '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}',
                ),
                DateOrTimeWidget(
                  iconName: Icons.access_time,
                  dateOrTimeName: AppLocalizations.of(context)!.event_time,
                  onChooseEventOrDate: chooseTime,
                  chooseDateOrTimeName: selectedTime == null
                      ? AppLocalizations.of(context)!.choose_time
                      : formatTime,
                ),
                SizedBox(height: height * 0.01),
                Text(
                  AppLocalizations.of(context)!.location,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                SizedBox(height: height * 0.01),
                CustomElevatedButton(
                  onPressed: () {},
                  backgroundColor: AppColors.transparentColor,
                  borderColor: AppColors.primaryLight,
                  hasIcon: true,
                  childIconWidget: Row(
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: width * 0.04,
                          vertical: height * 0.02,
                        ),
                        margin: EdgeInsets.symmetric(horizontal: width * 0.02),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: AppColors.primaryLight,
                        ),
                        child: Icon(
                          Icons.gps_fixed,
                          color: Theme.of(context).dividerColor,
                          size: 28,
                        ),
                      ),
                      Text(
                        AppLocalizations.of(context)!.choose_event_location,
                        style: AppStyles.medium16primary,
                      ),
                      Spacer(),
                      Padding(
                        padding: EdgeInsetsDirectional.only(end: width * 0.02),
                        child: Icon(
                          Icons.arrow_forward_ios_outlined,
                          color: AppColors.primaryLight,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: height * 0.02),
                CustomElevatedButton(
                  onPressed: updateEvent,
                  text: AppLocalizations.of(context)!.update_event,
                ),
                SizedBox(height: height * 0.04),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void chooseDate() async {
    var choosDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(Duration(days: 365)),
    );
    selectedDate = choosDate;
    setState(() {});
  }

  void chooseTime() async {
    var chooseTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    selectedTime = chooseTime;
    if (selectedTime != null) {
      formatTime = selectedTime!.format(context);
    }
    setState(() {});
  }

  void updateEvent() {
    if (formKey.currentState?.validate() == true) {}
  }
}
