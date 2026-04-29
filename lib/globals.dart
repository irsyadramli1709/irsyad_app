import 'package:flutter/material.dart';

// GLOBAL STATE: THEME & USER INFO
final ValueNotifier<ThemeMode> themeNotifier = ValueNotifier(ThemeMode.light);

String globalUserName = "User";
String globalUserUsername = "user";
String globalUserRole = "user"; // "admin" or "user"

const String dbURL = "https://solarax-5cfab-default-rtdb.asia-southeast1.firebasedatabase.app";
const String apiKey = "AIzaSyCy-gd-WzPxvHdZ_Q0g4Lg2sNBTlgSK1SU";