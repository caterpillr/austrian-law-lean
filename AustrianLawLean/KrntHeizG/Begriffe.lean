import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärntner Heizungsanlagengesetz (K-HeizG): Kleinfeuerung, mittelgroße Feuerungsanlage, Kombination

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, Kärntner Heizungsanlagengesetz – K-HeizG (Gesetzesnummer 20000257), Fassung vom 31. Dezember 2026: § 3 (`LKT40016678`) seit 28. Juni 2022 und § 20a (`LKT40014793`) seit 7. Juli 2020. Abgerufen am 30. Dezember 2026.

## Geltungsbeginn

Alle Funktionen dieses Moduls rechnen mit der Fassung vom 31. Dezember 2026. § 20a ist in der Fassung des LGBl. Nr. 21/2018 seit
21. Dezember 2018 in Kraft (Anl. 4 Art II Abs 1 Z 1); frühere Fassungen von § 3 Z 38a und § 20a sind nicht modelliert. Die
Altanlagen-Regel (Anl. 4 Art II Abs 2) geht nicht aus dem Datum, sondern aus einer Tatsache (Eingabe `bestand`: sind alle Anlagen Altanlagen, greift die Regel nicht; sind nur
  einige Altanlagen, ist offen, was für die übrigen gilt).
* **§ 2 Abs 3.** Der 6. Abschnitt (mit § 20a) gilt nicht für Heizungsanlagen, die Betriebsvorschriften des Gewerbe-,
  Abfallwirtschafts-, Kessel- oder Elektrizitätsrechts des Bundes unterliegen (Eingabe `bundesrecht`, Tatsache).

## Lesarten

* **Leistungsgrenzen in Kilowatt, ganzzahlig.** Der Text nennt 400 kW, 1 MW und 50 MW. Das Modell rechnet in Kilowatt, damit keine
  Rundung nötig ist (1 MW = 1000 kW, 50 MW = 50 000 kW).
* **§ 20a Abs 1 (Kombination).** Der Wortlaut sagt, eine „aus zwei oder mehreren mittelgroßen Feuerungsanlagen gebildete Kombination“
  „gilt als eine mittelgroße Feuerungsanlage“, wenn die Abgase über einen gemeinsamen Schornstein abgeleitet werden (lit a, eine
  Tatsache) oder dies technisch möglich und wirtschaftlich zumutbar wäre (lit b, eine Wertung). Der Schlusssatz nimmt die Bestimmung
  aus, wenn die Anlagen nicht gleichzeitig betrieben werden (Eingabe `gleichzeitig`); Anl. 4 Art II Abs 2 nimmt Altanlagen aus
  (Eingabe `altanlage`).
* **Nur mittelgroße Anlagen bilden die Kombination.** Der Wortlaut verlangt „mittelgroßen Feuerungsanlagen“. Anlagen unter 1 MW oder
  ab 50 MW (§ 3 Z 38a) zählen deshalb weder als Anlage der Kombination noch zur Summe; zwei Kessel von je 600 kW bilden keine.
* **Obergrenze der Summe (offen).** Der Text sagt nicht, ob die 50-MW-Grenze von § 3 Z 38a auch für die Summe gilt. Ab 50 MW ist das
  Ergebnis deshalb `offen`, nicht `nein`.
* **Einzelanlage ist keine Kombination.** Eine Kombination braucht mindestens zwei Anlagen; sonst ist das Ergebnis `nein`.

## Nicht modelliert

* § 3 Z 33 und Z 38a sind nur als Zahlengrenzen abgebildet. Z 33 nennt außerdem den Zweck (Raumheizung, Warmwasser), die Feuerstätte
  und die Abgasanlage; sie sind nicht geprüft (nicht im Modell). Die übrigen Begriffsbestimmungen werden hier nicht gebraucht.
  Einzelne Ziffern (Z 12, 14, 40, 41) braucht § 21 und sind dort als Tatsachen-Eingaben erfasst, nicht definiert.
* § 20a Abs 2 (Registrierung vor der Inbetriebnahme) und Abs 5 (Meldung binnen eines Monats): nicht als Fristrechnung modelliert,
  weil die Verschiebung bei Fristen nach dem K-HeizG nicht geregelt ist (Frist-Rahmen offen).
* § 20a Abs 3 (Mitwirkung der Umweltbundesamt GmbH), Abs 4 (Anzeige geplanter Änderungen): nicht modelliert.
* § 32 Abs 2 (Außerkrafttreten des Vorgängergesetzes LGBl. Nr. 63/1998) und Anl. 4 Art II Abs 2 (Registrierung der Altanlagen bis
  1. Jänner 2020): die Altanlagen-Regel geht als Eingabe `bestand` ein, ihr Datum ist nicht gerechnet.

@key 20000257/p2/abs3
@key 20000257/p3/z33
@key 20000257/p3/z38a
@key 20000257/p20a/abs1
@nicht-modelliert 20000257/p3: Die übrigen Begriffsbestimmungen werden von diesem Modul nicht gebraucht (Herstellerpflichten, Produktrecht, §§ 4 bis 19); die Ziffern, die § 21 braucht, sind dort als Tatsachen-Eingaben erfasst.
@nicht-modelliert 20000257/p20a/abs2: Registrierung vor der Inbetriebnahme; Fristrechnung nicht übernommen (Verschiebung nicht geregelt, Frist-Rahmen offen).
@nicht-modelliert 20000257/p20a/abs3: Mitwirkung der Umweltbundesamt GmbH, Verordnungsermächtigung für das Onlineregister.
@nicht-modelliert 20000257/p20a/abs4: Anzeige geplanter Änderungen der Emissionsgrenzwerte; kein Rechenschritt.
@nicht-modelliert 20000257/p20a/abs5: Meldung der Außerbetriebnahme binnen eines Monats; Fristende nicht berechnet.

## Rechtsprechung

Abfrage ‚Kärntner Heizungsanlagengesetz‘ im RIS am 30. Dezember 2026 (Vwgh, Lvwg, Vfgh): kein Rechtssatz zu diesem Gesetz gefunden.
Kein Ergebnis dieses Moduls stützt sich auf eine Entscheidung.
-/

-- Modultabelle: § 3 Z 33 und 38a, § 20a Abs 1 K-HeizG (Kleinfeuerung bis 400 kW, mittelgroße Anlage 1 MW bis unter 50 MW, Kombination) | `kombiniert_zwei_kleine`, `mittelgross_grenzen`

namespace AustrianLawLean.KrntHeizG.Begriffe

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 3 Z 33: Kleinfeuerungsanlage ist eine Einrichtung bis zu einer Nennwärmeleistung von 400 kW. Nur diese Leistungsgrenze
(in Kilowatt) wird geprüft; Zweck, Feuerstätte und Abgasanlage sind nicht Teil des Modells. -/
def kleinfeuerung (nennwaerme : Nat) : Bool := decide (nennwaerme ≤ 400)

/-- § 3 Z 38a: Mittelgroße Feuerungsanlage ist eine Feuerungsanlage mit einer Brennstoffwärmeleistung von mindestens 1 MW
und weniger als 50 MW. Leistung in Kilowatt. -/
def mittelgross (brennstoffwaerme : Nat) : Bool :=
  decide (1000 ≤ brennstoffwaerme ∧ brennstoffwaerme < 50000)

/-- § 20a Abs 1: Die Brennstoffwärmeleistungen der Kombination werden zusammengerechnet (Summe in Kilowatt). -/
def kombinationsLeistung (leistungen : List Nat) : Nat := leistungen.foldl (· + ·) 0

/-- § 20a Abs 1 lit a und b: Die Kombination gilt als eine Anlage, wenn die Abgase über einen gemeinsamen Schornstein abgeleitet
werden (lit a; eine Tatsache) oder dies technisch möglich und wirtschaftlich zumutbar wäre (lit b; eine Wertung). -/
def kombinationGilt (gemeinsamerSchornstein : Bool) (moeglichUndZumutbar : Wertung) : Wertung :=
  oder (ofBool gemeinsamerSchornstein) moeglichUndZumutbar

/-- Welche der Anlagen Altanlagen nach Anl. 4 Art II Abs 2 sind. -/
inductive Bestand where
  | keineAltanlage
  | alleAltanlagen
  | gemischt
  deriving DecidableEq, Repr

/-- Gilt die Kombination als mittelgroße Anlage (§ 20a Abs 1 mit dem Schlusssatz, § 2 Abs 3 und Anl. 4 Art II Abs 2)?
Reihenfolge:
* Betriebsvorschriften des Bundes (§ 2 Abs 3), nur Altanlagen oder nicht gleichzeitiger Betrieb (Schlusssatz): `nein`, die Regel
  greift nicht;
* weniger als zwei mittelgroße Anlagen: `nein`;
* Summe der mittelgroßen Anlagen ab 50 MW: `offen` (Obergrenze für die Summe nicht entschieden);
* sonst entscheidet die Wertung aus lit a/b; bei teils alten Anlagen höchstens `offen`. -/
def kombiniertMittelgross (gemeinsamerSchornstein : Bool) (moeglichUndZumutbar : Wertung)
    (gleichzeitig : Bool) (bestand : Bestand) (bundesrecht : Bool) (leistungen : List Nat) : Wertung :=
  if bundesrecht then nein
  else if bestand = .alleAltanlagen then nein
  else if !gleichzeitig then nein
  else
    let mittel := leistungen.filter mittelgross
    if mittel.length < 2 then nein
    else
      let grenze := if kombinationsLeistung mittel < 50000 then ja else offen
      let alt := if bestand = .gemischt then offen else ja
      und (und (kombinationGilt gemeinsamerSchornstein moeglichUndZumutbar) alt) grenze

/-- Grenze bei 400 kW: genau 400 kW ist eine Kleinfeuerung, 401 kW nicht. -/
theorem kleinfeuerung_grenze : kleinfeuerung 400 = true ∧ kleinfeuerung 401 = false := by
  decide

/-- Grenzen bei 1 MW und 50 MW: 999 kW ist nicht mittelgroß, 1 000 kW ist es; 49 999 kW ist es noch, 50 000 kW nicht mehr. -/
theorem mittelgross_grenzen :
    mittelgross 999 = false ∧ mittelgross 1000 = true ∧ mittelgross 49999 = true ∧ mittelgross 50000 = false := by
  decide

/-- Zwei Anlagen von je 1 MW über einen gemeinsamen Schornstein ergeben `ja` (2 MW). Zwei Kessel von je 600 kW ergeben `nein`,
weil keiner für sich mittelgroß ist. -/
theorem kombiniert_zwei_kleine :
    kombiniertMittelgross true .offen true .keineAltanlage false [1000, 1000] = .ja ∧
      kombiniertMittelgross true .offen true .keineAltanlage false [600, 600] = .nein ∧
      kombiniertMittelgross false .offen true .keineAltanlage false [1000, 1000] = .offen ∧
      mittelgross 600 = false := by
  decide

/-- Ausnahmen: nicht gleichzeitig betrieben, nur Altanlagen, Betriebsvorschriften des Bundes und eine einzelne Anlage ergeben
`nein`, auch bei gemeinsamem Schornstein; teils alte Anlagen bleiben `offen`. -/
theorem kombiniert_ausnahmen :
    kombiniertMittelgross true .offen false .keineAltanlage false [1000, 1000] = .nein ∧
      kombiniertMittelgross true .offen true .alleAltanlagen false [1000, 1000] = .nein ∧
      kombiniertMittelgross true .offen true .keineAltanlage true [1000, 1000] = .nein ∧
      kombiniertMittelgross true .offen true .keineAltanlage false [1200] = .nein ∧
      kombiniertMittelgross true .offen true .gemischt false [1000, 1000] = .offen := by
  decide

/-- Ab 50 MW Summe bleibt die Obergrenze offen; eine Anlage ab 50 MW zählt nicht mit. -/
theorem kombiniert_obergrenze :
    kombiniertMittelgross true .offen true .keineAltanlage false [30000, 30000] = .offen ∧
      kombiniertMittelgross true .offen true .keineAltanlage false [60000, 1000] = .nein := by
  decide

end AustrianLawLean.KrntHeizG.Begriffe
