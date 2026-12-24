import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärntner Flurverfassungs-Landesgesetz 1979 (K-FLG): Anwesenheit, Beschluss, UVP-Schwellen, Auflagefrist

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Kärntner Flurverfassungs-Landesgesetz 1979 - K-FLG (Gesetzesnummer 10000074), Gesamtfassung abgerufen am
24. Dezember 2026, zuletzt geändert durch LGBl. Nr. 106/2020, CC BY 4.0. Dokumentnummern: § 11 `LKT12000559`, § 20a `LKT40009031`,
§ 20b `LKT40009032`, § 115 `LKT12000664`.

Wortlaut (Auszug):

* § 11 Abs 1 Satz 2: „Für die Wahl ist die Anwesenheit von mindestens einem Drittel der Grundeigentümer erforderlich.“
* § 11 Abs 4 Satz 1 und 2: „Der Vorstand beschließt bei Anwesenheit von mindestens der Hälfte der Mitglieder mit einfacher
  Stimmenmehrheit. Bei Stimmengleichheit entscheidet die Stimme des Obmannes.“
* § 20a Abs 2 lit a: „mit einer neuen Entwässerung von Kulturland von mehr als 30 ha“; lit b: „mit einer Veränderung des
  bisherigen Geländeniveaus im Ausmaß von mehr als einem Meter Höhe, sofern deren Flächensumme 20 ha überschreitet“.
* § 20b Abs 4 Satz 1: „Diese Unterlagen sind bei der Standortgemeinde mindestens sechs Wochen zur allgemeinen Einsicht
  aufzulegen.“
* § 115 Abs 2 Satz 1: „Die Kosten sind, wenn nicht anderes vereinbart worden ist, von den Zusammenlegungs-,
  Flurbereinigungs- und Agrargemeinschaften auf die Parteien nach dem Verhältnis der Werte ihrer Grundabfindungen
  umzulegen.“

Modelliert werden fünf Stellen: die Anwesenheitsquoren der Wahl (§ 11 Abs 1) und des Vorstandsbeschlusses (§ 11 Abs 4),
die Entscheidung bei Stimmengleichheit (§ 11 Abs 4), die Schwellen der UVP-Pflicht (§ 20a Abs 2) sowie die Mindestlänge der Auflagefrist (§ 20b Abs 4).

## Lesarten

* **Ganze Zahlen (Lesart):** Anzahlen von Personen sind ganze Zahlen; Flächen werden in Ar eingegeben (1 ha = 100 Ar),
  damit die Grenze „mehr als 30 ha“ exakt bei 3 000 Ar liegt.
* **Stichstimme (Lesart):** Bei Stimmengleichheit entscheidet die Stimme des Obmannes. Das Modell nimmt sie als Eingabe
  (`obmannJa`); sie zählt schon in `ja` oder `nein` mit. Bei Gleichstand beschließt der Vorstand, wenn der Obmann ja
  gestimmt hat, sonst nicht. Der Wortlaut sagt nicht ausdrücklich, ob die Stimme doppelt zählt; das bleibt Lesart.
* **Umlage ganzzahlig (Lesart):** § 115 Abs 2 sagt nichts über die Rundung. Das Modell rechnet in ganzen Cent und
  schneidet ab. Der Rest geht in den Beträgen verloren; der Text sagt nicht, wer ihn trägt.
* **Summe null (Lesart):** Haben alle Parteien den Wert null, ergibt die Umlage null (keine Abfindung, keine Umlage).
* **Schwelle „sofern“ (Lesart):** In § 20a Abs 2 lit b wird die Flächensumme der Geländeänderung von mehr als einem Meter
  gezählt; das Modell übernimmt diese Fläche als Eingabe.

## Rechtsprechung

Abgefragt: `ris.py judikatur "K-FLG"` (Justiz, Rechtssätze): zwei Treffer, RS0058985 (OGH 7 Ob 558/92 u. a.,
ECLI:AT:OGH0002:1992:RS0058985) und RS0045671 (OGH 8 Ob 525/90 u. a., ECLI:AT:OGH0002:1990:RS0045671), beide zu § 51 Abs 2 und
§ 98 Abs 1 K-FLG (Agrargemeinschaften, Zuständigkeit), nicht zu den modellierten Stellen. Abgefragt auch
`judikatur "Flurverfassungs-Landesgesetz" --gericht Lvwg` (32 Treffer, gezeigt die ersten zehn, alle aus
Burgenland; die übrigen 22 sind nicht gesichtet): nicht zu § 11, § 20a, § 20b oder § 115 K-FLG. Zu den modellierten Stellen: keine Rechtssätze gefunden. Das Modell folgt dem Wortlaut.

## Befunde

* **Wahl mit einem Drittel (`wahl_drittel_grenze`):** Bei zehn Grundeigentümern genügen vier Anwesende, drei nicht.
* **Vorstandsbeschluss mit der Hälfte (`vorstand_haelfte_grenze`):** Bei zehn Mitgliedern genügen fünf Anwesende, bei neun
  Mitgliedern genügen fünf, vier nicht. Das Quorum rundet nicht ab, sondern verlangt die Hälfte genau.
* **Stichstimme (`vorstand_gleichstand`):** Bei Gleichstand von drei zu drei entscheidet allein die Stimme des Obmannes.
* **Umlage (§ 115 Abs 2):** Die Umlage nach dem Wert der Grundabfindungen steht im gemeinsamen Baustein
  `AustrianLawLean/Flurverfassung/Umlage.lean` (Rest von einem Cent, Monotonie); dieses Modul rechnet sie nicht selbst.
* **Grenze 30 ha (`uvp_grenze_30ha`):** 3 000 Ar lösen die Pflicht nach lit a nicht aus, 3 001 Ar schon.
* **Offene Wertung bleibt offen (`uvp_offen`):** Sind lit a und lit b nicht erfüllt und ist die Lage nach lit c offen, ist die
  UVP-Pflicht offen und nicht „nein“.
* **Auflagefrist (`auflage_grenze`):** 42 Tage genügen, 41 Tage nicht (sechs Wochen).

## Nicht modelliert

* § 11 Abs 1 und 2 (Wahlkörper, Stichwahl, Los, Neuwahl): nicht modelliert; das Quorum der Wahl ist der einzige Teil.
* § 11 Abs 4 Satz 3 und 4 (Mitteilung an die Agrarbehörde, Genehmigung als erteilt, wenn nicht binnen einem Monat versagt):
  nicht modelliert. Der Monat ist ein Kalendermonat und braucht das Fristende aus `Grundlagen/Fristende.lean`, das hier nicht
  verdrahtet ist; die Versagungsgründe (lit a bis c) sind nicht modelliert.
* § 17 Abs 5 und § 19 Abs 3 (Antragsfristen von zwei Monaten nach der Übernahme): nicht modelliert, gleicher Grund.
* § 20a Abs 2 lit c und lit d (Schutzgebiete und naturnahe Strukturelemente): nur als Wertungsparameter, keine Auswertung der
  Schutzgebiete.
* § 20a Abs 4 (Antrag des Umweltanwalts auf Feststellung, drei Monate): nicht modelliert.
* § 20b Abs 3 und Abs 4 Satz 2 (Stellungnahmefristen): nicht modelliert.
* § 115 Abs 3 (Befreiung von der Kostentragung zur Vermeidung unbilliger Härten) und § 22 Abs 2 (Beitrag nicht einbezogener
  Grundstücke): nicht modelliert; beide sind Wertungen, die das Modell nicht trifft.
* § 20 Abs 2 (Grundaufbringung für gemeinsame Anlagen, Befreiung bei geringem Vorteil): nicht modelliert.
* Übergangsbestimmungen und die Fassungen vor dem 22. Jänner 2014 (LGBl. Nr. 60/2013 bis Nr. 106/2020): nicht untersucht;
  das Modell gilt für die Fassung vom 24. Dezember 2026.
-/

-- Modultabelle: § 11 Abs 1, Abs 4, § 20a Abs 2, § 20b Abs 4, § 115 Abs 2 K-FLG (Quoren, Stichstimme, UVP-Schwellen, Auflagefrist) | `wahl_drittel_grenze`, `vorstand_haelfte_grenze`, `vorstand_gleichstand`, `uvp_grenze_30ha`, `uvp_offen`, `auflage_grenze`

namespace AustrianLawLean.KtnFLG.Verfahren

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 11 Abs 1 Satz 2 K-FLG: Bei der Wahl des Vorstandes ist die Anwesenheit von mindestens einem Drittel der
Grundeigentümer erforderlich. Mit `eigentuemer` als Anzahl und `anwesend` als Anzahl der Anwesenden: `3 · anwesend ≥ eigentuemer`. -/
def wahlBeschlussfaehig (eigentuemer anwesend : Nat) : Bool :=
  decide (eigentuemer ≤ 3 * anwesend)

/-- § 11 Abs 4 Satz 1 K-FLG: Der Vorstand beschließt bei Anwesenheit von mindestens der Hälfte der Mitglieder.
`2 · anwesend ≥ mitglieder`. -/
def vorstandBeschlussfaehig (mitglieder anwesend : Nat) : Bool :=
  decide (mitglieder ≤ 2 * anwesend)

/-- § 11 Abs 4 Satz 1 und 2 K-FLG (Lesart, siehe Dateikopf): einfache Stimmenmehrheit; bei Gleichstand entscheidet die
Stimme des Obmannes (`obmannJa`). Die Stimme des Obmannes zählt schon in `ja` oder `nein`. -/
def vorstandBeschlossen (ja nein : Nat) (obmannJa : Bool) : Bool :=
  decide (nein < ja) || (decide (ja = nein) && obmannJa)

/-- § 20a Abs 2 lit a K-FLG: neue Entwässerung von Kulturland von mehr als 30 ha. Fläche in Ar: `3000 < ar`. -/
def uvpEntwaesserung (flaecheAr : Nat) : Bool :=
  decide (3000 < flaecheAr)

/-- § 20a Abs 2 lit b K-FLG: Veränderung des Geländeniveaus von mehr als einem Meter Höhe, sofern die Flächensumme
20 ha (2 000 Ar) überschreitet. `hoeheMehrAlsEinMeter` ist eine Tatsache, `flaecheAr` die Flächensumme. -/
def uvpGelaende (hoeheMehrAlsEinMeter : Bool) (flaecheAr : Nat) : Bool :=
  hoeheMehrAlsEinMeter && decide (2000 < flaecheAr)

/-- § 20a Abs 2 K-FLG: UVP-Pflicht, wenn eine der Schwellen erreicht ist. Die Lagen nach lit c und lit d sind Wertungen
(Schutzgebiet, erhebliche Beeinträchtigung, Verringerung naturnaher Strukturelemente) und werden nicht ausgewertet. -/
def uvpPflicht (a b : Bool) (c d : Wertung) : Wertung :=
  Wertung.oder (Wertung.ofBool a) (Wertung.oder (Wertung.ofBool b) (Wertung.oder c d))

/-- § 20b Abs 4 Satz 1 K-FLG: Auflagefrist mindestens sechs Wochen, das sind 42 Tage. -/
def auflageFristGenuegt (tage : Nat) : Bool :=
  decide (42 ≤ tage)

/-- Grenze beim Drittel (§ 11 Abs 1): bei zehn Grundeigentümern genügen vier Anwesende, drei nicht. -/
theorem wahl_drittel_grenze :
    wahlBeschlussfaehig 10 4 = true ∧ wahlBeschlussfaehig 10 3 = false := by
  decide

/-- Grenze bei der Hälfte (§ 11 Abs 4): bei zehn Mitgliedern fünf anwesend ja, vier nein; bei neun Mitgliedern fünf ja, vier nein. -/
theorem vorstand_haelfte_grenze :
    vorstandBeschlussfaehig 10 5 = true ∧ vorstandBeschlussfaehig 10 4 = false ∧
    vorstandBeschlussfaehig 9 5 = true ∧ vorstandBeschlussfaehig 9 4 = false := by
  decide

/-- Stimmengleichheit (§ 11 Abs 4 Satz 2, Lesart): bei drei zu drei entscheidet allein die Stimme des Obmannes. -/
theorem vorstand_gleichstand :
    vorstandBeschlossen 3 3 true = true ∧ vorstandBeschlossen 3 3 false = false := by
  decide

/-- Einfache Mehrheit (§ 11 Abs 4 Satz 1): vier zu drei beschließt, drei zu vier nicht, auch mit Stimme des Obmannes. -/
theorem vorstand_mehrheit :
    vorstandBeschlossen 4 3 false = true ∧ vorstandBeschlossen 3 4 true = false := by
  decide

/-- Grenze 30 ha (§ 20a Abs 2 lit a): 3 000 Ar lösen die Pflicht nicht aus, 3 001 Ar schon. -/
theorem uvp_grenze_30ha :
    uvpEntwaesserung 3000 = false ∧ uvpEntwaesserung 3001 = true := by
  decide

/-- Grenze 20 ha bei mehr als einem Meter (§ 20a Abs 2 lit b): 2 000 Ar nicht, 2 001 Ar ja; ohne Höhenänderung nie. -/
theorem uvp_gelaende_grenze :
    uvpGelaende true 2000 = false ∧ uvpGelaende true 2001 = true ∧ uvpGelaende false 5000 = false := by
  decide

/-- Offene Lage bleibt offen (§ 20a Abs 2 lit c, Wertung): weder lit a noch lit b erfüllt, lit c offen, ergibt `offen`. -/
theorem uvp_offen : uvpPflicht false false .offen .nein = .offen := by
  rfl

/-- Eine erfüllte Schwelle genügt (§ 20a Abs 2 lit a): lit a erfüllt ergibt `ja`, auch bei offener Wertung. -/
theorem uvp_ja_bei_lit_a : uvpPflicht true false .offen .offen = .ja := by
  rfl

/-- Grenze der Auflagefrist (§ 20b Abs 4 Satz 1): 41 Tage genügen nicht, 42 Tage genügen. -/
theorem auflage_grenze :
    auflageFristGenuegt 41 = false ∧ auflageFristGenuegt 42 = true := by
  decide

end AustrianLawLean.KtnFLG.Verfahren
