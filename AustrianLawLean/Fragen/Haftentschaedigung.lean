import AustrianLawLean.StEG.Anspruch
import AustrianLawLean.StEG.Hoehe
import AustrianLawLean.StEG.Verfahren

/-!
# Fragen: Haftentschädigung nach dem StEG 2005

Beispielfragen an die Module `StEG/Anspruch.lean`, `StEG/Hoehe.lean` und `StEG/Verfahren.lean`. Die Antworten gelten im Modell (siehe Dateikopf der Module); wo das Modell offen lässt, beginnt die Antwort mit „Offen“. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Haftentschaedigung

open AustrianLawLean.StEG
open AustrianLawLean.AVG.Fristen (tagNr)

/-! ## Untersuchungshaft und Freispruch -/

/-- **Frage:** Ich war 100 Tage in Untersuchungshaft und wurde dann freigesprochen. Wie viel Geld steht mir für die Zeit in Haft mindestens und höchstens zu, wenn keine Zeit auf eine andere Strafe angerechnet wurde?
    **Antwort:** Für die Beeinträchtigung durch den Freiheitsentzug zwischen 2 000,00 Euro (20 Euro je Tag) und 5 000,00 Euro (50 Euro je Tag), § 5 Abs 2 StEG. Der Ersatz eines Vermögensschadens (etwa Verdienstentgang) kommt nach dem ABGB dazu und ist hier nicht berechnet; welcher Betrag im Rahmen angemessen ist, entscheidet das Gericht. -/
theorem frage_rahmen_100_tage : Hoehe.rahmen 100 0 = (200000, 500000) := by decide

/-- **Frage:** Von meinen 100 Tagen in Untersuchungshaft wurden 40 auf eine Strafe in einem anderen Verfahren angerechnet. Wie viel steht mir noch zu?
    **Antwort:** Nach dem Modell nur noch für 60 Tage: zwischen 1 200,00 und 3 000,00 Euro. Das Gesetz schließt die Haftung aus, „soweit“ die Zeit angerechnet wurde (§ 3 Abs 1 Z 1 StEG); die tageweise Rechnung ist eine Lesart. -/
theorem frage_anrechnung : Hoehe.rahmen 100 40 = (120000, 300000) := by decide

/-- **Frage:** Ich wurde nach Untersuchungshaft freigesprochen, weil ich die Tat nicht begangen habe (§ 259 Z 3 StPO). Darf das Gericht den Betrag mindern, weil ich zunächst dringend tatverdächtig war?
    **Antwort:** Nein, die Verdachtslage darf nach einem Freispruch gemäß § 259 Z 3 StPO nicht berücksichtigt werden (§ 3 Abs 2 Satz 2 StEG); ein Mitverschulden (etwa falsche Angaben, § 4 Abs 1) bleibt als Grund für eine Minderung prüfbar. Das Modell sagt nur, was das Gericht berücksichtigen darf, nicht wie viel es mindert. -/
theorem frage_verdachtslage :
    let l : Anspruch.Lage := { Anspruch.muster with ausgang := .freispruch, freispruchOhneVerdachtslage := true }
    (Anspruch.minderung l .ungerechtfertigt).verdachtslageBeachtlich = false ∧
    (Anspruch.minderung l .ungerechtfertigt).mitverschuldenBeachtlich = true := by decide

/-- **Frage:** Das Verfahren gegen mich wurde nach einem Diversionsangebot (Rücktritt der Staatsanwaltschaft nach dem 11. Hauptstück der StPO) eingestellt, ich war vorher einige Tage in Untersuchungshaft. Habe ich wegen der ungerechtfertigten Haft einen Anspruch nach dem StEG?
    **Antwort:** Nein, die Haftung des Bundes ist bei ungerechtfertigter Haft nach einem Rücktritt von der Verfolgung ausgeschlossen (§ 3 Abs 1 Z 5 StEG). Ein Anspruch wegen gesetzwidriger Haft (§ 2 Abs 1 Z 1) bliebe davon unberührt, hängt aber an der Rechtswidrigkeit der Haft und ist, solange sie nicht feststeht, offen. -/
theorem frage_diversion :
    Anspruch.pruefeArt { Anspruch.muster with ausgang := .ausserVerfolgung, diversion := true } .ungerechtfertigt = .ausgeschlossen .diversion ∧
    Anspruch.pruefeArt { Anspruch.muster with ausgang := .ausserVerfolgung, diversion := true } .gesetzwidrig = .offen := by decide

/-! ## Frist -/

/-- **Frage:** Ich habe am 10. Jänner 2026 von meinem Freispruch erfahren (ohne Aufforderung des Bundes, ohne Wiederaufnahme). Bis wann kann ich klagen?
    **Antwort:** Bis zum 10. Jänner 2029: Der Anspruch verjährt drei Jahre nach Ablauf des Tages, an dem die anspruchsbegründenden Voraussetzungen bekannt wurden (§ 8 Abs 1 StEG); am 10. Jänner 2029 ist er noch nicht verjährt, am 11. Jänner 2029 ja. Der Tag der Kenntnis zählt nach dem Modell nicht mit (Anwendung der Fristberechnung). -/
theorem frage_frist_drei_jahre :
    Verfahren.verjaehrt Verfahren.beispielVerjaehrung (tagNr 2029 1 10) = false ∧
    Verfahren.verjaehrt Verfahren.beispielVerjaehrung (tagNr 2029 1 11) = true := by decide

/-- **Frage:** Ich habe am 10. Jänner 2026 von meinem Freispruch erfahren, meine Frist endet also am 10. Jänner 2029. Am 1. Dezember 2028 habe ich den Bund schriftlich aufgefordert, meinen Anspruch zu prüfen; die Finanzprokuratur hat nie geantwortet. Wird meine Frist länger?
    **Antwort:** Ja: Die Verjährung ist durch die Aufforderung für die dort bestimmte Frist von drei Monaten gehemmt (§ 8 Abs 2, § 9 Abs 1 StEG); nach dem Modell endet die Klagefrist dann 90 Tage später, am 10. April 2029 (statt am 10. Jänner 2029). -/
theorem frage_aufforderung :
    Verfahren.verjaehrt { Verfahren.beispielVerjaehrung with aufforderung := some ⟨2028, 12, 1⟩ } (tagNr 2029 4 10) = false ∧
    Verfahren.verjaehrt { Verfahren.beispielVerjaehrung with aufforderung := some ⟨2028, 12, 1⟩ } (tagNr 2029 4 11) = true := by decide

end AustrianLawLean.Fragen.Haftentschaedigung
