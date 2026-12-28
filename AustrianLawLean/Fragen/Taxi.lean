import AustrianLawLean.TaxiOOe.Betrieb
import AustrianLawLean.TaxiNOe.Betrieb
import AustrianLawLean.TaxiSbg.Betrieb
import AustrianLawLean.TaxiTirol.Betrieb

/-!
# Fragen: Taxi-Betriebsordnungen der Länder Oberösterreich, Niederösterreich, Salzburg und Tirol

Beispielfragen an die Module `TaxiOOe.Betrieb`, `TaxiNOe.Betrieb`, `TaxiSbg.Betrieb` und `TaxiTirol.Betrieb`. Die Antworten gelten im Modell (siehe Dateikopf der Module); Wien ist nicht hier, sondern in `GelverkG.Betriebsordnung` beantwortet. Die Beispielzahlen sind ausgedacht. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Taxi

/-! ## Oberösterreich -/

open AustrianLawLean.TaxiOOe.Betrieb in
/-- **Frage:** Mein Taxi in Oberösterreich hat zwei Drehtüren und eine Schiebetür. Reicht das für vier Türen? **Antwort:** Ja. Die Schiebetür kann wie zwei Türen zählen. Eine Drehtür und eine Schiebetür reichen nicht. -/
theorem frage_oo_tueren :
    tuerenGenuegen 2 1 = true ∧ tuerenGenuegen 1 1 = false := by
  decide

open AustrianLawLean.TaxiOOe.Betrieb in
/-- **Frage:** Braucht mein Taxi in einer oberösterreichischen Gemeinde mit genau 100 000 Einwohnern ohne verbindlichen Tarif einen Taxameter? **Antwort:** Nein. Pflicht ist er erst bei mehr als 100 000 Einwohnern oder bei einem verbindlichen Tarif. -/
theorem frage_oo_taxameter :
    fahrpreisanzeigerPflicht 100000 false false = false ∧
      fahrpreisanzeigerPflicht 100001 false false = true := by
  decide

open AustrianLawLean.TaxiOOe.Betrieb in
/-- **Frage:** Ich fahre in Oberösterreich ein Mietauto als Ersatztaxi, das nicht auf mich zugelassen ist, und habe es am 1. März in Betrieb genommen. Darf ich es am 31. März noch einsetzen? **Antwort:** Nein. Die vier Wochen sind dann vorbei, am 29. März ist es offen. Nehmen Sie die Kennzeichentafeln Ihres eigenen Taxis mit. Bringen Sie an der Heckscheibe die vorgeschriebene Aufschrift an. -/
theorem frage_oo_ersatz :
    ersatzfahrzeugInFrist true 31 = some false ∧ ersatzfahrzeugInFrist true 29 = none ∧
      ersatzfahrzeugInFrist true 28 = some true := by
  decide

/-! ## Niederösterreich -/

open AustrianLawLean.TaxiNOe.Betrieb in
/-- **Frage:** Mein Fahrgast in Niederösterreich zahlt 30 Euro mit einem 50-Euro-Schein, ich habe 19 Euro Wechselgeld. Reicht das? **Antwort:** Nein. Sie müssen auf 50 Euro herausgeben können, hier also 20 Euro. -/
theorem frage_noe_wechselgeld :
    wechselgeldNOe 3000 1900 = some false ∧ wechselgeldNOe 3000 2000 = some true := by
  decide

open AustrianLawLean.TaxiNOe.Betrieb in
/-- **Frage:** Darf ich in Niederösterreich mit einem als besetzt gekennzeichneten Taxi außerhalb der Standplätze halten? **Antwort:** Ja, die Taxi-Betriebsordnung erlaubt das. Halte- und Parkverbote gelten weiter. -/
theorem frage_noe_halten :
    haltenNOe false true false = some true := by
  decide

open AustrianLawLean.TaxiNOe.Betrieb in
/-- **Frage:** Ein Kunde ruft mich in Niederösterreich aus einer anderen Gemeinde an, dort gilt kein verbindlicher Tarif. Muss ich fahren? **Antwort:** Nein. Außerhalb Ihrer Standortgemeinde müssen Sie nur fahren, wenn ein verbindlicher Tarif gilt und der Fahrgast in Ihr Taxi an einem Standplatz einsteigt. -/
theorem frage_noe_befoerderung :
    befoerderungspflichtNOe ⟨2026, 12, 27⟩ false false false false = some .nein := by
  decide

/-! ## Salzburg -/

open AustrianLawLean.TaxiSbg.Betrieb in
/-- **Frage:** Mein Taxi in Salzburg ist laut Typenschein 4199 Millimeter lang und hat weder Bestandsschutz noch eine Ausnahme. Darf ich es einsetzen? **Antwort:** Nein. Es braucht mindestens 4200 Millimeter, und dafür zählt der Typenschein. -/
theorem frage_sbg_laenge :
    masseSbg 4199 1560 1300 400 5 false = false ∧ masseSbg 4200 1560 1300 400 5 false = true := by
  decide

open AustrianLawLean.TaxiSbg.Betrieb in
/-- **Frage:** In meiner Salzburger Gemeinde gilt kein verbindlicher Tarif. Darf ich trotzdem einen Fahrpreisanzeiger einbauen? **Antwort:** Nein. Ohne verbindlichen Tarif ist der Einbau nicht zulässig. -/
theorem frage_sbg_fahrpreisanzeiger :
    fahrpreisanzeigerSbg false false = some false := by
  decide

open AustrianLawLean.TaxiSbg.Betrieb in
/-- **Frage:** Ein Fahrgast in Salzburg will mit seinem Assistenzhund ohne Maulkorb mitfahren. Darf ich ihn deshalb ausschließen? **Antwort:** Nein. Assistenzhunde sind davon ausgenommen. Bei einem anderen Hund ohne Maulkorb dürften Sie das. -/
theorem frage_sbg_hund :
    ausschliessbarSbg false true true false = false ∧
      ausschliessbarSbg false true false false = true := by
  decide

/-! ## Tirol -/

open AustrianLawLean.TaxiTirol.Betrieb in
/-- **Frage:** Ich fahre mein Taxi ohne Euro 6 in Tirol seit 2020 selbst und habe es nie abgemeldet. Darf ich es weiter verwenden? **Antwort:** Ja, die fehlende Euro-6-Einstufung steht nicht entgegen. Ein neu in Dienst genommenes Fahrzeug bräuchte dafür eine Befreiung. Alle anderen Vorschriften gelten weiter. -/
theorem frage_tir_euro6 :
    euro6HindertNicht false true false = true ∧ euro6HindertNicht false false false = false := by
  decide

open AustrianLawLean.TaxiTirol.Betrieb in
/-- **Frage:** Darf ich in Tirol nach einem Unfall länger als 30 Kalendertage mit einem Ersatzauto fahren? **Antwort:** Nein. Der erste Tag zählt mit, am 31. Tag ist Schluss. Teilen Sie den Einsatz der Fachgruppe in der Wirtschaftskammer Tirol schriftlich mit. -/
theorem frage_tir_ersatz :
    ersatzTirolInFrist true 30 = some true ∧ ersatzTirolInFrist true 31 = some false := by
  decide

end AustrianLawLean.Fragen.Taxi
