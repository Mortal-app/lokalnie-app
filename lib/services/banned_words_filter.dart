/// Lokalny filtr zakazanych słów: normalizacja PL, powtórzeń i obfuskacji.
class BannedWordHit {
  final String word;

  const BannedWordHit(this.word);

  String get message =>
      'Tekst zawiera niedozwolone słowo: „$word”. Usuń je i spróbuj ponownie.';
}

class BannedWordsFilter {
  BannedWordsFilter._();

  static const _diacritics = {
    'ą': 'a',
    'á': 'a',
    'à': 'a',
    'â': 'a',
    'ä': 'a',
    'ć': 'c',
    'ç': 'c',
    'ę': 'e',
    'é': 'e',
    'è': 'e',
    'ê': 'e',
    'ë': 'e',
    'í': 'i',
    'ì': 'i',
    'î': 'i',
    'ï': 'i',
    'ł': 'l',
    'ń': 'n',
    'ñ': 'n',
    'ó': 'o',
    'ò': 'o',
    'ô': 'o',
    'ö': 'o',
    'ś': 's',
    'ü': 'u',
    'ú': 'u',
    'ù': 'u',
    'ź': 'z',
    'ż': 'z',
  };

  /// Stem → forma do komunikatu. Krótkie / wieloznaczne: tylko całe tokeny.
  static const _stems = <String, String>{
    'kurw': 'kurwa',
    'kurew': 'kurwa',
    'chuj': 'chuj',
    'kutas': 'kutas',
    'pierdol': 'pierdol',
    'spierdal': 'spierdalaj',
    'jebac': 'jebać',
    'jeban': 'jebany',
    'jebie': 'jebać',
    'zjeb': 'zjeb',
    'wyjeb': 'jebać',
    'dojeb': 'jebać',
    'najeb': 'jebać',
    'cipa': 'cipa',
    'cipka': 'cipa',
    'cwel': 'cwel',
    'sukinsyn': 'sukinsyn',
    'skurw': 'skurwysyn',
    'czarnuch': 'czarnuch',
    'nigger': 'nigger',
    'nigga': 'nigger',
  };

  static const _exactOnly = {'suka', 'huj', 'cipa'};

  static const _exactDisplay = {'suka': 'suka', 'huj': 'chuj', 'cipa': 'cipa'};

  static final _repeat = RegExp(r'(.)\1+');
  static final _nonLetter = RegExp(r'[^a-z]+');
  static final _lettersOnly = RegExp(r'[^a-z]');

  static String normalize(String raw) {
    final buffer = StringBuffer();
    for (final rune in raw.toLowerCase().runes) {
      final char = String.fromCharCode(rune);
      final mapped = _diacritics[char] ?? char;
      buffer.write(switch (mapped) {
        '@' || '4' => 'a',
        '0' => 'o',
        '3' => 'e',
        r'$' => 's',
        _ => mapped,
      });
    }
    return collapseRepeats(buffer.toString());
  }

  static String collapseRepeats(String input) =>
      input.replaceAllMapped(_repeat, (match) => match.group(1)!);

  static String compactLetters(String normalized) =>
      normalized.replaceAll(_lettersOnly, '');

  static BannedWordHit? findHit(String raw) {
    final text = raw.trim();
    if (text.isEmpty) return null;
    final normalized = normalize(text);
    final tokens = normalized
        .split(_nonLetter)
        .where((token) => token.length >= 3);
    for (final token in tokens) {
      final hit = _matchToken(token);
      if (hit != null) return hit;
    }
    final compact = compactLetters(normalized);
    if (compact.length < 4) return null;
    for (final entry in _stems.entries) {
      if (entry.key.length < 4) continue;
      if (_exactOnly.contains(entry.key)) continue;
      if (compact.contains(entry.key)) {
        return BannedWordHit(entry.value);
      }
    }
    return null;
  }

  static BannedWordHit? _matchToken(String token) {
    final exact = _exactDisplay[token];
    if (exact != null) return BannedWordHit(exact);
    for (final entry in _stems.entries) {
      final stem = entry.key;
      if (_exactOnly.contains(stem)) {
        if (token == stem) return BannedWordHit(entry.value);
        continue;
      }
      if (token == stem || token.startsWith(stem)) {
        return BannedWordHit(entry.value);
      }
    }
    return null;
  }
}
