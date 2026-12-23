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
theorem frage_rahmen_100_tage : Hoehe.rahmen ⟨2026, 3, 2⟩ 100 0 = some (200000, 500000) := by decide

/-- **Frage:** Von meinen 100 Tagen in Untersuchungshaft wurden 40 auf eine Strafe in einem anderen Verfahren angerechnet. Bekomme ich die Entschädigung trotzdem für alle 100 Tage?
    **Antwort:** Nein, bei Haftbeginn nach 2010 nach dem Modell nur für 60 Tage: zwischen 1 200,00 und 3 000,00 Euro (ohne Minderung). Das Gesetz schließt die Haftung aus, „soweit“ die Zeit angerechnet wurde (§ 3 Abs 1 Z 1 StEG); die tageweise Rechnung ist eine Lesart. -/
theorem frage_anrechnung : Hoehe.rahmen ⟨2026, 3, 2⟩ 100 40 = some (120000, 300000) := by decide

/-- **Frage:** Ich wurde nach Untersuchungshaft freigesprochen, weil ich die Tat nicht begangen habe (§ 259 Z 3 StPO). Darf das Gericht den Betrag mindern, weil ich zunächst dringend tatverdächtig war?
    **Antwort:** Nein: Bei Haftbeginn nach 2010 darf die Verdachtslage nach einem Freispruch gemäß § 259 Z 3 StPO nicht berücksichtigt werden (§ 3 Abs 2 Satz 2 StEG); ein Mitverschulden (etwa falsche Angaben, § 4 Abs 1) bleibt als Grund für eine Minderung prüfbar. Das Modell sagt nur, was das Gericht berücksichtigen darf, nicht wie viel es mindert. -/
theorem frage_verdachtslage :
    let l : Anspruch.Lage := { Anspruch.muster with ausgang := .freispruchOhneVerdachtslage }
    (Anspruch.minderung l .ungerechtfertigt).verdachtslageBeachtlich = .nein ∧
    (Anspruch.minderung l .ungerechtfertigt).mitverschuldenBeachtlich = .ja := by decide

/-- **Frage:** Das Verfahren gegen mich wurde nach einem Diversionsangebot (Rücktritt der Staatsanwaltschaft nach dem 11. Hauptstück der StPO) eingestellt, ich war vorher einige Tage in Untersuchungshaft. Habe ich wegen der ungerechtfertigten Haft einen Anspruch nach dem StEG?
    **Antwort:** Nein, bei Haftbeginn nach 2010 ist die Haftung des Bundes bei ungerechtfertigter Haft nach einem Rücktritt von der Verfolgung ausgeschlossen (§ 3 Abs 1 Z 5 StEG). Ein Anspruch wegen gesetzwidriger Haft (§ 2 Abs 1 Z 1) bliebe davon unberührt, hängt aber an der Rechtswidrigkeit der Haft und ist, solange sie nicht feststeht, offen. -/
theorem steg_frage_diversion :
    Anspruch.pruefeArt { Anspruch.muster with ausgang := .diversion } .ungerechtfertigt = .ausgeschlossen .diversion ∧
    Anspruch.pruefeArt { Anspruch.muster with ausgang := .diversion } .gesetzwidrig = .offen := by decide

/-! ## Wer hat eingestellt, und für welche Haftzeit? -/

/-- **Frage:** Ich war in Untersuchungshaft, dann hat die Staatsanwaltschaft das Verfahren nach § 190 Z 2 StPO eingestellt. Kommt es darauf an, dass kein Strafgericht entschieden hat?
    **Antwort:** Nein, nach der Rechtsprechung nicht: Der OGH hat nach einer Einstellung durch die Staatsanwaltschaft Entschädigung für die Untersuchungshaft zugesprochen (1 Ob 32/16m), obwohl § 2 Abs 1 Z 2 StEG von einem Freispruch oder einer Außerverfolgungsetzung „durch ein inländisches Strafgericht“ spricht; diese Worte hat er dort nicht erörtert. Die Verdachtslage darf dann nicht berücksichtigt werden, weil mit einer Verurteilung nicht mehr zu rechnen war. -/
theorem frage_einstellung_staatsanwaltschaft :
    Anspruch.pruefeArt { Anspruch.muster with ausgang := .verfolgungAbgesehen } .ungerechtfertigt = .anspruch ⟨true, .nein, .ja⟩ := by decide

/-- **Frage:** Das Ermittlungsverfahren gegen mich wurde nach § 197 Abs 1 StPO abgebrochen, weil ich nicht im Inland war. Habe ich wegen der Untersuchungshaft schon einen Anspruch?
    **Antwort:** Nein: Der Abbruch ist weder Einstellung noch Freispruch (OGH 1 Ob 197/19f). -/
theorem frage_abbruch :
    Anspruch.pruefeArt { Anspruch.muster with ausgang := .abbruch } .ungerechtfertigt = .nichtErfuellt := by decide

/-- **Frage:** Ich saß in Untersuchungshaft und danach in Strafhaft wegen Vergewaltigung; nach der Wiederaufnahme wurde ich für dieselbe Tat nur wegen Körperverletzung zu einer milderen Strafe verurteilt. Bekomme ich auch für die Untersuchungshaft eine Entschädigung?
    **Antwort:** Nein, bei Haftbeginn nach 2010 nicht: Für die Untersuchungshaft braucht es zusätzlich einen Freispruch oder eine Einstellung zur Tat (§ 2 Abs 1 Z 2; OGH 1 Ob 116/17s). Für die Strafhaft besteht der Anspruch nach § 2 Abs 1 Z 3. -/
theorem frage_wiederaufnahme_haftzeit :
    let l : Anspruch.Lage := { Anspruch.muster with ausgang := .endgueltigLosgeloest, neuentscheidung := .neuerlichVerurteiltMilder }
    Anspruch.pruefeArt { l with haftzeit := .untersuchungshaft } .wiederaufnahme = .nichtErfuellt ∧
    Anspruch.pruefeArt { l with haftzeit := .strafhaft } .wiederaufnahme = .anspruch ⟨true, .ja, .ja⟩ := by decide

/-! ## Frist -/

/-- **Frage:** Mein Freispruch nach Untersuchungshaft ist am 15. September 2026 rechtskräftig geworden, und ich habe an diesem Tag davon erfahren (keine Aufforderung, keine Wiederaufnahme). Ist eine Klage am Montag, 17. September 2029, noch rechtzeitig?
    **Antwort:** Ja. Drei Jahre ab Kenntnis (§ 8 Abs 1 StEG) enden rechnerisch am 15. September 2029, einem Samstag; das Ende rückt auf den Montag (Art 5 EuFrÜb; zu Verjährungsfristen allgemein OGH RS0017550, nicht zum StEG ergangen). Am 18. September ist der Anspruch verjährt. -/
theorem frage_frist_drei_jahre :
    let v := { Verfahren.beispielVerjaehrung with kenntnis := some ⟨2026, 9, 15⟩, rechtskraft := some ⟨2026, 9, 15⟩ }
    Verfahren.beispielVerjaehrt v (tagNr 2029 9 17) = some .nein ∧ Verfahren.beispielVerjaehrt v (tagNr 2029 9 18) = some .ja := by decide +kernel

/-- **Frage:** Mein Freispruch ist am 10. Jänner 2026 rechtskräftig geworden, und ich habe an diesem Tag davon erfahren. Am 1. Dezember 2028 habe ich den Bund schriftlich aufgefordert, meinen Anspruch zu prüfen; die Finanzprokuratur hat nie geantwortet. Wird meine Frist länger?
    **Antwort:** Ja: Die Verjährung ist durch die Aufforderung für die dort bestimmte Frist von drei Monaten gehemmt (§ 8 Abs 2, § 9 Abs 1 StEG); nach dem Modell endet die Klagefrist rund drei Monate später als am 10. Jänner 2029: jedenfalls rechtzeitig ist die Klage bis 10. April 2029; ob der Tag des Zugangs mitzählt (dann bis 11. April), ist offen. -/
theorem frage_aufforderung :
    let v := { Verfahren.beispielVerjaehrung with rechtskraft := some ⟨2026, 1, 10⟩, aufforderung := some ⟨2028, 12, 1⟩ }
    Verfahren.beispielVerjaehrt v (tagNr 2029 4 10) = some .nein ∧ Verfahren.beispielVerjaehrt v (tagNr 2029 4 11) = some .offen ∧
    Verfahren.beispielVerjaehrt v (tagNr 2029 4 12) = some .ja := by decide +kernel

end AustrianLawLean.Fragen.Haftentschaedigung
