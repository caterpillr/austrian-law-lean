import AustrianLawLean.SHGG.Hoechstsaetze

/-!
# Oberösterreich: Richtsätze der Sozialhilfe (§§ 5, 7, 8 Oö. SOHAG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Oö. Sozialhilfe-Ausführungsgesetz (Oö.
SOHAG, Gesetzesnummer 20001049) § 5 (`LOO40020507`), § 7 (`LOO40026608`), § 8 (`LOO40020510`). Das Gesetz führt das
Sozialhilfe-Grundsatzgesetz aus (Modul `SHGG.Hoechstsaetze`).

Zitate:
* **§ 5 Abs 5 Oö. SOHAG:** „Von Leistungen der Sozialhilfe ausgeschlossen sind 1. Personen ohne tatsächlichen
  Aufenthalt in Oberösterreich, 2. Asylwerberinnen bzw. Asylwerber, 3. ausreisepflichtige Fremde, 4.
  Personen, die wegen einer oder mehrerer mit Vorsatz begangener gerichtlich strafbarer Handlungen zu einer
  unbedingten Freiheitsstrafe von zumindest sechs Monaten verurteilt wurden, für den Zeitraum der Verbüßung
  ihrer Strafhaft in einer Anstalt und 5. subsidiär Schutzberechtigte.“
* **§ 7 Abs 2 Oö. SOHAG:** „Die Summe der Geld- und Sachleistungen (Richtsätze) nach Abs. 1 beträgt pro
  Person und Monat bezogen auf den Netto-Ausgleichszulagen-Richtsatz für Alleinstehende 1. für eine
  alleinstehende oder alleinerziehende Person 100 % 2. für in Haushaltsgemeinschaft lebende volljährige
  Personen     a) pro Person 70 %   b) ab der dritten leistungsberechtigten Person 45 % 3. für in
  Haushaltsgemeinschaft lebende unterhaltsberechtigte minderjährige Personen, für die ein Anspruch auf
  Familienbeihilfe besteht:     a) bei einer leistungsberechtigten, minderjährigen Person 25 %   b) bei zwei
  leistungsberechtigten, minderjährigen Personen pro Person 20 %   c) bei drei leistungsberechtigten,
  minderjährigen Personen pro Person 15 %   d) bei vier leistungsberechtigten, minderjährigen Personen pro
  Person 12,5 %   e) bei fünf oder mehr leistungsberechtigten, minderjährigen Personen pro Person 12%“
* **§ 7 Abs 3 Oö. SOHAG:** „Für alleinerziehende Personen sind zur weiteren Unterstützung des Lebensunterhalts
  bezogen auf den Netto-Ausgleichszulagen-Richtsatz für Alleinstehende folgende Zuschläge zu gewähren
  (Alleinerzieherbonus): a) für die erste minderjährige Person 12 % b) für die zweite minderjährige Person
  9 % c) für die dritte minderjährige Person 6 % d) für jede weitere minderjährige Person 3 %“
* **§ 7 Abs 4 Oö. SOHAG:** „Für volljährige und minderjährige Personen mit Behinderung (§ 40 Abs. 1 und 2 BBG,
  BGBl. Nr. 283/1990, in der Fassung des Bundesgesetzes BGBl. I Nr. 150/2002) ist zur weiteren Unterstützung
  des Lebensunterhalts, sofern nicht höhere Leistungen auf Grund besonderer landesgesetzlicher
  Bestimmungen, die an eine Behinderung anknüpfen, gewährt werden, ein Zuschlag in Höhe von 18 % pro Person
  bezogen auf den Netto-Ausgleichszulagen-Richtsatz für Alleinstehende zu gewähren.“
* **§ 7 Abs 5 Satz 2 Oö. SOHAG:** „Leben mehr als zwei bezugsberechtigte, volljährige Personen in
  Haushaltsgemeinschaft, ist für die beiden ältesten Personen der Richtsatz gemäß Abs. 2 Z 2 lit. a
  heranzuziehen.“
* **§ 7 Abs 9 Satz 1 Oö. SOHAG:** „Hat eine bezugsberechtigte volljährige Person keine Aufwendungen zur
  Deckung des Wohnbedarfs für Miete, Betriebs- und Energiekosten, ist der für sie anzuwendende Richtsatz
  nach Abs. 2 Z 1 oder Z 2 lit. a oder b im Ausmaß von 25 % zu verringern.“
* **§ 8 Oö. SOHAG** (Auszug): „Die Summe aller Geldleistungen der Sozialhilfe, die volljährigen
  bezugsberechtigten Personen innerhalb einer bestimmten Haushaltsgemeinschaft auf Grund einer Berechnung
  gemäß § 7 zur Verfügung stehen soll, ist pro Haushaltsgemeinschaft mit 175 % des
  Netto-Ausgleichszulagenrichtsatzes für Alleinstehende begrenzt. Bei Überschreitung der Grenze sind die
  Leistungen pro volljähriger bezugsberechtigter Person in dem zur Vermeidung der Grenzüberschreitung
  erforderlichen Ausmaß anteilig zu kürzen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "Oö. SOHAG §7" --gericht Vwgh` und beim VfGH und VwGH das Grundsatzgesetz (siehe
`SHGG/Bezugsberechtigung.lean`): keine Treffer. Keine Rechtsprechung im Modell.

## Befunde

* **Erwachsene wie im Grundsatzgesetz (`erwachsene_wie_grundsatz`):** Für die volljährigen Personen
  stimmen die Richtsätze Oberösterreichs mit den Höchstsätzen des § 5 Abs 2 Z 1, 2, 4 und 5 SHG-G überein;
  Oberösterreich schöpft den Rahmen aus.
* **Kinder sinkende Sätze, wachsende Summe (`kinder_summe_mono`, `je_kind_degressiv`):** Je Kind sinkt der
  Satz von 25 % (ein Kind) über 20, 15 und 12,5 auf 12 % (fünf und mehr); die Summe für alle Kinder wächst
  trotzdem mit jedem weiteren Kind (25, 40, 45, 50, 60 %, dann je 12 %).
* **Kein Wohnaufwand kostet ein Viertel (`ohne_wohnaufwand_kleiner`):** Hat eine volljährige Person keinen
  Wohnaufwand, sinkt ihr Richtsatz auf 75 %.

**Annahmen:** (1) Der Basiswert (Netto-Ausgleichszulagen-Richtsatz) ist Parameter in Cent. (2) Alle Anteile
sind Promille und werden abgerundet. (3) Die Deckelung nach § 8 nimmt das Modell ohne die dort genannte
Ausnahme für 20 % je Person vor (siehe unten).

## Nicht modelliert

* Die Ausnahme von der Kürzung nach § 8 letzter Satz („20 % des Netto-Ausgleichszulagenrichtsatzes für
  Alleinstehende pro Person sind von der anteiligen Kürzung ausgenommen“): Das Modell kürzt strenger.
* Stationäre Einrichtungen (§ 7 Abs 7), Begriff der Haushaltsgemeinschaft (§ 7 Abs 5 und 6), Wohnaufwand nur
  teilweise (§ 7 Abs 9 Satz 2 ff), Zusatzleistungen für Härtefälle (§ 9). Die Kürzung um 50 % bei fehlender
  Glaubhaftmachung (§ 7 Abs 4a) steht in `SOHAG/Sanktionen.lean`, der Einsatz der Arbeitskraft (§ 12) in
  `SOHAG/Arbeitskraft.lean`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5, 7, 8 Oö. SOHAG (Richtsätze Oberösterreich) | `erwachsene_wie_grundsatz`, `kinder_summe_mono`, `je_kind_degressiv`

namespace AustrianLawLean.SOHAG.Richtsaetze

open SHGG.Hoechstsaetze

/-- § 7 Abs 2 Z 3 Oö. SOHAG: Richtsatz je minderjähriger Person in Promille bei `k` leistungsberechtigten
    minderjährigen Personen (1: 25 %, 2: 20 %, 3: 15 %, 4: 12,5 %, ab 5: 12 %). -/
def promilleJeKind (k : Nat) : Nat :=
  if k = 0 then 0 else if k = 1 then 250 else if k = 2 then 200 else if k = 3 then 150
  else if k = 4 then 125 else 120

/-- Summe der Richtsätze aller `k` leistungsberechtigten Minderjährigen in Promille. -/
def promilleKinder (k : Nat) : Nat := k * promilleJeKind k

/-- § 7 Abs 2 Z 1 und 2, Abs 3 und 4 Oö. SOHAG: Richtsatz der volljährigen Personen in Cent je Monat. Er
    stimmt mit dem Höchstsatz des Grundsatzgesetzes überein. -/
def richtsatzErwachsene (basis erwachsene : Nat) (alleinerziehend : Bool) (kinder behinderte : Nat) : Nat :=
  hoechstsatz basis erwachsene alleinerziehend kinder behinderte

/-- § 7 Abs 2 Z 3 Oö. SOHAG: Richtsatz der Minderjährigen in Cent je Monat. -/
def richtsatzKinder (basis kinder : Nat) : Nat := anteil basis (promilleKinder kinder)

/-- § 7 Abs 9 Satz 1 Oö. SOHAG: Ohne Wohnaufwand verringert sich der Richtsatz um 25 % (abgerundet). -/
def ohneWohnaufwand (richtsatz : Nat) : Nat := richtsatz * 750 / 1000

/-- § 7 mit § 8 Oö. SOHAG: Monatlicher Gesamtrichtsatz eines Haushalts in Cent; die Erwachsenen werden
    auf 175 % gedeckelt (§ 8, ohne die Ausnahme von 20 % je Person). -/
def richtsatzHaushalt (basis erwachsene : Nat) (alleinerziehend : Bool) (kinder behinderte : Nat) : Nat :=
  gedeckelt basis (richtsatzErwachsene basis erwachsene alleinerziehend kinder behinderte)
    + richtsatzKinder basis kinder

/-- Beispiele mit dem Basiswert 1 000 Euro: eine Person 1 000 Euro; zwei Erwachsene 1 400 Euro; drei
    Erwachsene 1 850 Euro, gedeckelt 1 750 Euro; zwei Kinder je 20 %, also 400 Euro; Alleinerziehende mit
    einem Kind 1 000 + 120 + 250 = 1 370 Euro; ohne Wohnaufwand 750 Euro. -/
example :
    richtsatzHaushalt 100000 1 false 0 0 = 100000 ∧
    richtsatzHaushalt 100000 2 false 0 0 = 140000 ∧
    richtsatzHaushalt 100000 3 false 0 0 = 175000 ∧
    richtsatzKinder 100000 2 = 40000 ∧
    richtsatzHaushalt 100000 1 true 1 0 = 137000 ∧
    ohneWohnaufwand 100000 = 75000 := by
  decide

/-- Befund: Für die Volljährigen stimmen die Richtsätze mit den Höchstsätzen des Grundsatzgesetzes
    überein. -/
theorem erwachsene_wie_grundsatz (basis n : Nat) (a : Bool) (k b : Nat) :
    richtsatzErwachsene basis n a k b = hoechstsatz basis n a k b := rfl

/-- Befund: Je Kind sinkt der Satz mit der Kinderzahl (25, 20, 15, 12,5, 12 Prozent). -/
theorem je_kind_degressiv :
    promilleJeKind 1 = 250 ∧ promilleJeKind 2 = 200 ∧ promilleJeKind 3 = 150 ∧
    promilleJeKind 4 = 125 ∧ promilleJeKind 5 = 120 ∧ promilleJeKind 8 = 120 := by decide

/-- Befund: Die Summe für alle Kinder wächst trotzdem mit jedem weiteren Kind. -/
theorem kinder_summe_mono (k : Nat) : promilleKinder k ≤ promilleKinder (k + 1) := by
  unfold promilleKinder promilleJeKind
  repeat' split
  all_goals omega

/-- Befund: Ohne Wohnaufwand ist der Richtsatz nie höher. -/
theorem ohne_wohnaufwand_kleiner (r : Nat) : ohneWohnaufwand r ≤ r := by
  unfold ohneWohnaufwand; omega

end AustrianLawLean.SOHAG.Richtsaetze
