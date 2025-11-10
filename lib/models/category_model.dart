import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:news_amira_route/providers/app_theme_provider.dart';
import 'package:news_amira_route/utils/app_assets.dart';
import 'package:provider/provider.dart';

class CategoryModel {
  final String id;
  final String title;
  final String image;

  CategoryModel({required this.id, required this.title, required this.image});
  /*  id
business  entertainment  general  health  science  sports  technology
  */
}
