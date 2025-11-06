import 'package:flutter/material.dart';

/// Kelas abstrak untuk menyimpan semua string konstanta aplikasi.
/// Dibuat abstrak agar tidak bisa di-instansiasi.
abstract class AppStrings {
  // Private constructor
  AppStrings._();

  // 🔐 Auth & Token
  static const tokenExpired = "Your session has expired. Please log in again.";
  static const unauthorized = "You are not authorized to perform this action.";
  static const loginSuccess = "Login successful!";
  static const logoutSuccess = "You have been logged out.";

  // 🌐 Network Messages
  static const noInternet = "No internet connection detected.";
  static const serverError = "Server error occurred. Please try again later.";
  static const timeout = "Connection timed out. Please try again.";

  // 🧭 Onboarding & Navigation
  static const welcome = "Welcome to MQ Apps!";
  static const onboardingSubtitle =
      "Your spiritual companion to stay connected every day.";
  static const next = "Next";
  static const getStarted = "Get Started";

  // --- LOGIN SCREEN ---
  static const welcomeBack = "Welcome Back";
  static const loginSubtitle =
      "Adopting a pet from a local animal shelter will be your best option.";
  static const emailHint = "Enter your gmail";
  static const passwordHint = "Password";
  static const login = "Login";
  static const orSeparator = "or";
  static const loginWithGoogle = "Log in with Google";
  static const loginWithApple = "Log in with Apple";
  static const noAccount = "Don't have an account? ";
  static const signUp = "Sign up";
  // --- END LOGIN SCREEN ---

  // --- REGISTER SCREEN ---
  static const createAccount = "Create Account";
  static const registerSubtitle = "Sign up to get started on your journey.";
  static const usernameHint = "Enter your username";
  static const phoneHint = "Enter your phone number";
  static const alreadyHaveAccount = "Already have an account? ";
  // --- END REGISTER SCREEN ---

  // ⚙️ General
  static const loading = "Loading...";
  static const somethingWentWrong = "Something went wrong. Please try again.";
  static const ok = "OK";
  static const cancel = "Cancel";
}