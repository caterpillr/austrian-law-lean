import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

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

Suchen im RIS am 29. Dezember 2026 (Justiz nach Norm K-KBBG § 16; Justiz, VwGH, VfGH, LVwG nach den Wörtern ‚K-KBBG‘ und ‚K-KBG‘, dem früheren Kurztitel,; VwGH
und LVwG nach Rechtssätzen zu ‚Kindergartengesetz Aufsichtspflicht‘) ergaben keine Entscheidung zu diesem Gesetz.

## Lesart

* Bei schulpflichtigen oder von anderen gebrachten Kindern beginnt die Pflicht mit der Anmeldung (lit b). Ist das Kind ohne
  Anmeldung übernommen oder unter der Obhut des Personals, lässt der Wortlaut beide Lesarten zu (lit a ‚oder‘ lit b; Abs 1
  Satz 2): `offen`. In den Fällen der lit b endet die Pflicht mit der Abmeldung oder mit der Übergabe an die Berechtigten.
* Außerhalb der Einrichtung besteht die Pflicht jedenfalls, wenn das Kind unter der Obhut des Personals steht. Hat sie begonnen
  und ist das Kind ohne Übergabe und Abmeldung weder in der Einrichtung noch unter Obhut, ist das Ergebnis `offen`.
* Aufsichtspflichten nach anderen Gesetzen (etwa ABGB) behandelt das Modul nicht.

## Befunde

* **Ein Schulkind, das weder angemeldet noch übernommen noch unter Obhut ist, steht nicht unter dieser Aufsicht**
  (`schulkind_ohne_anmeldung`).

## Nicht modelliert

* Die sinngemäße Anwendung des § 16 auf Tagesmütter und Tagesväter (§ 49) und auf Kleingruppen (§ 51c).
* Die Haftung bei Verletzung der Aufsichtspflicht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 16 K-KBBG (Kärnten): Beginn und Ende der Aufsichtspflicht des pädagogischen Personals | `schulkind_ohne_anmeldung`, `aufsicht_endet_mit_uebergabe`

namespace AustrianLawLean.KKBBG.Aufsicht

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und ofBool)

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
def begonnen (l : Lage) : Wertung :=
  if fallLitB l then
    if l.ordnungsgemaessAngemeldet then .ja
    else if l.uebernommen || l.unterObhutDesPersonals then .offen else .nein
  else ofBool l.uebernommen

/-- § 16 Abs 3: Hat sie geendet? -/
def beendet (l : Lage) : Bool := l.anBerechtigteUebergeben || (fallLitB l && l.ordnungsgemaessAbgemeldet)

/-- § 16: Obliegt dem pädagogischen Personal die Aufsicht? Ist sie begonnen und nicht beendet, das Kind aber weder in der Einrichtung
noch unter Obhut (etwa weggelaufen), sagt der Text nicht, dass sie endet: Abs 3 nennt als Ende nur Übergabe und Abmeldung (`offen`). -/
def aufsichtspflicht (stichtag : Datum) (l : Lage) : Option Wertung :=
  if Datum.lt stichtag modellBeginn then none
  else some (und (ofBool (l.besucht && !beendet l))
    (und (if l.inDerEinrichtung || l.unterObhutDesPersonals then .ja else .offen) (begonnen l)))

/-- § 16 Abs 2 lit b: Ein Schulkind, das weder angemeldet noch übernommen noch unter Obhut ist, steht nicht unter dieser
Aufsichtspflicht. -/
theorem schulkind_ohne_anmeldung (s : Datum) (l : Lage) (hs : Datum.lt s modellBeginn = false) (h : l.schulpflichtig = true)
    (hn : l.ordnungsgemaessAngemeldet = false) (hu : l.uebernommen = false) (ho : l.unterObhutDesPersonals = false) :
    aufsichtspflicht s l = some .nein := by
  have und_nein : ∀ a : Wertung, und a .nein = .nein := fun a => by cases a <;> rfl
  simp [aufsichtspflicht, begonnen, fallLitB, hs, h, hn, hu, ho, und_nein]

/-- § 16 Abs 3: Mit der Übergabe an die Berechtigten endet die Pflicht. -/
theorem aufsicht_endet_mit_uebergabe (s : Datum) (l : Lage) (hs : Datum.lt s modellBeginn = false)
    (h : l.anBerechtigteUebergeben = true) : aufsichtspflicht s l = some .nein := by
  have nein_und : ∀ a : Wertung, und .nein a = .nein := fun a => by cases a <;> rfl
  simp [aufsichtspflicht, beendet, hs, h, ofBool, nein_und]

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

example : aufsichtspflicht ⟨2027, 1, 7⟩ musterKind = some .ja ∧
    aufsichtspflicht ⟨2027, 1, 7⟩ { musterKind with uebernommen := false } = some .nein ∧
    aufsichtspflicht ⟨2027, 1, 7⟩ { musterKind with besucht := false } = some .nein ∧
    aufsichtspflicht ⟨2027, 1, 7⟩ { musterKind with anBerechtigteUebergeben := true } = some .nein ∧
    aufsichtspflicht ⟨2027, 1, 7⟩ { musterKind with ordnungsgemaessAbgemeldet := true } = some .ja := by decide

example : aufsichtspflicht ⟨2027, 1, 7⟩ musterSchulkind = some .ja ∧
    aufsichtspflicht ⟨2027, 1, 7⟩ { musterSchulkind with ordnungsgemaessAngemeldet := false } = some .nein ∧
    aufsichtspflicht ⟨2027, 1, 7⟩ { musterSchulkind with ordnungsgemaessAngemeldet := false, uebernommen := true }
      = some .offen ∧
    aufsichtspflicht ⟨2027, 1, 7⟩ { musterSchulkind with ordnungsgemaessAbgemeldet := true } = some .nein := by decide

/-- Die Grenze des Modells: 31. August und 1. September 2024. -/
example : aufsichtspflicht ⟨2024, 8, 31⟩ musterKind = none ∧ aufsichtspflicht ⟨2024, 9, 1⟩ musterKind = some .ja := by
  decide

/-- Beim Ausflug (außerhalb der Einrichtung) entscheidet die Obhut. -/
example : aufsichtspflicht ⟨2027, 1, 7⟩ { musterKind with inDerEinrichtung := false, unterObhutDesPersonals := true }
      = some .ja ∧
    aufsichtspflicht ⟨2027, 1, 7⟩ { musterKind with inDerEinrichtung := false } = some .offen ∧
    aufsichtspflicht ⟨2027, 1, 7⟩ { musterKind with inDerEinrichtung := false, uebernommen := false } = some .nein := by decide

end AustrianLawLean.KKBBG.Aufsicht
