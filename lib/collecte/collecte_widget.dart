import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_web_view.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'collecte_model.dart';
export 'collecte_model.dart';

class CollecteWidget extends StatefulWidget {
  const CollecteWidget({super.key});

  static String routeName = 'Collecte';
  static String routePath = '/collecte';

  @override
  State<CollecteWidget> createState() => _CollecteWidgetState();
}

class _CollecteWidgetState extends State<CollecteWidget> {
  late CollecteModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CollecteModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldKey,
      backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
      body: SafeArea(
        top: true,
        child: FlutterFlowWebView(
          content: 'https://collecteparticipative-rotaryploubalay.netlify.app',
          bypass: false,
          height: 782.3,
          verticalScroll: false,
          horizontalScroll: true,
        ),
      ),
    );
  }
}
