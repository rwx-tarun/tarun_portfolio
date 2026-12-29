import 'package:flutter/material.dart';
import 'package:tarun_portfolio/components/components.dart';
import 'package:tarun_portfolio/data/portfolio.dart';

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const PageLayout(
      title: 'Contact | $ownerName',
      children: [
        TextHeadline(text: 'Contact'),
        TextBodySecondary(text: ownerLocation),
        TextBlockquote(text: availability),
        TextBody(text: ownerEmail),
        LinkButtons(links: contactLinks),
        SizedBox(height: 40),
      ],
    );
  }
}
