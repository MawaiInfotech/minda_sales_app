import 'package:hive/hive.dart';

const kPrefsBox = "prefs_box";
const kUserName = "user_name";
const kpassword = "Password";

String get userCode => prefsBox.get(kUserName,defaultValue: "");
final prefsBox = Hive.box(kPrefsBox);
