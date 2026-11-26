import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../data/models/review.dart';
import '../../widgets/primary_button.dart';

class CreateReviewScreen extends StatefulWidget {
  const CreateReviewScreen({super.key});
  @override
  State<CreateReviewScreen> createState() => _CreateReviewScreenState();
}

class _CreateReviewScreenState extends State<CreateReviewScreen> {
  final _f = TextEditingController(), _l = TextEditingController(), _m = TextEditingController();
  int _rating = 5;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Create Review')),
        body: ListView(padding: const EdgeInsets.all(16), children: [
          TextField(controller: _f, decoration: const InputDecoration(hintText: 'First Name')),
          const SizedBox(height: 12),
          TextField(controller: _l, decoration: const InputDecoration(hintText: 'Last Name')),
          const SizedBox(height: 12),
          Row(children: [
            for (var i = 1; i <= 5; i++)
              IconButton(
                onPressed: () => setState(() => _rating = i),
                icon: Icon(i <= _rating ? Icons.star : Icons.star_border, color: AppColors.star),
              ),
          ]),
          TextField(controller: _m, maxLines: 6, decoration: const InputDecoration(hintText: 'Write Review')),
          const SizedBox(height: 16),
          PrimaryButton(
            text: 'Submit',
            onTap: () {
              if (_f.text.trim().isEmpty || _m.text.trim().isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Fill name and review')));
                return;
              }
              Navigator.pop(context, Review(name: '${_f.text.trim()} ${_l.text.trim()}', comment: _m.text.trim(), rating: _rating));
            },
          ),
        ]),
      );
}
