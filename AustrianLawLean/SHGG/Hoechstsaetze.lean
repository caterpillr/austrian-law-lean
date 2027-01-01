/-!
# Höchstsätze der Sozialhilfe (§ 5 Sozialhilfe-Grundsatzgesetz)

**Fassung bis 29. Dezember 2026:** Das Modul rechnet das Grundsatzgesetz vor BGBl. I Nr. 148/2026; darauf beruht das Landesrecht, das bis
zum Ausführungsgesetz des Landes weiter gilt. Die neue Fassung (ab 30. Dezember 2026, Frist für die Länder zwölf Monate) steht in
`SHGG.Saetze2027`.

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Sozialhilfe-Grundsatzgesetz (Gesetzesnummer
20010649) § 5 (`NOR40269821`).

Zitate:
* **§ 5 Abs 2 Satz 4 SHG-G** (Einleitung): „Die Summe der Geld- und Sachleistungen gemäß Abs. 1 darf die in
  Abs. 2 Z 1 bis 4 festgelegten Höchstsätze pro Person und Monat auf Basis des
  Netto-Ausgleichszulagenrichtsatzes für Alleinstehende nicht übersteigen:“
* **§ 5 Abs 2 Z 1 und 2 SHG-G:** „1. für eine alleinstehende oder alleinerziehende Person 100% 2. für in
  Haushaltsgemeinschaft lebende volljährige Personen a) pro leistungsberechtigter Person 70% b) ab der
  dritten leistungsberechtigten volljährigen Person 45%“
* **§ 5 Abs 2 Z 4 SHG-G:** „4. Zuschläge, die alleinerziehenden Personen zur weiteren Unterstützung des
  Lebensunterhalts gewährt werden können: a) für die erste minderjährige Person 12% b) für die zweite
  minderjährige Person 9% c) für die dritte minderjährige Person 6% d) für jede weitere minderjährige
  Person 3%“
* **§ 5 Abs 2 Z 5 SHG-G:** „5. Zuschläge, die volljährigen und minderjährigen Personen mit Behinderung
  (§ 40 Abs. 1 und 2 BBG) zur weiteren Unterstützung des Lebensunterhalts zu gewähren sind, sofern nicht
  besondere landesgesetzliche Bestimmungen, die an eine Behinderung anknüpfen, höhere Leistungen
  vorsehen: pro Person 18%“
* **§ 5 Abs 4 SHG-G:** „Die Landesgesetzgebung hat sicherzustellen, dass die Summe aller Geldleistungen
  der Sozialhilfe, die volljährigen Bezugsberechtigten innerhalb einer Haushaltsgemeinschaft aufgrund
  einer Berechnung gemäß § 5 zur Verfügung stehen soll, pro Haushaltsgemeinschaft mit 175% des
  Netto-Ausgleichszulagenrichtsatzes für Alleinstehende begrenzt wird. Bei Überschreitung der Grenze sind
  die Geldleistungen pro volljährigem Bezugsberechtigten in dem zur Vermeidung der Grenzüberschreitung
  erforderlichen Ausmaß anteilig zu kürzen.“
* **§ 5 Abs 2 Z 3 SHG-G** ist laut Anmerkung im RIS-Text „aufgehoben durch VfGH, BGBl. I Nr. 108/2019“:
  Das Grundsatzgesetz enthält daher keine Höchstsätze für Minderjährige; sie regeln die Länder. Dieselbe
  Anmerkung steht bei Abs 6 bis 9: „Abs. 6 bis 9 aufgehoben durch VfGH, BGBl. I Nr. 108/2019“. Die
  Ausnahme von der Kürzung in Abs 4 Satz 3 für „Geldleistungen an Bezugsberechtigte gemäß Abs. 6 Z 1 bis
  8“ verweist damit auf einen aufgehobenen Absatz; das Modell nimmt sie ohnehin nicht auf.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "Sozialhilfe-GrundsatzG §5" --gericht Vfgh` (so heißt die Norm im RIS; die
Abfragen mit „SH-GG“, „SHG-G“ und dem ausgeschriebenen Titel ergaben 0 Treffer): 5 Rechtssätze.
* **VfGH G 164/2019 u. a.** (12. Dezember 2019, `ECLI:AT:VFGH:2019:G164.2019`): »Aufhebung des §5 Abs2 Z3 und §5 Abs6 bis Abs9 Sozialhilfe-GrundsatzG (SH-GG), BGBl I 41/2019«; abgewiesen wurde der Antrag unter anderem gegen »§5 Abs2 Z1, Z2, Z4 und Z5 sowie Abs3, Abs4 und Abs5«. Im Leitsatz heißt es: »keine
  Verletzung im Gleichheitsrecht durch Festlegung einer Obergrenze für Geldleistungen für volljährige
  Bezugsberechtigte einer Haushaltsgemeinschaft«. Das Modell hat damit den geltenden Text (Z 3 und
  Abs 6 bis 9 fehlen, die übrigen Höchstsätze und die Deckelung von 175 % stehen).
* **VfGH G 270/2022 u. a.** (15. März 2023, `ECLI:AT:VFGH:2023:G270.2022`): Leitsatz: »kein Spielraum für
  Landesgesetzgeber, die im Grundsatzgesetz festgelegten Höchstsätze zu überschreiten«. Der VfGH hob
  deshalb § 8 Abs 2 Z 2 des Wiener Mindestsicherungsgesetzes auf (damals 75 Prozent für Personen in
  Ehe oder Lebensgemeinschaft gegenüber den 70 Prozent des § 5 Abs 2 Z 2 lit a SH-GG). Folgen für die
  heutigen 75-Prozent-Sätze in Wien: siehe `Sozialhilfe.lean` (`wien_75_ueber_grundsatzhoechstsatz`).

## Befunde

* **Drei Erwachsene sprengen den Deckel (`drei_erwachsene_ueber_deckel`):** Die Höchstsätze von zwei
  Erwachsenen in Haushaltsgemeinschaft betragen 140 % und liegen unter der Grenze von 175 %. Bei drei
  Erwachsenen sind es 70 % + 70 % + 45 % = 185 %, bei vier 230 %;
  ab der dritten Person greift also die Kürzung nach Abs 4 (`zwei_erwachsene_unter_deckel`).
* **Die Kürzung begrenzt, ohne zu erhöhen (`gedeckelt_le_summe`, `gedeckelt_le_grenze`):** Die
  Deckelung liefert nie mehr als die Summe und nie mehr als 175 % des Basiswerts.
* **Mehr Erwachsene, mehr Höchstsatz (`erwachsene_mono`):** Der Höchstsatz der Erwachsenen sinkt nie,
  wenn eine Person hinzukommt; der Zuschlag für Alleinerziehende fällt je Kind degressiv
  (`zuschlag_degressiv`: 12, 9, 6, dann je 3 Prozent).

**Annahmen:** Alle Anteile sind Promille des Basiswerts (Netto-Ausgleichszulagenrichtsatz für
Alleinstehende), den das Modell als Parameter `basis` in Cent nimmt; er wird nicht aus dem Gesetz
berechnet. Abgerundet wird auf ganze Cent (das Gesetz regelt die Rundung nicht). Die Zuschläge für
Behinderung (Z 5) zählen im Modell zum Höchstsatz.

## Nicht modelliert

* Der Basiswert selbst (Netto-Ausgleichszulagenrichtsatz, Kundmachung), die Haushaltsgemeinschaft
  (Abs 2 Satz 2 und 3), Sachleistungen und Wohnkostenpauschale (Abs 5).
* Die Ausnahme von der Kürzung für bis zu 20 % je Person (Abs 4 Satz 3, „können ausgenommen werden“):
  `gedeckelt` kürzt ohne diese Ausnahme und liefert daher die strengere Grenze.
* Gleichmäßige Aufteilung unter Minderjährigen (Abs 3).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 5 SH-GG (Höchstsätze, Deckel 175 %) | `drei_erwachsene_ueber_deckel`, `gedeckelt_le_grenze`, `erwachsene_mono`

namespace AustrianLawLean.SHGG.Hoechstsaetze

/-- Anteil in Promille des Basiswerts, abgerundet auf ganze Cent. -/
def anteil (basis promille : Nat) : Nat := basis * promille / 1000

/-- § 5 Abs 2 Z 1 und Z 2 SHG-G: Höchstsatz in Promille für `n` volljährige Personen einer
    Haushaltsgemeinschaft: eine Person 100 %, jede der ersten zwei Personen 70 %, ab der dritten 45 %.
    (Eine alleinstehende Person ist `n = 1`.) -/
def promilleErwachsene (n : Nat) : Nat :=
  if n = 0 then 0 else if n = 1 then 1000 else 1400 + 450 * (n - 2)

/-- § 5 Abs 2 Z 4 SHG-G: Zuschlag für alleinerziehende Personen in Promille bei `k` minderjährigen
    Personen: 12 %, 9 %, 6 %, dann je 3 %. -/
def zuschlagAlleinerziehend (k : Nat) : Nat :=
  if k = 0 then 0 else if k = 1 then 120 else if k = 2 then 210 else if k = 3 then 270
  else 270 + 30 * (k - 3)

/-- § 5 Abs 2 Z 5 SHG-G: Zuschlag für Menschen mit Behinderung, 18 % je Person (Promille). -/
def zuschlagBehinderung (b : Nat) : Nat := 180 * b

/-- Höchstsatz in Cent je Monat für die Erwachsenen eines Haushalts: `erwachsene` volljährige
    Bezugsberechtigte, `alleinerziehend` (dann ist `erwachsene = 1`), `kinder` minderjährige Personen,
    `behinderte` Personen mit Behinderung (§ 5 Abs 2 Z 1, 2, 4 und 5 SHG-G). -/
def hoechstsatz (basis erwachsene : Nat) (alleinerziehend : Bool) (kinder behinderte : Nat) : Nat :=
  anteil basis (promilleErwachsene erwachsene
    + (if alleinerziehend then zuschlagAlleinerziehend kinder else 0) + zuschlagBehinderung behinderte)

/-- § 5 Abs 4 Satz 1: die Grenze von 175 % des Basiswerts je Haushaltsgemeinschaft, in Cent. -/
def deckelGrenze (basis : Nat) : Nat := anteil basis 1750

/-- § 5 Abs 4 Satz 1 und 2: Die Summe der Geldleistungen an die Volljährigen einer
    Haushaltsgemeinschaft wird auf die Grenze gekürzt (ohne die Ausnahme von bis zu 20 % je Person). -/
def gedeckelt (basis summe : Nat) : Nat := min summe (deckelGrenze basis)

/-- Beispiele mit dem Basiswert 1 000 Euro (100 000 Cent). -/
example :
    hoechstsatz 100000 1 false 0 0 = 100000 ∧
    hoechstsatz 100000 2 false 0 0 = 140000 ∧
    hoechstsatz 100000 3 false 0 0 = 185000 ∧
    hoechstsatz 100000 1 true 2 0 = 121000 ∧
    hoechstsatz 100000 1 false 0 1 = 118000 ∧
    gedeckelt 100000 185000 = 175000 ∧
    gedeckelt 100000 140000 = 140000 := by
  decide

/-- Befund: Zwei Erwachsene liegen mit 140 % unter dem Deckel von 175 %. -/
theorem zwei_erwachsene_unter_deckel : promilleErwachsene 2 = 1400 ∧ 1400 ≤ 1750 := by decide

/-- Befund: Drei Erwachsene kommen auf 185 %, vier auf 230 %: über dem Deckel von 175 %. -/
theorem drei_erwachsene_ueber_deckel :
    promilleErwachsene 3 = 1850 ∧ 1750 < promilleErwachsene 3 ∧
    promilleErwachsene 4 = 2300 ∧ 1750 < promilleErwachsene 4 := by decide

/-- Befund: Die Deckelung liefert nie mehr als die Summe. -/
theorem gedeckelt_le_summe (basis summe : Nat) : gedeckelt basis summe ≤ summe := by
  unfold gedeckelt; omega

/-- Befund: Die Deckelung liefert nie mehr als 175 % des Basiswerts. -/
theorem gedeckelt_le_grenze (basis summe : Nat) : gedeckelt basis summe ≤ deckelGrenze basis := by
  unfold gedeckelt; omega

/-- Befund: Der Höchstsatz der Erwachsenen sinkt nie, wenn eine Person hinzukommt. -/
theorem erwachsene_mono (n m : Nat) (h : n ≤ m) : promilleErwachsene n ≤ promilleErwachsene m := by
  unfold promilleErwachsene
  repeat' split
  all_goals omega

/-- Befund: Der Zuschlag für Alleinerziehende wächst mit jedem Kind, aber degressiv: das erste Kind
    bringt 120, das zweite 90, das dritte 60, jedes weitere 30 Promille. -/
theorem zuschlag_degressiv :
    zuschlagAlleinerziehend 1 - zuschlagAlleinerziehend 0 = 120 ∧
    zuschlagAlleinerziehend 2 - zuschlagAlleinerziehend 1 = 90 ∧
    zuschlagAlleinerziehend 3 - zuschlagAlleinerziehend 2 = 60 ∧
    zuschlagAlleinerziehend 4 - zuschlagAlleinerziehend 3 = 30 ∧
    zuschlagAlleinerziehend 5 - zuschlagAlleinerziehend 4 = 30 := by decide

end AustrianLawLean.SHGG.Hoechstsaetze
