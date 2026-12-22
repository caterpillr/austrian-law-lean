import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.GBG.Grundbuchsfristen

/-!
# Übergangsartikel der Novellen (GBG Art 10, 11 § 2, 31, 32, 41)

Fassung: RIS, geltende Fassung am 22. Dezember 2026, CC BY 4.0, Allgemeines Grundbuchsgesetz 1955 (GBG 1955, BGBl. Nr. 39/1955, Gesetzesnummer `10001941`): Art. 10 (`NOR40030070`), Art. 11 § 2 (`NOR40108486`), Art. 31 (`NOR40047041`), Art. 32 (`NOR12160351`), Art. 41 (`NOR12160258`).

Zitate:
* **Art. 10 GBG (BGBl. I Nr. 76/2002):**
  * Art 10 Satz 1: „Mit Rücksicht auf dieses Bundesgesetz dürfen bereits von dem seiner Kundmachung folgenden Tag an Verordnungen erlassen sowie sonstige organisatorische und personelle Maßnahmen getroffen werden.“
  * Art 10 Satz 2: „Die Verordnungen dürfen frühestens mit 1. Jänner 2003 in Wirksamkeit gesetzt werden.“
* **Art. 11 § 2 GBG (BGBl. I Nr. 71/2009):**
  * Art 11 § 2: „Mit diesem Bundesgesetz wird die Richtlinie 2007/36/EG des Europäischen Parlaments und des Rates vom 11. Juli 2007 über die Ausübung bestimmter Rechte von Aktionären in börsenotierten Gesellschaften, ABl. Nr. L 184 vom 14.7.2007, S. 17, umgesetzt.“
* **Art. 31 GBG (BGBl. I Nr. 112/2003):**
  * Art 31 Satz 1: „Mit Rücksicht auf dieses Bundesgesetz dürfen bereits von dem seiner Kundmachung folgenden Tag an Verordnungen erlassen sowie sonstige organisatorische und personelle Maßnahmen getroffen werden.“
  * Art 31 Satz 2: „Die Verordnungen dürfen frühestens mit dem 1. Jänner 2005 in Wirksamkeit gesetzt werden.“
* **Art. 32 GBG (BGBl. I Nr. 140/1997):**
  * Art 32 Z 14 Satz 1: „Die Art. II Z 1 bis 3 (§§ 13, 14, 14a, 14b und 16 AußStrG), VI Z 9 lit. b und c (§ 49 Abs. 2 Z 1 und 1a JN), VII Z 34 und 36 bis 42 (§§ 500, 502, 505 bis 508a ZPO), 43 lit. b (§ 510 Abs. 3 dritter Satz ZPO) und 46 bis 48 (§§ 521a, 527 und 528 ZPO), VIII Z 5 (§ 371 EO), XII Z 1 bis 4 (§§ 125 bis 127 und 129 GBG 1955), XXI (§ 26 WEG 1975), XXII (§ 22 WGG), XXIV Z 2 (§ 37 MRG), XXVI Z 4 lit. a (§ 44 Abs. 1 ASGG - soweit sich dieser auf den § 508 ZPO bezieht), 5 bis 7 (§§ 45, 46 und 47 ASGG), XXVII Z 1 (§ 15 Abs. 3 UVG 1985) und XXIX (§ 25 HeizKG) sind anzuwenden, wenn das Datum der Entscheidung der zweiten Instanz nach dem 31. Dezember 1997 liegt.“
* **Art. 41 GBG (BGBl. Nr. 343/1989):**
  * Art 41 Z 1 Satz 1: „Dieses Bundesgesetz tritt mit dem 1. August 1989 in Kraft; dies soweit im folgenden nichts anderes bestimmt wird.“
  * Art 41 Z 5 Satz 1: „Die Art. II Z 1 (§§ 13 bis 16 AußStrG) und 6 (§§ 227 und 232 AußStrG), X Z 20 bis 24 (§§ 488, 500, 500a, 501 und 502 ZPO), 26 bis 30 (§§ 505 bis 508a ZPO), 31 lit. a und c (§ 510 ZPO), 33 (§ 519 ZPO) und 35 bis 39 (§§ 521 a, 523, 526 bis 528 ZPO), XI Z 2 (§ 83 EO) und 3 (§ 239 EO), XXIV Z 2 bis 6 (§§ 125 bis 129 GBG), XXXVI Z 4 (§ 25 GGG) sowie XXXVII Z 3 bis 5 (§§ 45 bis 47 ASGG) sind anzuwenden, wenn das Datum der Entscheidung der zweiten Instanz nach dem 31. Dezember 1989 liegt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Die Artikel wurden nicht unter „GBG §“ abgefragt (RIS führt Artikelnormen anders); gelesen am 22. Dezember 2026 sind nur die Texte selbst. Eine Suche nach
Entscheidungen zu den Übergangsbestimmungen steht im Paketbericht.

## Spannungen

Keine.

## Befunde

* **Zweitinstanzdatum (`aenderungAnzuwenden125_beispiele`):** Die Neufassungen von 1989 und 1997 gelten für die §§ 125 ff nach dem Datum der Entscheidung der zweiten
  Instanz, nicht nach dem Gesuch.

## Annahmen

* Die Verordnungen nach Art 10 und 31 werden durch Tag der Kundmachung, der Erlassung und des Wirksamwerdens beschrieben.

## Nicht modelliert

Die Richtlinienumsetzung (Art 11 § 2) und die übrigen, nicht das GBG betreffenden Ziffern der Artikel 32 und 41. Der Übergang der Änderungen von 2005 ist in den
Artikeln dieses Pakets nicht geregelt: BGBl. I Nr. 112/2003, Art. XXXII § 1 setzt die Änderungen am 1. Jänner 2005 ohne eigene Übergangsregel in Kraft (für die
verwiesenen Vorschriften des AußStrG gilt dessen § 203); BGBl. I Nr. 52/2009, Art. 16 Abs 1 und 4 ebenso am 1. Juli 2009 (§§ 62, 63 AußStrG nach dem Tag der
Entscheidung zweiter Instanz).


Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art 10, 11 § 2, 31, 32, 41 GBG | `aenderungAnzuwenden125_beispiele`, `verordnung1031_beispiele`

namespace AustrianLawLean.GBG.Uebergangsartikel

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GBG.Grundbuchsfristen (neuesRecht)

/-! ## Art 41 (BGBl Nr 343/1989) und Art 32 (BGBl I Nr 140/1997): §§ 125 bis 129 -/

/-- Die beiden Novellen mit Zweitinstanz-Regel. -/
inductive Novelle125 where
  | artikel41von1989
  | artikel32von1997
  deriving DecidableEq, Repr

/-- Art 41 Z 5, Art 32 Z 14: Ist die Neufassung des Paragraphen anzuwenden? Nach dem Datum der Entscheidung der zweiten Instanz (nach dem 31. Dezember 1989 bzw. 1997);
    1989 betrifft die §§ 125 bis 129, 1997 die §§ 125 bis 127 und 129; für andere Paragraphen sagt die Ziffer nichts.
    @key 10001941/art41/z5/satz1
    @key 10001941/art32/z14/satz1
    @nicht-modelliert 10001941/art41/z5/satz2: RIS-Anmerkung, dass Z 6 bis 19 andere Vorschriften betreffen.
    @nicht-modelliert 10001941/art32/z14/satz2: RIS-Anmerkung, dass Z 15 bis 20 andere Vorschriften betreffen.
    @nicht-modelliert 10001941/art32/t1/satz1: RIS-Anmerkung, dass Z 3 bis 13 andere Vorschriften betreffen.
    @nicht-modelliert 10001941/art41/z1/satz2: RIS-Anmerkung, dass Z 2 bis 4 andere Vorschriften betreffen. -/
def aenderungAnzuwenden125 (novelle : Novelle125) (paragraph : Nat) (zweiteInstanz : Datum) : Wertung :=
  match novelle with
  | .artikel41von1989 => if 125 ≤ paragraph ∧ paragraph ≤ 129 then .ofBool (neuesRecht .jaenner1990 zweiteInstanz) else .offen
  | .artikel32von1997 =>
    if (125 ≤ paragraph ∧ paragraph ≤ 127) ∨ paragraph = 129 then .ofBool (neuesRecht .jaenner1998 zweiteInstanz) else .offen

/-- Art 41 Z 1: Gilt das Bundesgesetz an diesem Tag? Ab 1. August 1989, soweit nicht anderes bestimmt ist (dann ab diesem Tag).
    @key 10001941/art41/z1/satz1 -/
def inKraft41 (abweichendBestimmt : Option Datum) (tag : Datum) : Bool :=
  match abweichendBestimmt with
  | some d => Datum.le d tag
  | none => neuesRecht .august1989 tag

/-! ## Art 10 (BGBl I Nr 76/2002) und Art 31 (BGBl I Nr 112/2003): Verordnungen -/

/-- Die beiden Artikel mit Verordnungsermächtigung. -/
inductive Ermaechtigung1031 where
  | artikel10
  | artikel31
  deriving DecidableEq, Repr

/-- Die früheste Wirksamkeit der Verordnungen.
    @key 10001941/art10/t1/satz2
    @key 10001941/art31/t1/satz2 -/
def fruehesteWirksamkeit : Ermaechtigung1031 → Datum
  | .artikel10 => ⟨2003, 1, 1⟩
  | .artikel31 => ⟨2005, 1, 1⟩

/-- Art 10, Art 31: Durfte die Verordnung so erlassen und in Wirksamkeit gesetzt werden? Erlassen ab dem Tag nach der Kundmachung, wirksam frühestens zum festen Tag.
    @key 10001941/art10/t1/satz1
    @key 10001941/art31/t1/satz1
    @nicht-modelliert 10001941/art11p2/t1: Umsetzungshinweis auf die Richtlinie 2007/36/EG, kein Tatbestand mit Rechtsfolge. -/
def verordnungZulaessig1031 (artikel : Ermaechtigung1031) (kundmachung erlassen wirksam : Datum) : Wertung :=
  .ofBool (Datum.lt kundmachung erlassen && Datum.le (fruehesteWirksamkeit artikel) wirksam)

/-! ## Sätze -/

/-- Art 41 Z 5 und Art 32 Z 14: beide Grenztage, je Paragraph. -/
theorem aenderungAnzuwenden125_beispiele :
    aenderungAnzuwenden125 .artikel41von1989 128 ⟨1989, 12, 31⟩ = .nein ∧ aenderungAnzuwenden125 .artikel41von1989 128 ⟨1990, 1, 1⟩ = .ja ∧
      aenderungAnzuwenden125 .artikel41von1989 125 ⟨1990, 1, 1⟩ = .ja ∧ aenderungAnzuwenden125 .artikel41von1989 129 ⟨1990, 1, 1⟩ = .ja ∧
      aenderungAnzuwenden125 .artikel41von1989 124 ⟨1990, 1, 1⟩ = .offen ∧ aenderungAnzuwenden125 .artikel41von1989 130 ⟨1990, 1, 1⟩ = .offen ∧
      aenderungAnzuwenden125 .artikel32von1997 127 ⟨1997, 12, 31⟩ = .nein ∧ aenderungAnzuwenden125 .artikel32von1997 127 ⟨1998, 1, 1⟩ = .ja ∧
      aenderungAnzuwenden125 .artikel32von1997 125 ⟨1998, 1, 1⟩ = .ja ∧ aenderungAnzuwenden125 .artikel32von1997 129 ⟨1998, 1, 1⟩ = .ja ∧
      aenderungAnzuwenden125 .artikel32von1997 128 ⟨1998, 1, 1⟩ = .offen ∧ aenderungAnzuwenden125 .artikel32von1997 124 ⟨1998, 1, 1⟩ = .offen := by decide

/-- Art 41 Z 1. -/
theorem inKraft41_beispiele :
    inKraft41 none ⟨1989, 7, 31⟩ = false ∧ inKraft41 none ⟨1989, 8, 1⟩ = true ∧ inKraft41 (some ⟨1990, 1, 1⟩) ⟨1989, 8, 1⟩ = false ∧
      inKraft41 (some ⟨1990, 1, 1⟩) ⟨1990, 1, 1⟩ = true := by decide

/-- Art 10 und 31. -/
theorem verordnung1031_beispiele :
    verordnungZulaessig1031 .artikel10 ⟨2002, 4, 1⟩ ⟨2002, 4, 2⟩ ⟨2003, 1, 1⟩ = .ja ∧
      verordnungZulaessig1031 .artikel10 ⟨2002, 4, 1⟩ ⟨2002, 4, 1⟩ ⟨2003, 1, 1⟩ = .nein ∧
      verordnungZulaessig1031 .artikel10 ⟨2002, 4, 1⟩ ⟨2002, 4, 2⟩ ⟨2002, 12, 31⟩ = .nein ∧
      verordnungZulaessig1031 .artikel31 ⟨2003, 12, 1⟩ ⟨2003, 12, 2⟩ ⟨2005, 1, 1⟩ = .ja ∧
      verordnungZulaessig1031 .artikel31 ⟨2003, 12, 1⟩ ⟨2003, 12, 2⟩ ⟨2004, 12, 31⟩ = .nein := by decide

end AustrianLawLean.GBG.Uebergangsartikel
