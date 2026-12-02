import 'package:flutter/material.dart';
import 'platform_bridge.dart';
void main() => runApp(MaterialApp(title: 'Diaspora Chat V1', debugShowCheckedModeBanner: false, home: Scaffold(appBar: AppBar(title: const Text('Diaspora Chat - V1')), body: Center(child: Text('Running on: ${describePlatform()}')))));
