import 'package:flutter/material.dart';

/// Centred, auto-expanding text input for the status message.
/// Stateless — controller and focus node are owned by the parent screen
/// so they survive widget rebuilds.
class StatusTextField extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focusNode;

  const StatusTextField({
    super.key,
    required this.controller,
    required this.focusNode,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: IntrinsicHeight(
          child: TextField(
            controller: controller,
            focusNode: focusNode,
            maxLines: null,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 32,
              fontWeight: FontWeight.w600,
              height: 1.3,
              letterSpacing: -0.3,
            ),
            decoration: const InputDecoration(
              hintText: 'Type something…',
              hintStyle: TextStyle(
                color: Colors.white54,
                fontSize: 32,
                fontWeight: FontWeight.w400,
              ),
              border: InputBorder.none,
              isCollapsed: true,
              contentPadding: EdgeInsets.zero,
            ),
            cursorColor: Colors.white,
            cursorWidth: 2.5,
            cursorRadius: const Radius.circular(2),
          ),
        ),
      ),
    );
  }
}
