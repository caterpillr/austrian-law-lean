import AustrianLawLean.KKBBG.Foerderung
import AustrianLawLean.KKBBG.Personal
import AustrianLawLean.KKBBG.Tagesbetreuung

/-!
# Fragen: Förderung, Tagesbetreuung und Kleingruppen in Kärnten (K-KBBG)

Beispielfragen an die Module zu den §§ 11, 12, 19 und 36 bis 51d K-KBBG. Die Antworten gelten im Modell (siehe Dateikopf der Module).
Die Jahresbeträge der Landeszuschüsse legt eine Verordnung fest; wo eine Frage rechnet, sagt sie, mit welchen Zahlen. Die Fragen zur
Förderung setzen eine öffentliche oder nach § 19a Abs 2 herangezogene Einrichtung voraus (§ 36 Abs 1 und 3). Keine
Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.KKBBGFoerderung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Elternbeitragsersatz -/

open AustrianLawLean.KKBBG.Foerderung in
/-- **Frage:** Ein Kind wird in Kärnten am 20. Februar 2027 im Kindergarten angemeldet, 25 Wochenstunden, höchstens sechs
    Stunden am Tag. Bekommt die Trägerin für Februar den vollen Elternbeitragsersatz?
    **Antwort:** Nein, in Kärnten gibt es bei Anmeldung nach dem 15. nur die Hälfte: 59,50 statt 119 Euro. -/
theorem frage_anmeldung_nach_dem_fuenfzehnten :
    elternbeitragsersatz ⟨2027, 2, 20⟩ .kindergarten 25 false (halberMonat (some 20) none) = some 5950 := by
  decide

open AustrianLawLean.KKBBG.Foerderung in
/-- **Frage (Kärnten):** Zählt für den Ersatz, ob ein Kind im Kindergarten lange Tage hat, wenn es nur 19 Stunden in der Woche
    angemeldet ist?
    **Antwort:** Nein, in Kärnten zählt die Länge der Tage unter 20 Wochenstunden nicht. Es gibt dann die Hälfte des
    Betrags für kurze Tage, im Kindergarten 59,50 Euro im Monat. -/
theorem frage_neunzehn_stunden (a b : Bool) :
    monatsbetrag .kindergarten 19 a = monatsbetrag .kindergarten 19 b ∧ monatsbetrag .kindergarten 19 a = 5950 :=
  ⟨unter_zwanzig_ohne_tagesdauer .kindergarten 19 (by omega) a b, by cases a <;> decide⟩

open AustrianLawLean.KKBBG.Foerderung in
/-- **Frage (Kärnten):** Gibt es im verpflichtenden Kindergartenjahr 85 Euro zusätzlich zum normalen Ersatz?
    **Antwort:** Nein, in Kärnten gibt es die 85 Euro nur, wenn der normale Ersatz nicht bezogen wird. -/
theorem frage_pflichtjahr_neben_37 : pflichtjahrErsatz ⟨2027, 3, 1⟩ true true 3 false = some 0 := by
  decide

/-! ## Landeszuschuss und Bonus -/

open AustrianLawLean.KKBBG.Foerderung in
/-- **Frage (Kärnten):** Bringt eine Kindergartengruppe, die 65 statt 60 Stunden in der Woche offen hat, mehr Landeszuschuss?
    **Antwort:** Nein, in Kärnten zählen höchstens 60 offene Stunden in der Woche. -/
theorem frage_fuenfundsechzig_stunden (s : Satz) : grundbetrag s 65 = grundbetrag s 60 :=
  zuschuss_deckel s 65 (by omega)

open AustrianLawLean.KKBBG.Foerderung in
/-- **Frage (Kärnten):** Gibt es den Öffnungszeitenbonus für die 51. und 52. offene Woche?
    **Antwort:** Nein, in Kärnten zählen über 42 Wochen hinaus höchstens acht Wochen. -/
theorem frage_bonus_52_wochen (h f : Nat) : bonus 52 h f = bonus 50 h f :=
  (bonus_grenzen h f).2.2.2

open AustrianLawLean.KKBBG.Foerderung in
/-- **Frage (Kärnten):** Bekommt eine Kindertagesstätten-Gruppe, die zu Beginn des Kindergartenjahres zehn Kinder hat, ab September 2027
    den vollen Landeszuschuss?
    **Antwort:** Nein, in Kärnten wird der Zuschuss bei zehn Kindern um ein Drittel gekürzt. -/
theorem frage_zehn_kinder : nachKinderzahl ⟨2027, 9, 1⟩ 10 9000 = some 6000 := by
  decide

/-! ## Fristen und Horte -/

open AustrianLawLean.KKBBG.Foerderung in
/-- **Frage (Kärnten):** Kann eine Trägerin die Förderung für 2028 noch am 1. Juli 2027 beantragen?
    **Antwort:** Nein, in Kärnten endet die Frist dafür am 30. Juni 2027, einem Mittwoch. -/
theorem frage_antrag_erster_juli : antragRechtzeitig 2028 ⟨2027, 7, 1⟩ = .nein := by
  decide

open AustrianLawLean.KKBBG.Foerderung in
/-- **Frage (Kärnten):** Ein Hort führt in den Sommerferien keine Gruppe, obwohl 14 Eltern Bedarf gemeldet haben. Wird die Förderung
    gekürzt?
    **Antwort:** Nicht sicher, das Gesetz in Kärnten lässt das offen. Ab 15 Meldungen muss eine Gruppe geführt werden.
    Dass bei weniger kein Bedarf besteht, steht nicht darin. -/
theorem frage_hort_vierzehn_meldungen : kuerzungAnzuwenden 14 false = .offen := by
  decide

/-! ## Tagesmütter, Tagesväter und Kleingruppen -/

open AustrianLawLean.KKBBG.Tagesbetreuung in
/-- **Frage (Kärnten):** Eine Tagesmutter hat 30 Monate nicht gearbeitet, weil sie in dieser Zeit Kinderbetreuungsgeld bezogen hat.
    Muss die Bewilligung entzogen werden?
    **Antwort:** Nein, in Kärnten darf die Unterbrechung aus diesem Grund bis zu drei Jahre dauern. -/
theorem frage_dreissig_monate : entzugWegenUntaetigkeit ⟨2025, 1, 1⟩ ⟨2027, 7, 1⟩ .ja = .nein := by
  decide

open AustrianLawLean.KKBBG.Tagesbetreuung in
/-- **Frage (Kärnten):** Darf eine Kleingruppe mit sieben gleichzeitig anwesenden Kindern je Gruppe bewilligt werden?
    **Antwort:** Nein, in Kärnten sind höchstens sechs Kinder je Gruppe erlaubt. -/
theorem frage_sieben_kinder : kleingruppeBewilligung ⟨2027, 1, 1⟩ ⟨.ja, .ja, 7, 1, .ja⟩ = some .zuVersagen := by
  decide

open AustrianLawLean.KKBBG.Tagesbetreuung in
/-- **Frage (Kärnten):** Eine Kindergruppe wird ohne Bewilligung betrieben und deshalb gesperrt. Sagt § 19, wann die Sperre
    aufzuheben ist?
    **Antwort:** Nein, in Kärnten nennt das Gesetz für diesen Sperrgrund nicht, wann die Sperre aufzuheben ist. -/
theorem frage_sperre_ohne_bewilligung (b : Behebung) : aufzuheben .ohneBewilligung b = none :=
  (aufhebung_ohne_bewilligung .ohneBewilligung b).mpr rfl

open AustrianLawLean.KKBBG.Tagesbetreuung in
/-- **Frage (Kärnten):** Muss die persönliche Eignung als Tagesvater verneint werden, wenn eine rechtskräftige, noch nicht getilgte
    Verurteilung nach den §§ 201 bis 220a StGB vorliegt?
    **Antwort:** Ja, in Kärnten ist die Eignung dann zu verneinen. -/
theorem frage_sexualdelikt_kkbbg (v : Wertung) : eignungZuVerneinen true false true v = .ja := by
  cases v <;> decide

/-! ## Personalschlüssel und alterserweiterte Gruppen -/

open AustrianLawLean.KKBBG.Personal in
/-- **Frage:** Reicht 2027/28 eine pädagogische Fachkraft für 13 Kinder in einer Kindergartengruppe in Kärnten?
    **Antwort:** Nein, in Kärnten darf eine Fachkraft 2027/28 höchstens zwölf Kinder betreuen. Für 13 Kinder braucht
    es zwei. -/
theorem frage_eine_fachkraft_13 : fachkraefte 2027 .kindergarten 13 0 false = some 2 := by
  decide

open AustrianLawLean.KKBBG.Foerderung in
/-- **Frage (Kärnten):** Wird eine alterserweiterte Gruppe ab dem ersten Lebensjahr ab September 2027 mit zwei Kindern unter drei Jahren
    wie eine Kindertagesstätte gefördert?
    **Antwort:** Nein, in Kärnten wird sie wie ein Kindergarten gefördert. Für die Förderung als Kindertagesstätte
    braucht es mindestens drei Kinder unter drei Jahren und 15 betreute Kinder. -/
theorem frage_zwei_unter_drei :
    foerderartAlterserweitert ⟨2027, 9, 1⟩ .z1 2 18 = some .kindergarten := by
  decide

end AustrianLawLean.Fragen.KKBBGFoerderung
