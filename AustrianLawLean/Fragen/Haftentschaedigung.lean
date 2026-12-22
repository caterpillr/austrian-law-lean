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

/-- **Frage:** Ich war 100 Tage in Untersuchungshaft und wurde dann freigesprochen. Stehen mir dafür mindestens 2 000 Euro zu, wenn nichts auf eine Strafe angerechnet und nichts gemindert wird?
    **Antwort:** Ja, nach dem Modell (Haftbeginn nach 2010, Anspruch dem Grunde nach): Für die Beeinträchtigung zwischen 2 000,00 Euro (20 Euro je Tag) und 5 000,00 Euro (50 Euro je Tag), § 5 Abs 2 StEG. Der Ersatz eines Vermögensschadens (etwa Verdienstentgang) ist nicht berechnet; welcher Betrag im Rahmen angemessen ist, entscheidet das Gericht. Ob eine Minderung (§ 3 Abs 2, § 4 Abs 1) unter den Mindestbetrag führen darf, bleibt offen. -/
theorem frage_rahmen_100_tage : Hoehe.rahmen 100 0 = (200000, 500000) := by decide

/-- **Frage:** Von meinen 100 Tagen in Untersuchungshaft wurden 40 auf eine Strafe in einem anderen Verfahren angerechnet. Bekomme ich die Entschädigung trotzdem für alle 100 Tage?
    **Antwort:** Nein, bei Haftbeginn nach 2010 nach dem Modell nur für 60 Tage: zwischen 1 200,00 und 3 000,00 Euro (ohne Minderung). Das Gesetz schließt die Haftung aus, „soweit“ die Zeit angerechnet wurde (§ 3 Abs 1 Z 1 StEG); die tageweise Rechnung ist eine Lesart. -/
theorem frage_anrechnung : Hoehe.rahmen 100 40 = (120000, 300000) := by decide

/-- **Frage:** Ich wurde nach Untersuchungshaft freigesprochen, weil ich die Tat nicht begangen habe (§ 259 Z 3 StPO). Darf das Gericht den Betrag mindern, weil ich zunächst dringend tatverdächtig war?
    **Antwort:** Nein: Bei Haftbeginn nach 2010 darf die Verdachtslage nach einem Freispruch gemäß § 259 Z 3 StPO nicht berücksichtigt werden (§ 3 Abs 2 Satz 2 StEG); ein Mitverschulden (etwa falsche Angaben, § 4 Abs 1) bleibt als Grund für eine Minderung prüfbar. Das Modell sagt nur, was das Gericht berücksichtigen darf, nicht wie viel es mindert. -/
theorem frage_verdachtslage :
    let l : Anspruch.Lage := { Anspruch.muster with ausgang := .freispruch, freispruchOhneVerdachtslage := true }
    (Anspruch.minderung l .ungerechtfertigt).verdachtslageBeachtlich = false ∧
    (Anspruch.minderung l .ungerechtfertigt).mitverschuldenBeachtlich = true := by decide

/-- **Frage:** Das Verfahren gegen mich wurde nach einem Diversionsangebot (Rücktritt der Staatsanwaltschaft nach dem 11. Hauptstück der StPO) eingestellt, ich war vorher einige Tage in Untersuchungshaft. Habe ich wegen der ungerechtfertigten Haft einen Anspruch nach dem StEG?
    **Antwort:** Nein, bei Haftbeginn nach 2010 ist die Haftung des Bundes bei ungerechtfertigter Haft nach einem Rücktritt von der Verfolgung ausgeschlossen (§ 3 Abs 1 Z 5 StEG). Ein Anspruch wegen gesetzwidriger Haft (§ 2 Abs 1 Z 1) bliebe davon unberührt, hängt aber an der Rechtswidrigkeit der Haft und ist, solange sie nicht feststeht, offen. -/
theorem frage_diversion :
    Anspruch.pruefeArt { Anspruch.muster with ausgang := .ausserVerfolgung, diversion := true } .ungerechtfertigt = .ausgeschlossen .diversion ∧
    Anspruch.pruefeArt { Anspruch.muster with ausgang := .ausserVerfolgung, diversion := true } .gesetzwidrig = .offen := by decide

/-! ## Frist -/

/-- **Frage:** Mein Freispruch nach Untersuchungshaft ist am 15. September 2026 rechtskräftig geworden, und ich habe an diesem Tag davon erfahren (keine Aufforderung, keine Wiederaufnahme). Ist eine Klage am Montag, 17. September 2029, noch rechtzeitig?
    **Antwort:** Ja. Drei Jahre ab Kenntnis (§ 8 Abs 1 StEG) enden rechnerisch am 15. September 2029, einem Samstag; das Ende rückt auf den Montag (Art 5 EuFrÜb; zu Verjährungsfristen allgemein OGH RS0017550 und 1 Ob 55/13i, nicht zum StEG ergangen). Am 18. September ist der Anspruch verjährt. -/
theorem frage_frist_drei_jahre :
    let v := { Verfahren.beispielVerjaehrung with kenntnis := ⟨2026, 9, 15⟩, rechtskraft := some ⟨2026, 9, 15⟩ }
    Verfahren.beispielVerjaehrt v (tagNr 2029 9 17) = .nein ∧ Verfahren.beispielVerjaehrt v (tagNr 2029 9 18) = .ja := by decide +kernel

/-- **Frage:** Mein Freispruch ist am 10. Jänner 2026 rechtskräftig geworden, und ich habe an diesem Tag davon erfahren. Am 1. Dezember 2028 habe ich den Bund schriftlich aufgefordert, meinen Anspruch zu prüfen; die Finanzprokuratur hat nie geantwortet. Wird meine Frist länger?
    **Antwort:** Ja: Die Verjährung ist durch die Aufforderung für die dort bestimmte Frist von drei Monaten gehemmt (§ 8 Abs 2, § 9 Abs 1 StEG); nach dem Modell endet die Klagefrist 90 Tage später, am 10. April 2029 (statt am 10. Jänner 2029). -/
theorem frage_aufforderung :
    let v := { Verfahren.beispielVerjaehrung with rechtskraft := some ⟨2026, 1, 10⟩, aufforderung := some ⟨2028, 12, 1⟩ }
    Verfahren.beispielVerjaehrt v (tagNr 2029 4 10) = .nein ∧ Verfahren.beispielVerjaehrt v (tagNr 2029 4 11) = .ja := by decide +kernel

end AustrianLawLean.Fragen.Haftentschaedigung
