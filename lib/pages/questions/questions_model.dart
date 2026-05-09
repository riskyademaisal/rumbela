import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'questions_widget.dart' show QuestionsWidget;
import 'package:flutter/material.dart';

class QuestionsModel extends FlutterFlowModel<QuestionsWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for userNameInput widget.
  FocusNode? userNameInputFocusNode;
  TextEditingController? userNameInputTextController;
  String? Function(BuildContext, String?)? userNameInputTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    userNameInputFocusNode?.dispose();
    userNameInputTextController?.dispose();
  }
}
