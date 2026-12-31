import AustrianLawLean.KtnSpvG.Gesetz
import AustrianLawLean.VbgSpekVG.Gesetz
import AustrianLawLean.OoeFGSVG.Gesetz

/-!
# Fragen: Finanzgebarung der Länder und Gemeinden (Kärnten, Vorarlberg, Oberösterreich)

Beispielfragen an die Module `KtnSpvG.Gesetz`, `VbgSpekVG.Gesetz` und `OoeFGSVG.Gesetz`. Die Antworten gelten für die Fassung am
31. Dezember 2026 (Stichtage im Kopf der Module). Beträge und Nominale sind in Cent, Anteile in ganzen Prozent.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Finanzgebarung

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- **Frage:** Ihre Gemeinde in Kärnten will einen Kredit in Schweizer Franken aufnehmen, weil der Zinssatz niedriger ist. Darf sie das?
    **Antwort:** Nein. Kredite müssen auf Euro lauten, und Geschäfte in fremder Währung sind ganz verboten (§§ 4 und 7 K-SpvG). -/
theorem frage_kaernten_fremdwaehrung :
    AustrianLawLean.KtnSpvG.Gesetz.waehrungSteht false = nein ∧
    AustrianLawLean.KtnSpvG.Gesetz.fremdwaehrungSteht true = nein := by
  decide

/-- **Frage:** Ihre Gemeinde in Vorarlberg will einen Kredit aufnehmen, um das Geld anzulegen. Darf sie das?
    **Antwort:** Nein. Kredite dürfen nicht zum Zweck der Veranlagung aufgenommen werden (§ 4 Abs 2 Vorarlberger Spekulationsverbotsgesetz). -/
theorem frage_vorarlberg_zweck :
    AustrianLawLean.VbgSpekVG.Gesetz.darlehenZweckSteht true = nein := by
  decide

/-- **Frage:** Darf Ihre Gemeinde in Oberösterreich heute Bundesschatzscheine kaufen?
    **Antwort:** Ja. Seit 12. Mai 2026 lässt eine Verordnung Veranlagungen bei der Republik in Form von Bundesschatzscheinen zu (§ 1 Oö. Bundesschatz-Veranlagungsverordnung). Die Finanzgebarung muss trotzdem risikoarm sein, und vor dem Kauf müssen grundsätzlich zwei geeignete Personen an der Prüfung mitwirken (§§ 3 und 8 Oö. FGSVG). -/
theorem frage_ooe_bundesschatz :
    AustrianLawLean.OoeFGSVG.Gesetz.veranlagungSteht .bundesschatz
      { euro := true, gutesRating := offen, ohneWaehrungsrisiko := true, gebietskoerperschaft := false } nein
      { jahr := 2026, monat := 12, tag := 30 } = ja := by
  decide

end AustrianLawLean.Fragen.Finanzgebarung
