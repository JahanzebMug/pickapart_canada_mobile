import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:url_launcher/url_launcher.dart';

void launchWhatsApp(String phoneNumber, String message) async {
  final encodedMessage = Uri.encodeComponent(message);

  if (kIsWeb) {
    final webUrl =
        'https://web.whatsapp.com/send?phone=$phoneNumber&text=$encodedMessage';
    await launchUrl(Uri.parse(webUrl), mode: LaunchMode.externalApplication);
  } else {
    final whatsappUrl =
        'whatsapp://send?phone=$phoneNumber&text=$encodedMessage';

    if (await canLaunchUrl(Uri.parse(whatsappUrl))) {
      await launchUrl(Uri.parse(whatsappUrl));
    } else {
      final fallbackUrl = 'https://wa.me/$phoneNumber?text=$encodedMessage';
      await launchUrl(Uri.parse(fallbackUrl),
          mode: LaunchMode.externalApplication);
    }
  }
}
