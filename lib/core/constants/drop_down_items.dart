

import 'package:hisab_kitab/core/common_component/custom_app_dropdown.dart';

class AppDropdownItems {

  static List<DropDownResponse> genderList = [
    DropDownResponse(
      value: 1,
      text: 'Male',
    ),
    DropDownResponse(
      value: 2,
      text: 'Female',
    ),
    DropDownResponse(
      value: 3,
      text: 'Others',
    ),
  ];

  static List<DropDownResponse> statusList = [
    DropDownResponse(
      value: 1,
      text: 'Active',
    ),
    DropDownResponse(
      value: 0,
      text: 'Inactive',
    ),
  ];
}