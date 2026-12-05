import AustrianLawLean.VoBG.Eintragung
import AustrianLawLean.BVG.Gesetzgebung

/-!
# Volksabstimmung: Stimmberechtigung, Abstimmungstag, Ergebnis (Art 45, 46 B-VG, §§ 1, 2 VAbstG)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. Bundes-Verfassungsgesetz: Art 45
(`NOR12002719`), Art 46 (`NOR40087982`); Volksabstimmungsgesetz 1972 (RIS-Abkürzung VAbstG,
Gesetzesnummer 10000530): § 1 (`NOR12014491`), § 2 (`NOR40137023`). Die Volksabstimmung nach Art 43 und
Art 44 Abs 3 B-VG (wann sie nötig ist) steht in `BVG/Gesetzgebung.lean`; hier stehen Stimmberechtigung,
Abstimmungstag und Ergebnis, im Grundzug.

Zitate:
* **Art 45 Abs 1 B-VG:** „In der Volksabstimmung entscheidet die unbedingte Mehrheit der gültig
  abgegebenen Stimmen.“
* **Art 46 Abs 1 und 2 B-VG:** „Der Bundespräsident ordnet die Volksabstimmung an. […] Stimmberechtigt bei
  Volksabstimmungen ist, wer am Abstimmungstag das Wahlrecht zum Nationalrat besitzt.“
* **§ 1 Abs 1 VAbstG:** „Eine Volksabstimmung auf Grund der Art. 43 und 44 Abs. 3 B-VG wird vom
  Bundespräsidenten, eine Volksabstimmung auf Grund des Art. 60 Abs. 6 B-VG von den zur Vertretung des
  Bundespräsidenten gemäß Art. 64 Abs. 1 B-VG berufenen Organen angeordnet.“
* **§ 2 Abs 1 VAbstG:** „Wird eine Volksabstimmung gemäß § 1 angeordnet, so hat die Bundesregierung den Tag
  der Volksabstimmung, der auf einen Sonntag oder einen gesetzlichen Feiertag fallen muß, festzusetzen und
  den Stichtag zu bestimmen. Der Stichtag darf jedoch nicht vor dem Tag der Anordnung der Volksabstimmung
  liegen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VfGH (abgefragt: `ris.py judikatur "B-VG Art46" --gericht Vfgh`, `"VAbstG §2"` ergab 0 Treffer): VfGH G62/05
(ECLI:AT:VFGH:2005:G62.2005) nennt Art 44 Abs 3 und Art 46 Abs 3 B-VG unter den Normen (Verfassung für
Europa); VfGH WIII2/2013 (ECLI:AT:VFGH:2013:WIII2.2013) betrifft die Volksbefragung (siehe
`VBefrG/Volksbefragung.lean`). Eine Entscheidung zur Stimmberechtigung nach Art 46 Abs 2 selbst wurde nicht
gefunden; das Modell setzt nur den Wortlaut um.

## Befunde

* **Anderer Zeitpunkt als beim Volksbegehren (`stimmberechtigung_unterscheidet_sich`):** Bei der
  Volksabstimmung zählt das Wahlrecht am Abstimmungstag, beim Volksbegehren am letzten Tag des
  Eintragungszeitraums (und dort zusätzlich die Wählerevidenz zum Stichtag). Wer zwischen beiden Tagen 16
  wird, darf abstimmen, aber nicht (mehr) im Eintragungszeitraum unterschreiben.
* **Abstimmungstag (`abstimmungstag_sonntag_oder_feiertag`):** Sonntag oder gesetzlicher Feiertag; beim
  Eintragungszeitraum eines Volksbegehrens gibt es diese Vorgabe nicht.
* **Keine Mindestbeteiligung (`keine_mindestbeteiligung`, `gleichstand_nicht_angenommen`):** Es entscheidet
  die unbedingte Mehrheit der gültig abgegebenen Stimmen; bei Gleichstand ist der Gesetzesbeschluss nicht
  angenommen. Eine Beteiligungsschwelle steht in Art 45 nicht (Modell: `BVG.Gesetzgebung.angenommen`).

## Nicht modelliert

* Wer anordnet im Einzelnen und die Gegenzeichnung (§ 1 Abs 2 VAbstG), Kundmachung (§ 2 Abs 2), der Rest des
  Volksabstimmungsgesetzes (Stimmlisten, Wahlbehörden, Ermittlung, Anfechtung nach Art 141 B-VG), die
  Volksabstimmung nach Art 60 Abs 6 B-VG, Art 46 Abs 3 Satz 2 (Art 26 Abs 6 sinngemäß).
* Die Wählerevidenz bzw. Stimmliste als Voraussetzung der Ausübung: Art 46 Abs 2 nennt nur das Wahlrecht
  zum Nationalrat.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.VAbstG.Volksabstimmung

open AVG.Fristen (Tag Kalender wtNr tagNr Datum)
open VoBG.Eintragung (Einwohner wahlrechtAm)

/-- Gesetzlicher Feiertag: freier Tag des `Kalender`s, der nicht nur Karfreitag oder 24. Dezember ist. -/
def gesetzlicherFeiertag (k : Kalender) (t : Tag) : Bool :=
  k.freieTage.contains t && !k.keineFeiertage.contains t

/-- § 2 Abs 1 VAbstG: Der Tag der Volksabstimmung muss ein Sonntag (`wtNr` 6) oder ein gesetzlicher
    Feiertag sein. -/
def abstimmungstagOk (k : Kalender) (t : Tag) : Bool :=
  decide (wtNr t = 6) || gesetzlicherFeiertag k t

/-- § 2 Abs 1 Satz 2 VAbstG: Der Stichtag darf nicht vor dem Tag der Anordnung liegen. -/
def stichtagOk (anordnung stichtag : Tag) : Bool := decide (anordnung ≤ stichtag)

/-- Art 46 Abs 2 B-VG: Stimmberechtigt ist, wer am Abstimmungstag das Wahlrecht zum Nationalrat besitzt. -/
def stimmberechtigt (abstimmungstag : Datum) (e : Einwohner) : Bool :=
  NRWO.Wahlrecht.wahlberechtigt (wahlrechtAm abstimmungstag e)

/-- Art 45 Abs 1 B-VG: Der Gesetzesbeschluss ist angenommen, wenn mehr gültige Ja- als Nein-Stimmen
    abgegeben werden; `(ja, nein)`. -/
def angenommen (ja nein : Nat) : Bool :=
  BVG.Gesetzgebung.angenommen { ergebnis := some (ja, nein) } == some true

/-- Es gibt keine Mindestbeteiligung: Gleichgültig, wie viele Stimmberechtigte nicht abgestimmt haben,
    entscheidet allein das Verhältnis der gültigen Ja- zu den Nein-Stimmen. -/
theorem keine_mindestbeteiligung (ja nein : Nat) :
    angenommen ja nein = decide (nein < ja) := by
  simp [angenommen, BVG.Gesetzgebung.angenommen]

/-- Bei Stimmengleichheit ist der Gesetzesbeschluss nicht angenommen (auch bei null Stimmen). -/
theorem gleichstand_nicht_angenommen (n : Nat) : angenommen n n = false := by
  simp [keine_mindestbeteiligung]

/-- Wer am letzten Tag des Eintragungszeitraums (11. 5. 2027) noch 15 ist, am Abstimmungstag
    (10. 10. 2027) aber 16: bei der Volksabstimmung stimmberechtigt, beim Volksbegehren nicht. -/
theorem stimmberechtigung_unterscheidet_sich :
    let e : Einwohner := { nummer := 1, land := 0, staatsbuerger := true, geburt := ⟨2011, 6, 1⟩ }
    stimmberechtigt ⟨2027, 10, 10⟩ e = true ∧
    VoBG.Eintragung.stimmberechtigt ⟨2027, 3, 1⟩ ⟨2027, 5, 11⟩ e = false := by
  decide

/-- Der Abstimmungstag muss ein Sonntag oder gesetzlicher Feiertag sein: Ein Sonntag und ein Feiertag
    an einem Werktag sind zulässig, Samstag und Montag nicht (2027). Nichtleerheit beider Ausgänge. -/
theorem abstimmungstag_sonntag_oder_feiertag :
    let k := AVG.Fristen.kalender2026
    abstimmungstagOk k (tagNr 2027 10 10) = true ∧ abstimmungstagOk k (tagNr 2027 10 26) = true ∧
    abstimmungstagOk k (tagNr 2027 10 9) = false ∧ abstimmungstagOk k (tagNr 2027 10 11) = false := by
  decide

/-- Nichtleerheit von `angenommen` und `stichtagOk`: Mehrheit Ja, Mehrheit Nein, Gleichstand; Stichtag
    am Tag der Anordnung zulässig, davor nicht. -/
example : angenommen 51 49 = true ∧ angenommen 49 51 = false ∧ angenommen 50 50 = false ∧
    stichtagOk 100 100 = true ∧ stichtagOk 100 99 = false := by
  decide

end AustrianLawLean.VAbstG.Volksabstimmung
