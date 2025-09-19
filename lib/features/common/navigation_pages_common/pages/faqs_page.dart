import 'package:flutter/material.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/theme/colors.dart';
import 'package:picksapart/core/theme/decorations.dart';

class FaqsPage extends StatelessWidget {
  final String searchQuery;
  const FaqsPage({super.key, required this.searchQuery});

  static const List<FAQItem> _allItems = [
    FAQItem(
      index: 0,
      question: "What is Pickapart.ca?",
      answers: [
        "Pickapart.ca is the largest B2B online marketplace for automotive spare parts in Canada and North America. We connect verified vendors with garages, auto service shops, parts resellers, and other buyers, offering a seamless digital platform for sourcing OEM, aftermarket, and used/scrap parts.",
      ],
    ),
    FAQItem(
      index: 1,
      question: "Do you sell parts directly to customers?",
      answers: [
        "No. Pickapart.ca does not directly sell or stock parts. Instead, we connect users with verified vendors who list and manage their inventories on our platform. This allows buyers to choose from a wide selection of parts and suppliers in one place.",
      ],
    ),
    FAQItem(
      index: 2,
      question: "What types of auto parts are available on Pickapart.ca?",
      answers: [
        "Our platform supports trade in the following categories",
        "• Original/Manufacturer (OEM) parts",
        "• High-quality Aftermarket parts",
        "• Used and Scrap parts",
        "This gives users access to flexible sourcing options based on budget, brand, and part type.",
      ],
    ),
    FAQItem(
      index: 3,
      question: "Who can use Pickapart.ca?",
      answers: [
        "• Garages and auto repair centers",
        "• Parts retailers and resellers",
        "• Fleet managers and procurement teams",
        "• Individual users and car owners",
        "Whether you're buying in bulk or searching for a single part, our platform makes it simple and efficient.",
      ],
    ),
    FAQItem(
      index: 4,
      question: "How do I place an order?",
      answers: [
        "After creating a free account, you can browse listings, compare offers from different vendors, and send inquiries or place orders directly through the platform. Communication and transaction details are securely managed within your dashboard.",
      ],
    ),
    FAQItem(
      index: 5,
      question: "Are all vendors verified?",
      answers: [
        "Yes. Pickapart.ca carefully screens and verifies every vendor before they can list parts. This ensures a reliable and secure buying experience, reducing the risk of counterfeit or substandard parts.",
      ],
    ),
    FAQItem(
      index: 6,
      question: "Do prices include shipping and customs?",
      answers: [
        "No, prices listed on the platform typically exclude shipping and customs clearance costs. Vendors will provide shipping estimates separately based on your delivery location and preferred shipping method.",
      ],
    ),
    FAQItem(
      index: 7,
      question: "Can I buy if I’m not located in Canada?",
      answers: [
        "Yes! Pickapart.ca is a globally accessible platform. We support international buyers and facilitate logistics through trusted freight and export partners. All orders are shipped from Canada, and our vendors support export documentation.",
      ],
    ),
    FAQItem(
      index: 8,
      question: "How do I track my order?",
      answers: [
        "Once an order is confirmed, your vendor will provide tracking details and updates through the platform’s messaging system. You’ll also receive email notifications on key status changes.",
      ],
    ),
    FAQItem(
      index: 9,
      question: "Can I return or exchange a part?",
      answers: [
        "Return and exchange policies vary by vendor. Please check the vendor’s return policy on their listing before placing your order. Our support team can help mediate if any issues arise.",
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final filteredItems = _allItems.where((item) {
      final query = searchQuery.toLowerCase();
      return item.question.toLowerCase().contains(query) ||
          item.answers.any((ans) => ans.toLowerCase().contains(query));
    }).toList();

    return Padding(
      padding: AppSpacing.paddingH20,
      child: ListView.separated(
        itemCount: filteredItems.length,
        separatorBuilder: (_, __) => AppSpacing.height10,
        itemBuilder: (context, index) => filteredItems[index],
      ),
    );
  }
}

class FAQItem extends StatefulWidget {
  final String question;
  final List<String> answers;
  final int index;

  const FAQItem({
    super.key,
    required this.question,
    required this.answers,
    required this.index,
  });

  @override
  State<FAQItem> createState() => _FAQItemState();
}

class _FAQItemState extends State<FAQItem> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: customContainerDecoration(color: white, borderRadius: 12),
      child: Theme(
        data: Theme.of(context).copyWith(
          dividerColor: Colors.transparent,
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
        ),
        child: ExpansionTile(
          tilePadding: AppSpacing.paddingH20,
          childrenPadding: AppSpacing.paddingH20,
          onExpansionChanged: (expanded) {
            setState(() {
              _isExpanded = expanded;
            });
          },
          title: Text(
            "${widget.index + 1}. ${widget.question}",
            style: AppTextStyle.bodyLargeBlack50014.copyWith(
              color: _isExpanded ? primaryColor : black,
            ),
          ),
          trailing: Icon(
            _isExpanded ? Icons.remove : Icons.add,
            color: _isExpanded ? primaryColor : Colors.black,
          ),
          children: widget.answers.map((ans) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  ans,
                  style: AppTextStyle.bodyLargeBlack500.copyWith(height: 1.5),
                  textAlign: TextAlign.start,
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
