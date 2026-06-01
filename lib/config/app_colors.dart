import 'package:flutter/material.dart';

class AppColors {
  // Light Mode Colors
  static const Color primary = Color(0xFF6366f1); // Indigo
  static const Color secondary = Color(0xFF8b5cf6); // Purple
  static const Color accent = Color(0xFF10b981); // Green
  static const Color warning = Color(0xFFf59e0b); // Amber
  static const Color error = Color(0xFFef4444); // Red

  static const Color background = Color(0xFFffffff); // White
  static const Color cardBackground = Color(0xFff9fafb); // Light Gray
  static const Color textPrimary = Color(0xFF1f2937); // Dark Gray
  static const Color textSecondary = Color(0xFF6b7280); // Medium Gray
  static const Color border = Color(0xFFe5e7eb); // Light Border

  // Dark Mode Colors
  static const Color darkBackground = Color(0xFF0f172a); // Very Dark
  static const Color darkCardBackground = Color(0xFF1e293b); // Dark Gray
  static const Color darkTextPrimary = Color(0xFFf1f5f9); // Light Text
  static const Color darkTextSecondary = Color(0xFFcbd5e1); // Medium Light Text
  static const Color darkBorder = Color(0xFF334155); // Dark Border

  // Category Colors
  static const Color frontendColor = Color(0xFF3b82f6); // Blue
  static const Color backendColor = Color(0xFF8b5cf6); // Purple
  static const Color databaseColor = Color(0xFF10b981); // Green
  static const Color mobileColor = Color(0xFFf59e0b); // Orange
  static const Color aiColor = Color(0xFFec4899); // Pink

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF6366f1), Color(0xFF8b5cf6)],
  );

  static const LinearGradient frontendGradient = LinearGradient(
    colors: [Color(0xFF3b82f6), Color(0xFF60a5fa)],
  );

  static const LinearGradient backendGradient = LinearGradient(
    colors: [Color(0xFF8b5cf6), Color(0xFFa78bfa)],
  );

  static const LinearGradient databaseGradient = LinearGradient(
    colors: [Color(0xFF10b981), Color(0xFF34d399)],
  );

  static const LinearGradient mobileGradient = LinearGradient(
    colors: [Color(0xFFf59e0b), Color(0xFFfbbf24)],
  );

  static const LinearGradient aiGradient = LinearGradient(
    colors: [Color(0xFFec4899), Color(0xFFf472b6)],
  );
}
