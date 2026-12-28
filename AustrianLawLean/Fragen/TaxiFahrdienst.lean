import AustrianLawLean.TaxiOOe.Fahrdienst
import AustrianLawLean.TaxiNOe.Fahrdienst
import AustrianLawLean.TaxiSbg.Fahrdienst
import AustrianLawLean.TaxiTirol.Fahrdienst

/-!
# Fragen: Taxi in Salzburg, Tirol, Oberösterreich und Niederösterreich: Ausstattung, Fahrgäste, Begutachtung

Beispielfragen an die Module `TaxiSbg.Fahrdienst`, `TaxiTirol.Fahrdienst`, `TaxiOOe.Fahrdienst` und `TaxiNOe.Fahrdienst`. Die
Antworten gelten im Modell (siehe Dateikopf der Module) für die dort genannten Fassungen; Wien ist nicht hier beantwortet. Die
Beispielzahlen sind ausgedacht. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.TaxiFahrdienst

open AustrianLawLean.Grundlagen (Datum)

/-! ## Salzburg -/

open AustrianLawLean.TaxiSbg.Fahrdienst in
/-- **Frage:** Darf ich als Fahrgast in einem Salzburger Taxi eine Semmel essen oder Wasser trinken? **Antwort:** Nein. § 3
der Salzburger Taxi-Betriebsordnung verbietet Speisen und Getränke in den Fahrzeugen, ebenso das Rauchen. -/
theorem frage_sbg_essen :
    konsumErlaubtSbg .speisen = some false ∧ konsumErlaubtSbg .getraenke = some false ∧
      konsumErlaubtSbg .rauchen = some false := by
  decide

open AustrianLawLean.TaxiSbg.Fahrdienst in
/-- **Frage:** Mein Salzburger Taxi ist am 1. März 2025 zuletzt begutachtet worden. Darf ich es am 1. März 2026 noch verwenden?
**Antwort:** Die Jahresfrist ist an diesem Tag nach unserer Lesart noch gewahrt, am 2. März 2026 nicht mehr. Die übrigen
Anforderungen der Salzburger Verordnung gelten daneben. -/
theorem frage_sbg_begutachtung :
    pruefungAktuellSbg ⟨2026, 3, 1⟩ ⟨2025, 3, 1⟩ = some true ∧ pruefungAktuellSbg ⟨2026, 3, 2⟩ ⟨2025, 3, 1⟩ = some false := by
  decide

open AustrianLawLean.TaxiSbg.Fahrdienst in
/-- **Frage:** Mein Fahrzeug war schon vor Juli 2019 als Taxi, Mietwagen oder Gästewagen zugelassen und wurde seither nie abgemeldet. Es ist kein Elektro-, Hybrid- oder
Erdgasfahrzeug. Reicht in Salzburg heute Euro 5? **Antwort:** Ja. Nach einer Abmeldung nicht mehr. Eine Klimaanlage braucht das
Fahrzeug heute trotzdem. -/
theorem frage_sbg_euro :
    mindestEuro ⟨2026, 12, 27⟩ ⟨true, false, false⟩ false = some 5 ∧
      mindestEuro ⟨2026, 12, 27⟩ ⟨true, true, false⟩ false = some 6 ∧
      klimaanlagePflicht ⟨2026, 12, 27⟩ false = some true := by
  decide

/-! ## Tirol -/

open AustrianLawLean.TaxiTirol.Fahrdienst in
/-- **Frage:** Bei einem Konzert in Tirol werden 3 500 Personen gleichzeitig erwartet. Darf ein Taxi aus der Nachbargemeinde dort auffahren?
**Antwort:** Ja, bei mehr als 3 000 erwarteten Personen dürfen Taxis aus angrenzenden Gemeinden oder demselben Bezirk auffahren.
Bei genau 3 000 nicht. -/
theorem frage_tirol_konzert :
    auffahrenHerkunft ⟨2026, 1, 1⟩ .angrenzendeGemeinde 3500 = some true ∧ auffahrenHerkunft ⟨2026, 1, 1⟩ .angrenzendeGemeinde 3000 = some false ∧
      auffahrenHerkunft ⟨2026, 1, 1⟩ .selberBezirk 3500 = some true := by
  decide

open AustrianLawLean.TaxiTirol.Fahrdienst in
/-- **Frage:** Ich fahre in Tirol mit meinem Assistenzhund, auf dessen Begleitung ich angewiesen bin. Muss mich das Taxi mitnehmen?
**Antwort:** Wegen des Hundes darf es Sie in Tirol nicht abweisen. Die allgemeinen Grenzen der Beförderungspflicht (§ 10)
bleiben. -/
theorem frage_tirol_hund :
    assistenzhundBefoerderungsPflicht true true = some true := by
  decide

/-! ## Oberösterreich -/

open AustrianLawLean.TaxiOOe.Fahrdienst in
/-- **Frage:** Darf mein kleiner Hund in Oberösterreich im Taxi auf den Sitz? **Antwort:** Nein, außer er sitzt in einem für Tiere
geeigneten Transportbehälter. Ausgenommen sind Assistenzhunde, auf deren Begleitung Sie angewiesen sind. -/
theorem frage_ooe_hund :
    tierAufSitzplatz false false false = false ∧ tierAufSitzplatz true false false = true ∧
      tierAufSitzplatz false true true = true := by
  decide

open AustrianLawLean.TaxiOOe.Fahrdienst in
/-- **Frage:** Mein Taxi dient nur der Schülerbeförderung. Muss ein ab 2026 neu zugelassenes Fahrzeug in Oberösterreich Euro 6 erfüllen?
**Antwort:** Ja. Die Ausnahme für solche Fahrzeuge galt nur bis Ende 2025. -/
theorem frage_ooe_euro6 :
    euro6BeiNeuzulassung ⟨2026, 1, 1⟩ true = some true ∧ euro6BeiNeuzulassung ⟨2025, 12, 31⟩ true = some false := by
  decide

/-! ## Niederösterreich -/

open AustrianLawLean.TaxiNOe.Fahrdienst in
/-- **Frage:** Muss mir der Taxilenker in Niederösterreich einen Beleg geben, wenn ich gleich nach der Fahrt alles bezahle?
**Antwort:** Ja, außer Sie verzichten darauf. -/
theorem frage_noe_beleg :
    belegPflicht ⟨2026, 1, 1⟩ true false = some true ∧ belegPflicht ⟨2026, 1, 1⟩ true true = some false := by
  decide

open AustrianLawLean.TaxiNOe.Fahrdienst in
/-- **Frage:** Mein altes Taxi in Niederösterreich war am 1. März 2022 schon im Einsatz und hat nur ein neues Kennzeichen
bekommen. Muss es jetzt Euro 6 erfüllen? **Antwort:** Nein. Ein neues Kennzeichen beendet die Ausnahme für den bisherigen
Zulassungsinhaber nicht. Als Stichtag der Ausnahme lesen wir den 1. März 2022 (Inkrafttreten der geltenden Fassung). -/
theorem frage_noe_bestand :
    euro6Pflicht ⟨2026, 12, 27⟩ ⟨false, true, true, .neuesKennzeichen, false, true⟩ = some false := by
  decide

end AustrianLawLean.Fragen.TaxiFahrdienst
