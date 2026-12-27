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
/-- **Frage:** Mein Taxi in Linz hat zwei normale Türen und eine Schiebetür. Reicht das für die Mindestzahl von vier Türen? **Antwort:** Ja, nach der Lesart des Moduls zählt die Schiebetür als zwei Türen (§ 6 Abs 1 Oö. Taxi-BO); eine Drehtür und eine Schiebetür genügen nicht. -/
theorem frage_oo_tueren :
    tuerenGenuegen 2 1 = true ∧ tuerenGenuegen 1 1 = false := by
  decide

open AustrianLawLean.TaxiOOe.Betrieb in
/-- **Frage:** Meine oberösterreichische Gemeinde hat genau 100 000 Einwohner und keinen verbindlichen Tarif. Muss ich einen Taxameter einbauen? **Antwort:** Nein, die Pflicht (§ 11 Abs 1 Oö. Taxi-BO) setzt mehr als 100 000 Einwohner oder einen verbindlichen Tarif voraus; mit 100 001 Einwohnern wäre sie da. -/
theorem frage_oo_taxameter :
    fahrpreisanzeigerPflicht 100000 false false = false ∧
      fahrpreisanzeigerPflicht 100001 false false = true := by
  decide

open AustrianLawLean.TaxiOOe.Betrieb in
/-- **Frage:** Mein Ersatzauto habe ich in Oberösterreich am 1. März in Betrieb genommen. Darf ich es am 31. März noch einsetzen? **Antwort:** Nein, der 31. März ist der 31. Kalendertag; die vier Wochen (§ 27 Abs 1 Oö. Taxi-BO) sind dann in jeder Zählweise vorbei. Für den 29. März ist es offen, bis zum 28. März ist die Frist eingehalten. -/
theorem frage_oo_ersatz :
    ersatzfahrzeugInFrist 31 = some false ∧ ersatzfahrzeugInFrist 29 = none ∧
      ersatzfahrzeugInFrist 28 = some true := by
  decide

/-! ## Niederösterreich -/

open AustrianLawLean.TaxiNOe.Betrieb in
/-- **Frage:** Der Fahrpreis ist 30 Euro, der Fahrgast zahlt mit einem 50-Euro-Schein. Ich habe 19 Euro Wechselgeld. Reicht das? **Antwort:** Nein, nach § 6 Abs 1 NÖ Taxi-BO muss ich auf einen 50-Euro-Schein herausgeben können, also 20 Euro; 19 Euro reichen nicht. -/
theorem frage_noe_wechselgeld :
    wechselgeldNOe 3000 1900 = some false ∧ wechselgeldNOe 3000 2000 = some true := by
  decide

open AustrianLawLean.TaxiNOe.Betrieb in
/-- **Frage:** Ich stehe in Niederösterreich außerhalb der Standplätze, das Taxi ist als besetzt gekennzeichnet. Darf ich nach der Taxi-Betriebsordnung halten? **Antwort:** Ja, nach § 18 Abs 1 NÖ Taxi-BO darf ein Taxi, das besetzt gekennzeichnet ist, außerhalb der Standplätze halten oder parken; die StVO 1960 bleibt daneben anwendbar (VwGH 2010/02/0252, Fassung 1994, Analogie zum gleichen Wortlaut). -/
theorem frage_noe_halten :
    haltenNOe false true false = some true := by
  decide

open AustrianLawLean.TaxiNOe.Betrieb in
/-- **Frage:** Ein Kunde ruft mich in Niederösterreich aus einer anderen Gemeinde an, in der es keinen verbindlichen Tarif und keinen Standplatz gibt. Bin ich verpflichtet zu fahren? **Antwort:** Nein, die Beförderungspflicht nach § 14 Abs 1 NÖ Taxi-BO reicht nur über die Standortgemeinde hinaus, wenn ein verbindlicher Tarif gilt und der Kunde in ein auf einem Standplatz bereitgehaltenes Taxi einsteigt; das gilt ab dem 1. März 2022. -/
theorem frage_noe_befoerderung :
    befoerderungspflichtNOe ⟨2026, 12, 27⟩ false false false = some false := by
  decide

/-! ## Salzburg -/

open AustrianLawLean.TaxiSbg.Betrieb in
/-- **Frage:** Mein Taxi ist laut Typenschein 4199 Millimeter lang, hat keinen Bestandsschutz und keine Ausnahme des Landeshauptmanns. Darf ich es in Salzburg einsetzen? **Antwort:** Nein, nach § 15 Abs 2 lit a der Salzburger Taxi- und Gästewagen-BO sind mindestens 4200 Millimeter Außenlänge nötig, und allein der Typenschein zählt (§ 15 Abs 3); ältere Fahrzeuge (§ 15 Abs 4, § 44) und Ausnahmen nach § 42 sind davon nicht erfasst. -/
theorem frage_sbg_laenge :
    masseSbg 4199 1560 1300 400 5 false = false ∧ masseSbg 4200 1560 1300 400 5 false = true := by
  decide

open AustrianLawLean.TaxiSbg.Betrieb in
/-- **Frage:** In meiner Salzburger Gemeinde gibt es keinen verbindlichen Tarif. Darf ich trotzdem einen Fahrpreisanzeiger einbauen? **Antwort:** Nein, § 24 Abs 2 der Salzburger Taxi- und Gästewagen-BO erklärt den Einbau für unzulässig, wenn kein verbindlicher Tarif festgelegt ist. -/
theorem frage_sbg_fahrpreisanzeiger :
    fahrpreisanzeigerSbg false false = some false := by
  decide

open AustrianLawLean.TaxiSbg.Betrieb in
/-- **Frage:** Ein Fahrgast in Salzburg will mit einem Hund ohne Maulkorb mitfahren, der aber ein Assistenzhund ist. Darf ich ihn ausschließen? **Antwort:** Nein, § 8 Z 2 der Salzburger Taxi- und Gästewagen-BO nimmt Assistenzhunde vom Ausschluss aus. Bei einem anderen Hund ohne Maulkorb wäre der Ausschluss dagegen zulässig (Ja). -/
theorem frage_sbg_hund :
    ausschliessbarSbg false true true false = false ∧
      ausschliessbarSbg false true false false = true := by
  decide

/-! ## Tirol -/

open AustrianLawLean.TaxiTirol.Betrieb in
/-- **Frage:** Ich verwende mein Taxi in Tirol seit 2020 selbst im Taxibetrieb, habe es nie abgemeldet, und es hat keine Euro-6-Zertifizierung. Darf ich es weiterfahren? **Antwort:** Ja, nach § 3 Abs 4 TPBBO 2020 darf ein Fahrzeug, das schon im Taxigewerbe verwendet wird und die Voraussetzungen des Abs 3 nicht erfüllt, durch den bisherigen Zulassungsbesitzer bis zur Abmeldung weiterverwendet werden; eine Ausnahme nach Abs 5 ist hier nicht geprüft. Ein neu in den Dienst genommenes Fahrzeug ohne Euro 6 darf dagegen nur mit einer Befreiung nach Abs 5 eingesetzt werden. -/
theorem frage_tir_euro6 :
    euro6Verwendbar false true false = true ∧ euro6Verwendbar false false false = false := by
  decide

open AustrianLawLean.TaxiTirol.Betrieb in
/-- **Frage:** Nach einem Unfall fahre ich in Tirol mit einem Ersatzauto. Darf ich es im Schadensfall länger als 30 Kalendertage einsetzen? **Antwort:** Nein, höchstens 30 Kalendertage (§ 4 Abs 1 TPBBO 2020; der erste Tag zählt als Tag 1). Am 31. Tag ist es nicht mehr erlaubt. -/
theorem frage_tir_ersatz :
    ersatzTirolInFrist true 30 = some true ∧ ersatzTirolInFrist true 31 = some false := by
  decide

end AustrianLawLean.Fragen.Taxi
