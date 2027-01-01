import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Ärztegesetz 1998: Anrechnung, Diplome und Bescheinigungen (§§ 14, 15)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Ärztegesetz 1998 (ÄrzteG 1998, Gesetzesnummer `10011138`):
§ 14 (`NOR40279701`), § 15 (`NOR40279702`).
Geltung: § 14 Abs 1 rückwirkend seit 1. Juni 2026 (§ 254c Abs 1), § 15 Abs 1 seit dem Tag nach der Kundmachung der
Novelle BGBl. I Nr. 65/2026. Frühere Fassungen rechnet das Modul nicht.

Zitate:
* **§ 14 Abs 3:** „Die Österreichische Ärztekammer hat mit Bescheid innerhalb einer Frist von vier Monaten ab dem
  Zeitpunkt, zu dem der Antragsteller den Antrag einschließlich der vollständigen Unterlagen einreicht, zu entscheiden.“
* **§ 15 Abs 1 letzter Satz:** „Sofern hervorkommt, dass eine für die Ausstellung erforderliche Voraussetzung schon
  ursprünglich nicht bestanden hat oder die Ausstellung erschlichen wurde, hat die betreffende Person auf Verlangen der
  Österreichischen Ärztekammer das Diplom zur Einziehung unverzüglich zu übermitteln.“

## Rechtsprechung

Justiz (Rechtssätze, 1. Jänner 2027; auch unter „ÄrzteG §N“ gesucht, dort nur Treffer zu älteren Ärztegesetzen mit anderer
Zählung): zu §§ 14 und 15 je 0 Treffer. VwGH:
* **VwGH Ra 2024/11/0193** (`ECLI:AT:VWGH:2026:RA2024110193.L01`), zu § 14 Abs 1 Z 1: »Für die Anrechnung kommen daher nur solche
  Ausbildungszeiten in Betracht, die gemäß der ÄAO 2006 oder gemäß der ÄAO 2015 absolviert wurden.« Zeiten nach der
  ÄAO 1994 sind damit ausgeschlossen; die Zeitart `aaoAusbildung` meint nur die beiden Ordnungen.
* **VwGH Ra 2023/11/0065** (`ECLI:AT:VWGH:2024:RA2023110065.L04`) zur Zuständigkeit für den Anrechnungsbescheid in der
  Fassung der Novelle 2020 (der Präsident der Ärztekammer); die Zuständigkeit rechnet das Modell nicht.

Nicht gelesen: die übrigen Treffer zu § 14; zu § 15 ein Treffer (2003/11/0186) zu alten Ausbildungsordnungen.

## Spannungen

Keine.

## Annahmen

* Ob eine Zeit gleichwertig ist, ist eine Wertung.
* Die Entscheidungsfrist von vier Monaten rechnet das Modell nach `Grundlagen/Fristende`; ein freier Tag am Ende lässt
  zwischen beiden Lesarten offen.

## Nicht modelliert

* § 14 Abs 2 (Unterrichtung über die anrechenbaren Zeiten), Gebühren, Diplomgestaltung.
* Der Inhalt der Bescheinigungen über erworbene Rechte nach den Art 23, 27 und 30 der Richtlinie 2005/36/EG.

Keine Rechtsauskunft. Siehe README.

* `@nicht-modelliert 10011138/p14/abs2: Pflicht zur Unterrichtung über die anrechenbaren Zeiten, ohne Rechengröße`
-/

-- Modultabelle: §§ 14, 15 ÄrzteG (Anrechnung, Entscheidungsfrist, Diplom, Bescheinigungen, Einziehung) | `aerzteg_anrechnung_nur_gleichwertig`, `aerzteg_anrechnung_frist_vier_monate`, `aerzteg_diplom_einziehung`

namespace AustrianLawLean.AerzteG.Anrechnung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Zeiten des § 14 Abs 1 Z 1 bis 6. -/
inductive Zeit where
  /-- Z 1: Ausbildungszeiten zum Arzt, Facharzt oder Additivfach nach ÄAO 2006 oder ÄAO 2015. -/
  | aaoAusbildung
  /-- Z 2: Ausbildungszeiten im Ausland nach den dortigen Vorschriften. -/
  | auslandsAusbildung
  /-- Z 3: Tätigkeit unter Anleitung und Aufsicht in einem EU-, EWR-Staat oder der Schweiz zum Erwerb der Kenntnisse. -/
  | ewrTaetigkeit
  /-- Z 4: Präsenz- oder Ausbildungsdienst. -/
  | praesenzdienst
  /-- Z 5: Zivildienst. -/
  | zivildienst
  /-- Z 6: ärztliche Tätigkeiten für eine Spezialisierung. -/
  | aerztlicheTaetigkeit
  deriving DecidableEq, Repr

/-- @key 10011138/p14/abs1
    § 14 Abs 1: Anzurechnen ist auf Antrag bei Gleichwertigkeit, wenn nicht § 5a anzuwenden ist; ärztliche Tätigkeiten
    (Z 6) nur für Spezialisierungen. Zeiten der Basisausbildung sind auf die spätere Ausbildung nie anzurechnen (§ 254b
    Abs 3, `Basisausbildung.anrechnungAufSpaetereAusbildung`). -/
def anzurechnen (z : Zeit) (antrag s5aAnwendbar fuerSpezialisierung : Bool) (gleichwertig : Wertung) : Wertung :=
  if s5aAnwendbar || !antrag then .nein
  else if z == .aerztlicheTaetigkeit && !fuerSpezialisierung then .nein
  else gleichwertig

/-- @key 10011138/p14/abs3
    § 14 Abs 3: Die Ärztekammer entscheidet mit Bescheid binnen vier Monaten, ab dem Antrag mit vollständigen Unterlagen.
    Ohne vollständige Unterlagen läuft die Frist nicht. -/
def entscheidungImRahmenDerFrist (unterlagenVollstaendig : Bool) (vollstaendigAm entschieden : Datum) : Wertung :=
  if !unterlagenVollstaendig || Datum.lt entschieden vollstaendigAm then .offen
  else rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate vollstaendigAm 4) entschieden

/-- @key 10011138/p15/abs1/satz1, 10011138/p15/abs1/z1-5, 10011138/p15/abs1/z3a, 10011138/p15/abs1/s1/satz1
    § 15 Abs 1: Wer die Erfordernisse erfüllt, erhält das Diplom auf Antrag. -/
def diplomAuszustellen (erfordernisseErfuellt antrag : Bool) : Bool :=
  erfordernisseErfuellt && antrag

/-- @key 10011138/p15/abs1/s1/satz2
    § 15 Abs 1: Einziehung: auf Verlangen der Kammer unverzüglich zu übermitteln, wenn eine Voraussetzung von Anfang an
    fehlte oder das Diplom erschlichen wurde. -/
def diplomZurueckzugeben (ursprungsmangel erschlichen verlangt : Bool) : Bool :=
  (ursprungsmangel || erschlichen) && verlangt

/-- @key 10011138/p15/abs2
    § 15 Abs 2: Bescheinigung nach Art 23 Abs 6 der Richtlinie für Ausbildungsnachweise von vor dem 1. Jänner 1994 mit
    abweichender Bezeichnung, wenn die Ausbildung den Art 24, 25 oder 28 entspricht und dem österreichischen Diplom
    gleichzuhalten ist. -/
def bescheinigungAltnachweis (ausgestellt : Datum) (bezeichnungAbweichend entsprichtRichtlinie gleichzuhalten antrag : Bool) : Bool :=
  Datum.lt ausgestellt ⟨1994, 1, 1⟩ && bezeichnungAbweichend && entsprichtRichtlinie && gleichzuhalten && antrag

/-- @key 10011138/p15/abs3
    § 15 Abs 3: Bescheinigung für Inhaber eines Allgemeinmedizin- oder Facharztdiploms: Ausbildung nach der Richtlinie
    oder erworbene Rechte. -/
def bescheinigungDiplom (diplomAusgestellt entsprichtRichtlinie erworbeneRechte antrag : Bool) : Bool :=
  diplomAusgestellt && (entsprichtRichtlinie || erworbeneRechte) && antrag

/-- @key 10011138/p15/abs4
    § 15 Abs 4: Bescheinigung zur Dienstleistung im Ausland: EU-, EWR- oder Schweizer Staatsangehörige, die den Beruf in
    Österreich rechtmäßig ausüben, eingetragen sind und deren Berufsausübung nicht vorläufig oder befristet untersagt
    ist. -/
def bescheinigungDienstleistung (ewrStaatsangehoerig rechtmaessigAusgeuebt eingetragen untersagt antrag : Bool) : Bool :=
  ewrStaatsangehoerig && rechtmaessigAusgeuebt && eingetragen && !untersagt && antrag

/-- Das Dokument, das nach § 15 Abs 5 einzuziehen sein kann. -/
inductive Einziehungsdokument where
  /-- Die Bescheinigung zur Dienstleistung nach § 15 Abs 4. -/
  | bescheinigungDienstleistung
  /-- Ein Diplom nach § 15 Abs 1 Z 4 oder 5. -/
  | diplomZ4oder5
  /-- Ein anderes Dokument. -/
  | anderes
  deriving DecidableEq, Repr

/-- @key 10011138/p15/abs5
    § 15 Abs 5: Bei Untersagung (für deren Dauer) oder Erlöschen der Berechtigung ist die Bescheinigung nach Abs 4 auf
    Verlangen zu übermitteln. Gleiches gilt für die Diplome nach Abs 1 Z 4 und 5; bei ihnen kann sich die Pflicht auch
    aus einer Auflage, Bedingung oder Befristung im Bescheid nach § 59 Abs 2 ergeben (`bescheidVerpflichtet`).
    Für andere Dokumente sagt der Absatz nichts. -/
def dokumentZurueckzugeben (d : Einziehungsdokument) (untersagt erloschen bescheidVerpflichtet verlangt : Bool) : Wertung :=
  match d with
  | .bescheinigungDienstleistung => Wertung.ofBool ((untersagt || erloschen) && verlangt)
  | .diplomZ4oder5 => Wertung.ofBool (((untersagt || erloschen) && verlangt) || bescheidVerpflichtet)
  | .anderes => .offen

/-- Die Entscheidung über Ausstellung und Versagung (§ 15 Abs 6). -/
inductive Erledigung where
  /-- Ausstellen. -/
  | ausstellen
  /-- Mit Bescheid versagen (Präsident der Ärztekammer). -/
  | versagenMitBescheid
  deriving DecidableEq, Repr

/-- @key 10011138/p15/abs6
    § 15 Abs 6: Fehlen die Voraussetzungen des Abs 1, 2, 3 oder 4, versagt der Präsident die Ausstellung mit Bescheid. -/
def erledigungBeiAntrag (voraussetzungen : Bool) : Erledigung :=
  if voraussetzungen then .ausstellen else .versagenMitBescheid

/-- Nur gleichwertige Zeiten werden angerechnet, und nicht neben § 5a. -/
theorem aerzteg_anrechnung_nur_gleichwertig (z : Zeit) (a s : Bool) :
    anzurechnen z a true s .ja = .nein ∧ anzurechnen .aaoAusbildung true false false .offen = .offen := by
  exact ⟨by simp [anzurechnen], by decide⟩

/-- Über den vollständigen Antrag ist in vier Monaten zu entscheiden: 10. Februar, 10. Juni. -/
theorem aerzteg_anrechnung_frist_vier_monate :
    entscheidungImRahmenDerFrist true ⟨2027, 2, 10⟩ ⟨2027, 6, 10⟩ = .ja ∧
    entscheidungImRahmenDerFrist true ⟨2027, 2, 10⟩ ⟨2027, 6, 11⟩ = .nein ∧
    entscheidungImRahmenDerFrist false ⟨2027, 2, 10⟩ ⟨2027, 6, 10⟩ = .offen ∧
    entscheidungImRahmenDerFrist true ⟨2027, 2, 10⟩ ⟨2027, 2, 9⟩ = .offen := by
  decide +kernel

/-- Ein erschlichenes oder von Anfang an fehlerhaftes Diplom ist auf Verlangen zurückzugeben. -/
theorem aerzteg_diplom_einziehung :
    diplomZurueckzugeben true false true = true ∧ diplomZurueckzugeben false true true = true ∧
    diplomZurueckzugeben false false true = false ∧ diplomZurueckzugeben true true false = false := by
  decide

example :
    anzurechnen .zivildienst true false false .ja = .ja ∧ anzurechnen .zivildienst false false false .ja = .nein ∧
    anzurechnen .aerztlicheTaetigkeit true false false .ja = .nein ∧
    anzurechnen .aerztlicheTaetigkeit true false true .ja = .ja ∧
    anzurechnen .auslandsAusbildung true false false .nein = .nein ∧
    diplomAuszustellen true true = true ∧ diplomAuszustellen false true = false ∧
    diplomAuszustellen true false = false ∧
    bescheinigungAltnachweis ⟨1993, 12, 31⟩ true true true true = true ∧
    bescheinigungAltnachweis ⟨1994, 1, 1⟩ true true true true = false ∧
    bescheinigungAltnachweis ⟨1990, 1, 1⟩ false true true true = false ∧
    bescheinigungAltnachweis ⟨1990, 1, 1⟩ true false true true = false ∧
    bescheinigungAltnachweis ⟨1990, 1, 1⟩ true true false true = false ∧
    bescheinigungAltnachweis ⟨1990, 1, 1⟩ true true true false = false := by
  decide +kernel

example :
    bescheinigungDiplom true true false true = true ∧ bescheinigungDiplom true false true true = true ∧
    bescheinigungDiplom true false false true = false ∧ bescheinigungDiplom false true true true = false ∧
    bescheinigungDiplom true true true false = false ∧
    bescheinigungDienstleistung true true true false true = true ∧
    bescheinigungDienstleistung false true true false true = false ∧
    bescheinigungDienstleistung true false true false true = false ∧
    bescheinigungDienstleistung true true false false true = false ∧
    bescheinigungDienstleistung true true true true true = false ∧
    bescheinigungDienstleistung true true true false false = false ∧
    dokumentZurueckzugeben .bescheinigungDienstleistung true false false true = .ja ∧
    dokumentZurueckzugeben .bescheinigungDienstleistung false true false true = .ja ∧
    dokumentZurueckzugeben .bescheinigungDienstleistung false false true true = .nein ∧
    dokumentZurueckzugeben .bescheinigungDienstleistung true false false false = .nein ∧
    dokumentZurueckzugeben .diplomZ4oder5 true false false true = .ja ∧
    dokumentZurueckzugeben .diplomZ4oder5 false true false true = .ja ∧
    dokumentZurueckzugeben .diplomZ4oder5 false false true false = .ja ∧
    dokumentZurueckzugeben .diplomZ4oder5 true false false false = .nein ∧
    dokumentZurueckzugeben .diplomZ4oder5 false false false true = .nein ∧
    dokumentZurueckzugeben .anderes true true true true = .offen ∧
    erledigungBeiAntrag true = .ausstellen ∧ erledigungBeiAntrag false = .versagenMitBescheid := by
  decide

/-- Eine Entscheidung am Tag der Vollständigkeit liegt in der Frist, eine davor ist offen. -/
example :
    entscheidungImRahmenDerFrist true ⟨2027, 3, 10⟩ ⟨2027, 3, 10⟩ = .ja ∧
    entscheidungImRahmenDerFrist true ⟨2027, 3, 10⟩ ⟨2027, 3, 9⟩ = .offen := by
  decide +kernel

end AustrianLawLean.AerzteG.Anrechnung
