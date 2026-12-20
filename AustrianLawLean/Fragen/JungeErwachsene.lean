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
Hilfe zu, und das Jugendamt hält sie für dringend notwendig und solange nötig. Bekomme ich Hilfe?
**Antwort:** Ja, nach § 33 WKJHG 2013 darf die Hilfe gewährt werden („können“, eine Befugnis, kein Anspruch im Modell), weil die
gelesenen Voraussetzungen erfüllt sind und beide Wertungen „ja“ sind. -/
theorem frage_wien_20_ja :
    WKJHG.JungeErwachsene.hilfeMoeglich
      { alter := 20, erziehungshilfeBei18 := true, zustimmung := true,
        dringendNotwendig := Wertung.Wertung.ja, weiterNotwendig := Wertung.Wertung.ja }
      = Wertung.Wertung.ja := by
  decide

/-- **Frage:** Ich bin in Wien 21 Jahre alt, sonst wie im Beispiel davor. Bekomme ich noch Hilfe nach § 33 WKJHG 2013?
**Antwort:** Nein, die Hilfen enden nach § 33 Abs 2 mit der Vollendung des 21. Lebensjahres; das gilt auch, wenn die Wertungen „ja“ sind. -/
theorem frage_wien_21_nein :
    WKJHG.JungeErwachsene.hilfeMoeglich
      { alter := 21, erziehungshilfeBei18 := true, zustimmung := true,
        dringendNotwendig := Wertung.Wertung.ja, weiterNotwendig := Wertung.Wertung.ja }
      = Wertung.Wertung.nein := by
  decide

/-- **Frage:** Ich bin in Klagenfurt 19 Jahre alt, hatte an meinem 18. Geburtstag noch Erziehungshilfe und stimme zu. Das
Jugendamt hält die Hilfe für dringend notwendig und solange nötig, wie es meine Lebenssituation verlangt. Muss es eine
schriftliche Vereinbarung geben, und bekomme ich Hilfe?
**Antwort:** Offen, soweit die Vereinbarung gemeint ist: § 48 K-KJHG nennt keine, aber Abs 3 erklärt die übrigen Bestimmungen des Gesetzes für
anwendbar, und die sind nicht gelesen. Nach § 48 allein darf die Hilfe bei erfüllten Voraussetzungen und zwei „ja“-Wertungen gewährt werden. -/
theorem frage_klagenfurt_nach_paragraph_48_ja :
    KKJHG.JungeErwachsene.hilfeMoeglich
      { alter := 19, erziehungshilfeBei18 := true, zustimmung := true,
        dringendNotwendig := Wertung.Wertung.ja, weiterNotwendig := Wertung.Wertung.ja }
      = Wertung.Wertung.ja := by
  decide

/-- **Frage:** Ich bin in Wien 19 Jahre alt, hatte an meinem 18. Geburtstag noch Erziehungshilfe und stimme zu. Das Jugendamt hält die Hilfe für
solange nötig, wie es meine Lebenssituation verlangt, ist aber nicht sicher, ob sie noch „dringend notwendig“ ist. Ist die Hilfe „ja“?
**Antwort:** Offen. Solange die Wertung offen ist, entscheidet das Modell nichts; die Antwort bleibt offen. -/
theorem frage_wien_19_offen :
    WKJHG.JungeErwachsene.hilfeMoeglich
      { alter := 19, erziehungshilfeBei18 := true, zustimmung := true,
        dringendNotwendig := Wertung.Wertung.offen, weiterNotwendig := Wertung.Wertung.ja }
      = Wertung.Wertung.offen := by
  decide

end AustrianLawLean.Fragen.JungeErwachsene
