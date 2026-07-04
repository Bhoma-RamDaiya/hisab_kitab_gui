import 'package:flutter/material.dart';


class AppColors {
  AppColors._(); // prevent instantiation

  // --- Primary Blues (Images 1, 2, 3) ---
  static const Color primary        = Color(0xFF2563EB); // main CTA blue (Image 2 sidebar btn)
  static const Color primaryDark    = Color(0xFF1D4ED8); // darker shade for pressed states
  static const Color primaryLight   = Color(0xFFEFF6FF); // very light blue bg tint (Image 2 card bg)
  static const Color primaryAccent  = Color(0xFF3B82F6); // chart line blue (Image 1, 3)

  // --- Sidebar / Dark Surface (Image 1 — Admin One) ---
  static const Color sidebarBg      = Color(0xFF1F2D3D); // dark navy sidebar
  static const Color sidebarHover   = Color(0xFF253649); // slightly lighter for active item
  static const Color sidebarText    = Color(0xFFB0BEC5); // muted sidebar label
  static const Color sidebarActive  = Color(0xFFFFFFFF); // active sidebar item text

  // --- Backgrounds ---
  static const Color scaffoldBg     = Color(0xFFF0F2F5); // light grey page bg (Images 1, 2)
  static const Color cardBg         = Color(0xFFFFFFFF); // white cards
  static const Color surfaceAlt     = Color(0xFFF8FAFC); // very light surface (Image 5 table)

  // --- Purple Gradient (Image 4 — Settings page background) ---
  static const Color gradientStart  = Color(0xFF8B5CF6); // violet
  static const Color gradientMid    = Color(0xFFA78BFA); // light purple
  static const Color gradientEnd    = Color(0xFFC4B5FD); // lavender

  // --- Semantic / Status Colors ---
  static const Color success        = Color(0xFF22C55E); // green "Active" badge (Image 5)
  static const Color successLight   = Color(0xFFDCFCE7); // light green bg for badge
  static const Color warning        = Color(0xFFF59E0B); // amber warning
  static const Color warningLight   = Color(0xFFFEF3C7);
  static const Color error          = Color(0xFFEF4444); // red/coral (performance icon Image 1)
  static const Color errorLight     = Color(0xFFFEE2E2);
  static const Color info           = Color(0xFF06B6D4); // teal-cyan (chart line Image 1)
  static const Color infoLight      = Color(0xFFCFFAFE);

  // --- Chart / Data Viz Colors (Images 1, 3) ---
  static const Color chartBlue      = Color(0xFF3B82F6);
  static const Color chartCyan      = Color(0xFF10B981); // teal/green line (Image 1)
  static const Color chartRed       = Color(0xFFEF4444); // red/pink line  (Image 1)
  static const Color chartGreen     = Color(0xFF84CC16); // lime (Image 3 area chart)
  static const Color chartPurple    = Color(0xFF8B5CF6);
  static const Color chartOrange    = Color(0xFFF97316);

  // --- Text ---
  static const Color textPrimary    = Color(0xFF111827); // near-black headings (Images 1–5)
  static const Color textSecondary  = Color(0xFF6B7280); // grey body / labels
  static const Color textMuted      = Color(0xFF9CA3AF); // placeholder / hint
  static const Color textOnPrimary  = Color(0xFFFFFFFF); // white text on blue buttons
  static const Color textOnDark     = Color(0xFFFFFFFF); // text on dark sidebar

  // --- Border / Divider ---
  static const Color borderThin         = Color(0xFF818385) ;// table divider (Image 5)
  static const Color border         = Color(0xFFE5E7EB); // table divider (Image 5)
  static const Color borderLight    = Color(0xFFF3F4F6);

  // --- Shadows ---
  static const Color shadowColor    = Color(0x14000000); // ~8% black

  // --- Icon tints (from Image 1 stats cards) ---
  static const Color iconClients    = Color(0xFF22C55E); // green users icon
  static const Color iconSales      = Color(0xFF2563EB); // blue cart icon
  static const Color iconPerf       = Color(0xFFEF4444); // red performance icon
}


// =============================================================================
// 2. TYPOGRAPHY SCALE
// =============================================================================
// Based on visual analysis of text sizes across all 5 images.
// Primary font: "Inter" (closest match to the clean sans-serif used).
// Fallback: system sans-serif.

class AppTextStyles {
  AppTextStyles._();

  static const String _fontFamily = 'Inter';

  // --- Display (used rarely, e.g. promo banners Image 3 blue CTA card) ---
  static const TextStyle display = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 28,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
    letterSpacing: -0.5,
    height: 1.2,
  );

  // --- Page Title: "Dashboard", "Settings", "Employees" (Images 1, 2, 4) ---
  // Approx 24–26px bold
  static const TextStyle pageTitle = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 24,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
    letterSpacing: -0.3,
    height: 1.3,
  );

  // --- Section Header / Card Title: "Performance", "Sales Activities" (Images 1, 3) ---
  // Approx 16–18px semibold
  static const TextStyle sectionTitle = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    letterSpacing: 0,
    height: 1.4,
  );

  // --- Stat Number: "512", "$7,770", "256%" (Image 1 KPI cards) ---
  // Large bold metric display — approx 28–32px
  static const TextStyle statNumber = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 28,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
    letterSpacing: -0.5,
    height: 1.1,
  );

  // --- Stat Label: "Clients", "Sales", "Performance" (Image 1) ---
  // approx 13–14px regular grey
  static const TextStyle statLabel = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
    letterSpacing: 0.1,
    height: 1.5,
  );

  // --- Table Header: "User", "Last login", "Department" (Image 5) ---
  // approx 13px uppercase/normal, grey
  static const TextStyle tableHeader = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 13,
    fontWeight: FontWeight.w500,
    color: AppColors.textSecondary,
    letterSpacing: 0.3,
    height: 1.5,
  );

  // --- Table Cell Primary: Name, email bold part (Images 4, 5) ---
  static const TextStyle tableCellPrimary = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    height: 1.4,
  );

  // --- Table Cell Secondary: email below name (Images 4, 5) ---
  static const TextStyle tableCellSecondary = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
    height: 1.4,
  );

  // --- Body Regular: General paragraph text ---
  static const TextStyle body = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.textPrimary,
    height: 1.6,
  );

  // --- Body Small: Descriptions, sub-labels (Image 3 avg expenses card) ---
  static const TextStyle bodySmall = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
    height: 1.5,
  );

  // --- Button Label (Image 1 "Premium Demo", Image 4 "Add User") ---
  // approx 14px semibold
  static const TextStyle button = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.textOnPrimary,
    letterSpacing: 0.1,
    height: 1.0,
    inherit: false,
  );

  // --- Sidebar Nav Item (Image 1) ---
  static const TextStyle navItem = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.sidebarText,
    height: 1.4,
  );

  // --- Sidebar Nav Item Active ---
  static const TextStyle navItemActive = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.sidebarActive,
    height: 1.4,
  );

  // --- Sidebar Section Label: "GENERAL", "EXAMPLES", "ABOUT" (Image 1) ---
  static const TextStyle navGroupLabel = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 11,
    fontWeight: FontWeight.w600,
    color: AppColors.sidebarText,
    letterSpacing: 1.2,
    height: 1.4,
  );

  // --- Badge / Chip: "Active", role chips (Images 4, 5) ---
  static const TextStyle badge = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: AppColors.success,
    height: 1.0,
  );

  // --- Breadcrumb: "Admin / Dashboard" (Image 1) ---
  static const TextStyle breadcrumb = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
    height: 1.4,
  );

  static const TextStyle breadcrumbActive = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
    height: 1.4,
  );
}


// =============================================================================
// 3. SPACING & SIZING CONSTANTS
// =============================================================================

class AppSpacing {
  AppSpacing._();

  // Base unit: 4px (common in material / tailwind systems)
  static const double xs   = 4.0;
  static const double sm   = 8.0;
  static const double md   = 16.0;
  static const double lg   = 24.0;
  static const double xl   = 32.0;
  static const double xxl  = 48.0;
  static double get xXXl => 64.0;

  // Card padding (Images 1–5 all use ~16–24px card padding)
  static const EdgeInsets cardPadding   = EdgeInsets.all(20.0);
  static const EdgeInsets cardPaddingLg = EdgeInsets.all(24.0);
  static const EdgeInsets cardPaddingSm = EdgeInsets.all(12.0);

  // Page padding (content area margin from sidebar edge)
  static const EdgeInsets pagePadding = EdgeInsets.symmetric(
    horizontal: 24.0, vertical: 20.0,
  );

  // Sidebar width (Image 1: ~245px)
  static const double sidebarWidth = 245.0;

  // AppBar height
  static const double appBarHeight = 64.0;
}


// =============================================================================
// 4. BORDER RADIUS
// =============================================================================

class AppRadius {
  AppRadius._();

  static const double xs  = 4.0;
  static const double sm  = 8.0;   // chips, small badges
  static const double md  = 12.0;  // cards (Images 2, 3, 4)
  static const double lg  = 16.0;  // larger cards, modals
  static const double xl  = 24.0;  // pill buttons, large elements
  static const double full = 9999.0; // fully rounded (avatars, round badges)

  static final BorderRadius cardRadius   = BorderRadius.circular(md);
  static final BorderRadius buttonRadius = BorderRadius.circular(sm);
  static final BorderRadius badgeRadius  = BorderRadius.circular(full);
  static final BorderRadius avatarRadius = BorderRadius.circular(full);
  static final BorderRadius chipRadius   = BorderRadius.circular(sm);
}


// =============================================================================
// 5. SHADOWS & ELEVATION
// =============================================================================

class AppShadows {
  AppShadows._();

  // Subtle card shadow — used in Images 1–5 cards
  static final List<BoxShadow> cardShadow = [
    BoxShadow(
      color: AppColors.shadowColor,
      blurRadius: 8,
      offset: const Offset(0, 2),
    ),
  ];

  // Slightly elevated card (hover / active state)
  static final List<BoxShadow> cardShadowElevated = [
    BoxShadow(
      color: const Color(0x1A000000),
      blurRadius: 16,
      offset: const Offset(0, 4),
    ),
  ];

  // No shadow — flat style (Image 5 user table)
  static const List<BoxShadow> none = [];
}


// =============================================================================
// 6. GRADIENT DEFINITIONS
// =============================================================================

class AppGradients {
  AppGradients._();

  // Purple page background gradient (Image 4 — Settings)
  static const LinearGradient settingsPageBg = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF7C3AED), // deep violet
      Color(0xFFA78BFA), // medium purple
      Color(0xFFDDD6FE), // lavender
    ],
    stops: [0.0, 0.5, 1.0],
  );

  // Blue CTA card gradient (Image 3 "Let's create workspace" card)
  static const LinearGradient blueCta = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [
      Color(0xFF2563EB),
      Color(0xFF3B82F6),
    ],
  );

  // Chart area gradient — used in Image 3 area chart fills
  static LinearGradient chartAreaBlue = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      AppColors.chartBlue.withValues(alpha: 0.4),
      AppColors.chartBlue.withValues(alpha:0.0),
    ],
  );

  static LinearGradient chartAreaGreen = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      AppColors.chartGreen.withValues(alpha:0.4),
      AppColors.chartGreen.withValues(alpha:0.0),
    ],
  );
}


// =============================================================================
// 7. DECORATION HELPERS
// =============================================================================

class AppDecorations {
  AppDecorations._();

  // Standard white card (used everywhere: Images 1–5)
  static BoxDecoration card = BoxDecoration(
    color: AppColors.cardBg,
    borderRadius: AppRadius.cardRadius,
    boxShadow: AppShadows.cardShadow,
  );

  // Card with no shadow (flat, Image 5 style)
  static BoxDecoration cardFlat = BoxDecoration(
    color: AppColors.cardBg,
    borderRadius: AppRadius.cardRadius,
    border: Border.all(color: AppColors.border, width: 1),
  );

  // Sidebar (Image 1 — dark navy)
  static const BoxDecoration sidebar = BoxDecoration(
    color: AppColors.sidebarBg,
  );

  // Purple gradient background (Image 4)
  static const BoxDecoration purpleGradientBg = BoxDecoration(
    gradient: AppGradients.settingsPageBg,
  );

  // Blue CTA card (Image 3)
  static BoxDecoration blueCta = BoxDecoration(
    gradient: AppGradients.blueCta,
    borderRadius: AppRadius.cardRadius,
  );

  // Badge: Active / Green (Image 5)
  static BoxDecoration badgeActive = BoxDecoration(
    color: AppColors.successLight,
    borderRadius: BorderRadius.circular(AppRadius.full),
  );

  // Badge: Role chip (Image 4 — e.g. "CEO", "HR Assistant")
  static BoxDecoration roleChip = BoxDecoration(
    color: AppColors.primaryLight,
    borderRadius: BorderRadius.circular(AppRadius.sm),
  );


  static BoxDecoration statCard = BoxDecoration(
    color: AppColors.cardBg,
    borderRadius: AppRadius.cardRadius,
    boxShadow: AppShadows.cardShadow,
  );

  // Search bar input decoration
  static BoxDecoration searchBar = BoxDecoration(
    color: AppColors.surfaceAlt,
    borderRadius: BorderRadius.circular(AppRadius.sm),
    border: Border.all(color: AppColors.border),
  );
}


// =============================================================================
// 8. MAIN ThemeData — LIGHT THEME
// =============================================================================

class AppTheme {
  AppTheme._();

  static ThemeData get light => ThemeData(
    useMaterial3: true,
    fontFamily: 'Inter',

    // --- Color Scheme ---
    colorScheme: const ColorScheme.light(
      primary:          AppColors.primary,
      onPrimary:        AppColors.textOnPrimary,
      primaryContainer: AppColors.primaryLight,
      onPrimaryContainer: AppColors.primaryDark,
      secondary:        AppColors.chartCyan,
      onSecondary:      Colors.white,
      error:            AppColors.error,
      onError:          Colors.white,
      surface:          AppColors.cardBg,
      onSurface:        AppColors.textPrimary,
      outline:          AppColors.border,
    ),

    scaffoldBackgroundColor: AppColors.scaffoldBg,
    canvasColor: AppColors.cardBg,
    dividerColor: AppColors.border,
    extensions: const [
      AppThemeColors(
        pageSurface: AppColors.cardBg,
        cardSurface: AppColors.cardBg,
        elevatedSurface: AppColors.surfaceAlt,
        mutedSurface: AppColors.borderLight,
        hoverSurface: Color(0x05000000),
        activeSurface: AppColors.primaryLight,
        border: AppColors.border,
        borderThin: AppColors.borderThin,
        subtleBorder: AppColors.borderLight,
        textPrimary: AppColors.textPrimary,
        textSecondary: AppColors.textSecondary,
        textMuted: AppColors.textMuted,
        iconMuted: AppColors.textSecondary,
        primaryAction: AppColors.primary,
        onPrimaryAction: AppColors.textOnPrimary,
        chartGrid: Color(0x0A000000),
        shadow: AppColors.shadowColor,
      ),
    ],

    // --- AppBar ---
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.cardBg,
      foregroundColor: AppColors.textPrimary,
      elevation: 0,
      shadowColor: AppColors.shadowColor,
      centerTitle: false,
      toolbarHeight: AppSpacing.appBarHeight,
      titleTextStyle: AppTextStyles.sectionTitle,
      iconTheme: IconThemeData(color: AppColors.textSecondary, size: 20),
    ),

    // --- Card ---
    cardTheme: CardThemeData(
      color: AppColors.cardBg,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.cardRadius,
      ),
      margin: const EdgeInsets.all(0),
    ),
    // --- Elevated Button (Primary CTA — "Premium Demo", "Add User") ---
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.textOnPrimary,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.sm),
        ),
        textStyle: AppTextStyles.button,
      ),
    ),

    // --- Outlined Button ---
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.primary,
        side: const BorderSide(color: AppColors.primary, width: 1.5),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.sm),
        ),
        textStyle: AppTextStyles.button.copyWith(color: AppColors.primary),
      ),
    ),

    // --- Text Button ---
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: AppColors.primary,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        textStyle: AppTextStyles.button.copyWith(color: AppColors.primary),
      ),
    ),

    // --- Input / TextField (Search bars — Images 1, 2, 4) ---
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.surfaceAlt,
      hintStyle: AppTextStyles.body.copyWith(color: AppColors.textMuted),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppRadius.sm),
        borderSide: const BorderSide(color: AppColors.border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppRadius.sm),
        borderSide: const BorderSide(color: AppColors.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppRadius.sm),
        borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
      ),
    ),

    // --- Icon ---
    iconTheme: const IconThemeData(
      color: AppColors.textSecondary,
      size: 20,
    ),

    // --- Divider ---
    dividerTheme: const DividerThemeData(
      color: AppColors.border,
      thickness: 1,
      space: 0,
    ),

    // --- ListTile (Sidebar nav items) ---
    listTileTheme: const ListTileThemeData(
      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 0),
      dense: true,
      minLeadingWidth: 20,
      iconColor: AppColors.sidebarText,
      textColor: AppColors.sidebarText,
    ),

    // --- Chip (Role badges — Image 4) ---
    chipTheme: ChipThemeData(
      backgroundColor: AppColors.primaryLight,
      labelStyle: AppTextStyles.badge.copyWith(color: AppColors.primary),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.sm),
      ),
      side: BorderSide.none,
    ),

    // --- DataTable (Images 4, 5) ---
    dataTableTheme: DataTableThemeData(
      headingTextStyle: AppTextStyles.tableHeader,
      dataTextStyle: AppTextStyles.body,
      dividerThickness: 1,
      headingRowColor: WidgetStateProperty.all(AppColors.surfaceAlt),
      dataRowColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.hovered)) {
          return AppColors.primaryLight;
        }
        return AppColors.cardBg;
      }),
      columnSpacing: 24,
      horizontalMargin: 20,
      dataRowMinHeight: 52,
      dataRowMaxHeight: 64,
    ),

    // --- Checkbox ---
    checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) return AppColors.primary;
        return Colors.transparent;
      }),
      checkColor: WidgetStateProperty.all(Colors.white),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      side: const BorderSide(color: AppColors.border, width: 1.5),
    ),

    // --- Switch ---
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) return AppColors.primary;
        return Colors.white;
      }),
      trackColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return AppColors.primary.withValues(alpha:0.4);
        }
        return AppColors.border;
      }),
    ),

    // --- Progress Indicator ---
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: AppColors.primary,
      linearTrackColor: AppColors.primaryLight,
      circularTrackColor: AppColors.primaryLight,
    ),

    // --- SnackBar ---
    snackBarTheme: SnackBarThemeData(
      backgroundColor: AppColors.sidebarBg,
      contentTextStyle: AppTextStyles.body.copyWith(color: Colors.white),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.sm),
      ),
      behavior: SnackBarBehavior.floating,
    ),

    // --- Tooltip ---
    tooltipTheme: TooltipThemeData(
      decoration: BoxDecoration(
        color: AppColors.sidebarBg,
        borderRadius: BorderRadius.circular(AppRadius.xs),
      ),
      textStyle: AppTextStyles.bodySmall.copyWith(color: Colors.white),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
    ),

    // --- Dialog ---
    dialogTheme: DialogThemeData(
      backgroundColor: AppColors.cardBg,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      titleTextStyle: AppTextStyles.sectionTitle,
      contentTextStyle: AppTextStyles.body,
    ),

    // --- Bottom Navigation (mobile version of sidebar) ---
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: AppColors.cardBg,
      selectedItemColor: AppColors.primary,
      unselectedItemColor: AppColors.textMuted,
      showSelectedLabels: true,
      showUnselectedLabels: true,
      type: BottomNavigationBarType.fixed,
      elevation: 8,
    ),

    // --- Tab Bar ---
    tabBarTheme: const TabBarThemeData(
      labelColor: AppColors.primary,
      unselectedLabelColor: AppColors.textSecondary,
      labelStyle: TextStyle(
        fontFamily: 'Inter',
        fontSize: 14,
        fontWeight: FontWeight.w600,
      ),
      unselectedLabelStyle: TextStyle(
        fontFamily: 'Inter',
        fontSize: 14,
        fontWeight: FontWeight.w400,
      ),
      indicator: UnderlineTabIndicator(
        borderSide: BorderSide(color: AppColors.primary, width: 2.5),
      ),
    ),

    // --- Text Theme ---
    textTheme: const TextTheme(
      displayLarge:   AppTextStyles.display,
      displayMedium:  AppTextStyles.pageTitle,
      displaySmall:   AppTextStyles.sectionTitle,
      headlineLarge:  AppTextStyles.statNumber,
      headlineMedium: AppTextStyles.sectionTitle,
      headlineSmall:  AppTextStyles.sectionTitle,
      titleLarge:     AppTextStyles.sectionTitle,
      titleMedium:    AppTextStyles.tableCellPrimary,
      titleSmall:     AppTextStyles.tableHeader,
      bodyLarge:      AppTextStyles.body,
      bodyMedium:     AppTextStyles.body,
      bodySmall:      AppTextStyles.bodySmall,
      labelLarge:     AppTextStyles.button,
      labelMedium:    AppTextStyles.statLabel,
      labelSmall:     AppTextStyles.navGroupLabel,
    ),
  );


// =============================================================================
// 9. DARK THEME (based on Image 1 sidebar palette extended to full app)
// =============================================================================

  static ThemeData get dark => ThemeData(
    useMaterial3: true,
    fontFamily: 'Inter',
    brightness: Brightness.dark,

    colorScheme: const ColorScheme.dark(
      primary:          AppColors.primaryAccent,
      onPrimary:        Colors.white,
      primaryContainer: Color(0xFF1E3A6E),
      secondary:        AppColors.chartCyan,
      onSecondary:      Colors.white,
      error:            AppColors.error,
      surface:          Color(0xFF253649),
      onSurface:        Colors.white,
      outline:          Color(0xFF374151),
    ),

    scaffoldBackgroundColor: const Color(0xFF1A2535),
    canvasColor: const Color(0xFF1F2D3D),
    dividerColor: const Color(0xFF374151),
    extensions: const [
      AppThemeColors(
        pageSurface: Color(0xFF1F2D3D),
        cardSurface: Color(0xFF253649),
        elevatedSurface: Color(0xFF1F2D3D),
        mutedSurface: Color(0x0DFFFFFF),
        hoverSurface: Color(0x0AFFFFFF),
        activeSurface: Color(0x262563EB),
        border: Color(0x1FFFFFFF),
        borderThin:  Color(0xFF818385),
        subtleBorder: Color(0x14FFFFFF),
        textPrimary: Colors.white,
        textSecondary: Color(0xB3FFFFFF),
        textMuted: Color(0x8AFFFFFF),
        iconMuted: Color(0xB3FFFFFF),
        primaryAction: AppColors.primaryAccent,
        onPrimaryAction: Colors.white,
        chartGrid: Color(0x1AFFFFFF),
        shadow: Color(0x33000000),
      ),
    ],

    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF1F2D3D),
      foregroundColor: Colors.white,
      elevation: 0,
      toolbarHeight: AppSpacing.appBarHeight,
      titleTextStyle: TextStyle(
        fontFamily: 'Inter',
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: Colors.white,
      ),
    ),

    cardTheme: CardThemeData(
      color: const Color(0xFF253649),
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: AppRadius.cardRadius),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primaryAccent,
        foregroundColor: Colors.white,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.sm),
        ),
        textStyle: AppTextStyles.button,
      ),
    ),

    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.primaryAccent,
        side: const BorderSide(color: AppColors.primaryAccent, width: 1.5),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.sm),
        ),
        textStyle: AppTextStyles.button.copyWith(color: AppColors.primaryAccent),
      ),
    ),

    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: AppColors.primaryAccent,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        textStyle: AppTextStyles.button.copyWith(color: AppColors.primaryAccent),
      ),
    ),

    textTheme: TextTheme(
      displayLarge:   AppTextStyles.display.copyWith(color: Colors.white),
      displayMedium:  AppTextStyles.pageTitle.copyWith(color: Colors.white),
      bodyLarge:      AppTextStyles.body.copyWith(color: Colors.white70),
      bodyMedium:     AppTextStyles.body.copyWith(color: Colors.white70),
      bodySmall:      AppTextStyles.bodySmall.copyWith(color: Colors.white54),
      titleMedium:    AppTextStyles.tableCellPrimary.copyWith(color: Colors.white),
      labelLarge:     AppTextStyles.button,
    ),
  );
}


// =============================================================================
// 10. EXTENSION — easy access via context
// =============================================================================

extension ThemeContextExtension on BuildContext {
  ThemeData get theme => Theme.of(this);
  TextTheme get textTheme => Theme.of(this).textTheme;
  ColorScheme get colors => Theme.of(this).colorScheme;
  AppThemeColors get appColors => Theme.of(this).extension<AppThemeColors>()!;
}

class AppThemeColors extends ThemeExtension<AppThemeColors> {
  final Color pageSurface;
  final Color cardSurface;
  final Color elevatedSurface;
  final Color mutedSurface;
  final Color hoverSurface;
  final Color activeSurface;
  final Color border;
  final Color borderThin;
  final Color subtleBorder;
  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;
  final Color iconMuted;
  final Color primaryAction;
  final Color onPrimaryAction;
  final Color chartGrid;
  final Color shadow;

  const AppThemeColors({
    required this.pageSurface,
    required this.cardSurface,
    required this.elevatedSurface,
    required this.mutedSurface,
    required this.hoverSurface,
    required this.activeSurface,
    required this.border,
    required this.borderThin,
    required this.subtleBorder,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.iconMuted,
    required this.primaryAction,
    required this.onPrimaryAction,
    required this.chartGrid,
    required this.shadow,
  });

  @override
  AppThemeColors copyWith({
    Color? pageSurface,
    Color? cardSurface,
    Color? elevatedSurface,
    Color? mutedSurface,
    Color? hoverSurface,
    Color? activeSurface,
    Color? border,
    Color? borderThin,
    Color? subtleBorder,
    Color? textPrimary,
    Color? textSecondary,
    Color? textMuted,
    Color? iconMuted,
    Color? primaryAction,
    Color? onPrimaryAction,
    Color? chartGrid,
    Color? shadow,
  }) {
    return AppThemeColors(
      pageSurface: pageSurface ?? this.pageSurface,
      cardSurface: cardSurface ?? this.cardSurface,
      elevatedSurface: elevatedSurface ?? this.elevatedSurface,
      mutedSurface: mutedSurface ?? this.mutedSurface,
      hoverSurface: hoverSurface ?? this.hoverSurface,
      activeSurface: activeSurface ?? this.activeSurface,
      border: border ?? this.border,
      borderThin: borderThin ?? this.borderThin,
      subtleBorder: subtleBorder ?? this.subtleBorder,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textMuted: textMuted ?? this.textMuted,
      iconMuted: iconMuted ?? this.iconMuted,
      primaryAction: primaryAction ?? this.primaryAction,
      onPrimaryAction: onPrimaryAction ?? this.onPrimaryAction,
      chartGrid: chartGrid ?? this.chartGrid,
      shadow: shadow ?? this.shadow,
    );
  }

  @override
  AppThemeColors lerp(ThemeExtension<AppThemeColors>? other, double t) {
    if (other is! AppThemeColors) return this;
    return AppThemeColors(
      pageSurface: Color.lerp(pageSurface, other.pageSurface, t)!,
      cardSurface: Color.lerp(cardSurface, other.cardSurface, t)!,
      elevatedSurface: Color.lerp(elevatedSurface, other.elevatedSurface, t)!,
      mutedSurface: Color.lerp(mutedSurface, other.mutedSurface, t)!,
      hoverSurface: Color.lerp(hoverSurface, other.hoverSurface, t)!,
      activeSurface: Color.lerp(activeSurface, other.activeSurface, t)!,
      border: Color.lerp(border, other.border, t)!,
      borderThin: Color.lerp(borderThin, other.borderThin, t)!,
      subtleBorder: Color.lerp(subtleBorder, other.subtleBorder, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      iconMuted: Color.lerp(iconMuted, other.iconMuted, t)!,
      primaryAction: Color.lerp(primaryAction, other.primaryAction, t)!,
      onPrimaryAction: Color.lerp(onPrimaryAction, other.onPrimaryAction, t)!,
      chartGrid: Color.lerp(chartGrid, other.chartGrid, t)!,
      shadow: Color.lerp(shadow, other.shadow, t)!,
    );
  }
}


extension SpaceExtension on num {
  SizedBox get width => SizedBox(width: toDouble());

  SizedBox get height => SizedBox(height: toDouble());
}