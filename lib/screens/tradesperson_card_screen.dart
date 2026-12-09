import 'package:flutter/material.dart';

import '../models/tradesperson_marketplace.dart';
import '../theme/widzew_ui.dart';
import '../utils/money_input.dart';
import '../utils/submit_guard.dart';

class TradespersonCardScreen extends StatefulWidget {
  final TradespersonCard initial;
  final ValueChanged<TradespersonCard> onSave;

  const TradespersonCardScreen({
    super.key,
    required this.initial,
    required this.onSave,
  });

  @override
  State<TradespersonCardScreen> createState() => _TradespersonCardScreenState();
}

class _TradespersonCardScreenState extends State<TradespersonCardScreen>
    with SubmitGuard {
  late final TextEditingController _name;
  late final TextEditingController _description;
  late final TextEditingController _rate;
  late final TextEditingController _phone;
  late final TextEditingController _links;
  late String _trade;
  late bool _phonePublic;

  @override
  void initState() {
    super.initState();
    _name = TextEditingController(text: widget.initial.displayName);
    _description = TextEditingController(text: widget.initial.description);
    _rate = TextEditingController(text: widget.initial.rateLabel);
    _phone = TextEditingController(text: widget.initial.phone);
    _links = TextEditingController(text: _joinedLinks(widget.initial));
    _trade = TradespersonTrade.coerce(widget.initial.trade);
    _phonePublic = widget.initial.phonePublic;
  }

  @override
  void dispose() {
    _name.dispose();
    _description.dispose();
    _rate.dispose();
    _phone.dispose();
    _links.dispose();
    super.dispose();
  }

  static String _joinedLinks(TradespersonCard card) {
    return [
      card.website.trim(),
      card.socialUrl.trim(),
    ].where((item) => item.isNotEmpty).join('\n');
  }

  ({String website, String socialUrl}) _parsedLinks() {
    final parts = _links.text
        .split(RegExp(r'[\s,;]+'))
        .map((item) => TradespersonCard.normalizeLink(item))
        .where((item) => item.isNotEmpty)
        .toList();
    if (parts.isEmpty) return (website: '', socialUrl: '');
    return (
      website: parts.first,
      socialUrl: parts.length > 1 ? parts.sublist(1).join(' ') : '',
    );
  }

  Future<void> _submit() async {
    await runExclusive(() async {
      final rateText = _rate.text.trim();
      final onlyAmount = RegExp(r'^[0-9.,\s]+$').hasMatch(rateText);
      if (onlyAmount && !MoneyInput.isValid(rateText)) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(MoneyInput.errorText(rateText)!)),
        );
        return;
      }
      final links = _parsedLinks();
      final card = TradespersonCard(
        displayName: _name.text.trim(),
        trade: _trade,
        description: _description.text.trim(),
        rateLabel: MoneyInput.isValid(rateText)
            ? MoneyInput.asRateLabel(rateText)
            : rateText,
        phone: _phone.text.trim(),
        phonePublic: _phonePublic && _phone.text.trim().isNotEmpty,
        website: links.website,
        socialUrl: links.socialUrl,
      );
      if (!card.isComplete) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Uzupełnij nazwę, opis i stawkę wizytówki.'),
          ),
        );
        return;
      }
      widget.onSave(card);
      if (mounted) Navigator.of(context).pop();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Wizytówka PRO')),
      body: ListView(
        padding: WidzewUi.insetsWide.copyWith(bottom: 100),
        children: [
          const Text(
            'Konto PRO — oferta trafi do katalogu okolicy. Numer telefonu zobaczą inni tylko wtedy, gdy go wpiszesz i włączysz zgodę (opieka, drobne usługi, lokalna sprzedaż i inne kategorie).',
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _name,
            textCapitalization: TextCapitalization.words,
            decoration: const InputDecoration(labelText: 'Nazwa firmy / imię'),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            initialValue: _trade.isEmpty ? null : _trade,
            decoration: const InputDecoration(
              labelText: 'Kategoria',
              hintText: 'Wybierz kategorię',
            ),
            items: [
              for (final trade in TradespersonTrade.values)
                DropdownMenuItem(value: trade, child: Text(trade)),
            ],
            onChanged: (value) {
              if (value == null) return;
              setState(() => _trade = value);
            },
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _description,
            minLines: 3,
            maxLines: 5,
            decoration: const InputDecoration(labelText: 'Krótki opis oferty'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _rate,
            keyboardType: MoneyInput.keyboard,
            inputFormatters: MoneyInput.formatters,
            decoration: const InputDecoration(
              labelText: 'Stawka (zł)',
              hintText: 'np. 120 lub 120,50',
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _phone,
            keyboardType: TextInputType.phone,
            decoration: const InputDecoration(
              labelText: 'Telefon (opcjonalnie)',
              helperText:
                  'Numer nie trafi do katalogu, dopóki go nie wpiszesz i nie włączysz zgody poniżej.',
            ),
            onChanged: (value) {
              if (value.trim().isEmpty && _phonePublic) {
                setState(() => _phonePublic = false);
              }
            },
          ),
          SwitchListTile(
            key: const ValueKey('pro-phone-public'),
            contentPadding: EdgeInsets.zero,
            title: const Text('Pokaż numer na wizytówce'),
            subtitle: const Text(
              'Włącz tylko, jeśli chcesz, żeby sąsiedzi widzieli ten telefon w katalogu.',
            ),
            value: _phonePublic,
            onChanged: (enabled) {
              if (enabled && _phone.text.trim().isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Najpierw wpisz numer telefonu, potem włącz widoczność.',
                    ),
                  ),
                );
                return;
              }
              setState(() => _phonePublic = enabled);
            },
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _links,
            keyboardType: TextInputType.url,
            autocorrect: false,
            minLines: 1,
            maxLines: 3,
            decoration: const InputDecoration(
              labelText: 'Strona WWW lub linki do social mediów (opcjonalnie)',
              hintText: 'np. mojafirma.pl lub facebook.com/mojafirma',
              helperText: 'Nieobowiązkowe — puste pole nie blokuje zapisu.',
            ),
          ),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: submitLocked ? null : _submit,
            child: const Text('Zapisz wizytówkę'),
          ),
          const SizedBox(height: 80),
        ],
      ),
    );
  }
}
