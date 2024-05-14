import 'package:hive/hive.dart';
import 'package:json_annotation/json_annotation.dart';

part 'login_model.g.dart';

@HiveType(typeId:0)
@JsonSerializable(includeIfNull : false)
class LoginModel{

  @HiveField(0)
  @JsonKey(name: 'user_id')
  late final String? userId;

  @HiveField(1)
  @JsonKey(name: 'user_name')
  late final String? userName;

  @HiveField(2)
  @JsonKey(name: 'user_pass')
  late final String? userPass;

  @HiveField(3)
  @JsonKey(name: 'validity')
  late final String? validity;

  @HiveField(4)
  @JsonKey(name: 'emp_id')
  late final String? empId;

  @HiveField(5)
  @JsonKey(name: 'first_login')
  late final String? firstLogin;

  @HiveField(6)
  @JsonKey(name: 'user_type')
  late final String? userType;

  @HiveField(7)
  @JsonKey(name: 'email_id')
  late final String? emailId;

  @HiveField(8)
  @JsonKey(name: 'emp_code')
  late final String? employeeCode;

  @HiveField(9)
  @JsonKey(name: 'empl_name')
  late final String? employeeName;

  @HiveField(10)
  @JsonKey(name: 'emp_contno')
  late final String? employeeContactno;

  @HiveField(11)
  @JsonKey(name: 'Password')
  late final String? password;

  @HiveField(12)
  @JsonKey(name: 'region')
  late final String? region;

  @HiveField(13)
  @JsonKey(name: 'designation')
  late final String? designation;

  @HiveField(14)
  @JsonKey(name: 'reportmane_empid')
  late final String? reportingEmployeeId;

  @HiveField(15)
  @JsonKey(name: 'joining_date')
  late final String? joiningDate;

  @HiveField(16)
  @JsonKey(name: 'status')
  late final String? status;

  @HiveField(17)
  @JsonKey(name: 'id')
  late final int? id;

  @HiveField(18)
  @JsonKey(name: 'gen_on')
  late final String? genrateOn;

  @HiveField(19)
  @JsonKey(name: 'token')
  late final String? token;

  @HiveField(20)
  @JsonKey(name: 'mob_no')
  late final String? mobNo;

  LoginModel({
    this.userId = '',
    this.userName = '',
    this.userPass,
    this.validity,
    this.empId,
    this.firstLogin,
    this.userType,
    this.emailId,
    this.employeeCode,
    this.employeeName,
    this.employeeContactno,
    this.password,
    this.region,
    this.designation,
    this.reportingEmployeeId,
    this.joiningDate,
    this.status,
    this.id,
    this.genrateOn,
    this.token,
    this.mobNo
  });

  factory LoginModel.fromJson(Map<String, dynamic> json) => _$LoginModelFromJson(json);
  Map<String,dynamic> toJson() => _$LoginModelToJson(this);

  @override
  String toString() => 'userCode: $userId, password: $password';
}