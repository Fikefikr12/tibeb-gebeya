import 'package:ecommerce_frontend/core/service/payment_service.dart';
import 'package:flutter/material.dart';

/// Chapa redirects back here after checkout. The redirect is only a signal to
/// check the transaction; the backend verification response decides whether it
/// was paid.
class PaymentStatusPage extends StatefulWidget {
  const PaymentStatusPage({super.key, required this.txRef});

  final String txRef;

  @override
  State<PaymentStatusPage> createState() => _PaymentStatusPageState();
}

class _PaymentStatusPageState extends State<PaymentStatusPage> {
  bool _loading = true;
  bool? _paid;
  String? _message;

  @override
  void initState() {
    super.initState();
    if (widget.txRef.isEmpty) {
      _loading = false;
      _message = 'No transaction reference was included in the return URL.';
    } else {
      _verify();
    }
  }

  Future<void> _verify() async {
    setState(() {
      _loading = true;
      _message = null;
    });
    try {
      final service = await PaymentService.create();
      final result = await service.verifyChapaPayment(widget.txRef);
      if (!mounted) return;
      setState(() {
        _paid = result.paid;
        _message = result.paid
            ? 'Your payment was confirmed.'
            : 'Payment is not confirmed yet. You can check again shortly.';
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _paid = false;
        _message = error.toString().replaceFirst('Exception: ', '');
      });
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = _paid == true ? Colors.green : Colors.orange;
    return Scaffold(
      appBar: AppBar(title: const Text('Payment status')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 440),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (_loading)
                  const CircularProgressIndicator()
                else
                  Icon(
                    _paid == true ? Icons.check_circle : Icons.info_outline,
                    color: color,
                    size: 64,
                  ),
                const SizedBox(height: 20),
                Text(
                  _loading
                      ? 'Checking your payment…'
                      : _paid == true
                      ? 'Payment successful'
                      : 'Payment pending',
                  style: Theme.of(context).textTheme.headlineSmall,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                Text(
                  _message ?? '',
                  textAlign: TextAlign.center,
                ),
                if (widget.txRef.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  SelectableText('Reference: ${widget.txRef}'),
                ],
                if (!_loading && _paid != true && widget.txRef.isNotEmpty) ...[
                  const SizedBox(height: 24),
                  FilledButton(
                    onPressed: _verify,
                    child: const Text('Check again'),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
