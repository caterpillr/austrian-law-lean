import AustrianLawLean.LandesVergabe.Nachpruefung

/-!
# Salzburger Vergabekontrollgesetz 2018: Fristen der Nachprüfung und Entscheidungsfrist (§§ 13, 18)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Salzburg, Gesetzesnummer 20001173, Gesamtfassung vom 23. Dezember 2026 (LGBl. Nr. 63/2018, zuletzt
geändert durch LGBl. Nr. 16/2025). Dokumentnummern: § 13 `LSB40021353`, § 18 `LSB40021358`, § 12 `LSB40021352`,
§ 3 `LSB40021343` (Senate). Die übrigen Zitate stehen im Modul `LandesVergabe.Nachpruefung` (Kopf).

**§ 13 Abs 1 S.VKG 2018** (Auszug): „Anträge auf Nachprüfung einer gesondert anfechtbaren Entscheidung sind bei einer Übermittlung
der Entscheidung bzw Bereitstellung der Entscheidung auf elektronischem Weg sowie bei einer Bekanntmachung der Entscheidung binnen
zehn Tagen einzubringen, bei einer Übermittlung über den Postweg oder einem anderen geeigneten Weg binnen 15 Tagen.“

**§ 13 Abs 2 S.VKG 2018** (Auszug): „Bei der Durchführung einer Direktvergabe beträgt die Frist zehn Tage ab dem Zeitpunkt, in dem
der Antragsteller bzw die Antragstellerin von der gesondert anfechtbaren Entscheidung Kenntnis erlangt hat oder erlangen hätte können.“

**§ 18 S.VKG 2018**: „Über Anträge auf Nichtigerklärung von Entscheidungen eines Auftraggebers bzw einer Auftraggeberin ist
unverzüglich, spätestens sechs Wochen nach Einlangen des Antrages zu entscheiden.“

## Geltungsbeginn

Das Gesetz tritt mit dem Tag nach seiner Kundmachung in Kraft und hebt das S.VKG 2007 auf (§ 30 Abs 1), laut RIS seit dem
28. August 2018 (`inkraft`). Die Novelle LGBl. Nr. 16/2025 betrifft die §§ 4 und 28 (§ 30 Abs 3), nicht die §§ 13 und 18. Beim Landesverwaltungsgericht anhängige Verfahren sind nach der Rechtslage zu führen, die bei
der Einleitung des Vergabeverfahrens galt (§ 30 Abs 2). Für ein früher eingeleitetes Vergabeverfahren gibt das Modell kein Ergebnis (`none`).

## Lesarten

* **Entscheidungsfrist als Ordnungsfrist:** § 18 nennt keine Rechtsfolge für eine spätere Entscheidung (Fristsetzungsantrag nach § 38
  VwGG: siehe gemeinsamer Rahmen). Das Modell stellt nur fest,
  ob der Tag der Entscheidung innerhalb von sechs Wochen liegt (42 Tage, `innerhalbTage`).
* **Kein Vorverfahren:** Im Salzburger Gesetz gibt es, anders als in Kärnten, kein Vorverfahren vor einer Ombudsstelle, das die
  Frist des § 13 hemmt. Das Modell kennt deshalb keine Hemmung.

## Rechtsprechung

Abgefragt am 23. und 24. Dezember 2026 (VwGH, Normtreffer ‚LVergKG Slbg 2018 §13‘, zwei Rechtssätze; dazu Volltextsuche):
* VwGH Ro 2021/04/0035, 28. März 2023, ECLI:AT:VWGH:2023:RO2021040035.J06: Bei einem Verhandlungsverfahren mit vorheriger
  Bekanntmachung ist es zulässig, für die Anfechtung der Ausschreibungsunterlagen »die verlängerte Frist des § 13 Abs. 3 Slbg LVergKG 2018
  heranzuziehen«. Das bestätigt die Verlängerung nach Abs 3 in einem Verfahrensfall.
* ECLI:AT:VWGH:2023:RO2021040035.J04: Für die Anfechtung von Ausschreibungsunterlagen sollte in der Regel ein längerer Zeitraum
  eingeräumt werden, weil Rechtswidrigkeiten erst bei der Angebotserstellung hervorkommen. Das ist eine Begründung, keine Frist; das Modell
  übernimmt sie nicht als Regel.
* VwGH Ro 2023/04/0002, 28. Februar 2023, ECLI:AT:VWGH:2023:RO2023040002.J00, zu § 13 Abs 3 (ein Beschluss ohne Rechtssatz): Das
  Landesverwaltungsgericht rechnete bei Fristablauf am 3. Oktober 2022 den Sonntag, 25. September, und den Montag danach; die Richtung der
  Verschiebung blieb offen (siehe gemeinsamer Rahmen).
Für § 18 (sechs Wochen) gab es im Treffer keine Entscheidung. Die Lvwg-Treffer zu dieser Fassung betreffen andere Bestimmungen.

## Befunde

* **Sechs Wochen für die Nichtigerklärung (`sbg_sechs_wochen_grenze`):** § 18 setzt sechs Wochen ab dem Einlangen.

## Nicht modelliert

* § 12 Abs 2 (gemeinsame Anfechtung des Ausscheidens mit der Zuschlagsentscheidung).

* Antragsvoraussetzungen (§ 12 Abs 1: Interesse und Schaden) und der Inhalt des Antrags (§ 14); das Fristmodell setzt sie voraus.
* Zuschlag und Widerruf nur als Grenze (§ 12 Abs 1); Fristsetzungsantrag (§ 38 VwGG) nicht.
* Die Senate (§ 3), der Einzelrichter (§ 4) und die Verfahrenshilfe (§ 9); Gebühren und Gebührenersatz (§§ 10, 11) stehen in
  `SbgVergKG.Gebuehren`.
* Einstweilige Verfügung und Feststellungsverfahren stehen in `LandesVergabe.Verfuegung`, `LandesVergabe.Feststellung` und `LandesVergabe.Rechtsfolgen`.
-/

-- Modultabelle: § 13 Abs 1 bis 3 und § 18 S.VKG 2018: Nachprüfungsfristen, Direktvergabe, Entscheidungsfrist sechs Wochen | `sbg_sechs_wochen_grenze`

namespace AustrianLawLean.SbgVergKG.Nachpruefung

open AustrianLawLean.Grundlagen
open AustrianLawLean.LandesVergabe.Nachpruefung

/-- § 30 Abs 1: in Kraft seit dem Tag nach der Kundmachung, laut RIS seit dem 28. August 2018. -/
def inkraft : Datum := ⟨2018, 8, 28⟩

/-- § 13 Abs 1 und 2 S.VKG 2018: die Nachprüfungsfrist in Tagen (zehn bzw. 15 Tage); bei einer Direktvergabe (`direktvergabe`) zehn
Tage ab Kenntnis. -/
def frist (eingeleitet : Datum) (direktvergabe : Bool) (w : Zustellweg) : Option Nat :=
  abInkraft inkraft eingeleitet (if direktvergabe then direktvergabeFristTage else antragsfristTage w)

/-- § 13 Abs 1 und 2 S.VKG 2018 als Datum: das Fristende ab `beginn` (Übermittlung, Bereitstellung oder Bekanntmachung), begrenzt durch Zuschlag oder
Widerruf (siehe `LandesVergabe.Nachpruefung.mitZuschlagsgrenze`). -/
def fristEnde (eingeleitet beginn : Datum) (direktvergabe : Bool) (w : Zustellweg) (zuschlagOderWiderruf : Option Datum) (antragstag : Datum) : Option Ausgang :=
  if beginn.jahr < inkraft.jahr then none else
  (frist eingeleitet direktvergabe w).bind fun t =>
    covidFreiAntrag beginn t (some (antragsEnde beginn t zuschlagOderWiderruf antragstag))

/-- § 18 S.VKG 2018: Liegt die Entscheidung innerhalb von sechs Wochen (42 Tagen) nach Einlangen? -/
def entscheidungInnerhalb (eingeleitet einlangen entscheidung : Datum) : Option Wertung.Wertung :=
  covidFrei einlangen 42 <|
    abInkraft inkraft eingeleitet (innerhalbTage einlangen entscheidung 42)

/-- § 13 Abs 3 S.VKG 2018 und § 33 AVG: die Anfechtung der Ausschreibung als Kalenderdatum (`ausschreibungsEnde` im gemeinsamen Modul: letzter sicherer
Tag acht Tage vor Ablauf der Angebotsfrist, der siebte Tag davor nur offen, freie Tage beidseitig), begrenzt durch Zuschlag oder Widerruf.
`bekanntmachung` und `angebotsfristEnde` sind Kalendertage. Kein Ergebnis für ein früher eingeleitetes Verfahren, eine Bekanntmachung vor
2018 oder ein Ende der Angebotsfrist nicht nach ihr. -/
def ausschreibungEnde (eingeleitet bekanntmachung angebotsfristEnde : Datum) (direktMitBek elektronisch : Bool) (w : Zustellweg)
    (zuschlagOderWiderruf : Option Datum) (antragstag : Datum) : Option Ausgang :=
  -- Direktvergabe mit vorheriger Bekanntmachung: zehn Tage, auch wenn ein Postweg angegeben ist.
  let w := if direktMitBek then .elektronischOderBekanntmachung else w
  covidFreiAntrag bekanntmachung (max (antragsfristTage w) (angebotsfristEnde.toTag - bekanntmachung.toTag - 7)) <|
    if bekanntmachung.jahr < inkraft.jahr || Datum.le angebotsfristEnde bekanntmachung then none else
    abInkraft inkraft eingeleitet (mitZuschlagsgrenze zuschlagOderWiderruf antragstag
      (.bis (ausschreibungsEnde bekanntmachung angebotsfristEnde direktMitBek elektronisch w)))

/-- § 13 Abs 2 und 3: Direktvergabe mit vorheriger Bekanntmachung am 2. März 2026: zehn Tage bis 12. März, auch auf dem Postweg. -/
theorem sbg_ausschreibung_direktvergabe_zehn_tage :
    ausschreibungEnde ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ true true .postOderAnders none ⟨2026, 3, 10⟩ =
      some (.bis (.am (⟨2026, 3, 12⟩ : Datum).toTag)) := by
  decide +kernel

/-- § 13 Abs 3 S.VKG 2018: Angebotsfrist bis Montag, 30. März 2026: sicher bis Freitag, 20. März, offen bis Montag, 23. März; nach dem Zuschlag nicht mehr. -/
example : ausschreibungEnde ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ false true .elektronischOderBekanntmachung none ⟨2026, 3, 10⟩ =
      some (.bis (.offen (⟨2026, 3, 20⟩ : Datum).toTag (⟨2026, 3, 23⟩ : Datum).toTag)) ∧
    ausschreibungEnde ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ false true .elektronischOderBekanntmachung (some ⟨2026, 3, 9⟩) ⟨2026, 3, 10⟩ =
      some .nichtMehrZulaessig := by
  decide +kernel

/-- Übergang: Am 28. August 2018 eingeleitet gilt das Gesetz, am Tag davor gibt das Modell kein Ergebnis. -/
theorem sbg_vergabe_geltungsbeginn_grenze :
    frist ⟨2018, 8, 27⟩ false .elektronischOderBekanntmachung = none ∧
    frist ⟨2018, 8, 28⟩ false .elektronischOderBekanntmachung = some 10 := by
  decide +kernel

/-- § 18: Bei Einlangen am 2. März 2026 ist der 13. April 2026 noch innerhalb, der 14. April nicht mehr. -/
theorem sbg_sechs_wochen_grenze :
    entscheidungInnerhalb ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩ = some .ja ∧
    entscheidungInnerhalb ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ = some .nein := by
  decide +kernel

/-- § 13 Abs 2: Bei der Direktvergabe gilt auch auf dem Postweg die Frist von zehn Tagen. -/
example : frist ⟨2026, 1, 5⟩ true .postOderAnders = some 10 ∧ frist ⟨2026, 1, 5⟩ false .postOderAnders = some 15 := by
  decide +kernel

/-- Fristende als Datum: Bei der Direktvergabe zehn Tage auch auf dem Postweg; eine Bekanntmachung im Jahr 2018 nach dem
Inkrafttreten hat ein Ergebnis. -/
example :
    fristEnde ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ true .postOderAnders none ⟨2026, 3, 3⟩ = some (.bis (.am (⟨2026, 3, 12⟩ : Datum).toTag)) ∧
    (fristEnde ⟨2018, 12, 18⟩ ⟨2018, 12, 19⟩ false .elektronischOderBekanntmachung none ⟨2018, 12, 20⟩).isSome = true := by
  decide +kernel

/-- Ränder der Ausschreibungsanfechtung: Endet die Angebotsfrist nicht nach der Bekanntmachung, gibt es kein Ergebnis; bei 21 Tagen
verlängern nur elektronische Unterlagen; eine Bekanntmachung im Jahr 2018 nach dem Inkrafttreten hat ein Ergebnis. -/
example :
    ausschreibungEnde ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ false true .elektronischOderBekanntmachung none ⟨2026, 3, 3⟩ = none ∧
    ausschreibungEnde ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 23⟩ false true .elektronischOderBekanntmachung none ⟨2026, 3, 3⟩ =
      some (.bis (.offen (⟨2026, 3, 13⟩ : Datum).toTag (⟨2026, 3, 16⟩ : Datum).toTag)) ∧
    ausschreibungEnde ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 23⟩ false false .elektronischOderBekanntmachung none ⟨2026, 3, 3⟩ =
      some (.bis (.am (⟨2026, 3, 12⟩ : Datum).toTag)) ∧
    (ausschreibungEnde ⟨2018, 12, 18⟩ ⟨2018, 12, 19⟩ ⟨2019, 1, 31⟩ false true .elektronischOderBekanntmachung none
      ⟨2018, 12, 20⟩).isSome = true := by
  decide +kernel

/-- COVID-19: Grenzen der Fenster, je ein Tag davor mit Ergebnis und am ersten Tag des Fensters ohne. -/
example :
    (entscheidungInnerhalb ⟨2019, 1, 7⟩ ⟨2020, 2, 3⟩ ⟨2020, 6, 30⟩).isSome = true ∧
    entscheidungInnerhalb ⟨2019, 1, 7⟩ ⟨2020, 2, 4⟩ ⟨2020, 6, 30⟩ = none ∧
    (ausschreibungEnde ⟨2019, 1, 7⟩ ⟨2020, 3, 6⟩ ⟨2020, 3, 16⟩ false true .elektronischOderBekanntmachung none ⟨2020, 1, 20⟩).isSome = true ∧
    ausschreibungEnde ⟨2019, 1, 7⟩ ⟨2020, 3, 7⟩ ⟨2020, 3, 17⟩ false true .elektronischOderBekanntmachung none ⟨2020, 1, 20⟩ = none ∧
    (ausschreibungEnde ⟨2019, 1, 7⟩ ⟨2020, 2, 12⟩ ⟨2020, 3, 23⟩ false true .elektronischOderBekanntmachung none ⟨2020, 1, 20⟩).isSome = true ∧
    ausschreibungEnde ⟨2019, 1, 7⟩ ⟨2020, 2, 13⟩ ⟨2020, 3, 24⟩ false true .elektronischOderBekanntmachung none ⟨2020, 1, 20⟩ = none := by
  decide +kernel

end AustrianLawLean.SbgVergKG.Nachpruefung
