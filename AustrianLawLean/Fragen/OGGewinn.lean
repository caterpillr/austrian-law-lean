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
    **Antwort:** Ja, im Zweifel (§ 121 Abs 1 Satz 2 UGB); steht fest, dass sie nur für den Gewinn gewollt war, nein (dann gelten im Modell die Kapitalanteile, wenn alle in gleichem Ausmaß zur Mitwirkung verpflichtet sind; sonst ist die Verteilung offen). Für den Gewinn gilt sie immer
    (`gewichte_nur_gewinn`). -/
theorem frage_abrede_nur_gewinn :
    gewichte (.nurGewinn [1, 1]) [60, 40] false false = [1, 1] ∧ gewichte (.nurGewinn [1, 1]) [60, 40] true false = [60, 40] := by decide

/-- **Frage:** Darf ich als Gesellschafter über meinen gesamten Gewinnanteil hinaus entnehmen, wenn die anderen nicht einwilligen (angenommen: kein Beschluss der Gesellschafter, kein Einlagenrückstand, der offenbare Schaden ist verneint)?
    **Antwort:** Nein. Ohne Einwilligung ist eine Entnahme über dem Gewinnanteil nicht zulässig (§ 122 Abs 2 UGB); mit Einwilligung ist das Ergebnis im Modell `offen`. Über dem Gewinnanteil ist eine Entnahme nie sicher zulässig
    (`entnahme_ueber_gewinnanteil_nie_ja`); bis zum sicher auszahlbaren Betrag braucht es im Modell keine Einwilligung (Lesart: Gewinnanspruch nach Abs 1). Bei offenem Schaden gilt zwischen dem sicheren und dem möglichen Betrag ohne Einwilligung `offen`, nicht `nein` (`entnahme_nein_gdw`). -/
theorem frage_entnahme_ohne_einwilligung :
    entnahmeZulaessig 1001 (auszahlbar 1000 ⟨.nein, false, 0, 0⟩) false = .nein ∧
    entnahmeZulaessig 1001 (auszahlbar 1000 ⟨.nein, false, 0, 0⟩) true = .offen := by decide

/-- **Frage:** Kann ich meinen Gesellschaftsanteil ohne Abrede im Vertrag an einen Dritten übertragen, wenn alle Gesellschafter zustimmen und der Dritte als Beitretender ebenfalls zustimmt?
    **Antwort:** Offen. Nach § 124 Abs 1 UGB ist die Zustimmung aller notwendig; das Modell nimmt sie nicht als hinreichend. Stimmt der Beitretende nicht zu, ist die Antwort im Modell Nein: Das ist eine Lesart aus RS0061550
    (Rechtssatz aus 1977, nennt die Zustimmung aller und des Beitretenden als Weg; der Umkehrschluss geht über den Wortlaut hinaus). Ohne Abrede im Vertrag nie ein sicheres Ja (`verfuegung_nie_ja_ohne_vertrag`). -/
theorem frage_anteil_an_dritten :
    verfuegungUeberAnteilZulaessig none true true true = .offen ∧ verfuegungUeberAnteilZulaessig none true true false = .nein := by decide

end AustrianLawLean.Fragen.OGGewinn
