import 'package:flutter/material.dart';

class EmptyWithRetry extends StatelessWidget {
  final VoidCallback onRetry;
  const EmptyWithRetry({required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        const Text('Здесь пока пусто'),
        const SizedBox(height: 8),
        FilledButton.icon(
          onPressed: onRetry,
          icon: const Icon(Icons.refresh),
          label: const Text('Обновить'),
        ),
      ]),
    );
  }
}

class InlineErrorBanner extends StatelessWidget {
  const InlineErrorBanner();

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.red.shade50,
      elevation: 0,
      borderRadius: BorderRadius.circular(10),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Row(
          children: const [
            Icon(Icons.wifi_off, color: Colors.red, size: 18),
            SizedBox(width: 8),
            Expanded(child: Text('Сервер недоступен. Попробуйте позже.')),
          ],
        ),
      ),
    );
  }
}
