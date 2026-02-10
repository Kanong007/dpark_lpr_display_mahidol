import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:math';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'mahidol_display_l_p_r_model.dart';
export 'mahidol_display_l_p_r_model.dart';
import '/widgets/settings/settings_menu_button.dart';

class MahidolDisplayLPRWidget extends StatefulWidget {
  const MahidolDisplayLPRWidget({super.key});

  static String routeName = 'Mahidol_DisplayLPR';
  static String routePath = '/mahidolDisplayLPR';

  @override
  State<MahidolDisplayLPRWidget> createState() =>
      _MahidolDisplayLPRWidgetState();
}

class _MahidolDisplayLPRWidgetState extends State<MahidolDisplayLPRWidget>
    with TickerProviderStateMixin, RouteAware {
  late MahidolDisplayLPRModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  final animationsMap = <String, AnimationInfo>{};

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => MahidolDisplayLPRModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await actions.connectWS();
      FFAppState().apsGateInOut = '';
      FFAppState().apsDateTimeInOut = '';
      FFAppState().apsLicenseplate = '';
      FFAppState().apsVisitorType = '';
      FFAppState().apsImageUrl = valueOrDefault<String>(
        '',
        'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/mahidol-university-neuq51/assets/k2pw7hl0xode/DSL.webp',
      );
      safeSetState(() {});
    });

    animationsMap.addAll({
      'containerOnPageLoadAnimation1': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          VisibilityEffect(duration: 1.ms),
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 300.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
          ScaleEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 300.0.ms,
            begin: Offset(0.8, 0.8),
            end: Offset(1.0, 1.0),
          ),
          TiltEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 300.0.ms,
            begin: Offset(0, 1.396),
            end: Offset(0, 0),
          ),
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 300.0.ms,
            begin: Offset(0.0, 40.0),
            end: Offset(0.0, 0.0),
          ),
        ],
      ),
      'containerOnPageLoadAnimation2': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          VisibilityEffect(duration: 100.ms),
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 100.0.ms,
            duration: 300.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
          ScaleEffect(
            curve: Curves.easeInOut,
            delay: 100.0.ms,
            duration: 300.0.ms,
            begin: Offset(0.8, 0.8),
            end: Offset(1.0, 1.0),
          ),
          TiltEffect(
            curve: Curves.easeInOut,
            delay: 100.0.ms,
            duration: 300.0.ms,
            begin: Offset(0, 1.396),
            end: Offset(0, 0),
          ),
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 100.0.ms,
            duration: 300.0.ms,
            begin: Offset(0.0, 40.0),
            end: Offset(0.0, 0.0),
          ),
        ],
      ),
    });
  }

  @override
  void dispose() {
    routeObserver.unsubscribe(this);

    _model.dispose();

    super.dispose();
  }

  @override
  void didUpdateWidget(MahidolDisplayLPRWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    _model.widget = widget;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final route = DebugModalRoute.of(context);
    if (route != null) {
      routeObserver.subscribe(this, route);
    }
    debugLogGlobalProperty(context);
  }

  @override
  void didPopNext() {
    if (mounted && DebugFlutterFlowModelContext.maybeOf(context) == null) {
      setState(() => _model.isRouteVisible = true);
      debugLogWidgetClass(_model);
    }
  }

  @override
  void didPush() {
    if (mounted && DebugFlutterFlowModelContext.maybeOf(context) == null) {
      setState(() => _model.isRouteVisible = true);
      debugLogWidgetClass(_model);
    }
  }

  @override
  void didPop() {
    _model.isRouteVisible = false;
  }

  @override
  void didPushNext() {
    _model.isRouteVisible = false;
  }

  @override
  Widget build(BuildContext context) {
    DebugFlutterFlowModelContext.maybeOf(context)
        ?.parentModelCallback
        ?.call(_model);
    context.watch<FFAppState>();

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: Color(0xFFF1F4F8),
        body: Stack(
          children: [
            LayoutBuilder(
              builder: (context, constraints) {
                final isLandscape =
                    constraints.maxWidth > constraints.maxHeight;
                final logoHeight = isLandscape
                    ? constraints.maxHeight * 0.15
                    : constraints.maxHeight * 0.10;
                final gap = constraints.maxWidth * 0.012;

                return Column(
                  children: [
                    // === Head - Logo ===
                    Container(
                      width: double.infinity,
                      height: logoHeight,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        image: DecorationImage(
                          fit: BoxFit.contain,
                          image: _buildLogoImage(FFAppState().apsLogoUrl),
                        ),
                      ),
                    ),

                    // === Main Content ===
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.fromLTRB(
                            gap * 1.5, gap, gap * 1.5, gap * 1.5),
                        child: isLandscape
                            ? _buildLandscapeLayout(gap)
                            : _buildPortraitLayout(gap),
                      ),
                    ),
                  ],
                );
              },
            ),
            // Settings menu button overlay
            const Positioned(
              top: 8,
              right: 8,
              child: SettingsMenuButton(),
            ),
          ],
        ),
      ),
    );
  }

  // ── Landscape: Row [ Image | Data ] ──
  Widget _buildLandscapeLayout(double gap) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Column 1 - Camera Image
        Expanded(
          flex: 1,
          child: _buildImageCard(),
        ),
        SizedBox(width: gap),
        // Column 2 - Data
        Expanded(
          flex: 1,
          child: _buildDataCard(),
        ),
      ],
    );
  }

  // ── Portrait: Column [ Image / Data ] ──
  Widget _buildPortraitLayout(double gap) {
    return Column(
      children: [
        // Column 1 - Camera Image
        Expanded(
          flex: 1,
          child: _buildImageCard(),
        ),
        SizedBox(height: gap),
        // Column 2 - Data
        Expanded(
          flex: 1,
          child: _buildDataCard(),
        ),
      ],
    );
  }

  // ── Column 1: Camera Image Card ──
  Widget _buildImageCard() {
    final imageUrl = FFAppState().apsImageUrl;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            blurRadius: 3.0,
            color: Color(0x33000000),
            offset: Offset(0.0, 1.0),
          )
        ],
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(
          color: Color(0xFFE5E7EB),
          width: 3.0,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(12.0),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(6.0),
          child: _buildCameraImage(imageUrl),
        ),
      ),
    ).animateOnPageLoad(animationsMap['containerOnPageLoadAnimation1']!);
  }

  // ── Camera image widget (network or asset fallback) ──
  Widget _buildCameraImage(String imageUrl) {
    if (imageUrl.isNotEmpty &&
        (imageUrl.startsWith('http://') || imageUrl.startsWith('https://'))) {
      return Image.network(
        imageUrl,
        width: double.infinity,
        height: double.infinity,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) => Image.asset(
          'assets/images/logo.png',
          fit: BoxFit.contain,
        ),
      );
    }
    return Image.asset(
      'assets/images/logo.png',
      width: double.infinity,
      height: double.infinity,
      fit: BoxFit.contain,
    );
  }

  // ── Column 2: Data Card ──
  Widget _buildDataCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            blurRadius: 3.0,
            color: Color(0x33000000),
            offset: Offset(0.0, 1.0),
          )
        ],
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(
          color: Color(0xFFE5E7EB),
          width: 3.0,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(12.0),
        child: Column(
          children: [
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 4.0, horizontal: 8.0),
                child: _buildInfoRow('Gate', FFAppState().apsGateInOut),
              ),
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 4.0, horizontal: 8.0),
                child:
                    _buildInfoRow('Date Time', FFAppState().apsDateTimeInOut),
              ),
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 4.0, horizontal: 8.0),
                child: _buildInfoRow(
                    'License Plate', FFAppState().apsLicenseplate),
              ),
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 4.0, horizontal: 8.0),
                child: _buildInfoRow('Visit Type', FFAppState().apsVisitorType),
              ),
            ),
          ],
        ),
      ),
    ).animateOnPageLoad(animationsMap['containerOnPageLoadAnimation2']!);
  }

  // ── Info Row: label | value ──
  Widget _buildInfoRow(String label, String value) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.0),
        border: Border.all(
          color: Color(0xFFE0E3E7),
          width: 3.0,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        child: Row(
          children: [
            Expanded(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Text(
                  label,
                  style: FlutterFlowTheme.of(context).headlineLarge.override(
                        font: GoogleFonts.interTight(
                          fontWeight: FlutterFlowTheme.of(context)
                              .headlineLarge
                              .fontWeight,
                          fontStyle: FlutterFlowTheme.of(context)
                              .headlineLarge
                              .fontStyle,
                        ),
                        color: FlutterFlowTheme.of(context).primary,
                        letterSpacing: 0.0,
                        fontWeight: FlutterFlowTheme.of(context)
                            .headlineLarge
                            .fontWeight,
                        fontStyle: FlutterFlowTheme.of(context)
                            .headlineLarge
                            .fontStyle,
                      ),
                ),
              ),
            ),
            SizedBox(width: 12.0),
            Expanded(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerRight,
                child: Text(
                  value,
                  textAlign: TextAlign.end,
                  style: FlutterFlowTheme.of(context).headlineLarge.override(
                        font: GoogleFonts.interTight(
                          fontWeight: FlutterFlowTheme.of(context)
                              .headlineLarge
                              .fontWeight,
                          fontStyle: FlutterFlowTheme.of(context)
                              .headlineLarge
                              .fontStyle,
                        ),
                        color: FlutterFlowTheme.of(context).primary,
                        letterSpacing: 0.0,
                        fontWeight: FlutterFlowTheme.of(context)
                            .headlineLarge
                            .fontWeight,
                        fontStyle: FlutterFlowTheme.of(context)
                            .headlineLarge
                            .fontStyle,
                      ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  ImageProvider _buildLogoImage(String path) {
    if (path.startsWith('http://') || path.startsWith('https://')) {
      return NetworkImage(path);
    }
    return AssetImage(path);
  }
}
