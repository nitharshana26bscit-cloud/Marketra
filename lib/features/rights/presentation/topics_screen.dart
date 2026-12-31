import 'package:material_ui/material_ui.dart';

import '../../../app/routes/app_routes.dart';
import '../../../core/l10n/app_strings.dart';
import '../../../shared/widgets/category_card.dart';
import '../data/legal_topics_data.dart';

/// Browse all Indian legal awareness categories and topics.
class TopicsScreen extends StatelessWidget {
  const TopicsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final s = AppStrings.of(context);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          s.legalTopics,
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          s.isTamil
              ? 'இந்தியச் சட்டங்கள், குடிமக்கள் உரிமைகள் மற்றும் தீர்வுகளை அறியுங்கள்.'
              : 'Explore Indian laws, citizen rights, and step-by-step remedies.',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: Colors.grey.shade600,
          ),
        ),
        const SizedBox(height: 16),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: kLegalCategories.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.08,
          ),
          itemBuilder: (context, index) {
            final category = kLegalCategories[index];
            return CategoryCard(
              category: category,
              onTap: () {
                Navigator.pushNamed(
                  context,
                  AppRoutes.topicList,
                  arguments: category,
                );
              },
            );
          },
        ),
      ],
    );
  }
}
