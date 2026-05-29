import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserState {
  static final UserState _instance = UserState._internal();
  factory UserState() => _instance;
  UserState._internal();

  final ValueNotifier<String> nama = ValueNotifier('Pengguna');
  final ValueNotifier<String> email = ValueNotifier('');
  final ValueNotifier<String?> fotoPath = ValueNotifier(null);
  final ValueNotifier<String?> fotoUrl = ValueNotifier(null);

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final user = FirebaseAuth.instance.currentUser;

    // Prioritas: SharedPrefs → Firebase displayName → email prefix
    final savedNama = prefs.getString('nama');
    final firebaseNama = user?.displayName;
    final emailPrefix = user?.email?.split('@').first;

    nama.value = savedNama ?? firebaseNama ?? emailPrefix ?? 'Pengguna';
    email.value = user?.email ?? prefs.getString('email') ?? '';
    fotoPath.value = prefs.getString('foto_path');
    fotoUrl.value = user?.photoURL;
  }

  Future<void> updateNama(String newNama) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('nama', newNama);
    nama.value = newNama;
    // Update juga di Firebase
    await FirebaseAuth.instance.currentUser?.updateDisplayName(newNama);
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

  Future<void> clearAll() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('nama');
    await prefs.remove('email');
    await prefs.remove('foto_path');
    nama.value = 'Pengguna';
    email.value = '';
    fotoPath.value = null;
    fotoUrl.value = null;
  }
}