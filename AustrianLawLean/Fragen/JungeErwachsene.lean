import AustrianLawLean.WKJHG.JungeErwachsene
import AustrianLawLean.KKJHG.JungeErwachsene

/-!
# Fragen: Hilfen für junge Erwachsene (Wien, Kärnten)

Beispielfragen an die Module `WKJHG/JungeErwachsene` und `KKJHG/JungeErwachsene`. Die Antworten
gelten im Modell (siehe Dateikopf der Module): Eine Wertung wie „dringend notwendig“ ist nur dort als „ja“ eingesetzt, wo der
Fragetext das sagt. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.JungeErwachsene

open AustrianLawLean.Grundlagen

/-! ## Hilfen für junge Erwachsene -/

/-- **Frage:** Ich bin in Wien 20 Jahre alt. An meinem 18. Geburtstag lief meine Erziehungshilfe noch, ich stimme einer weiteren
Hilfe zu, und der Kinder- und Jugendhilfeträger hält sie für dringend notwendig und solange nötig. Darf mir die Hilfe gewährt werden?
**Antwort:** Ja, nach § 33 WKJHG 2013 darf sie gewährt werden („können“, eine Befugnis, kein Anspruch im Modell), weil die
gelesenen Voraussetzungen erfüllt sind und beide Wertungen „ja“ sind. Ob eine Vereinbarung nach § 31 nötig ist, sagt das Modell nicht. -/
theorem frage_wien_20_ja :
    WKJHG.JungeErwachsene.hilfeMoeglich
      { alter := 20, erziehungshilfeBei18 := true, zustimmung := true,
        dringendNotwendig := Wertung.Wertung.ja, weiterNotwendig := Wertung.Wertung.ja }
      = Wertung.Wertung.ja := by
  decide

/-- **Frage:** Ich bin in Wien 21 Jahre alt, sonst wie im Beispiel davor. Darf mir noch Hilfe nach § 33 WKJHG 2013 gewährt werden?
**Antwort:** Nein, die Hilfen enden nach § 33 Abs 2 mit der Vollendung des 21. Lebensjahres; das gilt, wie immer die Wertungen ausfallen (`wkjhg_keine_hilfe_ab_21`). -/
theorem frage_wien_21_nein :
    WKJHG.JungeErwachsene.hilfeMoeglich
      { alter := 21, erziehungshilfeBei18 := true, zustimmung := true,
        dringendNotwendig := Wertung.Wertung.ja, weiterNotwendig := Wertung.Wertung.ja }
      = Wertung.Wertung.nein := by
  decide

/-- **Frage:** Ich bin in Klagenfurt 19 Jahre alt, hatte an meinem 18. Geburtstag noch Erziehungshilfe und stimme zu. Der
Kinder- und Jugendhilfeträger hält die Hilfe für dringend notwendig und solange nötig. Darf sie nach § 48 K-KJHG gewährt werden?
**Antwort:** Ja. Nach § 48 allein sind die Voraussetzungen erfüllt. Ob über Abs 3 auch andere Bestimmungen gelten (etwa die
schriftliche Vereinbarung nach § 46), entscheidet das Modell nicht. -/
theorem frage_klagenfurt_paragraph_48_ja :
    KKJHG.JungeErwachsene.hilfeMoeglich
      { alter := 19, erziehungshilfeBei18 := true, zustimmung := true,
        dringendNotwendig := Wertung.Wertung.ja, weiterNotwendig := Wertung.Wertung.ja }
      = Wertung.Wertung.ja := by
  decide

/-- **Frage:** Ich bin in Wien 19 Jahre alt und stimme zu, hatte an meinem 18. Geburtstag aber keine Erziehungshilfe. Die Hilfe ist
dringend notwendig und solange nötig. Ist sie nach § 33 WKJHG 2013 ausgeschlossen? **Antwort:** Offen. § 33 Abs 1 nennt die frühere Erziehungshilfe in einem
Satz mit „wenn“; ob das „nur wenn“ heißt, sagt der Wortlaut nicht ausdrücklich. -/
theorem frage_wien_ohne_erziehungshilfe_offen :
    WKJHG.JungeErwachsene.hilfeMoeglich
      { alter := 19, erziehungshilfeBei18 := false, zustimmung := true,
        dringendNotwendig := Wertung.Wertung.ja, weiterNotwendig := Wertung.Wertung.ja }
      = Wertung.Wertung.offen := by
  decide

/-- **Frage:** Ich bin in Wien 19 Jahre alt, hatte an meinem 18. Geburtstag noch Erziehungshilfe und stimme zu. Der Kinder- und Jugendhilfeträger hält die Hilfe für
solange nötig, wie es meine Lebenssituation verlangt, ist aber nicht sicher, ob sie noch „dringend notwendig“ ist. Darf die Hilfe gewährt werden?
**Antwort:** Offen. Solange die Wertung offen ist, entscheidet das Modell nichts; die Antwort bleibt offen. -/
theorem frage_wien_19_offen :
    WKJHG.JungeErwachsene.hilfeMoeglich
      { alter := 19, erziehungshilfeBei18 := true, zustimmung := true,
        dringendNotwendig := Wertung.Wertung.offen, weiterNotwendig := Wertung.Wertung.ja }
      = Wertung.Wertung.offen := by
  decide

end AustrianLawLean.Fragen.JungeErwachsene
