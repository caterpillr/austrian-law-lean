import AustrianLawLean.ARG.Feiertage

/-!
# Heimarbeitsgesetz 1960: Meldung, Ausgabeverbot, Pflegefall, Beendigung und Strafen (§§ 5, 12, 26, 27a, 27b, 64 HeimarbG)

Fassung: RIS, geltende Fassung am 13. Dezember 2026, Heimarbeitsgesetz 1960 (HeimarbG, BGBl. Nr. 105/1961), CC BY 4.0.
§ 5 (`NOR40181302`, seit 1. 1. 2017), § 12 (`NOR12094748`, seit 1. 1. 1993), § 14 (`NOR40108512`, seit 1. 8. 2009), § 26 (`NOR40181304`, seit 1. 1. 2017), § 27a
(`NOR12094767`, seit 1. 1. 1993), § 27b (`NOR12094768`, seit 1. 1. 1993), § 64 (`NOR40181308`, seit 1. 1. 2017). Eine kundgemachte künftige Fassung wurde nicht abgefragt.

Zitate:
* **§ 5 Abs 1 HeimarbG:** „Auftraggeber haben anlässlich der erstmaligen Vergabe von Heimarbeit hierüber dem nach dem Standort des Auftraggebers zuständigen Träger
  der Krankenversicherung Meldung zu erstatten.“
* **§ 5 Abs 4 HeimarbG:** „Die Meldung ist innerhalb einer Woche nach der erstmaligen Vergabe von Heimarbeit zu erstatten.“
* **§ 12 HeimarbG:** „An Sonntagen und an den im Arbeitsruhegesetz, BGBl. Nr. 144/1983, in seiner jeweils geltenden Fassung, angeführten Feiertagen darf weder
  Heimarbeit ausgegeben (zugestellt) noch durchgeführte Heimarbeit übernommen (abgeholt) werden.“
* **§ 14 Abs 1 HeimarbG:** „Vereinbarungen über Vorleistungen des Heimarbeiters für die Vergabe oder die Zusicherung der Vergabe von Heimarbeit sind rechtsunwirksam.“
* **§ 26 Abs 1 HeimarbG:** „Ist ein Zeitpunkt des Eintritts des Verhinderungsfalles dem Versicherungsschutz gemäß § 122 ASVG unterliegender Heimarbeiter an der
  Leistung seiner Arbeit wegen der notwendigen Pflege seines im gemeinsamen Haushalt lebenden erkrankten Kindes (Wahl- oder Pflegekindes) oder im gemeinsamen Haushalt
  lebenden leiblichen Kindes des anderen Ehegatten oder eingetragenen Partners oder Lebensgefährten, welches das zwölfte Lebensjahr noch nicht überschritten hat,
  nachweislich verhindert, so hat er gegenüber dem zuständigen Krankenversicherungsträger Anspruch auf Entgeltersatz aus den Mitteln der Krankenversicherung bis zum
  Höchstausmaß von sechs Tagen. Dieser Anspruch besteht nur einmal innerhalb eines Kalenderjahres.“
* **§ 27a Abs 1 HeimarbG:** „Das Heimarbeitsverhältnis endet 1. zu dem vom Auftraggeber oder Heimarbeiter ausdrücklich erklärten Zeitpunkt oder 2. 30 Tage nach der
  Ablieferung des letzten Auftrages, wenn der Auftraggeber dem Heimarbeiter innerhalb dieser Frist keinen weiteren Auftrag vergibt oder 3. 30 Tage nach der Ablieferung
  des letzten Auftrages, wenn sich der Heimarbeiter grundlos weigert, innerhalb dieser Frist einen weiteren Auftrag anzunehmen.“
* **§ 27a Abs 2 HeimarbG:** „Wird das Heimarbeitsverhältnis durch ausdrückliche Erklärung aufgelöst (Abs. 1 Z 1), so ist zwischen dem Zugang der Auflösungserklärung und dem
  erklärten Ende des Heimarbeitsverhältnisses eine Frist von mindestens einer Woche einzuhalten.“
* **§ 27b Abs 4 HeimarbG:** „Wird das Heimarbeitsverhältnis durch den Auftraggeber gemäß § 27a Abs. 1 Z 1 aufgelöst und erhält der Heimarbeiter innerhalb von 30 Tagen einen
  weiteren Arbeitsauftrag, so sind die Anwartschaftszeiten aus den Heimarbeitsverhältnissen zusammenzurechnen.“
* **§ 64 HeimarbG:** „Personen, die den Vorschriften dieses Bundesgesetzes, mit Ausnahme der §§ 26, 27a und 27b, oder einer auf Grund dieses Bundesgesetzes erlassenen
  Vorschrift (Verordnungen oder Bescheide) zuwiderhandeln, sind, sofern die Tat nicht nach anderen Vorschriften strenger zu bestrafen ist, von der Bezirksverwaltungsbehörde
  mit Geldstrafe bis zu 2 180 Euro, im Wiederholungsfall von 145 Euro bis 4 360 Euro zu bestrafen. Verstöße gegen § 14 Abs. 1 sind, sofern die Tat nicht nach anderen
  Vorschriften strenger zu bestrafen ist, von der Bezirksverwaltungsbehörde mit Geldstrafe bis zu 7 260 Euro zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (13. 12. 2026): `ris.py judikatur "HeimarbG" --gericht Justiz --text` (23 Treffer, zehn gezeigt: zum Begriff des Heimarbeiters (§ 2), zu Tarifen (§ 34), zur Abfertigung und
Novation (RS0115628 zu § 27b Abs 5); keine zu §§ 5, 12, 26, 27a oder 64). **Keine Entscheidung zu den Regeln dieses Moduls gefunden**; sie stützen sich auf den Wortlaut. Die
Rechtssätze zu § 27b (RS0115628, `ECLI:AT:OGH0002:2001:RS0115628`, Novation bei Umwandlung in einen Arbeitsvertrag) betreffen die Abfertigung und werden nicht
modelliert.

## Befunde

* **Meldung in einer Woche (`meldung_grenze`):** Am 7. Tag nach der ersten Vergabe noch rechtzeitig, am 8. nicht mehr (Lesart zur Wochenfrist).
* **Kein Heimarbeitstag am Sonntag und an Feiertagen (`ausgabe_verboten_beispiele`):** Weder Ausgabe noch Abholung; Heiliger Abend (kein Feiertag nach dem ARG) ist erlaubt, Stephanstag
  nicht. Der Stephanstag 2026 ist ein Samstag: Das Verbot gilt auch dann, wenn ein Feiertag auf einen Werktag fällt.
* **§ 26 Pflegefall: höchstens sechs Tage, nur einmal im Kalenderjahr (`pflegefall_beispiele`):** Wer sieben Tage braucht, bekommt sechs (`pflegefall_beispiele`; bei acht Tagen ebenso, siehe Fragen); wer schon im Kalenderjahr bezogen hat,
  nichts mehr. Der Anspruch richtet sich gegen den Krankenversicherungsträger, nicht gegen den Auftraggeber.
* **Verstöße gegen die §§ 26, 27a und 27b sind nicht nach § 64 strafbar (`strafrahmen_ausnahmen`):** § 64 nimmt sie ausdrücklich aus; die Höchststrafe beträgt sonst 2 180 €, im
  Wiederholungsfall zwischen 145 € und 4 360 €, und bei Vorleistungen des Heimarbeiters (§ 14 Abs 1) 7 260 €.
* **Beendigung (`beendigung_grenzen`):** 30 Tage nach der Ablieferung des letzten Auftrags endet das Heimarbeitsverhältnis, wenn bis dahin kein weiterer vergeben wurde; bei ausdrücklicher Auflösung
  mindestens eine Woche zwischen Zugang und Ende.

## Annahmen und Lesarten

1. **Fristen in Tagen:** „Innerhalb einer Woche“ (§ 5 Abs 4) wird als 7 Tage gelesen, die Frist als eingehalten, wenn der Tag der Meldung höchstens der 7. Tag nach der erstmaligen
   Vergabe ist (Lesart, Annahme nach § 902 ABGB; Rechtsprechung dazu fand sich im Heimarbeitsrecht nicht).
2. **30 Tage in § 27a Abs 1 Z 2:** gelesen als: Das Verhältnis ist ab dem 30. Tag nach der Ablieferung des letzten Auftrags beendet (`30 ≤ tagNachAblieferung`); wer die Frist mit Ablauf
   des 30. Tages enden lässt (wie sonst bei Fristen nach § 902 Abs 2 ABGB), käme erst zum 31. Tag. Der Text sagt nicht, welche Lesart gilt. **Lesart.**
3. **Mindestens einer Woche (§ 27a Abs 2):** als 7 Tage zwischen dem Zugang und dem erklärten Ende; ob der Zugangstag mitzählt, sagt der Text nicht (Lesart: nein, 7 volle Tage danach, hier einfach als Zahl).
4. **Kind unter zwölf (§ 26):** Ob „das zwölfte Lebensjahr noch nicht überschritten“ bis zum zwölften oder bis zum dreizehnten Geburtstag gilt, ist Gegenstand von Issue #275 im Projekt zu den Parallelnormen
   (`LDG.Freistellung.kindAltersgrenze`); das Modell nimmt die Tatsache als Pflichtfeld `kindImAlter` und prüft das Alter nicht.

## Nicht modelliert

* Inhalt der Meldung (§ 5 Abs 2, 3), Jahresliste bis 15. Jänner (§ 5 Abs 5), Dienstzettel (§ 8), Entgeltverzeichnis (§ 8 Abs 3), Ausgabenachweise (§ 10), Mengenbeschränkung (§ 14 Abs 2), Lieferfristen (§ 14 Abs 3),
  Heimarbeit von im Betrieb Beschäftigten (§ 15), Verbote nach § 17.
* Entgeltersatz bei Pflege (§ 26 Abs 2: Höhe nach dem täglichen Wochengeld nach § 102a Abs 5 GSVG), Mitteilungspflichten (§ 26 Abs 3), Versicherungsschutz nach § 122 ASVG.
* Anspruch auf Vergabe von Arbeit in der Woche nach Zugang der Auflösung und die Entschädigung (§ 27a Abs 3 bis 7; die Höhe in `HeimarbG.Entgelt`), Verlust der Ansprüche (§ 27a Abs 8) und Abfertigung (§ 27b) in `HeimarbG.Aufloesung`,
  Heimarbeitstarife und Gesamtverträge (§§ 34 bis 50), Ausgabeverbot nach § 65.
* Konkurrenz mit strengeren Strafen nach anderen Vorschriften („sofern die Tat nicht nach anderen Vorschriften strenger zu bestrafen ist“): das Modell nennt nur den Rahmen des § 64.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5, 12, 26, 27a, 27b, 64 HeimarbG | `meldung_grenze`, `ausgabe_verboten_beispiele`, `pflegefall_hoechstens_sechs`, `strafrahmen_ausnahmen`

namespace AustrianLawLean.HeimarbG.Pflichten

open AustrianLawLean.Grundlagen AustrianLawLean.ARG.Feiertage

/-! ## Meldung (§ 5) -/

/-- § 5 Abs 4 HeimarbG: Ist die Meldung des Auftraggebers an den Krankenversicherungsträger rechtzeitig, wenn sie `tageNachVergabe` Tage nach der erstmaligen Vergabe von Heimarbeit
    erstattet wird? „Innerhalb einer Woche“: höchstens 7 Tage (Annahme 1). -/
def meldungRechtzeitig (tageNachVergabe : Nat) : Bool := decide (tageNachVergabe ≤ 7)

/-- Befund (§ 5 Abs 4, beidseitig): Am 7. Tag rechtzeitig, am 8. nicht mehr. -/
theorem meldung_grenze : meldungRechtzeitig 7 = true ∧ meldungRechtzeitig 8 = false := by decide

/-! ## Ausgabeverbot (§ 12) -/

/-- § 12 HeimarbG: An Sonntagen und an den im Arbeitsruhegesetz angeführten Feiertagen darf Heimarbeit weder ausgegeben (zugestellt) noch übernommen (abgeholt) werden. Der Kalender der
    Feiertage ist der des Arbeitsruhegesetzes (`ARG.Feiertage.istFeiertag`). -/
def ausgabeVerboten (d : Datum) : Bool := istSonntag d || istFeiertag d

/-- Befund (§ 12, beidseitig): Sonntag 27. 12. 2026 und Stephanstag (26. 12. 2026, ein Samstag) sind verboten, ebenso Ostermontag 2026 (6. 4.); Heiliger Abend (24. 12. 2026, ein Donnerstag) und Karfreitag
    (3. 4. 2026, kein Feiertag nach dem ARG) nicht. -/
theorem ausgabe_verboten_beispiele :
    ausgabeVerboten ⟨2026, 12, 27⟩ = true ∧ ausgabeVerboten ⟨2026, 12, 26⟩ = true ∧ ausgabeVerboten ⟨2026, 4, 6⟩ = true ∧
    ausgabeVerboten ⟨2026, 12, 24⟩ = false ∧ ausgabeVerboten ⟨2026, 4, 3⟩ = false := by decide

/-- Befund (§ 12): Jeder Sonntag und jeder Feiertag des ARG ist ein Tag ohne Ausgabe und Abholung (ausgewiesen: Entfaltung von `ausgabeVerboten`). -/
theorem ausgabe_verboten_gdw (d : Datum) : ausgabeVerboten d = true ↔ (istSonntag d = true ∨ istFeiertag d = true) := by
  simp [ausgabeVerboten]

/-! ## Pflegefall (§ 26) -/

/-- § 26 Abs 1 HeimarbG: Tage des Anspruchs auf Entgeltersatz bei Pflege eines erkrankten Kindes: höchstens sechs Tage, und nur einmal im Kalenderjahr. `none`, wenn kein Anspruch
    besteht (Voraussetzung fehlt oder im Kalenderjahr schon bezogen). Alle Tatsachen sind Pflichtparameter: `kindImHaushalt` (im gemeinsamen Haushalt lebendes Kind im Sinn des § 26 Abs 1),
    `kindImAlter` (das zwölfte Lebensjahr noch nicht überschritten, Annahme 4), `krankenversichert` (Versicherungsschutz nach § 122 ASVG), `imKalenderjahrSchonBezogen`. -/
def pflegefallTage (bedarfTage : Nat) (kindImHaushalt kindImAlter krankenversichert imKalenderjahrSchonBezogen : Bool) : Option Nat :=
  if kindImHaushalt && kindImAlter && krankenversichert && !imKalenderjahrSchonBezogen && 0 < bedarfTage then some (min bedarfTage 6) else none

/-- Befund (§ 26 Abs 1, beidseitig): Sechs Tage Bedarf: sechs Tage; sieben: auch nur sechs; nach einem Bezug im Kalenderjahr oder ohne Haushalt kein Anspruch. -/
theorem pflegefall_beispiele :
    pflegefallTage 6 true true true false = some 6 ∧ pflegefallTage 7 true true true false = some 6 ∧ pflegefallTage 3 true true true false = some 3 ∧
    pflegefallTage 3 true true true true = none ∧ pflegefallTage 3 false true true false = none ∧
    pflegefallTage 0 true true true false = none ∧ pflegefallTage 1 true true true false = some 1 ∧
    pflegefallTage 3 true false true false = none ∧ pflegefallTage 3 true true false false = none := by decide

/-- Befund (§ 26 Abs 1): Nie mehr als sechs Tage, für jeden Bedarf und jede Lage der Tatsachen. -/
theorem pflegefall_hoechstens_sechs (b : Nat) (h k v s : Bool) (n : Nat) (hn : pflegefallTage b h k v s = some n) : n ≤ 6 := by
  unfold pflegefallTage at hn
  split at hn
  · simp at hn; omega
  · simp at hn

/-! ## Beendigung (§ 27a, § 27b Abs 4) -/

/-- § 27a Abs 1 Z 2 HeimarbG: Das Heimarbeitsverhältnis endet 30 Tage nach der Ablieferung des letzten Auftrags, wenn der Auftraggeber innerhalb dieser Frist keinen weiteren Auftrag vergibt
    (`neuerAuftragInnerhalb30Tagen`, eine Tatsache). Ist das Verhältnis am `tagNachAblieferung` Tag nach der Ablieferung bereits beendet? Lesart: ab dem 30. Tag (Annahme 2). -/
def endetDurchLeerlauf (tagNachAblieferung : Nat) (neuerAuftragInnerhalb30Tagen : Bool) : Bool :=
  decide (30 ≤ tagNachAblieferung) && !neuerAuftragInnerhalb30Tagen

/-- § 27a Abs 2 HeimarbG: Die Frist zwischen Zugang der Auflösungserklärung und erklärtem Ende beträgt mindestens eine Woche (7 Tage, Annahme 3). -/
def aufloesungsfristEingehalten (tageZwischenZugangUndEnde : Nat) : Bool := decide (7 ≤ tageZwischenZugangUndEnde)

/-- § 27b Abs 4 HeimarbG: Erhält der Heimarbeiter nach Auflösung durch den Auftraggeber innerhalb von 30 Tagen einen weiteren Arbeitsauftrag, werden die Anwartschaftszeiten zusammengerechnet
    (`tageBisNeuerAuftrag` Tage nach der Auflösung). -/
def anwartschaftZusammen (tageBisNeuerAuftrag : Nat) : Bool := decide (tageBisNeuerAuftrag ≤ 30)

/-- Befund (§ 27a Abs 1 Z 2, Abs 2 und § 27b Abs 4, beidseitig): Leerlauf: am 29. Tag noch nicht beendet, am 30. beendet, auch am 30. nicht, wenn ein neuer Auftrag kam;
    Auflösungsfrist: 6 Tage zu kurz, 7 genügen; Zusammenrechnung: ein neuer Auftrag am 30. Tag zählt noch, am 31. nicht mehr. -/
theorem beendigung_grenzen :
    endetDurchLeerlauf 29 false = false ∧ endetDurchLeerlauf 30 false = true ∧ endetDurchLeerlauf 30 true = false ∧
    aufloesungsfristEingehalten 6 = false ∧ aufloesungsfristEingehalten 7 = true ∧
    anwartschaftZusammen 30 = true ∧ anwartschaftZusammen 31 = false := by decide

/-! ## Strafen (§ 64) -/

/-- Arten der Verstöße, die § 64 unterscheidet. -/
inductive Verstoss where
  /-- Verstoß gegen Vorschriften des Gesetzes außer §§ 26, 27a, 27b und außer § 14 Abs 1 (oder gegen eine Verordnung oder einen Bescheid) -/
  | sonstiger
  /-- Verstoß gegen § 14 Abs 1: Vereinbarung über Vorleistungen des Heimarbeiters -/
  | vorleistung14
  /-- Verstoß gegen §§ 26, 27a oder 27b (Pflegefall, Beendigung, Abfertigung): von § 64 ausgenommen -/
  | pflegeBeendigungAbfertigung
  deriving DecidableEq, Repr

/-- § 64 HeimarbG: Geldstrafenrahmen in Euro als (Untergrenze, Obergrenze), `none`, wenn § 64 den Verstoß nicht erfasst. Sonstige Verstöße: bis 2 180 €, im Wiederholungsfall von 145 € bis
    4 360 €; Verstöße gegen § 14 Abs 1: bis 7 260 € (der Wortlaut nennt für diese keinen eigenen Wiederholungsfall: Lesart, derselbe Rahmen auch bei Wiederholung). Die Untergrenze 0
    heißt ‚keine Mindeststrafe genannt‘. -/
def strafrahmenEuro (v : Verstoss) (wiederholung : Bool) : Option (Nat × Nat) :=
  match v with
  | .sonstiger => if wiederholung then some (145, 4360) else some (0, 2180)
  | .vorleistung14 => some (0, 7260)
  | .pflegeBeendigungAbfertigung => none

/-- Befund (§ 64): Die drei Rahmen und die Ausnahme: sonstige Verstöße bis 2 180 € bzw. 145 € bis 4 360 € bei Wiederholung, Vorleistungsvereinbarung bis 7 260 €; §§ 26, 27a und 27b sind ausgenommen (`none`,
    nicht „straflos mit 0 €“). -/
theorem strafrahmen_ausnahmen :
    strafrahmenEuro .sonstiger false = some (0, 2180) ∧ strafrahmenEuro .sonstiger true = some (145, 4360) ∧
    strafrahmenEuro .vorleistung14 false = some (0, 7260) ∧ strafrahmenEuro .pflegeBeendigungAbfertigung true = none := by decide

/-- Befund (§ 64): Die Höchststrafe wegen Vorleistungen des Heimarbeiters ist höher als die jeder anderen Art von Verstoß (auch bei Wiederholung): 7 260 € gegenüber 4 360 €. -/
theorem vorleistung_hoechste_strafe (w : Bool) (u o : Nat) (h : strafrahmenEuro .sonstiger w = some (u, o)) : o < 7260 := by
  cases w <;> simp [strafrahmenEuro] at h <;> omega

end AustrianLawLean.HeimarbG.Pflichten
