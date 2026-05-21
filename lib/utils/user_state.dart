import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserState {
  // Singleton
  static final UserState _instance = UserState._internal();
  factory UserState() => _instance;
  UserState._internal();

  final ValueNotifier<String> nama = ValueNotifier('si imut');
  final ValueNotifier<String> email = ValueNotifier('beautyhub@email.com');
  final ValueNotifier<String?> fotoPath = ValueNotifier(null);

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final user = FirebaseAuth.instance.currentUser;

    nama.value = prefs.getString('nama') ??
        user?.displayName ?? 'si imut';
    email.value = user?.email ??
        prefs.getString('email') ?? 'beautyhub@email.com';
    fotoPath.value = prefs.getString('foto_path');
  }

  Future<void> updateNama(String newNama) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('nama', newNama);
    nama.value = newNama;
  }

  Future<void> updateFoto(String path) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('foto_path', path);
    fotoPath.value = path;
  }

  Future<void> hapusFoto() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('foto_path');
    fotoPath.value = null;
  }
}