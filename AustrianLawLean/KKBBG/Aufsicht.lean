import AustrianLawLean.Grundlagen.Datum

/-!
# K-KBBG: Aufsichtspflicht des pädagogischen Personals (§ 16)

Kärntner Kinderbildungs- und -betreuungsgesetz, Wortlaut aus dem RIS, Fassung vom 29. Dezember 2026 (Gesetzesnummer
20000229), CC BY 4.0.

§ 16 Abs 1, `LKT40017877`: „Dem pädagogischen Personal der Kinderbildungs- und -betreuungseinrichtung obliegt die Aufsicht
über jene Kinder, die die Kinderbildungs- und -betreuungseinrichtung besuchen. Die Aufsichtspflicht besteht auch außerhalb
der Kinderbildungs- und -betreuungseinrichtung, wenn und solange die Kinder unter der Obhut des pädagogischen Personals
stehen.“

§ 16 Abs 2: „Die Aufsichtspflicht beginnt“ (lit a) „mit der Übernahme des Kindes in der Kinderbildungs- oder
-betreuungseinrichtung oder“ (lit b) „bei schulpflichtigen Kindern oder in jenen Fällen, in denen das Kind nicht von den
Erziehungsberechtigten selbst oder von diesen bevollmächtigten Personen in die Kinderbildungs- und -betreuungseinrichtung
gebracht wird, mit der ordnungsgemäßen Anmeldung beim pädagogischen Personal.“

§ 16 Abs 3: „Die Aufsichtspflicht endet mit der Übergabe des Kindes an die Erziehungsberechtigten oder andere, von den
Erziehungsberechtigten zur Übernahme des Kindes bevollmächtigte Personen, oder, in den Fällen des Abs. 2 lit. b, mit der
ordnungsgemäßen Abmeldung beim pädagogischen Personal.“

Fassung: § 16 (`LKT40017877`); Gesetzesnummer 20000229.

## Geltungsbeginn

Das Modell antwortet für Zeitpunkte ab dem 1. September 2024 (`none` davor), wie die übrigen Module zu diesem Gesetz. § 16
in dieser Fassung gilt seit 1. September 2023.

## Rechtsprechung

Siehe das Prüfblatt: Eine Suche nach dem Gesetzestitel fand keinen Rechtssatz zu diesem Gesetz.

## Lesart

* Die lit b tritt an die Stelle der lit a: Bei schulpflichtigen oder von anderen gebrachten Kindern beginnt die Pflicht erst
  mit der Anmeldung. In diesen Fällen endet sie mit der Abmeldung oder mit der Übergabe an die Berechtigten.
* Außerhalb der Einrichtung besteht die Pflicht genau dann, wenn das Kind unter der Obhut des Personals steht.
* Aufsichtspflichten nach anderen Gesetzen (etwa ABGB) behandelt das Modul nicht.

## Befunde

* **Bei Schulkindern beginnt die Aufsicht erst mit der Anmeldung** (`schulkind_ohne_anmeldung`), auch wenn das Kind schon im
  Haus ist.

## Nicht modelliert

* Die Haftung bei Verletzung der Aufsichtspflicht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 16 K-KBBG (Kärnten): Beginn und Ende der Aufsichtspflicht des pädagogischen Personals | `schulkind_ohne_anmeldung`, `aufsicht_endet_mit_uebergabe`

namespace AustrianLawLean.KKBBG.Aufsicht

open AustrianLawLean.Grundlagen (Datum)

/-- Ab diesem Stichtag antwortet das Modell. -/
def modellBeginn : Datum := ⟨2024, 9, 1⟩

/-- Die Lage eines Kindes, das die Einrichtung besucht. -/
structure Lage where
  besucht : Bool
  schulpflichtig : Bool
  /-- Von den Erziehungsberechtigten oder einer bevollmächtigten Person gebracht. -/
  vonBerechtigtenGebracht : Bool
  inDerEinrichtung : Bool
  unterObhutDesPersonals : Bool
  uebernommen : Bool
  ordnungsgemaessAngemeldet : Bool
  anBerechtigteUebergeben : Bool
  ordnungsgemaessAbgemeldet : Bool

/-- § 16 Abs 2 lit b: Gilt die Sonderregel für Beginn und Ende? -/
def fallLitB (l : Lage) : Bool := l.schulpflichtig || !l.vonBerechtigtenGebracht

/-- § 16 Abs 2: Hat die Aufsichtspflicht begonnen? -/
def begonnen (l : Lage) : Bool := if fallLitB l then l.ordnungsgemaessAngemeldet else l.uebernommen

/-- § 16 Abs 3: Hat sie geendet? -/
def beendet (l : Lage) : Bool := l.anBerechtigteUebergeben || (fallLitB l && l.ordnungsgemaessAbgemeldet)

/-- § 16: Obliegt dem pädagogischen Personal die Aufsicht? Außerhalb der Einrichtung nur unter seiner Obhut. -/
def aufsichtspflicht (stichtag : Datum) (l : Lage) : Option Bool :=
  if Datum.lt stichtag modellBeginn then none
  else some (l.besucht && begonnen l && !beendet l && (l.inDerEinrichtung || l.unterObhutDesPersonals))

/-- § 16 Abs 2 lit b: Ein Schulkind ohne ordnungsgemäße Anmeldung steht nicht unter dieser Aufsichtspflicht. -/
theorem schulkind_ohne_anmeldung (s : Datum) (l : Lage) (hs : Datum.lt s modellBeginn = false) (h : l.schulpflichtig = true)
    (hn : l.ordnungsgemaessAngemeldet = false) : aufsichtspflicht s l = some false := by
  simp [aufsichtspflicht, begonnen, fallLitB, hs, h, hn]

/-- § 16 Abs 3: Mit der Übergabe an die Berechtigten endet die Pflicht. -/
theorem aufsicht_endet_mit_uebergabe (s : Datum) (l : Lage) (hs : Datum.lt s modellBeginn = false)
    (h : l.anBerechtigteUebergeben = true) : aufsichtspflicht s l = some false := by
  simp [aufsichtspflicht, beendet, hs, h]

/-- § 16 Abs 3: Bei einem Kind, das Berechtigte gebracht haben und das nicht schulpflichtig ist, ändert die Abmeldung nichts. -/
theorem abmeldung_genuegt_nicht (s : Datum) (l : Lage) (h : fallLitB l = false) (a : Bool) :
    aufsichtspflicht s { l with ordnungsgemaessAbgemeldet := a } = aufsichtspflicht s l := by
  have h' : (!l.vonBerechtigtenGebracht) = false ∧ l.schulpflichtig = false := by
    simp [fallLitB] at h; simp [h]
  simp [aufsichtspflicht, begonnen, beendet, fallLitB, h'.1, h'.2]

/-- Ein Kindergartenkind, das die Mutter gebracht hat. -/
def musterKind : Lage := ⟨true, false, true, true, false, true, false, false, false⟩

/-- Ein Schulkind im Hort, das angemeldet ist. -/
def musterSchulkind : Lage := ⟨true, true, false, true, false, false, true, false, false⟩

example : aufsichtspflicht ⟨2027, 1, 7⟩ musterKind = some true ∧
    aufsichtspflicht ⟨2027, 1, 7⟩ { musterKind with uebernommen := false } = some false ∧
    aufsichtspflicht ⟨2027, 1, 7⟩ { musterKind with besucht := false } = some false ∧
    aufsichtspflicht ⟨2027, 1, 7⟩ { musterKind with anBerechtigteUebergeben := true } = some false ∧
    aufsichtspflicht ⟨2027, 1, 7⟩ { musterKind with ordnungsgemaessAbgemeldet := true } = some true := by decide

example : aufsichtspflicht ⟨2027, 1, 7⟩ musterSchulkind = some true ∧
    aufsichtspflicht ⟨2027, 1, 7⟩ { musterSchulkind with ordnungsgemaessAngemeldet := false, uebernommen := true }
      = some false ∧
    aufsichtspflicht ⟨2027, 1, 7⟩ { musterSchulkind with ordnungsgemaessAbgemeldet := true } = some false := by decide

/-- Die Grenze des Modells: 31. August und 1. September 2024. -/
example : aufsichtspflicht ⟨2024, 8, 31⟩ musterKind = none ∧ aufsichtspflicht ⟨2024, 9, 1⟩ musterKind = some true := by
  decide

/-- Beim Ausflug (außerhalb der Einrichtung) entscheidet die Obhut. -/
example : aufsichtspflicht ⟨2027, 1, 7⟩ { musterKind with inDerEinrichtung := false, unterObhutDesPersonals := true }
      = some true ∧
    aufsichtspflicht ⟨2027, 1, 7⟩ { musterKind with inDerEinrichtung := false } = some false := by decide

end AustrianLawLean.KKBBG.Aufsicht
