// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class LoginModelAdapter extends TypeAdapter<LoginModel> {
  @override
  final int typeId = 0;

  @override
  LoginModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return LoginModel(
      userId: fields[0] as String?,
      userName: fields[1] as String?,
      userPass: fields[2] as String?,
      validity: fields[3] as String?,
      empId: fields[4] as String?,
      firstLogin: fields[5] as String?,
      userType: fields[6] as String?,
      emailId: fields[7] as String?,
      employeeCode: fields[8] as String?,
      employeeName: fields[9] as String?,
      employeeContactno: fields[10] as String?,
      password: fields[11] as String?,
      region: fields[12] as String?,
      designation: fields[13] as String?,
      reportingEmployeeId: fields[14] as String?,
      joiningDate: fields[15] as String?,
      status: fields[16] as String?,
      id: fields[17] as int?,
      genrateOn: fields[18] as String?,
      token: fields[19] as String?,
      mobNo: fields[20] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, LoginModel obj) {
    writer
      ..writeByte(21)
      ..writeByte(0)
      ..write(obj.userId)
      ..writeByte(1)
      ..write(obj.userName)
      ..writeByte(2)
      ..write(obj.userPass)
      ..writeByte(3)
      ..write(obj.validity)
      ..writeByte(4)
      ..write(obj.empId)
      ..writeByte(5)
      ..write(obj.firstLogin)
      ..writeByte(6)
      ..write(obj.userType)
      ..writeByte(7)
      ..write(obj.emailId)
      ..writeByte(8)
      ..write(obj.employeeCode)
      ..writeByte(9)
      ..write(obj.employeeName)
      ..writeByte(10)
      ..write(obj.employeeContactno)
      ..writeByte(11)
      ..write(obj.password)
      ..writeByte(12)
      ..write(obj.region)
      ..writeByte(13)
      ..write(obj.designation)
      ..writeByte(14)
      ..write(obj.reportingEmployeeId)
      ..writeByte(15)
      ..write(obj.joiningDate)
      ..writeByte(16)
      ..write(obj.status)
      ..writeByte(17)
      ..write(obj.id)
      ..writeByte(18)
      ..write(obj.genrateOn)
      ..writeByte(19)
      ..write(obj.token)
      ..writeByte(20)
      ..write(obj.mobNo);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LoginModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LoginModel _$LoginModelFromJson(Map<String, dynamic> json) => LoginModel(
      userId: json['user_id'] as String? ?? '',
      userName: json['user_name'] as String? ?? '',
      userPass: json['user_pass'] as String?,
      validity: json['validity'] as String?,
      empId: json['emp_id'] as String?,
      firstLogin: json['first_login'] as String?,
      userType: json['user_type'] as String?,
      emailId: json['email_id'] as String?,
      employeeCode: json['emp_code'] as String?,
      employeeName: json['empl_name'] as String?,
      employeeContactno: json['emp_contno'] as String?,
      password: json['Password'] as String?,
      region: json['region'] as String?,
      designation: json['designation'] as String?,
      reportingEmployeeId: json['reportmane_empid'] as String?,
      joiningDate: json['joining_date'] as String?,
      status: json['status'] as String?,
      id: (json['id'] as num?)?.toInt(),
      genrateOn: json['gen_on'] as String?,
      token: json['token'] as String?,
      mobNo: json['mob_no'] as String?,
    );

Map<String, dynamic> _$LoginModelToJson(LoginModel instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('user_id', instance.userId);
  writeNotNull('user_name', instance.userName);
  writeNotNull('user_pass', instance.userPass);
  writeNotNull('validity', instance.validity);
  writeNotNull('emp_id', instance.empId);
  writeNotNull('first_login', instance.firstLogin);
  writeNotNull('user_type', instance.userType);
  writeNotNull('email_id', instance.emailId);
  writeNotNull('emp_code', instance.employeeCode);
  writeNotNull('empl_name', instance.employeeName);
  writeNotNull('emp_contno', instance.employeeContactno);
  writeNotNull('Password', instance.password);
  writeNotNull('region', instance.region);
  writeNotNull('designation', instance.designation);
  writeNotNull('reportmane_empid', instance.reportingEmployeeId);
  writeNotNull('joining_date', instance.joiningDate);
  writeNotNull('status', instance.status);
  writeNotNull('id', instance.id);
  writeNotNull('gen_on', instance.genrateOn);
  writeNotNull('token', instance.token);
  writeNotNull('mob_no', instance.mobNo);
  return val;
}
