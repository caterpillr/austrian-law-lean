import AustrianLawLean.VBG.GeheimhaltungBefristung
import AustrianLawLean.VBG.Schlussbestimmungen
import AustrianLawLean.VBG.Uebergangsrecht
import AustrianLawLean.VBG.Ueberleitung
import AustrianLawLean.VBG.Unteroffiziere

/-!
# Fragen: Vertragsbedienstete des Bundes (Übergangsrecht und Sonderfälle)

Beispielfragen an die Module zu §§ 79 bis 100 VBG. Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.VertragsbediensteteBundUebergang

open AustrianLawLean.VBG.Schlussbestimmungen in
/-- **Frage:** Ich bin Vertragsbediensteter beim Bund in Österreich mit einem Sondervertrag vom Mai 2026 und 5 000 Euro Sonderentgelt bei Vollzeit.
Mein Vertrag regelt die Erhöhung nicht selbst und knüpft sie an nichts anderes als an Bezugserhöhungen. Wird das Entgelt erhöht?
**Antwort:** Ja, ab 1. Juli 2026 um 3,3 Prozent auf 5 165 Euro. Das gilt nur für Sonderverträge, die vor dem 1. Juli 2026 abgeschlossen wurden. -/
theorem frage_vbgbund_sonderentgelt :
    erhoehung95 true ⟨2026, 5, 1⟩ true true = .ja ∧ sonderentgeltNeu 500000 = 516500 := by
  decide

open AustrianLawLean.VBG.Ueberleitung in
/-- **Frage:** Ich bin Vertragsbedienstete beim Bund in Österreich in der Entlohnungsgruppe b und gebe am 10. März 2027 schriftlich und ohne
Bedingungen meine Erklärung zum Wechsel in das Schema v ab. Ab wann gilt das neue Schema?
**Antwort:** Ab 1. April 2027, dem Monatsersten nach der Abgabe. Das gilt nicht, wenn Ihre Tätigkeit zum Schema des Krankenpflegedienstes oder,
als Unteroffizier, zu einem militärischen Arbeitsplatz gehört oder Sie als Beamter mit Sondervertrag karenziert sind. -/
theorem frage_vbgbund_ueberleitung :
    erklaerungWirksam (ueberleitungMoeglich (some (.eins .b)) false false false false) true false ⟨2027, 3, 10⟩ = true ∧
    wirksamAb ⟨2027, 3, 10⟩ = ⟨2027, 4, 1⟩ := by
  decide

open AustrianLawLean.VBG.Ueberleitung in
/-- **Frage:** Nach dem Wechsel in das neue Schema beim Bund in Österreich bekomme ich auf demselben Arbeitsplatz eine geringere Funktionszulage als
vorher mitgeteilt. Davon habe ich am 10. März 2027 erfahren. Kann ich den Wechsel noch rückgängig machen?
**Antwort:** Ja, wenn Ihr Widerruf spätestens am 10. Juni 2027 einlangt. Dann tritt Ihre Erklärung rückwirkend außer Kraft, und Sie müssen zu viel
Erhaltenes zurückzahlen, auch wenn Sie es gutgläubig bekommen haben. -/
theorem frage_vbgbund_widerruf :
    erklaerungAusserKraft true false true false (widerrufRechtzeitig ⟨2027, 3, 10⟩ ⟨2027, 6, 10⟩) = .ja ∧
    widerrufRechtzeitig ⟨2027, 3, 10⟩ ⟨2027, 6, 11⟩ = .nein ∧ uebergenussOhneGutenGlauben true = .ja := by
  decide +kernel

open AustrianLawLean.VBG.GeheimhaltungBefristung in
/-- **Frage:** Ich hatte beim Bund in Österreich zehn Jahre befristete Vertretungsverträge vor 1999 und vier Jahre danach. Bin ich damit schon
unbefristet angestellt, weil ich über fünf Jahre vertreten habe?
**Antwort:** Nein, noch nicht: Zeiten vor 1999 zählen höchstens mit einem Jahr, zusammen sind das genau fünf Jahre. Mit jedem weiteren Tag gilt der
letzte Vertrag als unbefristet. -/
theorem frage_vbgbund_vertretung_vor_1999 :
    vertretungszeit80 120 false 48 false = some (60, false) ∧
    befristungsstand80 { AustrianLawLean.VBG.Dienstvertrag.befristungMuster with ausnahme := some .vertretung } 120 false 48 false ⟨2027, 3, 31⟩ =
      .befristetOhneKettenregel ∧
    befristungsstand80 { AustrianLawLean.VBG.Dienstvertrag.befristungMuster with ausnahme := some .vertretung } 120 false 48 true ⟨2027, 3, 31⟩ =
      .unbefristetAbFuenfJahren := by
  decide +kernel

open AustrianLawLean.VBG.Uebergangsrecht in
/-- **Frage:** Ich bin Vertragslehrerin beim Bund in Österreich im Schema II L seit 2009 und im Mutterschutz. Das Wochengeld liegt unter meinen
Bezügen. Bekomme ich den Rest vom Bund?
**Antwort:** Ja, Sie haben Anspruch auf eine Ergänzung auf die vollen Bezüge. Das gilt nur, wenn Ihr Dienstverhältnis vor dem 1. Jänner 2011
begonnen hat. -/
theorem frage_vbgbund_mutterschutz_iil :
    altfassung46 true ⟨2009, 9, 1⟩ = true ∧ mutterschutzErgaenzung true true 300000 250000 = some 50000 ∧ altfassung46 true ⟨2011, 1, 1⟩ = false := by
  decide

open AustrianLawLean.VBG.Uebergangsrecht in
/-- **Frage:** Ich unterrichte Allgemeinbildung, habe einen Lehramts-Bachelor, aber noch keinen Master. Kann ich 2027 beim Bund in Österreich in die
Entlohnungsgruppe pd eingereiht werden?
**Antwort:** Der fehlende Master steht bis 31. August 2029 nicht entgegen, wenn Sie sich verpflichten, ihn innerhalb von acht Jahren berufsbegleitend
nachzuholen. Die übrigen Voraussetzungen, etwa die Lehrpraxis bei Praxislehrpersonen, müssen Sie erfüllen. -/
theorem frage_vbgbund_pd_ohne_master :
    einreihungTrotzFehlendemMaster 180 false 0 true ⟨2027, 1, 2⟩ = true ∧ einreihungTrotzFehlendemMaster 180 false 0 true ⟨2029, 9, 1⟩ = false ∧
    einreihungTrotzFehlendemMaster 180 true 0 true ⟨2027, 1, 2⟩ = false := by
  decide +kernel

end AustrianLawLean.Fragen.VertragsbediensteteBundUebergang
