import AustrianLawLean.NoVAG.Abgabe
import AustrianLawLean.VersStG.Motorbezogen
import AustrianLawLean.VersStG.Steuersatz
import AustrianLawLean.VersStG.Steuerschuld
import AustrianLawLean.KfzStG.Berechnung

/-!
# Fall: Ein Pkw-Jahr: NoVA, Versicherungssteuer, motorbezogene Steuer und Kraftfahrzeugsteuer in der Versicherungslücke

**Alle Zahlen und die Person sind erfunden** (Übungsfall ohne Vorbild in der Rechtsprechung; es gibt keine Entscheidung mit Zahlen zu diesem Zusammenspiel). Die Sätze und Tarife sind die des Rechts.

## Sachverhalt

Mara (erfunden) wohnt in Linz und kauft im Jänner 2027 einen neuen Pkw (Klasse M1, Benzin, 90 kW, 120 g/km CO2 nach WLTP, im Jahr 2027 erstmals zugelassen) bei einem Händler; das Nettoentgelt ohne NoVA und
Umsatzsteuer beträgt (erfunden) 25 000 Euro. Die Haftpflichtversicherung kostet (erfunden) 480 Euro Jahresprämie, im Jänner voraus bezahlt. Der Versicherer beendet den Vertrag zum 28. Februar 2027 (Kündigung);
die nicht verbrauchten zehn Zwölftel der Prämie, 400 Euro, werden zurückgezahlt. Der Pkw bleibt zugelassen. Mara schließt erst zum 15. März 2027 eine neue Haftpflichtversicherung ab (Prämie bis Jahresende,
erfunden, 450 Euro, im März bezahlt). Vom 1. bis 14. März 2027 (14 Tage) besteht also keine Versicherung, auf die § 6 VersStG anzuwenden ist.

Was kostet der Pkw im Jahr 2027 an Normverbrauchsabgabe, Versicherungssteuer, motorbezogener Versicherungssteuer und Kraftfahrzeugsteuer?

## Was der Fall zeigt

* **NoVA beim Kauf:** Das neue Auto ist ein Pkw mit 120 g/km; die NoVA beträgt 1 150 Euro (`mara_nova`), Schuldner ist bei der Lieferung der Händler (§ 4 Z 1 NoVAG). Die Zahlen sind der Wert des Moduls `NoVAG.Tarif` für 2027.
* **Versicherungssteuer von der Prämie:** Die Prämie von 480 Euro trägt 11 Prozent, 52,80 Euro (`mara_versst_vertrag_a`). Wird ein Teil zurückgezahlt, erstattet § 9 VersStG auf Antrag die Steuer, die bei Berücksichtigung der Rückzahlung nicht zu erheben gewesen wäre: die Differenz der Steuern, 44,00 Euro
  (nicht 11 Prozent der zurückgezahlten 400 Euro in gerundetem Betrag; hier fallen beide Wege zusammen, `mara_erstattung`). Die zweite Prämie (450 Euro) trägt 49,50 Euro.
* **Motorbezogene Versicherungssteuer nur im Bestand der Versicherung:** Nach § 6 Abs 1 VersStG wird sie für jeden Monat des Bestehens des Versicherungsvertrags geschuldet, 41,76 Euro im Monat für diesen Pkw. In den 14 Tagen der Lücke fällt sie nicht an; der März zählt nur mit den 17 Tagen ab dem 15. März
  (§ 6 Abs 5, Monat zu 30 Tagen, `mara_motorbezogen`). Zusammen für 2027: 11 volle Monate und 17 Tage, 483,02 Euro.
* **Kraftfahrzeugsteuer in der Lücke:** Ohne Haftpflichtversicherung nach § 6 VersStG unterliegt der zugelassene Pkw der Kraftfahrzeugsteuer (§ 1 Abs 1 Z 1 lit c KfzStG), solange keine besteht. Der Monatstarif ist derselbe wie bei der motorbezogenen Versicherungssteuer, 41,76 Euro (die Modelle rechnen in verschiedenen Einheiten, die Beträge sind gleich; `mara_kfzst_luecke`). Für die 14 Tage sind es 19,49 Euro (Monat zu 30 Tagen, angefangene Tage voll, § 5 Abs 5 KfzStG). Im Quartal bis 31. März 2027 selbst zu berechnen, fällig am 15. Mai 2027 (§ 6 Abs 3 Z 2 KfzStG,
  `mara_faelligkeit`). Der Pkw mit Haftpflichtversicherung ist dagegen nicht steuerbar (`mara_nicht_beides`): Entweder zahlt er die motorbezogene Versicherungssteuer oder die Kraftfahrzeugsteuer, nie beides im selben Zeitraum.
* **Summe der Abgaben des Jahres:** 1 710,81 Euro (`mara_summe`).

## Verwendete Normen

RIS, geltende Fassung am 7. Dezember 2026 (und Fassungen zum 1. Jänner 2027), CC BY 4.0. Der Wortlaut steht in den importierten Modulen: NoVAG (`NoVAG.Abgabe`), VersStG § 3 (`NOR40124256`), § 5 (`NOR40268816`), § 6 (`NOR40268817`, ab 2027 `NOR40273612`),
§ 9 (`NOR40007753`, ab 2027 `NOR40273615`); KfzStG § 1 (`NOR40268811`), § 5 (`NOR40273400`, ab 2027 `NOR40273407`), § 6 (`NOR40258736`).

## Nicht modelliert

* Der Anteil der Umsatzsteuer (siehe `Faelle/Autokauf`), die Zeitpunkte der Entstehung der Steuerschuld, die Rückzahlung der motorbezogenen Steuer für die Monate ohne Vertrag (die Prämie ist hier die Jahresprämie, die motorbezogene Steuer ist in ihr nicht enthalten), Zahlweisen-Zuschläge (für das Zulassungsjahr 2027
  nach § 6 Abs 3 nicht zuschlagspflichtig), die Rechtsfolgen der fehlenden Haftpflichtversicherung nach dem KFG (Aufhebung der Zulassung, Strafen), die Fälligkeit der Versicherungssteuer des Versicherers (Anmeldung, `VersStG.Steuerschuld`).
* Dass der Versicherer, nicht Mara, die Versicherungssteuer entrichtet (Mara ist Steuerschuldnerin, der Versicherer haftet und zahlt für ihre Rechnung, `VersStG.Steuerschuld.schuldner_immer_vn`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Pkwjahr

open NoVAG VersStG KfzStG

/-- Der Neuwagen für die NoVA: Pkw, 120 g/km, 90 kW, Nettoentgelt 25 000 Euro (Cent; erfunden). -/
def neuwagen : Tarif.Fahrzeug :=
  { klasse := .pkw, co2 := some 120, leistungKw := 90, bemessungsgrundlage := 2500000 }

/-- Teil 1: NoVA 1 150 Euro, Schuldner bei der Lieferung der Händler. -/
theorem mara_nova :
    Abgabe.ergebnis 2027 neuwagen { vorgangJahr := 2027 } = .steuerpflichtig 115000 ∧
    Abgabe.schuldner .lieferung = .unternehmer := by
  decide

/-- Teil 2: Versicherungssteuer (Cent): Prämie 480 Euro: 52,80 Euro; zweite Prämie 450 Euro: 49,50 Euro. -/
theorem mara_versst_vertrag_a :
    Steuersatz.Versicherung.andere.steuer .beide 48000 = 5280 ∧
    Steuersatz.Versicherung.andere.steuer .beide 45000 = 4950 := by
  decide

/-- Teil 3: Erstattung nach § 9: von 480 Euro werden 400 Euro zurückgezahlt: erstattet werden 52,80 minus 8,80 (Steuer auf die verbleibenden 80 Euro) gleich 44,00 Euro. -/
theorem mara_erstattung :
    Steuerschuld.erstattung 48000 40000 1100 false false = 4400 ∧
    Steuersatz.Versicherung.andere.steuer .beide 8000 = 880 := by
  decide

/-- Der Pkw für die motorbezogene Versicherungssteuer: Benzin, Zulassungsjahr 2027, 90 kW, 120 g/km. -/
def pkwMotor : Motorbezogen.Pkw := .verbrennerWltp 2027 90 120

/-- Teil 4: Motorbezogene Versicherungssteuer (Tausendstel Euro): 41,76 Euro im Monat; Jänner und Februar, April bis Dezember je voll (11 Monate), März nur 17 Tage: 11 mal 41,76 plus 17/30 von 41,76 gleich 483,024 Euro, gerundet 483,02 Euro. In der Lücke (14 Tage) keine. -/
theorem mara_motorbezogen :
    pkwMotor.monatlich = 41760 ∧
    11 * pkwMotor.monatlich + Motorbezogen.anteilig pkwMotor.monatlich 17 = 483024 ∧
    Motorbezogen.inCent (11 * pkwMotor.monatlich + Motorbezogen.anteilig pkwMotor.monatlich 17) = 48302 := by
  decide

/-- Teil 5: Kraftfahrzeugsteuer für die Lücke: derselbe Pkw zahlt 417 600 ZE (Zehntausendstel Euro) je Monat, das sind 41,76 Euro, wie bei der motorbezogenen Versicherungssteuer.
    14 Tage davon: 194 880 ZE gleich 19,488 Euro, gerundet 19,49 Euro. -/
theorem mara_kfzst_luecke :
    Steuersatz.pkwWltp 2027 90 120 = 417600 ∧
    Steuersatz.tagesanteil (Steuersatz.pkwWltp 2027 90 120) 14 = 194880 ∧
    Berechnung.abgabeCent (Steuersatz.tagesanteil (Steuersatz.pkwWltp 2027 90 120) 14) = 1949 := by
  decide

/-- Teil 6: Der Pkw mit Haftpflichtversicherung nach § 6 VersStG ist nicht steuerbar nach dem KfzStG, ohne sie steuerpflichtig: nie beides (Fahrzeug 1 600 kg, inländisch zugelassen). -/
theorem mara_nicht_beides :
    Steuerpflicht.ergebnis Steuerpflicht.pkwVersichert Steuerpflicht.Befreiung.keine = .nichtSteuerbar ∧
    Steuerpflicht.ergebnis Steuerpflicht.pkwOhneVersicherung Steuerpflicht.Befreiung.keine = .steuerpflichtig := by
  decide

/-- Teil 7: Fälligkeit der Kraftfahrzeugsteuer für das erste Quartal 2027: 15. Mai 2027. -/
theorem mara_faelligkeit : Berechnung.faelligkeitQuartal 2027 1 = ⟨2027, 5, 15⟩ := by decide

/-- Summe der Abgaben 2027 in Cent: NoVA 1 150,00 Euro; Versicherungssteuer 52,80 minus 44,00 plus 49,50 gleich 58,30 Euro; motorbezogene Versicherungssteuer 483,02 Euro; Kraftfahrzeugsteuer 19,49 Euro:
    zusammen 1 710,81 Euro. -/
theorem mara_summe :
    115000 + (Steuersatz.Versicherung.andere.steuer .beide 48000 - Steuerschuld.erstattung 48000 40000 1100 false false
      + Steuersatz.Versicherung.andere.steuer .beide 45000)
    + Motorbezogen.inCent (11 * pkwMotor.monatlich + Motorbezogen.anteilig pkwMotor.monatlich 17)
    + Berechnung.abgabeCent (Steuersatz.tagesanteil (Steuersatz.pkwWltp 2027 90 120) 14) = 171081 := by
  decide

end AustrianLawLean.Faelle.Pkwjahr
