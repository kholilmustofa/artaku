/// Modern Spacing System - Consistent & Balanced
class AppSpacing {
  // ============ BASE SPACING SCALE ============
  // Using 4px base unit for consistency

  static const double xxs = 4.0; // Extra extra small
  static const double xs = 8.0; // Extra small
  static const double sm = 12.0; // Small
  static const double md = 16.0; // Medium (base)
  static const double lg = 24.0; // Large
  static const double xl = 32.0; // Extra large
  static const double xxl = 48.0; // Extra extra large
  static const double xxxl = 64.0; // Extra extra extra large

  // ============ COMPONENT SPACING ============

  // Card padding
  static const double cardPadding = md;
  static const double cardPaddingLarge = lg;

  // Screen padding
  static const double screenPadding = md;
  static const double screenPaddingHorizontal = md;
  static const double screenPaddingVertical = lg;

  // List item spacing
  static const double listItemSpacing = sm;
  static const double listItemPadding = md;

  // Section spacing
  static const double sectionSpacing = lg;
  static const double sectionPadding = md;

  // Button padding
  static const double buttonPaddingHorizontal = lg;
  static const double buttonPaddingVertical = sm;

  // Input padding
  static const double inputPaddingHorizontal = md;
  static const double inputPaddingVertical = sm;

  // ============ BORDER RADIUS ============
  // Smooth rounded corners for modern look

  static const double radiusXs = 4.0;
  static const double radiusSm = 8.0;
  static const double radiusMd = 12.0;
  static const double radiusLg = 16.0;
  static const double radiusXl = 20.0;
  static const double radiusXxl = 24.0;
  static const double radiusFull = 999.0; // Pill shape

  // Component-specific radius
  static const double cardRadius = radiusLg;
  static const double buttonRadius = radiusMd;
  static const double inputRadius = radiusMd;
  static const double chipRadius = radiusFull;
  static const double dialogRadius = radiusXl;
  static const double bottomSheetRadius = radiusXl;

  // ============ ICON SIZES ============

  static const double iconXs = 16.0;
  static const double iconSm = 20.0;
  static const double iconMd = 24.0;
  static const double iconLg = 32.0;
  static const double iconXl = 48.0;
  static const double iconXxl = 64.0;

  // ============ ELEVATION ============
  // Subtle elevation for depth

  static const double elevationNone = 0.0;
  static const double elevationXs = 1.0;
  static const double elevationSm = 2.0;
  static const double elevationMd = 4.0;
  static const double elevationLg = 8.0;
  static const double elevationXl = 12.0;

  // Component-specific elevation
  static const double cardElevation = elevationSm;
  static const double buttonElevation = elevationXs;
  static const double dialogElevation = elevationLg;
  static const double appBarElevation = elevationNone;

  // ============ DIVIDER ============

  static const double dividerThickness = 1.0;
  static const double dividerIndent = md;

  // ============ AVATAR SIZES ============

  static const double avatarSm = 32.0;
  static const double avatarMd = 48.0;
  static const double avatarLg = 64.0;
  static const double avatarXl = 96.0;
}
