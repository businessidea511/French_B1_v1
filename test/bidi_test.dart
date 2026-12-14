import 'package:flutter/painting.dart' show TextDirection;
import 'package:flutter_test/flutter_test.dart';
import 'package:french_course_b1/services/bidi.dart';

const lri = '\u2066', pdi = '\u2069';

void main() {
  test('French runs inside Arabic are isolated whole, Arabic stays as it is', () {
    const ar = 'بعد je pense que نستعمل indicatif، أما بعد « je ne pense pas que » نستعمل subjonctif.';
    expect(
      isolateLatin(ar),
      'بعد ${lri}je pense que$pdi نستعمل ${lri}indicatif$pdi، أما بعد $lri« je ne pense pas que »$pdi نستعمل ${lri}subjonctif$pdi.',
    );
  });

  test('a whole French example with punctuation stays one piece', () {
    const ar = 'مثال: Je ne pense pas que ce soit vrai. وهيك.';
    expect(isolateLatin(ar), 'مثال: ${lri}Je ne pense pas que ce soit vrai.$pdi وهيك.');
  });

  test('English or French alone is unchanged, and calling twice changes nothing', () {
    const en = 'After je pense que → indicatif.';
    expect(isolateLatin(en), en);
    const ar = 'كلمة tout هون';
    expect(isolateLatin(isolateLatin(ar)), isolateLatin(ar));
    expect(hasRtl(ar), isTrue);
    expect(hasRtl(en), isFalse);
  });

  test('French sentences one after another are separate pieces', () {
    const ar = 'بالنفي (Ne vous levez pas !). être و avoir';
    expect(isolateLatin(ar), 'بالنفي $lri(Ne vous levez pas !).$pdi $lriêtre$pdi و ${lri}avoir$pdi');
  });

  test('each text picks its direction from its letters', () {
    expect(textDirFor('Il faut que tu boives de l\'eau.'), TextDirection.ltr);
    expect(textDirFor('General or specific?'), TextDirection.ltr);
    expect(textDirFor('بعد je pense que نستعمل indicatif'), TextDirection.rtl);
    expect(textDirFor('3 / 5 ✅'), isNull);
  });

  test('a bracket opened in Arabic is not pulled into the French', () {
    expect(isolateLatin('(تطابق — COD)'), '(تطابق — \u2066COD\u2069)');
    expect(isolateLatin('إلى من؟ (à + شخص)'), 'إلى من؟ (\u2066à\u2069 + شخص)');
  });

  test('a lone word leaves the full stop to the Arabic; a sentence keeps it', () {
    expect(isolateLatin('استعمل COI.'), 'استعمل \u2066COI\u2069.');
    expect(isolateLatin('مثال: Je pars demain.'), 'مثال: \u2066Je pars demain.\u2069');
  });

  test('arrows between Arabic words point the Arabic way', () {
    expect(isolateLatin('أرى ماري → أراها'), 'أرى ماري ← أراها');
  });
}
