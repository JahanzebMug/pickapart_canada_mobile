import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/constant/util.dart';
import 'package:picksapart/core/routing/route_enums.dart';

class MessageDialog extends StatelessWidget {
  final String message;
  final bool isError;
  final bool warning;
  final bool isLoginWarning;

  const MessageDialog({
    Key? key,
    required this.message,
    this.isError = false,
    this.warning = false,
    required this.isLoginWarning,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 20.0),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20.0),
      ),
      backgroundColor: Colors.transparent,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.symmetric(vertical: 24.0, horizontal: 20.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20.0),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: isLoginWarning
            ? _buildLoginWarningContent(context)
            : _buildMessageContent(context),
      ),
    );
  }

  // Login warning content
  Widget _buildLoginWarningContent(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const Icon(Icons.lock, color: Colors.red, size: 30),
        AppSpacing.height16,
        const Text(
          "Login Required",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.red,
          ),
        ),
        AppSpacing.height20,
        const Text(
          "You must be logged in to access this feature. Please log in to continue.",
          style: TextStyle(fontSize: 14, color: Colors.black54),
          textAlign: TextAlign.center,
        ),
        AppSpacing.height20,
        GestureDetector(
          onTap: () {
            context.goNamed(Routes.login.name);
          },
          child: const Text(
            "Login or Sign Up",
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Colors.blue,
            ),
          ),
        ),
      ],
    );
  }

  // Message content
  Widget _buildMessageContent(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Icon and Message Title
        Icon(
          isError
              ? Icons.error_outline
              : warning
                  ? Icons.warning_amber_outlined
                  : Icons.check_circle_outline,
          size: 70,
          color: isError || warning ? Colors.red : Colors.green,
        ),
        AppSpacing.height20,
        Text(
          isError
              ? "Error"
              : warning
                  ? "Warning"
                  : "Success",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: isError ? Colors.red : Colors.green,
          ),
        ),
        AppSpacing.height20,
        // Main message text
        Text(
          message,
          style:
              const TextStyle(fontSize: 16, color: Colors.black87, height: 1.5),
          textAlign: TextAlign.center,
        ),
        AppSpacing.height20,
        // Action button
        GestureDetector(
          onTap: () {
            Navigator.of(context).pop();
          },
          child: Container(
            padding:
                const EdgeInsets.symmetric(vertical: 12.0, horizontal: 32.0),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [primaryColor, mintGreen],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(25.0),
            ),
            child: const Text(
              "OK",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
