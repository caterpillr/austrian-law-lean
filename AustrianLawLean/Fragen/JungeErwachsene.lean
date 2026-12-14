import AustrianLawLean.WKJHG.JungeErwachsene
import AustrianLawLean.OoeKJHG.JungeErwachsene
import AustrianLawLean.KKJHG.JungeErwachsene

/-!
# Fragen: Hilfen für junge Erwachsene (Wien, Oberösterreich, Kärnten)

Beispielfragen an die Module `WKJHG/JungeErwachsene`, `OoeKJHG/JungeErwachsene` und `KKJHG/JungeErwachsene`. Die Antworten
gelten im Modell (siehe Dateikopf der Module): Eine Wertung wie „dringend notwendig“ ist nur dort als „ja“ eingesetzt, wo der
Fragetext das sagt. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.JungeErwachsene

open AustrianLawLean.Grundlagen

/-! ## Hilfen für junge Erwachsene -/

/-- **Frage:** Ich bin in Wien 20 Jahre alt. Bis zu meinem 18. Geburtstag hatte ich Erziehungshilfe, ich stimme einer weiteren
Hilfe zu, und das Jugendamt hält sie für dringend notwendig und solange nötig. Bekomme ich Hilfe?
**Antwort:** Ja, nach § 33 WKJHG 2013 ist die Hilfe möglich, weil alle Voraussetzungen erfüllt sind und beide Wertungen „ja“ sind. -/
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

/-- **Frage:** Ich bin in Linz 19 Jahre alt und hatte bis zu meinem 18. Geburtstag Erziehungshilfe. Ich stimme zu, die
Hilfe ist zur Verselbständigung notwendig und solange nötig, wie es meine Lebenssituation verlangt, aber wir haben keine schriftliche Vereinbarung mit der Bezirksverwaltungsbehörde abgeschlossen.
Bekomme ich Hilfe?
**Antwort:** Nein, nach § 48 Abs 2 Oö. KJHG 2014 braucht es die schriftliche Vereinbarung; die Lesart, dass sie Voraussetzung ist, steht im Dateikopf. -/
theorem frage_linz_ohne_vereinbarung_nein :
    OoeKJHG.JungeErwachsene.hilfeMoeglich
      { alter := 19, erziehungshilfeBei18 := true, zustimmung := true, schriftlicheVereinbarung := false,
        verselbstaendigungNotwendig := Wertung.Wertung.ja, weiterNotwendig := Wertung.Wertung.ja }
      = Wertung.Wertung.nein := by
  decide

/-- **Frage:** Ich bin in Klagenfurt 19 Jahre alt, hatte bis zu meinem 18. Geburtstag Erziehungshilfe und stimme zu. Das
Jugendamt hält die Hilfe für dringend notwendig und solange nötig, wie es meine Lebenssituation verlangt. Muss es eine
schriftliche Vereinbarung geben, und bekomme ich Hilfe?
**Antwort:** Nein, § 48 K-KJHG sieht keine schriftliche Vereinbarung vor. Sind die Voraussetzungen erfüllt und beide Wertungen „ja“,
ist die Hilfe „ja“. -/
theorem frage_klagenfurt_ohne_vereinbarung_ja :
    KKJHG.JungeErwachsene.hilfeMoeglich
      { alter := 19, erziehungshilfeBei18 := true, zustimmung := true,
        dringendNotwendig := Wertung.Wertung.ja, weiterNotwendig := Wertung.Wertung.ja }
      = Wertung.Wertung.ja := by
  decide

/-- **Frage:** Könnte in Linz eine Hilfe ohne Vereinbarung gewährt werden, wenn dieselbe Person in Wien die Hilfe bekäme?
**Antwort:** Nein. Mit denselben Tatsachen ist die Hilfe in Wien „ja“ und in Linz „nein“, weil Oberösterreich die schriftliche
Vereinbarung verlangt und Wien nicht. -/
theorem frage_linz_gegen_wien :
    WKJHG.JungeErwachsene.hilfeMoeglich
      { alter := 19, erziehungshilfeBei18 := true, zustimmung := true,
        dringendNotwendig := Wertung.Wertung.ja, weiterNotwendig := Wertung.Wertung.ja }
      = Wertung.Wertung.ja ∧
    OoeKJHG.JungeErwachsene.hilfeMoeglich
      { alter := 19, erziehungshilfeBei18 := true, zustimmung := true, schriftlicheVereinbarung := false,
        verselbstaendigungNotwendig := Wertung.Wertung.ja, weiterNotwendig := Wertung.Wertung.ja }
      = Wertung.Wertung.nein := by
  decide

/-- **Frage:** Ich bin in Wien 19 Jahre alt, habe bis 18 Erziehungshilfe bekommen und stimme zu. Das Jugendamt hält die Hilfe für
solange nötig, wie es meine Lebenssituation verlangt, ist aber nicht sicher, ob sie noch „dringend notwendig“ ist. Ist die Hilfe „ja“?
**Antwort:** Offen. Solange die Wertung offen ist, entscheidet das Modell nichts; die Antwort bleibt offen. -/
theorem frage_wien_19_offen :
    WKJHG.JungeErwachsene.hilfeMoeglich
      { alter := 19, erziehungshilfeBei18 := true, zustimmung := true,
        dringendNotwendig := Wertung.Wertung.offen, weiterNotwendig := Wertung.Wertung.ja }
      = Wertung.Wertung.offen := by
  decide

end AustrianLawLean.Fragen.JungeErwachsene
