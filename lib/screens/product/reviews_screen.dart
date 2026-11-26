import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../data/models/product.dart';
import '../../data/models/review.dart';
import 'create_review_screen.dart';

class ReviewsScreen extends StatefulWidget {
  final Product product;
  const ReviewsScreen({super.key, required this.product});
  @override
  State<ReviewsScreen> createState() => _ReviewsScreenState();
}

class _ReviewsScreenState extends State<ReviewsScreen> {
  @override
  Widget build(BuildContext context) {
    final list = widget.product.reviews;
    return Scaffold(
      appBar: AppBar(title: const Text('Reviews')),
      body: list.isEmpty
          ? const Center(child: Text('No reviews yet'))
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: list.length,
              separatorBuilder: (_, __) => const Divider(),
              itemBuilder: (_, i) => ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const CircleAvatar(child: Icon(Icons.person)),
                title: Text(list[i].name, style: const TextStyle(fontWeight: FontWeight.w600)),
                subtitle: Text(list[i].comment),
                trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                  const Icon(Icons.star, size: 14, color: AppColors.star), Text('${list[i].rating}')
                ]),
              ),
            ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        color: AppColors.primary.withOpacity(.08),
        child: SafeArea(
          child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text('Reviews (${list.length})', style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.primary)),
            FloatingActionButton.small(
              backgroundColor: AppColors.primary,
              onPressed: () async {
                final r = await Navigator.push<Review>(context, MaterialPageRoute(builder: (_) => const CreateReviewScreen()));
                if (r != null) setState(() => list.insert(0, r));
              },
              child: const Icon(Icons.add, color: Colors.white),
            ),
          ]),
        ),
      ),
    );
  }
}
