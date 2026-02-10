// Automatic FlutterFlow imports
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'index.dart'; // Imports other custom actions

import 'package:web_socket_channel/io.dart';
import 'package:web_socket_channel/status.dart' as status;
import 'dart:convert'; // Import for JSON parsing

class WebSocketManager {
  IOWebSocketChannel? _channel;
  bool _isConnected = false;
  static final WebSocketManager _instance = WebSocketManager._internal();

  factory WebSocketManager() {
    return _instance;
  }

  WebSocketManager._internal();

  void connectWS(String url) {
    if (_isConnected) {
      print('WebSocket is already connected');
      return;
    }

    print('Connecting WebSocket...' + url);
    _channel = IOWebSocketChannel.connect(url);
    _isConnected = true;

    _channel?.stream.listen(
      (message) {
        try {
          // Parse the JSON string into a Map
          Map<String, dynamic> jsonData = jsonDecode(message);

          // Extract data from the JSON structure
          String event = jsonData['event'];
          int transactionID = jsonData['data']['transactionID'];
          String imageUrl = jsonData['data']['imageUrl'];
          String gate = jsonData['data']['gate'];
          String transactionChkIn = jsonData['data']['transactionChkIn'];
          String transactionChkOut = jsonData['data']['transactionChkOut'];
          String ticketNumber = jsonData['data']['ticketNumber'];
          String visitorType = jsonData['data']['visitorType'];

          // Print the extracted data
          print('Event: $event');
          print('TransId: $transactionID');
          print('ImageUrl: $imageUrl');
          print('Gate: $gate');
          print('transactionChkIn: $transactionChkIn');
          print('transactionChkOut: $transactionChkOut');
          print('ticketNumber: $ticketNumber');
          print('visitorType: $visitorType');

          final gateFilter = FFAppState().apsGateFilter.toUpperCase();
          final gateUpper = gate.toUpperCase();

          if (gateUpper == "IN" &&
              (gateFilter == "IN" || gateFilter == "ALL")) {
            // Update FFAppState for Gate IN
            FFAppState().update(() {
              FFAppState().apsImageUrl = imageUrl;
              FFAppState().apsGateInOut = gate;
              FFAppState().apsDateTimeInOut = transactionChkIn;
              FFAppState().apsLicenseplate = ticketNumber;
              FFAppState().apsVisitorType = visitorType;
            });
          }

          if (gateUpper == "OUT" &&
              (gateFilter == "OUT" || gateFilter == "ALL")) {
            // Update FFAppState for Gate OUT
            FFAppState().update(() {
              FFAppState().apsImageUrl = imageUrl;
              FFAppState().apsGateInOut = gate;
              FFAppState().apsDateTimeInOut = transactionChkOut;
              FFAppState().apsLicenseplate = ticketNumber;
              FFAppState().apsVisitorType = visitorType;
            });
          }
        } catch (e) {
          // Handle JSON parsing errors or unexpected message formats
          print('Error parsing WebSocket message: $e');
        }
      },
      onError: (error) {
        print('WebSocket Error: $error');
        _isConnected = false;
        reconnect(url);
      },
      onDone: () {
        print('WebSocket Connection Closed');
        _isConnected = false;
        reconnect(url);
      },
    );
  }

  void reconnect(String url) {
    if (_isConnected) return;
    print('Reconnecting WebSocket...');
    Future.delayed(const Duration(seconds: 5)).then((_) {
      connectWS(url);
    });
  }

  void disconnectWS() {
    if (_channel != null) {
      _channel?.sink.close(status.goingAway);
      _isConnected = false;
      print('WebSocket Disconnected');
    }
  }
}

// Access the singleton instance
final webSocketManager = WebSocketManager();

// Call this function to start the WebSocket connection
void startWebSocket(String url) {
  webSocketManager.connectWS(url);
}

// Call this function to stop the WebSocket connection
void stopWebSocket() {
  webSocketManager.disconnectWS();
}

// Expose the connectWS method as an action
Future<void> connectWS() async {
  //const url = "ws://mqtt.dollysolutions.com:8090/ws"; //test
  //const url = "ws://192.168.1.127:8000/ws"; //มหิดล

  final url =
      FFAppState().apsConnectWsUrl; // Assuming the URL is stored in FFAppState
  webSocketManager.connectWS(url);
}
