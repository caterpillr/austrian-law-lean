import AustrianLawLean.Krankenanstalten.Kostenbeitrag

/-!
# Tiroler Krankenanstaltengesetz: Kostenbeitrag je Pflegetag (§ 41a Tir KAG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 23. Dezember 2026 (Gesetzesnummer 20000190): § 41a (`LTI40046735`, seit 1. Jänner
2022, LGBl. Nr. 161/2021). Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

* **§ 41a Abs 1:** „Der Träger der Krankenanstalt hat von den Patienten der allgemeinen Gebührenklasse, die“ a)
  „sozialversichert sind und für deren Anstaltspflege LKF-Gebührenersätze durch den Tiroler Gesundheitsfonds
  geleistet werden oder“ b) „gegenüber einer Kranken- und Unfallfürsorgeeinrichtung nach § 52 Abs. 2
  anspruchsberechtigt sind, einen Kostenbeitrag in der Höhe von 7,82 Euro pro Pflegetag einzuheben. Dieser
  Kostenbeitrag darf pro Patient für höchstens 28 Tage in jedem Kalenderjahr eingehoben werden.“
* **§ 41a Abs 2 lit c:** „die besonders sozial schutzbedürftig sind; als solche gelten Patienten, die von der
  Rezeptgebühr nach den sozialversicherungsrechtlichen Vorschriften befreit sind“

**Betrag:** 7,82 Euro ist der Ausgangsbetrag; § 41a Abs 6 passt jährlich durch Verordnung an. Kundgemacht:
LGBl. Nr. 92/2025 (§ 1: ‚13,42 Euro pro Pflegetag‘, 2026) und LGBl. Nr. 111/2026 (KA-Gebühren- und Kostenbeitragsverordnung 2027,
§ 6: ‚13,90 Euro pro Pflegetag‘, ab 1. Jänner 2027).

**Offene Lesart (lit c):** ‚als solche gelten‘ kann die Gruppe abschließend bestimmen oder nur eine Vermutung
neben anderen Fällen aufstellen. Wer von der Rezeptgebühr befreit ist, ist jedenfalls ausgenommen; ob sonst
besondere Schutzbedürftigkeit genügt, ist die Eingabe `sonstSchutzbeduerftig` (wer die erste Lesart vertritt, gibt
dort `nein` ein).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Organspende:** § 41a Abs 2 lit a nennt die Aufnahme ‚zum Zweck‘ der Organspende, § 27a Abs 1 KAKuG (`NOR40190593`) Anstaltspflege ‚im
  Zusammenhang‘ mit einer Organspende, also weiter (etwa Folgen der Spende). Das Modell folgt dem Landesgesetz.

## Geltungsbeginn

Erfasst sind nur Pflegetage der Jahre 2026 (LGBl. Nr. 92/2025) und 2027 (LGBl. Nr. 111/2026).

**Voraussetzung (ausgewiesene Annahme):** Die Krankenanstalt ist öffentlich oder eine gemeinnützige private. § 41a steht im
Abschnitt über öffentliche Anstalten. Für private sagt § 59 lit h (`LTI40043632`): „Auf gemeinnützige private Krankenanstalten sind
überdies die §§ 31b Abs. 4, 40, 40a, 41, 41a, 41b, 42 Abs. 2 und 3 und 43 anzuwenden.“ Andere private Anstalten nennt er dabei nicht;
über sie sagt das Modell nichts.

## Rechtsprechung

Keine Entscheidung zu § 41a gefunden, die hier zitiert wird (RIS am 23. Dezember 2026). Gesucht mit ‚Kostenbeitrag
Krankenanstalt‘: VfGH (12 Treffer in den Entscheidungstexten, 4 gelesen), Justiz (14 Treffer, 2 gelesen), VwGH (20 Treffer) und LVwG (49
Treffer), dort die Übersichten und einzelne Texte; die Abfragen nach der Norm lieferten beim VwGH und LVwG keine
Treffer. Zwei Entscheidungen des LVwG Tirol zur Einbringung nach § 43 Tir KAG betreffen nicht die Höhe. Die übrigen Treffer sind nicht gelesen. Ein Stand der Suche, kein Beweis, dass es keine gibt.

Zum Verhältnis zu § 447f Abs 7 ASVG: VwGH 20. 2. 2008, 2007/08/0308, liest in den Beitrag nach Abs 7 keine Ausnahme wegen
sozialer Schutzbedürftigkeit hinein und gibt dabei den Ablehnungsbeschluss VfGH B 772/06-11 wieder, der die
krankenanstaltenrechtlichen Beiträge in einer Begründung zur Gleichheitsfrage so nennt:
ECLI:AT:VWGH:2008:2007080308.X00 »hier nur subsidiär eingreifenden«. Über die Ausnahmen der Ländergesetze sagt die Entscheidung nichts.

## Befunde

* **2026 höchstens 375,76 Euro** (`tirol_hoechstens_2026`): 28 Tage zu 13,42 Euro.

## Nicht modelliert

* Der weitere Kostenbeitrag nach § 447f Abs 7 ASVG bei mitversicherten Angehörigen und bei nach dem BSVG Versicherten
  (`NOR40269465`: „Ausgenommen im ambulanten Bereich hat der (die) Versicherte bei Anstaltspflege eines Angehörigen nach diesem
  Bundesgesetz und nach dem BSVG und bei Anstaltspflege eines Versicherten nach dem BSVG an den Landesgesundheitsfonds einen
  Kostenbeitrag zu leisten.“) ist nicht modelliert. Lesart: Er ist ein Kostenbeitrag nach Bundesrecht und wird als Eingabe
  `bundesrecht` eingegeben (`Krankenanstalten.Vergleich.bauern_mit_bundesbeitrag`); das ist nicht entschieden. Zum Verhältnis
  siehe ‚Rechtsprechung‘.
* § 41a Abs 3 bis 5 und 7: weitere Beiträge, Einbringung, Vorauszahlung, Daten. Abs 5 Satz 2 (Überstellung) steht
  in der gemeinsamen Form.
* § 43: Einbringung. § 44 Abs 1 und 2: Vorauszahlung bei Patienten ohne Wohnsitz in Österreich.
* § 44 Abs 3: Die Landesregierung kann durch Verordnung für fremde Staatsangehörige Behandlungskosten statt der
  Kostenbeiträge vorsehen, mit Ausnahmen. **Annahme:** Keine solche Verordnung greift; sie ist nicht geprüft.
* Aufnahme- und Entlassungstag: § 41a sagt dazu nichts; die Zahl der Tage ist Eingabe.
* §§ 46 und 48: Abgeltung der Krankenanstalten, ohne Wirkung auf die Höhe.
* Übrige Abschnitte: ohne Wirkung auf den Kostenbeitrag nach § 41a Abs 1.
-/

-- Modultabelle: § 41a Tir KAG (Kostenbeitrag je Pflegetag) | `tirol_hoechstens_2026`

namespace AustrianLawLean.TirKAG.Kostenbeitrag

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Krankenanstalten.Kostenbeitrag

/-- Der kundgemachte Betrag je Pflegetag in Cent nach Jahr. @key 20000190/p41a/abs6 -/
def satzCent : Nat → Option Nat
  | 2026 => some 1342
  | 2027 => some 1390
  | _ => none

/-- § 41a Abs 1: höchstens 28 Tage je Kalenderjahr. -/
def hoechstdauer : Nat := 28

/-- Die Voraussetzungen nach § 41a Abs 1 lit a und b.
@key 20000190/p41a/abs1 -/
structure Pflicht where
  allgemeineKlasse : Bool
  sozialversichert : Bool
  /-- LKF-Gebührenersätze durch den Tiroler Gesundheitsfonds. -/
  lkfFonds : Bool
  /-- Anspruchsberechtigt gegenüber einer Kranken- und Unfallfürsorgeeinrichtung nach § 52 Abs 2. -/
  fuersorgeeinrichtung : Bool

def Pflicht.pflichtig (p : Pflicht) : Bool :=
  p.allgemeineKlasse && ((p.sozialversichert && p.lkfFonds) || p.fuersorgeeinrichtung)

/-- Ausnahmen nach § 41a Abs 2 lit a bis d. -/
structure Ausnahmen where
  /-- lit a: zum Zweck einer Organspende aufgenommen. -/
  organspende : Bool
  /-- lit b: Mutterschaft, damit zusammenhängende Krankheit, Niederkunft. -/
  mutterschaft : Bool
  /-- lit c: von der Rezeptgebühr befreit. -/
  rezeptgebuehrBefreit : Bool
  /-- lit c, offene Lesart: besonders sozial schutzbedürftig aus anderem Grund. -/
  sonstSchutzbeduerftig : Wertung
  /-- lit d: Kostenbeitrag nach bundesgesetzlichen Regelungen. -/
  bundesrecht : Bool

/-- Eine der Ausnahmen liegt vor.
@key 20000190/p41a/abs2 -/
def Ausnahmen.befreit (a : Ausnahmen) : Wertung :=
  Wertung.oder (Wertung.ofBool (a.organspende || a.mutterschaft || a.rezeptgebuehrBefreit || a.bundesrecht))
    a.sonstSchutzbeduerftig

/-- Der Beitrag für die Tage eines Kalenderjahres. § 41a Abs 8: nicht für unter 18-Jährige.
@key 20000190/p41a/abs8
@nicht-modelliert 20000190/p41a/abs3: weiterer Beitrag von 1,45 Euro.
@nicht-modelliert 20000190/p41a/abs4: weiterer Beitrag von 0,73 Euro.
@nicht-modelliert 20000190/p41a/abs5: Einbringung und Vorauszahlung; die Regel zur Überstellung steht in der gemeinsamen Form.
@nicht-modelliert 20000190/p41a/abs7: Datenbeschaffung. -/
def betrag (jahr : Nat) (p : Pflicht) (a : Ausnahmen) (minderjaehrig : Bool) (tage vorher : Nat) : Beitrag :=
  Krankenanstalten.Kostenbeitrag.betrag (satzCent jahr) hoechstdauer
    { tage := tage, vorher := vorher, pflichtig := p.pflichtig, minderjaehrig := minderjaehrig,
      befreit := a.befreit }

/-- 2026 ergibt kein Aufruf mehr als 375,76 Euro. -/
theorem tirol_hoechstens_2026 (p : Pflicht) (a : Ausnahmen) (m : Bool) (tage vorher c : Nat)
    (h : betrag 2026 p a m tage vorher = .cent c) : c ≤ 37576 := by
  unfold betrag Krankenanstalten.Kostenbeitrag.betrag at h
  simp only [satzCent] at h
  split at h
  · cases h; omega
  · split at h
    · cases h; omega
    · cases h
    · simp at h
      subst h
      have := zaehltage_le_hoechst hoechstdauer
        { tage := tage, vorher := vorher, pflichtig := p.pflichtig, minderjaehrig := m, befreit := a.befreit }
      simp only [hoechstdauer] at this ⊢
      omega

/-- Musterfälle nur für die Beispiele. -/
def musterPflicht : Pflicht := ⟨true, true, true, false⟩
def musterAusnahmen : Ausnahmen := ⟨false, false, false, .nein, false⟩

example : betrag 2026 musterPflicht musterAusnahmen false 40 0 = .cent 37576 := by decide
/-- Anwendung von `tirol_hoechstens_2026`. -/
example : (37576 : Nat) ≤ 37576 :=
  tirol_hoechstens_2026 musterPflicht musterAusnahmen false 40 0 37576 (by decide)
example : betrag 2026 musterPflicht musterAusnahmen false 1 27 = .cent 1342 := by decide
example : betrag 2026 musterPflicht musterAusnahmen false 1 28 = .cent 0 := by decide
/-- 2027: 13,90 Euro je Tag, höchstens 28 Tage; für 2028 ist kein Betrag erfasst. -/
example : betrag 2027 musterPflicht musterAusnahmen false 40 0 = .cent 38920 ∧
    betrag 2028 musterPflicht musterAusnahmen false 3 0 = .keinBetragErfasst := by decide
example : betrag 2025 musterPflicht musterAusnahmen false 3 0 = .keinBetragErfasst := by decide
example : betrag 2026 musterPflicht musterAusnahmen true 3 0 = .cent 0 := by decide
/-- Für nicht erfasste Jahre sagt das Modell auch bei Minderjährigen nichts. -/
example : betrag 2016 musterPflicht musterAusnahmen true 3 0 = .keinBetragErfasst := by decide
example : betrag 2026 { musterPflicht with allgemeineKlasse := false } musterAusnahmen false 3 0 = .cent 0 := by decide
example : betrag 2026 { musterPflicht with sozialversichert := false } musterAusnahmen false 3 0 = .cent 0 := by decide
example : betrag 2026 { musterPflicht with lkfFonds := false } musterAusnahmen false 3 0 = .cent 0 := by decide
example : betrag 2026 { musterPflicht with sozialversichert := false, fuersorgeeinrichtung := true } musterAusnahmen
    false 3 0 = .cent 4026 := by decide
example : betrag 2026 musterPflicht { musterAusnahmen with sonstSchutzbeduerftig := .offen } false 3 0 = .offen := by
  decide
example : betrag 2026 musterPflicht ⟨false, false, true, .offen, false⟩ false 3 0 = .cent 0 := by decide
example : betrag 2026 musterPflicht { musterAusnahmen with organspende := true } false 3 0 = .cent 0 := by decide
example : betrag 2026 musterPflicht { musterAusnahmen with mutterschaft := true } false 3 0 = .cent 0 := by decide
example : betrag 2026 musterPflicht { musterAusnahmen with bundesrecht := true } false 3 0 = .cent 0 := by decide

end AustrianLawLean.TirKAG.Kostenbeitrag
