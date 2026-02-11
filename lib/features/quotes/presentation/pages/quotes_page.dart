import 'package:flutter/material.dart';
import 'package:prac7/core/config/app_secrets.dart';
import 'package:prac7/di/injection.dart';
import 'package:prac7/features/quotes/domain/entities/quote.dart';
import 'package:prac7/features/quotes/presentation/controllers/quotes_controller.dart';

class QuotesPage extends StatefulWidget {
  const QuotesPage({super.key});

  @override
  State<QuotesPage> createState() => _QuotesPageState();
}

class _QuotesPageState extends State<QuotesPage> {
  final _categoryController = TextEditingController();
  late final QuotesController _controller;

  @override
  void initState() {
    super.initState();
    _controller = sl<QuotesController>();
    _controller.updateToken(AppSecrets.apiNinjasKey);
    _controller.addListener(_onControllerChanged);
  }

  @override
  void dispose() {
    _controller.removeListener(_onControllerChanged);
    _controller.dispose();
    _categoryController.dispose();
    super.dispose();
  }

  void _onControllerChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  Future<void> _loadQuote() async {
    await _controller.fetchQuote(category: _categoryController.text);
  }

  @override
  Widget build(BuildContext context) {
    final quote = _controller.quote;
    final error = _controller.error;
    final isLoading = _controller.isLoading;

    return Scaffold(
      appBar: AppBar(
        title: const Text('API Ninjas Quotes'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _categoryController,
              decoration: const InputDecoration(
                labelText: 'Category (optional)',
                border: OutlineInputBorder(),
                hintText: 'Leave empty for free plan',
              ),
            ),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: isLoading ? null : _loadQuote,
              child: Text(isLoading ? 'Loading...' : 'Get quote'),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: _QuoteResult(
                quote: quote,
                error: error,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuoteResult extends StatelessWidget {
  const _QuoteResult({
    required this.quote,
    required this.error,
  });

  final Quote? quote;
  final String? error;

  @override
  Widget build(BuildContext context) {
    if (error != null) {
      return Card(
        color: Theme.of(context).colorScheme.errorContainer,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Text(error!),
        ),
      );
    }

    if (quote == null) {
      return const Card(
        child: Center(
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Text('Press "Get quote" to load data from API'),
          ),
        ),
      );
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '"${quote!.text}"',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            Text('Author: ${quote!.author}'),
            const SizedBox(height: 8),
            Text('Category: ${quote!.category}'),
          ],
        ),
      ),
    );
  }
}
