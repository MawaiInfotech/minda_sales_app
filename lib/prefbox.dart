import 'package:hive/hive.dart';

const kPrefsBox = "prefs_box";
const kUserCode = "user_code";
const kUserName = "user_name";
const kpassword = "password";
const kUserType = "user_type";
const kToken = "token";
const kMobile = "mobile";
const kCheckExpo = "checkexpo";
const kFrbToken = "frb_token";

String get userCode => prefsBox.get(kUserCode,defaultValue: "");
String get userName => prefsBox.get(kUserName,defaultValue: "");
String get token => prefsBox.get(kToken,defaultValue: "");
String get userType => prefsBox.get(kUserType,defaultValue: "");
String get mobileNo => prefsBox.get(kMobile,defaultValue: "");
String get checkExpo => prefsBox.get(kCheckExpo,defaultValue: "");
String get frbToken => prefsBox.get(kFrbToken,defaultValue: "");
final prefsBox = Hive.box(kPrefsBox);
