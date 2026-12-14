import 'package:flutter/services.dart';

class NativeHandoff {
  static const _channel = MethodChannel('com.faithjj.bakingshop/handoff');
  static Future<bool> openWhatsApp(String number, String message) async {
    try {
      return await _channel.invokeMethod<bool>('whatsapp', {
            'number': number,
            'message': message,
          }) ??
          false;
    } on PlatformException {
      return false;
    } on MissingPluginException {
      return false;
    }
  }

  static Future<bool> call(String number) async {
    try {
      return await _channel.invokeMethod<bool>('call', {'number': number}) ??
          false;
    } on PlatformException {
      return false;
    } on MissingPluginException {
      return false;
    }
  }
}
