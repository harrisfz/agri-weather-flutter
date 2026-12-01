// ---------------------------------------------------------------------------
// alerts_card.dart  -  THE "TURN ON FARM ALERTS" CARD
//
// A button that asks for permission to send notifications. When it works,
// the card shows this device's token: the address the Firebase console
// needs to send a test alert to exactly this device.
// ---------------------------------------------------------------------------

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../services/push_service.dart';

class AlertsCard extends StatefulWidget {
  const AlertsCard({super.key});

  @override
  State<AlertsCard> createState() => _AlertsCardState();
}

class _AlertsCardState extends State<AlertsCard> {
  final _push = PushService();

  bool _busy = false;
  String? _token; // set when alerts are on
  String? _problem; // set when something went wrong

  Future<void> _turnOn() async {
    setState(() {
      _busy = true;
      _problem = null;
    });
    try {
      final token = await _push.turnOnAlerts();
      setState(() {
        _token = token;
        if (token == null) {
          _problem = 'Notifications are blocked. Allow them in the browser '
              'or phone settings, then try again.';
        }
      });
    } catch (error) {
      setState(() => _problem = 'Could not turn on alerts: $error');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _copyToken() async {
    final messenger = ScaffoldMessenger.of(context);
    await Clipboard.setData(ClipboardData(text: _token!));
    messenger.showSnackBar(
      const SnackBar(content: Text('Token copied. Paste it in the console.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final token = _token;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Farm alerts', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            if (token == null) ...[
              const Text('Get a notification when there is news for '
                  'farmers, such as a heavy rain warning.'),
              const SizedBox(height: 12),
              FilledButton.icon(
                onPressed: _busy ? null : _turnOn,
                icon: const Icon(Icons.notifications_active),
                label: const Text('Turn on farm alerts'),
              ),
            ] else ...[
              const Text('✅ Alerts are on for this device.'),
              const SizedBox(height: 8),
              Text(
                'Device token (for a test message):',
                style: Theme.of(context).textTheme.bodySmall,
              ),
              SelectableText(
                token,
                maxLines: 2,
                style: Theme.of(context).textTheme.bodySmall,
              ),
              TextButton.icon(
                onPressed: _copyToken,
                icon: const Icon(Icons.copy),
                label: const Text('Copy token'),
              ),
            ],
            if (_problem != null) ...[
              const SizedBox(height: 8),
              Text(
                _problem!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
