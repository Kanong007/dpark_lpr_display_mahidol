import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    prefs = await SharedPreferences.getInstance();
    _safeInit(() {
      _apsLicenseplate =
          prefs.getString('ff_apsLicenseplate') ?? _apsLicenseplate;
    });
    _safeInit(() {
      _apsVisitorType = prefs.getString('ff_apsVisitorType') ?? _apsVisitorType;
    });
    _safeInit(() {
      _apsGateInOut = prefs.getString('ff_apsGateInOut') ?? _apsGateInOut;
    });
    _safeInit(() {
      _apsDateTimeInOut =
          prefs.getString('ff_apsDateTimeInOut') ?? _apsDateTimeInOut;
    });
    _safeInit(() {
      _apsConnectWsUrl =
          prefs.getString('ff_apsConnectWsUrl') ?? _apsConnectWsUrl;
    });
    _safeInit(() {
      _apsImageUrl = prefs.getString('ff_apsImageUrl') ?? _apsImageUrl;
    });
    _safeInit(() {
      _apsGateFilter =
          prefs.getString('ff_apsGateFilter') ?? _apsGateFilter;
    });
    _safeInit(() {
      _apsLogoUrl = prefs.getString('ff_apsLogoUrl') ?? _apsLogoUrl;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  String _apsLicenseplate = '';
  String get apsLicenseplate => _apsLicenseplate;
  set apsLicenseplate(String value) {
    _apsLicenseplate = value;
    prefs.setString('ff_apsLicenseplate', value);
    debugLogAppState(this);
  }

  String _apsVisitorType = '';
  String get apsVisitorType => _apsVisitorType;
  set apsVisitorType(String value) {
    _apsVisitorType = value;
    prefs.setString('ff_apsVisitorType', value);
    debugLogAppState(this);
  }

  String _apsGateInOut = '';
  String get apsGateInOut => _apsGateInOut;
  set apsGateInOut(String value) {
    _apsGateInOut = value;
    prefs.setString('ff_apsGateInOut', value);
    debugLogAppState(this);
  }

  String _apsDateTimeInOut = '';
  String get apsDateTimeInOut => _apsDateTimeInOut;
  set apsDateTimeInOut(String value) {
    _apsDateTimeInOut = value;
    prefs.setString('ff_apsDateTimeInOut', value);
    debugLogAppState(this);
  }

  String _apsConnectWsUrl = 'ws://192.168.1.127:8000/ws';
  String get apsConnectWsUrl => _apsConnectWsUrl;
  set apsConnectWsUrl(String value) {
    _apsConnectWsUrl = value;
    prefs.setString('ff_apsConnectWsUrl', value);
    debugLogAppState(this);
  }

  String _apsImageUrl = '';
  String get apsImageUrl => _apsImageUrl;
  set apsImageUrl(String value) {
    _apsImageUrl = value;
    prefs.setString('ff_apsImageUrl', value);
    debugLogAppState(this);
  }

  String _apsGateFilter = 'IN';
  String get apsGateFilter => _apsGateFilter;
  set apsGateFilter(String value) {
    _apsGateFilter = value;
    prefs.setString('ff_apsGateFilter', value);
    debugLogAppState(this);
  }

  String _apsLogoUrl = 'https://dvms.oss-ap-southeast-7.aliyuncs.com/logo/mahidol_logo2.png';
  String get apsLogoUrl => _apsLogoUrl;
  set apsLogoUrl(String value) {
    _apsLogoUrl = value;
    prefs.setString('ff_apsLogoUrl', value);
    debugLogAppState(this);
  }

  Map<String, DebugDataField> toDebugSerializableMap() => {
        'apsLicenseplate': debugSerializeParam(
          apsLicenseplate,
          ParamType.String,
          link:
              'https://app.flutterflow.io/project/mahidol-university-neuq51?tab=appValues&appValuesTab=state',
          searchReference:
              'reference=CiMKGwoPYXBzTGljZW5zZXBsYXRlEgh5YXE3ZjJsYnICCAN6AFoPYXBzTGljZW5zZXBsYXRl',
          name: 'String',
          nullable: false,
        ),
        'apsVisitorType': debugSerializeParam(
          apsVisitorType,
          ParamType.String,
          link:
              'https://app.flutterflow.io/project/mahidol-university-neuq51?tab=appValues&appValuesTab=state',
          searchReference:
              'reference=CiIKGgoOYXBzVmlzaXRvclR5cGUSCGd0MWI4cDg1cgIIA3oAWg5hcHNWaXNpdG9yVHlwZQ==',
          name: 'String',
          nullable: false,
        ),
        'apsGateInOut': debugSerializeParam(
          apsGateInOut,
          ParamType.String,
          link:
              'https://app.flutterflow.io/project/mahidol-university-neuq51?tab=appValues&appValuesTab=state',
          searchReference:
              'reference=CiAKGAoMYXBzR2F0ZUluT3V0EghlOTFuZHl2a3ICCAN6AFoMYXBzR2F0ZUluT3V0',
          name: 'String',
          nullable: false,
        ),
        'apsDateTimeInOut': debugSerializeParam(
          apsDateTimeInOut,
          ParamType.String,
          link:
              'https://app.flutterflow.io/project/mahidol-university-neuq51?tab=appValues&appValuesTab=state',
          searchReference:
              'reference=CiQKHAoQYXBzRGF0ZVRpbWVJbk91dBIINXF2NWp4ZGRyAggDegBaEGFwc0RhdGVUaW1lSW5PdXQ=',
          name: 'String',
          nullable: false,
        ),
        'apsConnectWsUrl': debugSerializeParam(
          apsConnectWsUrl,
          ParamType.String,
          link:
              'https://app.flutterflow.io/project/mahidol-university-neuq51?tab=appValues&appValuesTab=state',
          searchReference:
              'reference=CiMKGwoPYXBzQ29ubmVjdFdzVXJsEghjZjhrNzh1OXICCAN6AFoPYXBzQ29ubmVjdFdzVXJs',
          name: 'String',
          nullable: false,
        ),
        'apsImageUrl': debugSerializeParam(
          apsImageUrl,
          ParamType.String,
          link:
              'https://app.flutterflow.io/project/mahidol-university-neuq51?tab=appValues&appValuesTab=state',
          searchReference:
              'reference=Ch8KFwoLYXBzSW1hZ2VVcmwSCDJnN2NuZWZ5cgIIBHoAWgthcHNJbWFnZVVybA==',
          name: 'String',
          nullable: false,
        )
      };
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}
