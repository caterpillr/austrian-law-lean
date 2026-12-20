import AustrianLawLean.UGB.OGGewinnVertretungAllaussagen

/-!
# Fragen: Gewinn, Entnahmen und Anteile in der Offenen Gesellschaft (§§ 120 bis 124 UGB)

Beispielfragen zu `UGB.OGGewinnVertretungAllaussagen`. Die Antworten gelten im Modell (siehe Dateikopf der Module).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.OGGewinn

open AustrianLawLean.UGB.OGGewinnVertretung AustrianLawLean.UGB.OGGewinnVertretungAllaussagen

/-- **Frage:** Wir sind drei gleiche Gesellschafter einer OG und teilen 1000 Cent Gewinn. Kann dabei mehr verteilt werden, als da ist?
    **Antwort:** Nein. Im Modell (Abrunden je Anteil, Lesart: der Text nennt die Rundung nicht) wird nie mehr verteilt als der Betrag, und der Rest ist kleiner als die Zahl der Gesellschafter
    (`anteilsbetraege_summe_le`, `anteilsbetraege_rest_lt_laenge`). Hier: 333 Cent je Gesellschafter, ein Cent bleibt unverteilt. -/
theorem frage_rest_bei_drei :
    anteilsbetraege 1000 [1, 1, 1] = [333, 333, 333] ∧ 1000 - (anteilsbetraege 1000 [1, 1, 1]).sum = 1 := by decide

/-- **Frage:** Wir haben im Gesellschaftsvertrag nur den Gewinn nach Köpfen verteilt, den Verlust nicht erwähnt. Gilt die Abrede auch für den Verlust?
    **Antwort:** Ja, im Zweifel (§ 121 Abs 1 Satz 2 UGB); steht fest, dass sie nur für den Gewinn gewollt war, nein (dann gelten im Modell die Kapitalanteile). Für den Gewinn gilt sie immer
    (`gewichte_nur_gewinn`). -/
theorem frage_abrede_nur_gewinn :
    gewichte (.nurGewinn [1, 1]) [60, 40] false false = [1, 1] ∧ gewichte (.nurGewinn [1, 1]) [60, 40] true false = [60, 40] := by decide

/-- **Frage:** Darf ich als Gesellschafter über den auszahlbaren Gewinn hinaus entnehmen, wenn die anderen nicht einwilligen?
    **Antwort:** Nein. Ohne Einwilligung ist eine Entnahme über dem Bereich, der auch bei offenem Schaden sicher oder möglich ist, nicht zulässig (§ 122 Abs 2 UGB); mit Einwilligung ist das
    Ergebnis im Modell `offen`, nie ein sicheres `ja` (`entnahme_nein_gdw`, `entnahme_einwilligung_aendert_ja_nicht`). -/
theorem frage_entnahme_ohne_einwilligung :
    entnahmeZulaessig 1001 (auszahlbar 1000 ⟨.nein, false, 0, 0⟩) false = .nein ∧
    entnahmeZulaessig 1001 (auszahlbar 1000 ⟨.nein, false, 0, 0⟩) true = .offen := by decide

/-- **Frage:** Kann ich meinen Gesellschaftsanteil ohne Abrede im Vertrag an einen Dritten übertragen, wenn alle Gesellschafter zustimmen?
    **Antwort:** Offen. Nach § 124 Abs 1 UGB ist die Zustimmung aller notwendig; das Modell nimmt sie nicht als hinreichend. Nach RS0061550 (über den Wortlaut hinaus) muss bei der Übertragung an einen
    Dritten auch der Beitretende zustimmen, sonst `nein` (`verfuegung_nie_ja_ohne_vertrag`: ohne Abrede nie `ja`). -/
theorem frage_anteil_an_dritten :
    verfuegungUeberAnteilZulaessig none true true true = .offen ∧ verfuegungUeberAnteilZulaessig none true true false = .nein := by decide

end AustrianLawLean.Fragen.OGGewinn
