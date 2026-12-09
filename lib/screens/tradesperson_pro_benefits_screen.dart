import 'package:flutter/material.dart';

import '../theme/widzew_ui.dart';

class TradespersonProBenefitsScreen extends StatelessWidget {
  final VoidCallback onBecomePro;

  const TradespersonProBenefitsScreen({super.key, required this.onBecomePro});

  static const _benefits = [
    (
      Icons.campaign_outlined,
      'Oferta w katalogu okolicy',
      'Tylko Konto PRO publikuje wizytówkę widoczną dla mieszkańców — usługi, opieka, drobne ogłoszenia i lokalna oferta.',
    ),
    (
      Icons.phone_in_talk_outlined,
      'Bezpośredni kontakt na profilu',
      'Numer telefonu widać wyłącznie przy aktywnym PRO — chronisz bazę, a sąsiedzi i tak Cię znajdą.',
    ),
    (
      Icons.notifications_active_outlined,
      'Alerty o zleceniach z okolicy',
      'Dostajesz lokalne powiadomienie, gdy na giełdzie pojawi się nowe zapytanie, także oznaczone jako Pilne.',
    ),
    (
      Icons.handshake_outlined,
      'Przyjmowanie zleceń z giełdy',
      'Odpowiadasz na „Szukam oferty” i kontaktujesz się z klientem bez wycieku numeru poza aplikację.',
    ),
    (
      Icons.workspace_premium_outlined,
      'Zaufanie i wyróżnienia',
      'Odznaka Zweryfikowany PRO, Gwarancja Jakości i portfolio Przed/Po budują prestiż na osiedlu.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dlaczego warto mieć Konto PRO')),
      body: SingleChildScrollView(
        padding: WidzewUi.insetsWide.copyWith(bottom: 100),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Pakiet abonamentowy dla oferty z okolicy',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            const Text(
              'Przeglądanie katalogu jest darmowe. Konto PRO z aktywnym pakietem otwiera wizytówkę, giełdę zleceń i zaufanie sąsiadów — bez prowizji od każdej realizacji, tylko prosty abonament.',
            ),
            const SizedBox(height: 16),
            for (final item in _benefits)
              Card(
                child: ListTile(
                  leading: Icon(item.$1),
                  title: Text(item.$2),
                  subtitle: Text(item.$3),
                  isThreeLine: true,
                ),
              ),
            const SizedBox(height: 12),
            const Text(
              'Opłata idzie przez Google Play (produkt lokalnie_pro_monthly). '
              'Jeśli oferta nie jest jeszcze w sklepie, ekran pokaże cenę orientacyjną i nie wywali aplikacji. '
              'Status i datę ważności zawsze sprawdzisz w Profilu.',
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: onBecomePro,
              icon: const Icon(Icons.workspace_premium_outlined),
              label: const Text('Chcę pakiet PRO'),
            ),
            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }
}
