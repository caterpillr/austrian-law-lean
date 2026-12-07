import AustrianLawLean.NoVAG.Abgabe
import AustrianLawLean.VersStG.Motorbezogen
import AustrianLawLean.WrParkG.Parkometer

/-!
# Fall 6.10: Ein neues Auto in Wien: NoVA, Versicherungssteuer und das Parkpickerl

## Sachverhalt

Lena wohnt in Wien und bestellt am 20. November 2026 bei einem Händler einen neuen Benziner (Pkw,
Klasse M1, 110 kW, 133 g/km CO2 nach WLTP, Nettoentgelt 30 000 Euro ohne NoVA und Umsatzsteuer). Der
Kaufvertrag ist unwiderruflich und schriftlich; geliefert und zugelassen wird das Auto im Jänner
2027. Zur Wahl stünde auch ein rein elektrischer Pkw (100 kW, 1 800 kg Eigengewicht, Nettoentgelt
40 000 Euro). Neben dem neuen Auto behält sie ihren alten Pkw (erstmals vor Oktober 2020 zugelassen,
70 kW), beide fahren mit Wechselkennzeichen. Die Versicherung verrechnet monatlich.

Im Februar 2027 stellt Lena das Auto in einer gebührenpflichtigen Kurzparkzone ab, ohne einen
Parkschein zu lösen. Ein Kontrollorgan des Magistrats stellt es fest; es will 90 Euro mit
Organstrafverfügung einheben, ein Kollege meint, 100 Euro seien auch möglich. Später fragt der
Magistrat Lena schriftlich, wem sie das Auto an einem anderen Tag überlassen hatte; sie war selbst
gefahren und antwortet nach drei Wochen, sie habe es niemandem überlassen.

Was zahlt Lena an NoVA, welche Werte darf sie anwenden, was kostet die motorbezogene
Versicherungssteuer (gegenüber dem E-Auto) und was darf das Organ beim Parkvergehen verlangen?

## Was der Fall zeigt

Ein Auto berührt drei Abgaben, die im Gesetz getrennt stehen, aber zusammen gerechnet werden.

* **NoVA mit Altwerten:** Das Auto wird erst 2027 geliefert, der unwiderrufliche schriftliche Vertrag
  liegt aber vor dem 1. Dezember 2026 und die Lieferung vor dem 1. April 2027. Lena darf daher die
  Werte 2026 weiter anwenden (§ 6 Abs 7 letzter Satz NoVAG): 8 % statt 9 % Steuersatz, 2 050 statt
  2 350 Euro NoVA (`lena_nova`). Der Abzugsposten von 350 Euro ist schon drin, ein Malus fällt bei
  133 g/km nicht an (die Malusgrenze liegt bei 155 g/km). Das E-Auto ist nach § 3 Abs 1 Z 1 befreit
  (`lena_elektro_nova`). Die Umsatzsteuer bemisst sich vom Nettoentgelt ohne NoVA
  (`lena_kaufpreis`).
* **Motorbezogene Versicherungssteuer:** Auch das E-Auto ist nicht befreit: Nach § 6 Abs 1 Z 2 lit a
  VersStG zahlt es 35,25 Euro im Monat, der Benziner mit den Abzugsbeträgen des Zulassungsjahres 2027
  65,52 Euro. Mit dem Wechselkennzeichen zahlt Lena nur die höchste der Steuern (`lena_versicherungssteuer`).
* **Parkometer:** Die Organstrafverfügung ist bis 90 Euro möglich, 100 Euro sind es nicht. Die
  Auskunft nach § 2 genügt auch als „niemandem überlassen“, wenn der Zulassungsbesitzer eine
  natürliche Person ist; die Frist von zwei Wochen ab Zustellung ist aber versäumt (`lena_parken`).

## Verwendete Normen

RIS, geltende Fassung am 5. Dezember 2026 (und Fassungen zum 1. Jänner 2027), CC BY 4.0. Der Wortlaut
steht in den importierten Modulen: NoVAG § 1 (`NOR40273764`), § 3 (`NOR40273766`, ab 2027 `NOR40281985`), § 4 (`NOR40273767`),
§ 5 (`NOR40273768`), § 6 (`NOR40279854`); VersStG § 4 (`NOR40268815`), § 6 (`NOR40268817`, ab 2027
`NOR40273612`); Parkometergesetz 2006 § 2 (`LWI40002577`), § 4 (`LWI40018079`), § 5 (`LWI40018080`);
VStG §§ 49a, 50 (über `VStG/Strafverfahren.lean`); UStG § 10 (über `UStG/Steuersatz.lean`).

## Nicht modelliert

* Entstehung der Steuerschuld und Zeitpunkt (§ 7 NoVAG). Die Fassung des § 3 Abs 2 und 3 NoVAG ab 1. Jänner 2027
  (BGBl. I Nr. 104/2026, `NOR40281985`) ändert für den Benziner und das E-Auto nichts (Vorgang 2027 in den Beispielen
  als `vorgangJahr := 2027` gesetzt); sie betrifft Einsatzfahrzeuge (siehe `Aenderungen.lean`).
* Die Steuer vom Versicherungsentgelt (§ 5 VersStG), die Prämie der Haftpflichtversicherung.
* Die Höhe der Parkometerabgabe (Parkometerabgabeverordnung, nicht im RIS), Kurzparkzonen nach § 25
  StVO, Strafbemessung und ordentliches Verfahren; ob die Auskunft Lenkerauskunft nach § 103 Abs 2 KFG
  ist (anderes Gesetz).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Autokauf

open NoVAG VersStG.Motorbezogen WrParkG

/-- Der Benziner: Pkw, 133 g/km, 110 kW, Nettoentgelt 30 000 Euro (Cent). -/
def benziner : Tarif.Fahrzeug :=
  { klasse := .pkw, co2 := some 133, leistungKw := 110, bemessungsgrundlage := 3000000 }

/-- Das E-Auto: CO2-Wert 0 g/km, Nettoentgelt 40 000 Euro. -/
def eAuto : Tarif.Fahrzeug :=
  { klasse := .pkw, co2 := some 0, bemessungsgrundlage := 4000000 }

/-- Die Altwerte-Regel greift: Vertrag am 20. November 2026, Lieferung im Jänner 2027. -/
theorem lena_altwerte : Tarif.altwerteAnwendbar 2026 11 2027 1 = true := by decide

/-- Teil 1: NoVA des Benziners. Mit den Altwerten 2026 (Steuerschuld 2027, Werte 2026): Satz 8 %,
    2 050 Euro. Ohne die Altwerte (Werte 2027): Satz 9 %, 2 350 Euro. Die Altwerte sind für Lena nie
    teurer. -/
theorem lena_nova :
    Tarif.werteJahr 2027 true = 2026 ∧
    Tarif.satzPkw 2026 133 = 8 ∧ Tarif.satzPkw 2027 133 = 9 ∧
    Abgabe.ergebnis (Tarif.werteJahr 2027 true) benziner { vorgangJahr := 2027 } = .steuerpflichtig 205000 ∧
    Abgabe.ergebnis (Tarif.werteJahr 2027 false) benziner { vorgangJahr := 2027 } = .steuerpflichtig 235000 ∧
    Tarif.steuerPkw (Tarif.werteJahr 2027 true) 133 3000000
      ≤ Tarif.steuerPkw (Tarif.werteJahr 2027 false) 133 3000000 := by
  decide

/-- Teil 2: Das E-Auto ist von der NoVA befreit, die Steuerschuld des Benziners trifft bei der
    Lieferung den Händler (§ 4 Z 1). -/
theorem lena_elektro_nova :
    Abgabe.ergebnis 2026 eAuto { vorgangJahr := 2027 } = .befreit .co2Null ∧
    Abgabe.schuldner .lieferung = .unternehmer := by
  decide

/-- Teil 3: Der Kaufpreis des Benziners: 30 000 Euro Entgelt, 6 000 Euro Umsatzsteuer vom Entgelt,
    2 050 Euro NoVA: 38 050 Euro. Beim E-Auto 48 000 Euro (nur Umsatzsteuer). -/
theorem lena_kaufpreis :
    Abgabe.bruttoPreis .normal 3000000 205000 = 3805000 ∧
    Abgabe.bruttoPreis .normal 4000000 0 = 4800000 := by
  decide

/-- Teil 4: Motorbezogene Versicherungssteuer je Monat (Tausendstel Euro), Zulassungsjahr 2027:
    Benziner (110 − 58 = 52 kW und 133 − 94 = 39 g/km, je 0,72 Euro) 65,52 Euro; E-Auto 35,25 Euro
    (nicht befreit); alter Pkw (vor Oktober 2020, 70 kW, nur Altberechnung, mit Zuschlag 10 % bei
    monatlicher Zahlung) 31,37 Euro. Wechselkennzeichen: nur die höchste Steuer, 65,52 Euro. -/
theorem lena_versicherungssteuer :
    (Pkw.verbrennerWltp 2027 110 133).monatlich = 65520 ∧
    (Pkw.elektro 100 1800).monatlich = 35250 ∧
    steuerMonat {} (.elektro 100 1800) .monatlich ≠ 0 ∧
    steuerMonat {} (.verbrennerVor2020 70) .monatlich = 31372 ∧
    wechselkennzeichen [steuerMonat {} (.verbrennerWltp 2027 110 133) .monatlich,
      steuerMonat {} (.verbrennerVor2020 70) .monatlich] = 65520 := by
  decide

/-- Teil 5: Das Parkvergehen (Abgabe nicht entrichtet, § 4 Abs 1): Organstrafverfügung mit 90 Euro ja,
    mit 100 Euro nein. Die Auskunft „niemandem überlassen“ genügt bei einer natürlichen Person, kam
    aber nach drei Wochen (21 Tagen) zu spät. -/
theorem lena_parken :
    Parkometer.organstrafverfuegung .abgabeVerkuerzt 90 true true = true ∧
    Parkometer.organstrafverfuegung .abgabeVerkuerzt 100 true true = false ∧
    Parkometer.auskunftGenuegt true .niemandemUeberlassen = true ∧
    Parkometer.auskunftRechtzeitig .schriftlich false 21 = false ∧
    Parkometer.auskunftRechtzeitig .schriftlich false 14 = true ∧
    Parkometer.organstrafverfuegung .auskunftVerletzt 50 true true = false := by
  decide

end AustrianLawLean.Faelle.Autokauf
