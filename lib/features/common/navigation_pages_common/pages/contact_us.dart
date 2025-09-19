// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/constant/util.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/utils/show_message_dialogue.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactUs extends StatelessWidget {
  const ContactUs({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppSpacing.paddingH20V20,
      child: ListView(
        children: [
          ContactUsTile(
            icon: Icons.call,
            title: 'Call Us',
            content: "Phone: +1 (647) 468-1071\nSupport: Mon-Fri 9am–6pm",
            actionIcon: Icons.call,
            onAction: () async {
              final Uri phoneUri =
                  Uri(scheme: 'tel', path: '+1 (647) 468-1071');
              if (await canLaunchUrl(phoneUri)) {
                await launchUrl(phoneUri);
              } else {
                // Handle error
              }
            },
          ),
          ContactUsTile(
            icon: Icons.email,
            title: 'Email Us',
            content: "support@pick-a-part.ca\nReplies within 24 hours.",
            actionIcon: Icons.send,
            onAction: () async {
              final Uri emailUri = Uri(
                scheme: 'mailto',
                path: 'support@pick-a-part.ca',
                query: Uri.encodeFull(
                    'subject=Support Inquiry&body=Hi, I need help...'),
              );

              try {
                await launchUrl(emailUri, mode: LaunchMode.externalApplication);
              } catch (e) {
                showMessageDialog(
                  context,
                  "Gmail is not installed on your device.",
                  isWarning: true,
                );
              }
            },
          ),
          ContactUsTile(
            icon: Icons.language,
            title: 'Visit Website',
            content: "www.pick-a-part.ca",
            actionIcon: Icons.open_in_browser,
            onAction: () async {
              final Uri url =
                  Uri.parse('https://pickapart.ae/plateformSpecificHomepage');
              try {
                await launchUrl(url, mode: LaunchMode.externalApplication);
              } catch (e) {
                showMessageDialog(
                  context,
                  "Could not open the website.",
                  isWarning: true,
                );
              }
            },
          ),
          ContactUsTile(
            icon: Icons.chat,
            title: 'WhatsApp',
            content: "+1 (647) 468-1071\nTap to start a chat.",
            actionIcon: Icons.chat_bubble_outline,
            onAction: () async {
              const phone = '+1 (647) 468-1071';
              final message = Uri.encodeComponent('Hello, I need assistance');

              final Uri whatsappUri =
                  Uri.parse("whatsapp://send?phone=$phone&text=$message");

              try {
                await launchUrl(whatsappUri,
                    mode: LaunchMode.externalApplication);
              } catch (e) {
                // Fallback to browser if native launch fails
                final webUri = Uri.parse("https://wa.me/$phone?text=$message");
                try {
                  await launchUrl(webUri, mode: LaunchMode.externalApplication);
                } catch (e) {
                  showMessageDialog(
                    context,
                    "WhatsApp is not installed on your device.",
                    isWarning: true,
                  );
                }
              }
            },
          ),
        ],
      ),
    );
  }
}

class ContactUsTile extends StatefulWidget {
  final IconData icon;
  final String title;
  final String content;
  final VoidCallback onAction;
  final IconData actionIcon;

  const ContactUsTile({
    super.key,
    required this.icon,
    required this.title,
    required this.content,
    required this.onAction,
    required this.actionIcon,
  });

  @override
  State<ContactUsTile> createState() => _ContactUsTileState();
}

class _ContactUsTileState extends State<ContactUsTile> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: customContainerDecoration(
        borderColor: _isExpanded ? primaryColor : lightGray,
        borderRadius: 6,
      ),
      child: Theme(
        data: Theme.of(context).copyWith(
          dividerColor: Colors.transparent,
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
        ),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: 16),
          childrenPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          onExpansionChanged: (expanded) {
            setState(() {
              _isExpanded = expanded;
            });
          },
          trailing: Icon(
            _isExpanded ? Icons.remove : Icons.add,
            color: _isExpanded ? primaryColor : Colors.black,
          ),
          title: Row(
            children: [
              Icon(widget.icon,
                  color: _isExpanded ? primaryColor : primaryColor),
              const SizedBox(width: 12),
              Text(widget.title, style: AppTextStyle.bodyLargeBlack50014),
            ],
          ),
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    widget.content,
                    style: AppTextStyle.bodyLargeBlack500.copyWith(height: 1.5),
                  ),
                ),
                IconButton(
                  onPressed: widget.onAction,
                  icon: Icon(widget.actionIcon),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
