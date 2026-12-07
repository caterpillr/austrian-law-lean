import AustrianLawLean.VersStG.Motorbezogen

/-!
# Kraftfahrzeugsteuer: die Steuer je Monat (§ 5 KfzStG 1992)

Fassung: RIS, geltende Fassung vom 7. Dezember 2026, CC BY 4.0. KfzStG 1992 § 5 (`NOR40273400`, bis 31. Dezember 2026; ab 1. Jänner 2027 `NOR40273407`, nur
für elektrische Krafträder anders), § 11 Abs 1 Z 15 (`NOR40273401`, Inkrafttreten). Gesetzesnummer 10004742.

Zitate:
* **§ 5 Abs 1 Z 1 lit a KfzStG, Fassung bis 31. Dezember 2026** (elektrische Krafträder): „Die Steuer beträgt je Monat bei 1. Kraftfahrzeugen der
  Klassen L1e, L2e, L3e, L4e und L5e mit a) rein elektrischem Antrieb 0,50 Euro je Kilowatt der um 5 Kilowatt verringerten Leistung des Elektromotors in
  Kilowatt; es sind mindestens 4 Kilowatt anzusetzen;“
* **§ 5 Abs 1 Z 1 lit a KfzStG, Fassung ab 1. Jänner 2027** (`NOR40273407`): „a) rein elektrischem Antrieb 0,40 Euro je Kilowatt der um 5 Kilowatt
  verringerten Leistung des Elektromotors in Kilowatt sowie 0,04 Euro je Kilogramm des um 225 Kilogramm verringerten Eigengewichts in Kilogramm; es sind
  aber mindestens 4 Kilowatt und mindestens 10 Kilogramm anzusetzen, höchstens aber 40 Euro;“
* **§ 5 Abs 1 Z 1 lit b KfzStG** (Krafträder mit anderem Antrieb): „b) anderem Antrieb, die aa) vor dem 1. Oktober 2020 erstmalig zugelassen wurden, je
  Kubikzentimeter Hubraum 0,0275 Euro; bb) nach dem 30. September 2020 erstmalig zugelassen werden, 0,014 Euro je Kubikzentimeter des um 52 Kubikzentimeter
  verringerten Hubraums sowie 0,20 Euro je Gramm des um 52 verringerten Wertes der CO 2 -Emissionen in Gramm pro Kilometer gemäß Abs. 2 Z 1; es sind
  mindestens 10 Gramm pro Kilometer anzusetzen;“
* **§ 5 Abs 1 Z 2 lit a und lit c KfzStG** (Pkw bis 3,5 t, rein elektrisch, und nach dem 30. September 2020 erstmals zugelassen mit CO2-Wert nach WLTP):
  der Wortlaut ist derselbe wie in § 6 Abs 1 Z 2 lit a und lit c VersStG (siehe `VersStG.Motorbezogen`): „a) rein elektrischem Antrieb je Kilowatt der um 45
  Kilowatt verringerten Leistung des Elektromotors in Kilowatt – für die ersten 35 Kilowatt 0,25 Euro, – für die nächsten 25 Kilowatt 0,35 Euro, – und für die
  darüber hinausgehenden Kilowatt 0,45 Euro; es sind aber mindestens 10 Kilowatt anzusetzen; sowie je Kilogramm des um 900 Kilogramm verringerten
  Eigengewichts in Kilogramm – für die ersten 500 Kilogramm 0,015 Euro, – für die nächsten 700 Kilogramm 0,030 Euro, – und für die darüber hinausgehenden
  Kilogramm 0,045 Euro; es sind aber mindestens 200 Kilogramm anzusetzen;“ und „bb) nicht extern aufladbarem Hybridelektroantrieb sowie Fremd- oder
  Selbstzündungsmotor (Verbrennungsmotor) – 0,72 Euro je Kilowatt der um einen Abzugsbetrag gemäß sublit. cc erster Teilstrich verringerten Leistung des
  Verbrennungsmotors in Kilowatt sowie – 0,72 Euro je Gramm des um einen Abzugsbetrag gemäß sublit. cc zweiter Teilstrich verringerten Wertes der
  kombinierten CO 2 -Emissionen in Gramm pro Kilometer gemäß Abs. 2 Z 2; es sind aber mindestens 5 Kilowatt und mindestens 5 Gramm pro Kilometer
  anzusetzen;“ (Abzugsbeträge je Jahr der Erstzulassung wörtlich wie in § 6 Abs 1 Z 2 lit c sublit cc VersStG, Tabelle in `VersStG.Motorbezogen`).
* **§ 5 Abs 1 Z 2 lit b und lit d KfzStG** (Pkw bis 3,5 t, Verbrennungsmotor, ohne WLTP-Wert oder vor dem 1. Oktober 2020 erstmals zugelassen): „b) anderem
  Antrieb, die vor dem 1. Oktober 2020 erstmalig zugelassen wurden, je Kilowatt der um 24 Kilowatt verringerten Leistung des Verbrennungsmotors in Kilowatt –
  für die ersten 66 Kilowatt 0,682 Euro, – für die weiteren 20 Kilowatt 0,726 Euro, – und für die darüber hinausgehenden Kilowatt 0,825 Euro, aber mindestens
  6,82 Euro;“ und „d) anderem Antrieb, die nach dem 30. September 2020 erstmalig zugelassen werden und für welche die CO 2 -Emissionen nicht gemäß Abs. 2 Z 2
  ermittelt wurden, je Kilowatt der um 24 Kilowatt verringerten Leistung des Verbrennungsmotors in Kilowatt – für die ersten 66 Kilowatt 0,682 Euro, – für die
  weiteren 20 Kilowatt 0,726 Euro, – und für die darüber hinausgehenden Kilowatt 0,825 Euro, aber mindestens 6,82 Euro;“
* **§ 5 Abs 1 Z 3 KfzStG** (Wohnmobile der Aufbauart „SA“ und alle übrigen Kraftfahrzeuge bis 3,5 t): „3. für Wohnmobile der Klasse M1 und Aufbauart „SA“ bei
  denen das Basisfahrzeug ein Kraftfahrzeug der Klasse N ist, sowie für alle übrigen Kraftfahrzeuge jeweils mit einem höchsten zulässigen Gesamtgewicht bis
  3,5 Tonnen mit a) rein elektrischem Antrieb, je Kilowatt der um 16 Kilowatt verringerten Leistung des Elektromotors in Kilowatt – für die ersten 66 Kilowatt
  0,682 Euro, – für die weiteren 20 Kilowatt 0,726 Euro, – und für die darüber hinausgehenden Kilowatt 0,825 Euro, aber mindestens 6,82 Euro, höchstens aber 80
  Euro;“ (lit b aa für die Wohnmobile ohne Höchstbetrag, lit b bb und lit c mit „höchstens aber 80 Euro“, Sätze 0,682, 0,726 und 0,825 Euro, mindestens 6,82
  Euro).
* **§ 5 Abs 1 Z 4 KfzStG** (schwere Kraftfahrzeuge): „4. Kraftfahrzeugen mit einem höchsten zulässigen Gesamtgewicht von mehr als 3,5 Tonnen für jede angefangene
  Tonne höchstes zulässiges Gesamtgewicht – bei Fahrzeugen mit einem höchsten zulässigen Gesamtgewicht bis zu 12 Tonnen 1,55 Euro, mindestens 15 Euro; – bei
  Fahrzeugen mit einem höchsten zulässigen Gesamtgewicht von mehr als 12 Tonnen bis zu 18 Tonnen 1,70 Euro; – bei Fahrzeugen mit einem höchsten zulässigen
  Gesamtgewicht von mehr als 18 Tonnen 1,90 Euro, höchstens 80 Euro, bei Anhängern höchstens 66 Euro. Bei Sattelanhängern ist das kraftfahrrechtlich höchste
  zulässige Gesamtgewicht um die Sattellast zu verringern.“
* **§ 5 Abs 3 KfzStG** (Ausschnitt): „Bruchteile von Kilowatt oder Gramm pro Kilometer sind auf volle Kilowatt oder Gramm pro Kilometer aufzurunden. Fehlt eine
  entsprechende Eintragung, ist bei Kraftfahrzeugen gemäß Abs. 1“ und „9. Z 4 ein höchstes zulässiges Gesamtgewicht von 8 Tonnen anzusetzen.“
* **§ 5 Abs 4 KfzStG:** „Die Steuer gemäß Abs. 1 Z 2 lit. b sowie Abs. 1 Z 3 lit. b sublit. aa erhöht sich für Kraftfahrzeuge, die mit einem Fremdzündungsmotor
  ausgestattet sind und vor dem 1. Jänner 1987 erstmals im Inland zum Verkehr zugelassen wurden, um 20%, sofern nicht nachgewiesen wird, dass das
  Kraftfahrzeug die gemäß § 1d Abs. 1 Z 3 Kategorie A oder B der Kraftfahrgesetz-Durchführungsverordnung 1967, BGBl. Nr. 399/1967, in der Fassung BGBl. Nr.
  579/1991, vorgeschriebenen Schadstoffgrenzwerte einhält.“
* **§ 5 Abs 5 und 6 KfzStG:** „Zur Berechnung der Steuer ist der Monat mit 30 Tagen anzusetzen. Angefangene Tage zählen als volle Tage.“ und „Für ein in einem
  ausländischen Zulassungsverfahren zugelassenes Kraftfahrzeug, das vorübergehend im Inland benützt wird, beträgt der Tagessteuersatz für: 1. Krafträder 1,10
  Euro; 2. Personenkraftwagen und Kombinationskraftwagen 2,20 Euro; 3. alle übrigen Kraftfahrzeuge 13 Euro.“
* **§ 11 Abs 1 Z 15 KfzStG** (Inkrafttreten): „§ 5 Abs. 1 Z 1 lit. a und Abs. 3 Z 1, jeweils in der Fassung des Bundesgesetzes BGBl. I Nr. 97/2025, treten mit 1.
  Jänner 2027 in Kraft. § 5 Abs. 1 Z 2 lit. a in der Fassung des Bundesgesetzes BGBl. I Nr. 97/2025 tritt mit 1. Jänner 2026 in Kraft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "KfzStG 1992 §5" --gericht Vwgh` (0 Treffer), ebenso Justiz und Vfgh (je 0 Treffer). Zur Berechnung der Steuer nach § 5 gibt es keine
Rechtssätze im RIS; das Modul setzt den Wortlaut um. Zur Steuerpflicht siehe `KfzStG.Steuerpflicht`.

## Befunde

* **Die Stufentarife für Pkw bis 3,5 t sind zwischen KfzStG und VersStG nicht dieselben:** Bei Pkw vor dem 1. Oktober 2020 (Z 2 lit b) ist die Steuer nach dem
  KfzStG genau ein Zehntel höher als die motorbezogene Versicherungssteuer (`pkw_alt_zehn_prozent_mehr`: 0,682 statt 0,62 Euro und so fort); für Pkw ohne WLTP-Wert
  (Z 2 lit d) sind die Sätze nach dem KfzStG nie niedriger (`pkw_ohne_co2_nie_billiger`: 0,682, 0,726, 0,825 Euro statt 0,65, 0,70, 0,79 Euro im VersStG). Die Sätze für
  Elektro-Pkw (Z 2 lit a) und für Pkw mit WLTP-Wert (Z 2 lit c) sind in beiden Gesetzen dieselben (`pkw_elektro_wie_versst`, `pkw_wltp_wie_versst`). Das KfzStG gilt für
  Pkw (ebenso für Krafträder und die übrigen Kraftfahrzeuge bis 3,5 t außer Zugmaschinen) nur, wenn keine Haftpflichtversicherung besteht, auf die § 6 VersStG anzuwenden ist, die Fahrzeuge ausländisch zugelassen sind oder widerrechtlich verwendet werden (siehe `KfzStG.Steuerpflicht`); mit Haftpflichtversicherung zahlen sie die motorbezogene Versicherungssteuer.
* **Bei schweren Fahrzeugen gilt der Satz der Gewichtsklasse für alle Tonnen, nicht je Stufe:** Ein Fahrzeug mit 12 Tonnen höchstem zulässigem Gesamtgewicht
  zahlt 18,60 Euro im Monat, eines mit 12,001 Tonnen (13 angefangene Tonnen) 22,10 Euro und eines mit 18 Tonnen 30,60 Euro, eines mit 18,001 Tonnen 36,10 Euro
  (`schwer_sprung_12`, `schwer_sprung_18`). Dennoch zahlt ein schwereres Fahrzeug nie weniger (`schwer_monoton`). Das Mindestentgelt von 15 Euro gilt bis 9 Tonnen
  (`schwer_mindestens_bis_9_t`), der Höchstbetrag von 80 Euro (Anhänger 66 Euro) wird bei 43 (Anhänger 35) angefangenen Tonnen erreicht (`schwer_deckel`,
  `schwer_deckel_erreicht`).
* **Elektrische Krafträder: die Fassung ab 1. Jänner 2027 rechnet auch mit dem Eigengewicht und deckelt bei 40 Euro (`krad_elektro_2027_deckel`):** Bis 31. Dezember
  2026 gilt 0,50 Euro je kW über 5 kW ohne Höchstbetrag (`krad_elektro_2026_ohne_deckel`). Für ein leichtes Kraftrad mit 25 kW und 220 kg sinkt die Steuer von 10,00
  auf 8,40 Euro, für ein Kraftrad mit 60 kW und 300 kg von 27,50 auf 25,00 Euro (`krad_elektro_beispiele`); für ein schweres Kraftrad mit 100 kW und 400 kg steigt sie
  nicht, weil bei 40 Euro Schluss ist (`krad_elektro_2027_deckel`).

**Annahmen und Lesarten:** (1) Die Mindestwerte die Wendung ‚es sind aber mindestens X anzusetzen‘ (Kilowatt, Kilogramm, Gramm pro Kilometer) gelten als Untergrenze des
*verringerten* Wertes, wie in `VersStG.Motorbezogen`; der Wortlaut lässt auch die Untergrenze der unverminderten Leistung zu. Rechtsprechung: keine (siehe oben).
(2) Die Einheit ist das Zehntausendstel Euro (0,0275 Euro je Kubikzentimeter verlangt eine Stelle mehr als bei der motorbezogenen Versicherungssteuer); `inCentZE` rundet
nach § 204 Abs 1 BAO (Beträge ab 0,5 Cent aufrunden), und zwar die Summe, nicht jeden Monatsbetrag (`NOR40246305`). `tagesanteil` schneidet den Teilbetrag auf ein Zehntausendstel Euro ab; für einen einzelnen Teilbetrag
ändert das die Rundung auf Cent nicht (`inCentZE_tagesanteil`), für die Summe mehrerer Teilbeträge schon (`tagesanteil_summe_abgeschnitten`): dafür `tagesanteil30` und `inCentZE30`. (3) Die Gewichtsklasse bei Z 4 richtet sich nach dem
Gewicht in Kilogramm, die Zahl der Tonnen nach den angefangenen Tonnen (aufgerundet), beides stimmt überein (`schwer_klasse_wie_tonnen`). Der Satz und die Grenzen
gelten für das Gewicht nach Abzug der Sattellast; ob die Schwelle von 3,5 Tonnen vor oder nach dem Abzug gilt, regelt das Gesetz nicht (das Modul rechnet nur
die Steuer, die Schwelle prüft `KfzStG.Steuerpflicht` am kraftfahrrechtlichen Gewicht). (4) Der Satz der Fassung ab 1. Jänner 2027 für elektrische Krafträder gilt nach § 11
Abs 1 Z 15 für alle Zeiträume ab diesem Tag; eine Übergangsregel für Altverträge wie bei der motorbezogenen Versicherungssteuer (`VersStG.Kraftraeder`) kennt das
KfzStG nicht, denn dort entsteht die Steuer nicht aus einem Versicherungsvertrag.

## Nicht modelliert

* Die Ersatzwerte bei fehlender Eintragung in der Zulassungsbescheinigung außer für Z 4 (Abs 3 Z 1 bis 8), die Umrechnung der Leistung nach dem Maß- und
  Eichgesetz (Abs 3 Satz 2), die Bestimmung der CO2-Werte nach WMTC und WLTP (Abs 2); die Verordnungsermächtigung für höhere Tagessteuersätze bei
  Fahrzeugen mit ausländischem Kennzeichen (Abs 7) und eine solche Verordnung.
* Die Einteilung in Fahrzeugklassen (§ 3 KFG 1967, § 9 Abs 2 KfzStG): Die Klasse ist Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.KfzStG.Steuersatz

open VersStG.Motorbezogen

/-! ## Einheit und Rundung -/

/-- Rundung der Summe auf volle Cent (§ 204 Abs 1 BAO: unter 0,5 Cent ab-, ab 0,5 Cent aufrunden), aus Zehntausendstel Euro (100 Einheiten sind 1 Cent). -/
def inCentZE (ze : Nat) : Nat := (ze + 50) / 100

/-! ## Z 2: Pkw bis 3,5 Tonnen -/

/-- § 5 Abs 1 Z 2 lit a KfzStG: Pkw, rein elektrisch, Zehntausendstel Euro je Monat: kW-Teil (Leistung minus 45, mindestens 10 kW, Stufen 35 und 25 kW zu 0,25, 0,35, darüber
    0,45 Euro) und Gewichtsteil (Eigengewicht minus 900 kg, mindestens 200 kg, Stufen 500 und 700 kg zu 0,015, 0,030, darüber 0,045 Euro). -/
def pkwElektro (kw kg : Nat) : Nat :=
  10 * (stufen (max (kw - 45) 10) 35 25 250 350 450 + stufen (max (kg - 900) 200) 500 700 15 30 45)

/-- § 5 Abs 1 Z 2 lit b KfzStG: Pkw, anderer Antrieb, vor dem 1. Oktober 2020 erstmals zugelassen: Leistung minus 24 kW, Stufen 66 und 20 kW zu 0,682, 0,726, darüber 0,825
    Euro, mindestens 6,82 Euro (Zehntausendstel Euro je Monat). -/
def pkwAlt (kw : Nat) : Nat := 10 * max 6820 (stufen (kw - 24) 66 20 682 726 825)

/-- § 5 Abs 1 Z 2 lit d KfzStG: Pkw, anderer Antrieb, nach dem 30. September 2020 erstmals zugelassen, CO2-Wert nicht nach Abs 2 Z 2 ermittelt: dieselben Sätze wie lit b
    (0,682, 0,726, 0,825 Euro, mindestens 6,82 Euro). -/
def pkwOhneCo2 (kw : Nat) : Nat := 10 * max 6820 (stufen (kw - 24) 66 20 682 726 825)

/-- § 5 Abs 1 Z 2 lit c sublit bb KfzStG: nach dem 30. September 2020 erstmals zugelassen, CO2-Wert nach WLTP, nicht extern aufladbar: 0,72 Euro je kW der um den Abzugsbetrag des
    Jahres der Erstzulassung verringerten Leistung (mindestens 5 kW) und 0,72 Euro je g/km des um den Abzugsbetrag verringerten Wertes (mindestens 5 g/km). -/
def pkwWltp (jahr kw co2 : Nat) : Nat :=
  10 * (720 * max (kw - abzugKw jahr) 5 + 720 * max (co2 - abzugCo2 jahr) 5)

/-- § 5 Abs 1 Z 2 lit c sublit aa KfzStG: extern aufladbarer Hybrid: wie `pkwWltp`, aber mit dem Abzugsbetrag für das gewichtet kombinierte CO2 (dritter Teilstrich). -/
def pkwHybrid (jahr kw co2gewichtet : Nat) : Nat :=
  10 * (720 * max (kw - abzugKw jahr) 5 + 720 * max (co2gewichtet - abzugGewichtet jahr) 5)

/-! ## Z 3: Wohnmobile der Aufbauart SA und übrige Kraftfahrzeuge bis 3,5 Tonnen -/

/-- Die Fälle des § 5 Abs 1 Z 3 KfzStG. -/
inductive Uebrige where
  /-- Z 3 lit a: rein elektrischer Antrieb, Leistung des Elektromotors (kW). -/
  | elektro (kw : Nat)
  /-- Z 3 lit b sublit aa: Wohnmobil der Aufbauart SA, anderer Antrieb, vor dem 1. Oktober 2020 erstmals zugelassen, Leistung (kW); ohne Höchstbetrag. -/
  | wohnmobilAlt (kw : Nat)
  /-- Z 3 lit b sublit bb: übrige Kraftfahrzeuge, anderer Antrieb, vor dem 1. Oktober 2020 erstmals zugelassen, Leistung (kW). -/
  | alt (kw : Nat)
  /-- Z 3 lit c: anderer Antrieb, nach dem 30. September 2020 erstmals zugelassen, Leistung (kW). -/
  | neu (kw : Nat)
  deriving DecidableEq, Repr

/-- Z 3: Leistung minus `abzug` kW (kW-Stufen 66 und 20 zu 0,682, 0,726, darüber 0,825 Euro), mindestens 6,82 Euro (Zehntausendstel Euro je Monat, ohne Deckel). -/
def uebrigeStufen (abzug kw : Nat) : Nat := max 6820 (stufen (kw - abzug) 66 20 682 726 825)

/-- Die Steuer je Monat für Z 3 in Zehntausendstel Euro (Höchstbetrag 80 Euro bei lit a, lit b bb und lit c; keiner bei lit b aa). -/
def Uebrige.monatlich : Uebrige → Nat
  | .elektro kw => 10 * min 80000 (uebrigeStufen 16 kw)
  | .wohnmobilAlt kw => 10 * uebrigeStufen 24 kw
  | .alt kw => 10 * min 80000 (uebrigeStufen 24 kw)
  | .neu kw => 10 * min 80000 (uebrigeStufen 24 kw)

/-- § 5 Abs 4 KfzStG: Zuschlag von 20 % für Fahrzeuge mit Fremdzündungsmotor, die vor dem 1. Jänner 1987 erstmals im Inland zugelassen wurden, wenn nicht nachgewiesen wird,
    dass sie die Schadstoffgrenzwerte der Kategorie A oder B einhalten; er gilt nur für Z 2 lit b und Z 3 lit b sublit aa (hier Parameter `betroffen`). -/
def altfahrzeugZuschlag (betroffen vorAb1987 fremdzuendung grenzwerteNachgewiesen : Bool) (betrag : Nat) : Nat :=
  if betroffen && vorAb1987 && fremdzuendung && !grenzwerteNachgewiesen then betrag * 120 / 100 else betrag

/-! ## Z 1: Krafträder -/

/-- Die Fassung des § 5 Abs 1 Z 1 lit a KfzStG: bis 31. Dezember 2026 und ab 1. Jänner 2027 (BGBl. I Nr. 97/2025). -/
inductive Fassung where
  | bis2026
  | ab2027
  deriving DecidableEq, Repr

/-- Z 1 lit a: elektrisches Kraftrad. Bis 2026: 0,50 Euro je kW über 5 kW, mindestens 4 kW. Ab 2027: 0,40 Euro je kW über 5 kW (mindestens 4 kW) und 0,04 Euro je kg Eigengewicht über
    225 kg (mindestens 10 kg), höchstens 40 Euro (Zehntausendstel Euro je Monat). -/
def kradElektro : Fassung → Nat → Nat → Nat
  | .bis2026, kw, _ => 5000 * max (kw - 5) 4
  | .ab2027, kw, kg => min 400000 (4000 * max (kw - 5) 4 + 400 * max (kg - 225) 10)

/-- Z 1 lit b sublit aa: Kraftrad, anderer Antrieb, vor dem 1. Oktober 2020 erstmals zugelassen: 0,0275 Euro je Kubikzentimeter Hubraum. -/
def kradVerbrennerAlt (ccm : Nat) : Nat := 275 * ccm

/-- Z 1 lit b sublit bb: Kraftrad, anderer Antrieb, nach dem 30. September 2020 erstmals zugelassen: 0,014 Euro je Kubikzentimeter des um 52 verringerten Hubraums und 0,20
    Euro je Gramm des um 52 verringerten CO2-Wertes (mindestens 10 g/km, Lesart: für den verringerten Wert). -/
def kradVerbrennerNeu (ccm co2 : Nat) : Nat := 140 * (ccm - 52) + 2000 * max (co2 - 52) 10

/-! ## Z 4: schwere Kraftfahrzeuge und Anhänger -/

/-- Angefangene Tonnen (§ 5 Abs 1 Z 4: „für jede angefangene Tonne“): das Gewicht in Kilogramm, aufgerundet auf volle Tonnen. -/
def tonnen (kg : Nat) : Nat := (kg + 999) / 1000

/-- Das Gewicht für die Steuer: das höchste zulässige Gesamtgewicht (kg), bei Sattelanhängern um die Sattellast verringert (§ 5 Abs 1 Z 4 letzter Satz). -/
def gewichtFuerSteuer (hzggKg sattellastKg : Nat) : Nat := hzggKg - sattellastKg

/-- § 5 Abs 1 Z 4: Zehntausendstel Euro je Monat für ein Fahrzeug mit `kg` Gesamtgewicht: je angefangene Tonne 1,55 Euro (bis 12 t, mindestens 15 Euro), 1,70 Euro (über 12 t bis 18 t)
    oder 1,90 Euro (über 18 t), insgesamt höchstens 80 Euro, bei Anhängern höchstens 66 Euro. Der Satz der Klasse gilt für alle Tonnen. -/
def schwerMonat (kg : Nat) (anhaenger : Bool) : Nat :=
  min (if kg ≤ 12000 then max 150000 (15500 * tonnen kg)
    else if kg ≤ 18000 then 17000 * tonnen kg
    else 19000 * tonnen kg) (if anhaenger then 660000 else 800000)

/-- § 5 Abs 3 Z 9: fehlt die Eintragung des höchsten zulässigen Gesamtgewichts, sind 8 Tonnen anzusetzen. -/
def schwerOhneEintragung (anhaenger : Bool) : Nat := schwerMonat 8000 anhaenger

/-! ## Zeitanteil und Tagessteuersatz (Abs 5 und 6) -/

/-- Abs 5: für `tage` Tage (angefangene Tage zählen als volle) der anteilige Betrag des Monatsbetrags, der Monat zu 30 Tagen; mehr als 30 Tage ergeben den Monatsbetrag. Der Teilbetrag ist auf ein Zehntausendstel Euro abgeschnitten (nur für einen einzelnen Teilbetrag vor der Cent-Rundung brauchbar; mehrere Teilbeträge siehe `tagesanteil30`). -/
def tagesanteil (monatlich tage : Nat) : Nat := monatlich * min tage 30 / 30

/-- Wie `tagesanteil`, aber ohne Abschneiden: der Teilbetrag in Dreißigstel Zehntausendstel Euro (Monatsbetrag mal Tage, höchstens 30). Mehrere Teilbeträge werden in dieser Einheit addiert und danach mit `inCentZE30` einmal gerundet. -/
def tagesanteil30 (monatlich tage : Nat) : Nat := monatlich * min tage 30

/-- Rundung der Summe auf volle Cent (§ 204 Abs 1 BAO) aus Dreißigsteln von Zehntausendsteln Euro (3 000 Einheiten sind 1 Cent). -/
def inCentZE30 (d : Nat) : Nat := (d + 1500) / 3000

/-- Die Fahrzeugarten des Tagessteuersatzes (Abs 6): Krafträder, Personenkraftwagen und Kombinationskraftwagen, alle übrigen Kraftfahrzeuge. -/
inductive TagesArt where
  | kraftrad
  | pkw
  | uebrige
  deriving DecidableEq, Repr

/-- Abs 6: Tagessteuersatz für ein ausländisch zugelassenes, vorübergehend im Inland benütztes Kraftfahrzeug (1,10, 2,20 und 13 Euro), Zehntausendstel Euro. -/
def tagessatz : TagesArt → Nat
  | .kraftrad => 11000
  | .pkw => 22000
  | .uebrige => 130000

/-! ## Beispiele (alle Ausgänge) -/

/-- Pkw vor Oktober 2020, 70 kW: 46 kW zu 0,682 Euro = 31,372 Euro; die motorbezogene Versicherungssteuer (0,62 Euro) wäre 28,52 Euro (`verbrennerAlt 70`). -/
example : pkwAlt 70 = 313720 ∧ 10 * verbrennerAlt 70 = 285200 := by decide

/-- Pkw 2026 mit 110 kW und 133 g/km (WLTP): 62,64 Euro im Monat wie nach § 6 VersStG. -/
example : pkwWltp 2026 110 133 = 626400 ∧ pkwWltp 2026 110 133 = 10 * verbrenner 2026 110 133 := by decide

/-- Mindestwerte: 6,82 Euro und 5 kW plus 5 g/km (7,20 Euro). -/
example : pkwAlt 30 = 68200 ∧ pkwOhneCo2 30 = 68200 ∧ pkwWltp 2026 50 90 = 72000 := by decide

/-- Hybrid 2026: 90 kW, 30 g/km gewichtet: (90 − 59) · 0,72 + (30 − 24) · 0,72 = 26,64 Euro. -/
example : pkwHybrid 2026 90 30 = 266400 := by decide

/-- Elektro-Pkw, 100 kW, 1 800 kg: 35,25 Euro wie nach § 6 VersStG. -/
example : pkwElektro 100 1800 = 352500 := by decide

/-- Z 3 lit a bis c: 100 kW elektrisch 58,08 Euro (84 kW: 66 zu 0,682 = 45,012 Euro und 18 zu 0,726 = 13,068 Euro), Deckel bei 80 Euro; das Wohnmobil hat keinen Deckel. -/
example : (Uebrige.elektro 100).monatlich = 580800 ∧ (Uebrige.elektro 300).monatlich = 800000 ∧
    (Uebrige.alt 20).monatlich = 68200 ∧ (Uebrige.wohnmobilAlt 300).monatlich > 800000 ∧
    (Uebrige.neu 300).monatlich = 800000 := by decide

/-- Zuschlag Abs 4: Fahrzeug vor 1987 mit Fremdzündungsmotor ohne Nachweis der Grenzwerte: plus 20 %; mit Nachweis oder bei anderem Fahrzeug nicht. -/
example : altfahrzeugZuschlag true true true false 100000 = 120000 ∧
    altfahrzeugZuschlag true true true true 100000 = 100000 ∧
    altfahrzeugZuschlag false true true false 100000 = 100000 := by decide

/-- Z 4: 11 Tonnen: 17,05 Euro; 12 Tonnen: 18,60 Euro; 13 Tonnen: 22,10 Euro; 40 Tonnen: 76 Euro; 8 Tonnen und weniger: 15 Euro (Mindestentgelt). -/
example : schwerMonat 11000 false = 170500 ∧ schwerMonat 12000 false = 186000 ∧ schwerMonat 13000 false = 221000 ∧
    schwerMonat 40000 false = 760000 ∧ schwerMonat 8000 false = 150000 ∧ schwerOhneEintragung false = 150000 := by decide

/-- Krafträder: elektrisch 25 kW und 220 kg: 2026 10 Euro, 2027 8,40 Euro. Verbrenner vor 2020 mit 500 ccm: 13,75 Euro; ab 2020 mit 500 ccm und 100 g/km: 6,272 + 9,60 Euro. -/
example : kradElektro .bis2026 25 220 = 100000 ∧ kradElektro .ab2027 25 220 = 84000 ∧
    kradVerbrennerAlt 500 = 137500 ∧ kradVerbrennerNeu 500 100 = 140 * 448 + 2000 * 48 := by decide

/-- Zeitanteil: 15 Tage von 31,372 Euro; 31 Tage sind ein Monat; Tagessätze. -/
example : tagesanteil 313720 15 = 156860 ∧ tagesanteil 313720 31 = 313720 ∧ tagessatz .pkw = 22000 ∧
    tagessatz .kraftrad = 11000 ∧ tagessatz .uebrige = 130000 := by decide

/-! ## Sätze -/

/-- Befund: Für Pkw vor dem 1. Oktober 2020 (Z 2 lit b) ist die Steuer nach dem KfzStG um ein Zehntel höher als die motorbezogene Versicherungssteuer nach § 6 Abs 1 Z 2 lit b VersStG.
    (Einheit hier Zehntausendstel Euro, dort Tausendstel Euro: `pkwAlt kw = 11 * verbrennerAlt kw` heißt 1,1-fach.) -/
theorem pkw_alt_zehn_prozent_mehr (kw : Nat) : pkwAlt kw = 11 * verbrennerAlt kw := by
  unfold pkwAlt verbrennerAlt stufen
  omega

/-- Befund: Die Sätze für Pkw ohne WLTP-Wert (Z 2 lit d) sind nach dem KfzStG nie niedriger als nach dem VersStG (§ 6 Abs 1 Z 2 lit d): 0,682 gegen 0,65, 0,726 gegen 0,70, 0,825 gegen 0,79 Euro
    und mindestens 6,82 gegen 6,50 Euro. -/
theorem pkw_ohne_co2_nie_billiger (kw : Nat) : 10 * verbrennerOhneCo2 kw ≤ pkwOhneCo2 kw := by
  unfold pkwOhneCo2 verbrennerOhneCo2 stufen
  omega

/-- Befund (Vergleich zweier Gesetze, ein Zahlenvergleich der Wortlaute): Die Steuer für rein elektrische Pkw (Z 2 lit a) ist nach dem KfzStG dieselbe wie die motorbezogene Versicherungssteuer. -/
theorem pkw_elektro_wie_versst (kw kg : Nat) : pkwElektro kw kg = 10 * elektroPkw kw kg := by
  unfold pkwElektro elektroPkw kwTeilElektroPkw kgTeilElektroPkw
  rfl

/-- Befund (Vergleich zweier Gesetze): Für Pkw mit WLTP-Wert (Z 2 lit c) gilt nach dem KfzStG dasselbe wie nach § 6 Abs 1 Z 2 lit c VersStG. -/
theorem pkw_wltp_wie_versst (jahr kw co2 : Nat) :
    pkwWltp jahr kw co2 = 10 * verbrenner jahr kw co2 ∧ pkwHybrid jahr kw co2 = 10 * hybrid jahr kw co2 := by
  unfold pkwWltp pkwHybrid verbrenner hybrid verbrennerNeu
  exact ⟨rfl, rfl⟩

/-- Z 3: Die Steuer für die übrigen Kraftfahrzeuge bis 3,5 t liegt mit Ausnahme der Wohnmobile zwischen 6,82 und 80 Euro im Monat. -/
theorem uebrige_zwischen (u : Uebrige) (h : ∀ kw, u ≠ .wohnmobilAlt kw) :
    68200 ≤ u.monatlich ∧ u.monatlich ≤ 800000 := by
  cases u with
  | elektro kw => simp only [Uebrige.monatlich, uebrigeStufen]; omega
  | wohnmobilAlt kw => exact absurd rfl (h kw)
  | alt kw => simp only [Uebrige.monatlich, uebrigeStufen]; omega
  | neu kw => simp only [Uebrige.monatlich, uebrigeStufen]; omega

/-- Befund: Elektrische Krafträder zahlen ab 1. Jänner 2027 höchstens 40 Euro im Monat, ganz gleich wie stark und schwer sie sind. -/
theorem krad_elektro_2027_deckel (kw kg : Nat) : kradElektro .ab2027 kw kg ≤ 400000 := by
  simp only [kradElektro]
  omega

/-- Befund: Bis 31. Dezember 2026 gab es keinen Höchstbetrag: Ein elektrisches Kraftrad mit 100 kW zahlt 47,50 Euro im Monat. -/
theorem krad_elektro_2026_ohne_deckel : kradElektro .bis2026 100 400 = 475000 ∧ kradElektro .ab2027 100 400 = 400000 := by
  decide

/-- Befund: Beispiele zur Änderung am 1. Jänner 2027: 25 kW und 220 kg 10,00 auf 8,40 Euro; 60 kW und 300 kg 27,50 auf 25,00 Euro. -/
theorem krad_elektro_beispiele :
    kradElektro .bis2026 25 220 = 100000 ∧ kradElektro .ab2027 25 220 = 84000 ∧
    kradElektro .bis2026 60 300 = 275000 ∧ kradElektro .ab2027 60 300 = 250000 := by
  decide

/-- Befund: Die Klasse der Gewichtsstufen nach dem Gewicht in Kilogramm stimmt mit der Klasse nach angefangenen Tonnen überein: bis 12 000 kg heißt bis 12 angefangene Tonnen, bis 18 000 kg heißt
    bis 18 angefangene Tonnen. -/
theorem schwer_klasse_wie_tonnen (kg : Nat) :
    (kg ≤ 12000 ↔ tonnen kg ≤ 12) ∧ (kg ≤ 18000 ↔ tonnen kg ≤ 18) := by
  unfold tonnen
  omega

/-- Befund: Der Satz der Klasse gilt für alle Tonnen: 12 000 kg zahlen 18,60 Euro, 12 001 kg (13 angefangene Tonnen) 22,10 Euro. -/
theorem schwer_sprung_12 :
    schwerMonat 12000 false = 186000 ∧ schwerMonat 12001 false = 221000 ∧
    schwerMonat 12001 false - schwerMonat 12000 false = 35000 := by
  decide

/-- Befund: Dasselbe bei 18 Tonnen: 30,60 Euro für 18 000 kg, 36,10 Euro für 18 001 kg. -/
theorem schwer_sprung_18 :
    schwerMonat 18000 false = 306000 ∧ schwerMonat 18001 false = 361000 := by
  decide

/-- Befund: Ein schwereres Fahrzeug zahlt nie weniger (schwach monoton), trotz der Sprünge zwischen den Klassen. -/
theorem schwer_monoton {kg kg' : Nat} (h : kg ≤ kg') (a : Bool) : schwerMonat kg a ≤ schwerMonat kg' a := by
  unfold schwerMonat tonnen
  cases a <;> simp only [Bool.false_eq_true, ↓reduceIte] <;> (repeat' split) <;> omega

/-- Befund: Das Mindestentgelt von 15 Euro gilt bis 9 Tonnen (über 3,5 Tonnen): 9 mal 1,55 Euro sind 13,95 Euro, 10 Tonnen kosten 15,50 Euro. -/
theorem schwer_mindestens_bis_9_t (kg : Nat) (h1 : 3500 < kg) (h2 : kg ≤ 9000) (a : Bool) :
    schwerMonat kg a = 150000 := by
  unfold schwerMonat tonnen
  cases a <;> simp only [Bool.false_eq_true, ↓reduceIte] <;> (repeat' split) <;> omega

/-- Beispiel zum Satz davor: 9 001 kg zahlen schon 15,50 Euro (zehn angefangene Tonnen). -/
example : schwerMonat 9001 false = 155000 := by decide

/-- Befund: Höchstens 80 Euro, bei Anhängern höchstens 66 Euro. -/
theorem schwer_deckel (kg : Nat) :
    schwerMonat kg false ≤ 800000 ∧ schwerMonat kg true ≤ 660000 := by
  unfold schwerMonat
  constructor <;> simp only [Bool.false_eq_true, ↓reduceIte] <;> (repeat' split) <;> omega

/-- Befund: Der Höchstbetrag wird bei 43 angefangenen Tonnen erreicht (Anhänger: 35); 42 Tonnen zahlen 79,80 Euro (Anhänger mit 34 Tonnen 64,60 Euro). -/
theorem schwer_deckel_erreicht :
    schwerMonat 43000 false = 800000 ∧ schwerMonat 42000 false = 798000 ∧
    schwerMonat 35000 true = 660000 ∧ schwerMonat 34000 true = 646000 := by
  decide

/-- Befund: Die Steuer für einen Teil des Monats ist nie höher als der Monatsbetrag. -/
theorem tagesanteil_hoechstens_monat (monatlich tage : Nat) : tagesanteil monatlich tage ≤ monatlich := by
  unfold tagesanteil
  apply Nat.div_le_of_le_mul
  have : min tage 30 ≤ 30 := Nat.min_le_right _ _
  have := Nat.mul_le_mul_left monatlich this
  omega

/-- Befund: Für einen vollen Monat (30 Tage) fällt der volle Monatsbetrag an. -/
theorem tagesanteil_voller_monat (monatlich : Nat) : tagesanteil monatlich 30 = monatlich := by
  unfold tagesanteil
  simp

/-- Ein Fahrzeug, das einen Tag länger zugelassen ist, zahlt nie weniger (Zeitanteil wächst mit den Tagen). -/
theorem tagesanteil_monoton (monatlich : Nat) {t t' : Nat} (h : t ≤ t') :
    tagesanteil monatlich t ≤ tagesanteil monatlich t' := by
  unfold tagesanteil
  apply Nat.div_le_div_right
  exact Nat.mul_le_mul_left monatlich (by omega)

/-- Das Abschneiden des einzelnen Teilbetrags auf ein Zehntausendstel Euro ändert die Rundung auf Cent nicht: `inCentZE (tagesanteil m t)` ist die Rundung des unabgeschnittenen Betrags. -/
theorem inCentZE_tagesanteil (monatlich tage : Nat) :
    inCentZE (tagesanteil monatlich tage) = inCentZE30 (tagesanteil30 monatlich tage) := by
  unfold inCentZE tagesanteil inCentZE30 tagesanteil30
  generalize monatlich * min tage 30 = x
  omega

/-- Gegenbeispiel (Befund zur Rundung): Wer zwei abgeschnittene Teilbeträge addiert, kann um einen Cent zu wenig rechnen. Ein Pkw (vor Oktober 2020) mit 32 kW (6,82 Euro im Monat, 5 Tage)
    und danach mit 37 kW (8,866 Euro, 25 Tage): genau 8,525 Euro, gerundet 8,53 Euro (853 Cent); mit abgeschnittenen Teilbeträgen 8,5249 Euro, also 8,52 Euro (852 Cent). -/
theorem tagesanteil_summe_abgeschnitten :
    inCentZE30 (tagesanteil30 (pkwAlt 32) 5 + tagesanteil30 (pkwAlt 37) 25) = 853 ∧
    inCentZE (tagesanteil (pkwAlt 32) 5 + tagesanteil (pkwAlt 37) 25) = 852 := by
  decide

/-- Zahlenbeispiel zur Rundung (§ 204 BAO): 0,49 Cent runden ab, 0,50 Cent auf. -/
example : inCentZE 49 = 0 ∧ inCentZE 50 = 1 ∧ inCentZE 313720 = 3137 := by decide

end AustrianLawLean.KfzStG.Steuersatz
