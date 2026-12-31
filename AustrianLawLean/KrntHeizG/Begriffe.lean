import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärntner Heizungsanlagengesetz (K-HeizG): Kleinfeuerung, mittelgroße Feuerungsanlage, Aggregation

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, Kärntner Heizungsanlagengesetz – K-HeizG (Gesetzesnummer 20000257), Fassung vom 31. Dezember 2026: § 3 (`LKT40016678`) seit 28. Juni 2022 und § 20a (`LKT40014793`) seit 7. Juli 2020. Abgerufen am 30. Dezember 2026.

## Geltungsbeginn

Alle Funktionen dieses Moduls rechnen mit der Fassung vom 31. Dezember 2026. § 20a ist in der Fassung des LGBl. Nr. 21/2018 seit
21. Dezember 2018 in Kraft (Anl. 4 Art II Abs 1 Z 1); frühere Fassungen von § 3 Z 38a und § 20a sind nicht modelliert.

## Lesarten

* **Leistungsgrenzen in Kilowatt, ganzzahlig.** Der Text nennt 400 kW, 1 MW und 50 MW. Das Modell rechnet in Kilowatt, damit keine
  Rundung nötig ist (1 MW = 1000 kW, 50 MW = 50 000 kW).
* **§ 20a Abs 1 (Kombination).** Der Wortlaut sagt, eine Kombination „gilt als eine mittelgroße Feuerungsanlage“, wenn die Abgase über
  einen gemeinsamen Schornstein abgeleitet werden (lit a) oder dies technisch möglich und wirtschaftlich zumutbar wäre (lit b). Lit a ist
  eine Tatsache, lit b eine Wertung (`offen`, wenn nichts entschieden wird).
* **Vorfrage: Einzelanlagen unter 1 MW (Lesart).** Der Wortlaut spricht von einer Kombination „aus … mittelgroßen Feuerungsanlagen“;
  nach § 3 Z 38a sind aber nur Anlagen ab 1 MW mittelgroß, und dann könnte eine Kombination aus kleineren Anlagen nie entstehen.
  Das Modell nimmt die Lesart an, dass auch Anlagen unter 1 MW kombiniert werden (Beispiel `kombiniert_zwei_kleine`: 2 × 600 kW).
  Die andere Lesart (nur Anlagen ab 1 MW) ist nicht eigens gefasst; sie hieße für kleinere Anlagen ein „nein“. Die Antwort in
  Fragen/KrntHeizG.lean ist deshalb „offen“.
* **Obergrenze bei der Kombination (offen).** Der Text sagt nicht, ob die Obergrenze von 50 MW aus § 3 Z 38a auch für die
  Summe gilt. Das Modell prüft die Summe gegen 50 MW, ohne dass die Lesart entschieden wäre; es ist daher nur ein Ergebnis zu den Zahlen,
  keine Rechtsfolge für Anlagen über 50 MW.

## Nicht modelliert

* § 3 Z 33 und Z 38a sind hier nur als Zahlengrenzen abgebildet; die Begriffe der Feuerungsanlage und der Heizungsanlage
  (§ 2 Abs 2, § 3 Z 1 bis 32 und 34 bis 37) sind nicht übernommen.
* § 20a Abs 2 (Registrierung vor Inbetriebnahme) und Abs 5 (Meldung binnen eines Monats): die Registrierungspflicht ist nicht
  als Fristrechnung modelliert, weil die Verschiebung bei Fristen nach dem K-HeizG nicht geregelt ist (Frist-Rahmen offen).
* § 20a Abs 3 bis 5 und § 32 Abs 2 (Altanlagen, Registrierung bis 1. Jänner 2020): eigene Übergangsregel, nicht in diesem Modul.

@key 20000257/p3/z33
@key 20000257/p3/z38a
@key 20000257/p20a/abs1
@nicht-modelliert 20000257/p3: Die übrigen Begriffsbestimmungen (Z 1 bis 32, 34 bis 37, 39 bis 70) gehören zu den Pflichten des Herstellers und Inverkehrbringers und der Geräteprüfung (§§ 4 bis 19), nicht zu den Überprüfungs- und Registrierungsregeln dieses Moduls.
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

/-- § 3 Z 33: Kleinfeuerungsanlage ist eine Einrichtung bis zu einer Nennwärmeleistung von 400 kW. Leistung in Kilowatt. -/
def kleinfeuerung (nennwaerme : Nat) : Bool := decide (nennwaerme ≤ 400)

/-- § 3 Z 38a: Mittelgroße Feuerungsanlage ist eine Feuerungsanlage mit einer Brennstoffwärmeleistung von mindestens 1 MW
und weniger als 50 MW. Leistung in Kilowatt. -/
def mittelgross (brennstoffwaerme : Nat) : Bool :=
  decide (1000 ≤ brennstoffwaerme ∧ brennstoffwaerme < 50000)

/-- § 20a Abs 1: Die Brennstoffwärmeleistungen der Kombination werden zusammengerechnet (Summe in Kilowatt). -/
def kombinationsLeistung (leistungen : List Nat) : Nat := leistungen.foldl (· + ·) 0

/-- § 20a Abs 1 lit a und b: Die Kombination gilt als eine Anlage, wenn die Abgase über einen gemeinsamen Schornstein abgeleitet
werden (lit a; eine Tatsache) oder dies technisch möglich und wirtschaftlich zumutbar wäre (lit b; eine Wertung). Ohne lit a
entscheidet allein die Wertung; ist sie `offen`, bleibt das Ergebnis `offen`. -/
def kombinationGilt (gemeinsamerSchornstein : Bool) (moeglichUndZumutbar : Wertung) : Wertung :=
  oder (ofBool gemeinsamerSchornstein) moeglichUndZumutbar

/-- Ist die Kombination als eine mittelgroße Anlage zu behandeln? Die Summe der Leistungen wird gegen § 3 Z 38a geprüft
(Lesart, siehe Kopf: die Obergrenze gilt nach dem Wortlaut möglicherweise nicht für die Summe). Ergebnis `nein`, wenn die
Kombination nicht gilt; sonst die Grenzprüfung der Summe. -/
def kombiniertMittelgross (gemeinsamerSchornstein : Bool) (moeglichUndZumutbar : Wertung) (leistungen : List Nat) : Wertung :=
  und (kombinationGilt gemeinsamerSchornstein moeglichUndZumutbar) (ofBool (mittelgross (kombinationsLeistung leistungen)))

/-- Grenze bei 400 kW: genau 400 kW ist eine Kleinfeuerung, 401 kW nicht. -/
theorem kleinfeuerung_grenze : kleinfeuerung 400 = true ∧ kleinfeuerung 401 = false := by
  decide

/-- Grenzen bei 1 MW und 50 MW: 999 kW ist nicht mittelgroß, 1 000 kW ist es; 49 999 kW ist es noch, 50 000 kW nicht mehr. -/
theorem mittelgross_grenzen :
    mittelgross 999 = false ∧ mittelgross 1000 = true ∧ mittelgross 49999 = true ∧ mittelgross 50000 = false := by
  decide

/-- Zwei Kessel mit je 600 kW sind einzeln keine mittelgroßen Anlagen (§ 3 Z 38a), zusammen über einen gemeinsamen Schornstein
(§ 20a Abs 1 lit a) mit 1 200 kW schon. Ohne gemeinsamen Schornstein und ohne Wertung `ja` gilt die Kombination nicht. -/
theorem kombiniert_zwei_kleine :
    mittelgross 600 = false ∧ kombiniertMittelgross true .offen [600, 600] = .ja ∧
      kombiniertMittelgross false .nein [600, 600] = .nein := by
  decide

/-- Eine Kombination wird nie allein durch die Summe mittelgroß, wenn sie nicht gilt: Ist die Kombination `nein`, bleibt das
Ergebnis `nein`, auch wenn die Summe 1 MW erreicht. -/
theorem kombination_nein_bleibt_nein (leistungen : List Nat) :
    kombiniertMittelgross false .nein leistungen = .nein := by
  unfold kombiniertMittelgross kombinationGilt
  rfl

end AustrianLawLean.KrntHeizG.Begriffe
