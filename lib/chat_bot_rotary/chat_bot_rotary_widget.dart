import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_web_view.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'chat_bot_rotary_model.dart';
export 'chat_bot_rotary_model.dart';

/// Create chatbot interface page with:
/// - Title "Assistant Rotary - Posez vos questions"
/// - Chat window with messages list (scrollable)
/// - Message bubbles: user messages (right, blue), bot messages (left, white)
/// - Bot avatar with Rotary logo
/// - Input field at bottom with "Tapez votre message..." placeholder
/// - Send button (paper plane icon)
/// - "Nouvelle conversation" button top-right
/// - Welcome message from bot: "Bonjour !
///
/// Je suis l'assistant du Rotary Club Ploubalay. Comment puis-je vous aider
/// ?"
/// - Suggested quick replies buttons: "Prochains événements", "Devenir
/// membre", "Nous contacter"
/// - Telegram integration button: "Continuer sur Telegram"
/// - Same header/footer
/// - Mobile-first design
class ChatBotRotaryWidget extends StatefulWidget {
  const ChatBotRotaryWidget({super.key});

  static String routeName = 'Chat_bot_Rotary';
  static String routePath = '/chatBotRotary';

  @override
  State<ChatBotRotaryWidget> createState() => _ChatBotRotaryWidgetState();
}

class _ChatBotRotaryWidgetState extends State<ChatBotRotaryWidget> {
  late ChatBotRotaryModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ChatBotRotaryModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        body: SafeArea(
          top: true,
          child: Column(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.all(16.0),
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: FlutterFlowTheme.of(context).secondaryBackground,
                    border: Border.all(
                      color: FlutterFlowTheme.of(context).alternate,
                      width: 1.0,
                    ),
                  ),
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(8.0, 0.0, 0.0, 0.0),
                    child: InkWell(
                      splashColor: Colors.transparent,
                      focusColor: Colors.transparent,
                      hoverColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      onTap: () async {
                        context.pushNamed(AccueilWidget.routeName);
                      },
                      child: Icon(
                        Icons.arrow_back,
                        color: FlutterFlowTheme.of(context).primary,
                        size: 35.0,
                      ),
                    ),
                  ),
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(20.0, 0.0, 0.0, 13.0),
                    child: Text(
                      'Retour au monde réel ;-)',
                      textAlign: TextAlign.center,
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            font: GoogleFonts.inter(
                              fontWeight: FontWeight.w600,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                            fontSize: 26.0,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.w600,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                    ),
                  ),
                ],
              ),
              Align(
                alignment: AlignmentDirectional(0.0, 0.0),
                child: FlutterFlowWebView(
                  content: 'https://shimmering-kashata-998e68.netlify.app',
                  bypass: false,
                  height: 659.54,
                  verticalScroll: false,
                  horizontalScroll: false,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
