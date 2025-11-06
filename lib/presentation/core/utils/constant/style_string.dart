import 'package:flutter/material.dart';

abstract class AppColors {
  AppColors._();

  // --- Warna tombol login ---
  static const Color loginButton = Color(0xFFBB8F1B);

  // --- Warna teks ---
  static const Color textWhite = Colors.white;
  static const Color textBlack = Colors.black;
  static const Color textDarkGrey = Color(0xFF424242); 
  
  static const Color textHint = Color(0xFF9E9E9E);
  
  // --- Warna ikon, divider, border ---
  static const Color icon = Color(0xFF757575);
  static const Color divider = Color(0xFF9E9E9E);
  static const Color borderLight = Color(0xFFE0E0E0);

  // --- Warna tombol sosial (Ditambahkan) ---
  static const Color socialButtonBg = Color(0xFF1A1A1A); // Warna latar belakang tombol sosial
  static const Color socialButtonBorder = Color(0xFF4A4A4A); // Warna border tombol sosial
}