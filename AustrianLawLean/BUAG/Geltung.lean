/-!
# Bauarbeiter-Urlaubs- und Abfertigungsgesetz: Geltungsbereich und Mischbetriebe (§§ 1, 3 BUAG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Bauarbeiter-Urlaubs- und Abfertigungsgesetz (Gesetzesnummer 10008275), § 1 (`NOR40244525`) und § 3 (`NOR40263574`). Eine Abfrage von § 3 mit `--datum 2027-06-01`
liefert dieselbe Dokumentnummer; für die in diesem Paket gewählten Bestimmungen des BUAG ist keine künftige Fassung kundgemacht.

Zitate:
* **§ 1 Abs 1 BUAG:** „Die Bestimmungen dieses Bundesgesetzes gelten, soweit im folgenden nichts anderes bestimmt ist, für Arbeitnehmer (Lehrlinge), deren Arbeitsverhältnisse auf einem privatrechtlichen Vertrag beruhen und die in Betrieben (Unternehmungen) gemäß § 2
  beschäftigt werden. Für die Beurteilung, ob ein Arbeitsverhältnis im Sinne dieses Bundesgesetzes vorliegt, ist der wahre wirtschaftliche Gehalt und nicht die äußere Erscheinungsform des Sachverhalts maßgebend.“
* **§ 1 Abs 2 BUAG:** „Die Bestimmungen dieses Bundesgesetzes finden keine Anwendung auf Personen, a) die vorwiegend Angestelltentätigkeit im Sinne des Angestelltengesetzes, BGBl. Nr. 292/1921, verrichten; b) deren Arbeitsverhältnis durch das Vertragsbedienstetengesetz 1948,
  BGBl. Nr. 86/1948, geregelt ist; c) deren Arbeitsverhältnis durch das Landarbeitsgesetz 2021, BGBl. I Nr. 121/2021, geregelt ist; d) die bis zur Höchstdauer von drei Monaten zu Ausbildungszwecken beschäftigt werden.“
* **§ 3 Abs 1 BUAG:** „Betriebe, in denen sowohl Tätigkeiten, die ihrer Art nach in den Tätigkeitsbereich der Betriebe nach § 2 fallen, als auch Tätigkeiten verrichtet werden, die ihrer Art nach nicht in diese Tätigkeitsbereiche fallen, unterliegen als Mischbetriebe nach Maßgabe der Abs. 2 bis 5
  den Bestimmungen dieses Bundesgesetzes. Ausgenommen sind Betriebe, in denen die Tätigkeiten im Sinne des § 2 ausschließlich für den eigenen Betrieb vorgenommen werden.“
* **§ 3 Abs 2 BUAG:** „In Mischbetrieben, in denen entsprechend den unterschiedlichen Tätigkeiten nach Abs. 1 eine organisatorische Trennung in Betriebsabteilungen besteht, unterliegen diejenigen Arbeitnehmer den Bestimmungen dieses Bundesgesetzes, die in Betriebsabteilungen
  beschäftigt werden, in denen Tätigkeiten verrichtet werden, die ihrer Art nach in die Tätigkeitsbereiche der Betriebe nach § 2 fallen.“
* **§ 3 Abs 3 BUAG:** „In Mischbetrieben, in denen keine organisatorische Trennung in Betriebsabteilungen besteht, unterliegen nur jene Arbeitnehmer den Bestimmungen dieses Bundesgesetzes, die überwiegend Tätigkeiten verrichten, die ihrer Art nach in den Tätigkeitsbereich der Betriebe nach § 2 fallen.“
* **§ 3 Abs 4 BUAG:** „Auf Arbeitnehmer eines Mischbetriebes, die für eine Beschäftigung in einer diesem Bundesgesetz unterliegenden Betriebsabteilung aufgenommen wurden, finden für die Dauer des Arbeitsverhältnisses die Bestimmungen dieses Bundesgesetzes auch dann Anwendung, wenn sie in einer
  diesem Bundesgesetz nicht unterliegenden Betriebsabteilung beschäftigt werden. Dies gilt sinngemäß auch für Arbeitnehmer in Mischbetrieben, in denen keine organisatorische Trennung in Betriebsabteilungen besteht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "BUAG §4" --gericht Justiz --text` (ein Rechtssatz), `"BUAG §13b"` (sechs), `"BUAG §13d"` (kein Treffer), `"BUAG §7"` (ein Rechtssatz). Zur Geltung (§§ 1 bis 3) wurde keine Rechtsprechung gelesen; die Einordnung eines Betriebs in § 2 (Aufzählung der Betriebsarten) ist Parameter.

## Annahmen (Lesart)

* Ob ein Betrieb unter § 2 fällt (Baumeister, Dachdecker, Pflasterer, Spengler usw., Spezialbetriebe, Arbeitskräfteüberlassung; für Urlaub, Abfertigung, Winterfeiertage verschieden), ist Parameter (`Betrieb.baubetrieb`). Die Ausnahmen für Metalltechnik-Gewerbe und Fassaden (§ 2 Abs 5 und 6) sind nicht abgebildet.
* Das Modell prüft in der Reihenfolge: privatrechtlicher Vertrag, Ausnahmen des Abs 2, Betriebsart. „Überwiegend“ (Abs 3) ist Parameter: das Modell fragt nur, ob die Mehrheit der Tätigkeiten Bautätigkeit nach § 2 ist.

## Befunde

* Die vier Ausnahmen des § 1 Abs 2 gelten vor der Betriebsart; wer vorwiegend Angestelltentätigkeit verrichtet, fällt auch im Baubetrieb nicht unter das BUAG (`ausnahme_geht_vor`).
* Im Mischbetrieb ohne Betriebsabteilungen entscheidet das Überwiegen der Tätigkeit, mit Betriebsabteilungen die Abteilung; wer für die Bauabteilung aufgenommen wurde, bleibt auch bei Beschäftigung in einer anderen Abteilung erfasst (`mischbetrieb_aufnahme_bleibt`).

## Nicht modelliert

* Der wahre wirtschaftliche Gehalt (Abs 1 Satz 2), die Einbeziehung durch Verordnung (§ 2 Abs 4, § 3 Abs 5), die Einbeziehung in die Abfertigung nach § 3 Abs 6, Arbeitnehmer von Körperschaften des öffentlichen Rechts (Abs 3 des § 1), die Entsendung ins Ausland (Abs 4), die Betriebsarten des § 2 im Einzelnen.
* Die Sachbereiche (Urlaub, Abfertigung, Winterfeiertage), für die § 2 verschiedene Betriebsarten nennt.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BUAG.Geltung

/-- Die Ausnahmen des § 1 Abs 2. -/
inductive Ausnahme where
  /-- Lit a: vorwiegend Angestelltentätigkeit im Sinn des Angestelltengesetzes. -/
  | angestelltentaetigkeit
  /-- Lit b: Arbeitsverhältnis durch das Vertragsbedienstetengesetz 1948 geregelt. -/
  | vertragsbedienstetengesetz
  /-- Lit c: Arbeitsverhältnis durch das Landarbeitsgesetz 2021 geregelt. -/
  | landarbeitsgesetz
  /-- Lit d: bis zur Höchstdauer von drei Monaten zu Ausbildungszwecken beschäftigt. -/
  | ausbildungBisDreiMonate
  deriving DecidableEq, Repr

/-- Die Art des Betriebs für § 3. -/
inductive Betrieb where
  /-- Ein Betrieb nach § 2 (Aufzählung der Betriebsarten; Parameter). -/
  | baubetrieb
  /-- Mischbetrieb mit organisatorischer Trennung in Betriebsabteilungen (§ 3 Abs 2): ob der Arbeitnehmer in einer Bauabteilung beschäftigt wird und ob er für die Beschäftigung in einer Bauabteilung aufgenommen wurde (Abs 4). -/
  | mischbetriebMitAbteilungen (inBauabteilung aufgenommenFuerBauabteilung : Bool)
  /-- Mischbetrieb ohne Trennung (§ 3 Abs 3): ob der Arbeitnehmer überwiegend Tätigkeiten nach § 2 verrichtet und ob er für solche Tätigkeiten aufgenommen wurde (Abs 4 Satz 2). -/
  | mischbetriebOhneTrennung (ueberwiegendBau aufgenommenFuerBau : Bool)
  /-- Betrieb, in dem Tätigkeiten nach § 2 ausschließlich für den eigenen Betrieb vorgenommen werden (§ 3 Abs 1 Satz 2). -/
  | nurEigenbedarf
  /-- Ein sonstiger Betrieb ohne Tätigkeiten nach § 2. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Rechtsfolge für die Geltung des BUAG. -/
inductive Geltung where
  /-- Das BUAG gilt für das Arbeitsverhältnis. -/
  | gilt
  /-- Das BUAG gilt wegen einer Ausnahme des § 1 Abs 2 nicht. -/
  | ausgenommen (grund : Ausnahme)
  /-- Das BUAG gilt nicht: kein privatrechtlicher Vertrag (§ 1 Abs 1). -/
  | keinPrivatrechtlicherVertrag
  /-- Das BUAG gilt nicht: der Betrieb ist nicht erfasst (§ 3). -/
  | betriebNichtErfasst
  deriving DecidableEq, Repr

/-- § 1 Abs 1 und 2, § 3 BUAG: Ob das BUAG für das Arbeitsverhältnis gilt. -/
def geltung (privatrechtlich : Bool) (ausnahme : Option Ausnahme) (b : Betrieb) : Geltung :=
  if !privatrechtlich then .keinPrivatrechtlicherVertrag
  else match ausnahme with
    | some a => .ausgenommen a
    | none =>
      match b with
      | .baubetrieb => .gilt
      | .mischbetriebMitAbteilungen inBau aufgenommen => if inBau || aufgenommen then .gilt else .betriebNichtErfasst
      | .mischbetriebOhneTrennung ueberwiegend aufgenommen => if ueberwiegend || aufgenommen then .gilt else .betriebNichtErfasst
      | .nurEigenbedarf => .betriebNichtErfasst
      | .sonstiger => .betriebNichtErfasst

/-- Befund (§ 1 Abs 2): Eine Ausnahme geht der Betriebsart vor: Wer eine Ausnahme erfüllt, fällt in keinem Betrieb unter das BUAG (bei privatrechtlichem Vertrag). (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem ausnahme_geht_vor (a : Ausnahme) (b : Betrieb) : geltung true (some a) b = .ausgenommen a := by
  simp [geltung]

/-- Befund (§ 3 Abs 4): Wer für die Bauabteilung eines Mischbetriebs aufgenommen wurde, bleibt auch bei Beschäftigung in einer anderen Abteilung erfasst; ebenso im Mischbetrieb ohne Trennung. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem mischbetrieb_aufnahme_bleibt :
    geltung true none (.mischbetriebMitAbteilungen false true) = .gilt ∧ geltung true none (.mischbetriebOhneTrennung false true) = .gilt := by
  decide

/-- Befund (§ 3 Abs 1 Satz 2): Wenn die Tätigkeiten nach § 2 ausschließlich für den eigenen Betrieb vorgenommen werden, gilt das BUAG nie (Parameter ohne Ausnahme). (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem eigenbedarf_nie (p : Bool) (a : Option Ausnahme) (h : p = true) (ha : a = none) : geltung p a .nurEigenbedarf = .betriebNichtErfasst := by
  subst h ha
  rfl

/-- Beispiele (Nicht-Leerheit: jeder Ausgang): Ein Maurer im Baumeisterbetrieb: gilt. Ein Lehrling im Mischbetrieb mit Abteilungen, nicht in der Bauabteilung und nicht dafür aufgenommen: Betrieb nicht erfasst.
    Ein Angestellter im Baubetrieb: ausgenommen (Lit a). Ein Vertragsbediensteter, ein Beschäftigter nach LAG, ein Praktikant bis drei Monate: je ausgenommen. Ein Arbeitsverhältnis ohne privatrechtlichen Vertrag: nicht erfasst. -/
theorem geltung_beispiele :
    geltung true none .baubetrieb = .gilt ∧
    geltung true none (.mischbetriebMitAbteilungen false false) = .betriebNichtErfasst ∧
    geltung true (some .angestelltentaetigkeit) .baubetrieb = .ausgenommen .angestelltentaetigkeit ∧
    geltung true (some .vertragsbedienstetengesetz) .baubetrieb = .ausgenommen .vertragsbedienstetengesetz ∧
    geltung true (some .landarbeitsgesetz) .baubetrieb = .ausgenommen .landarbeitsgesetz ∧
    geltung true (some .ausbildungBisDreiMonate) .baubetrieb = .ausgenommen .ausbildungBisDreiMonate ∧
    geltung false none .baubetrieb = .keinPrivatrechtlicherVertrag ∧
    geltung true none (.mischbetriebOhneTrennung true false) = .gilt ∧
    geltung true none .sonstiger = .betriebNichtErfasst := by
  decide

end AustrianLawLean.BUAG.Geltung
