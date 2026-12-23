import AustrianLawLean.Krankenanstalten.Kostenbeitrag

/-!
# Salzburger Krankenanstaltengesetz 2000: Kostenbeitrag je Verpflegstag (§ 62 SKAG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 23. Dezember 2026 (Gesetzesnummer 20000045): § 62 (`LSB40023655`, seit 1. Jänner
2021, LGBl. Nr. 21/2020). Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

* **§ 62 Abs 1 Satz 1:** „Von Patienten der allgemeinen Gebührenklasse ist durch den Träger der Krankenanstalt ein
  Kostenbeitrag in der Höhe von 7,82 € je Verpflegstag einzuheben, wenn für deren Anstaltspflege als Sachleistungen
  entweder Gebührensätze von einem Sozialversicherungsträger oder einer sonstigen Kranken- oder
  Unfallfürsorgeeinrichtung zur Gänze geleistet werden oder wenn diese durch Leistungen des SAGES oder eines
  vergleichbaren Fonds eines anderen Bundeslandes abgegolten wird.“
* **§ 62 Abs 1:** „Dieser Beitrag darf je Patient für höchstens 28 Kalendertage in jedem Kalenderjahr eingehoben
  werden“ und „Die Landesregierung kann ergänzend zu den lit a bis f durch Verordnung bestimmen, dass von Personen
  mit einem geringen Einkommen nur ein verringerter Kostenbeitrag von 5,80 € einzuheben ist.“

**Betrag:** 7,82 und 5,80 Euro sind Ausgangsbeträge; § 62 Abs 2 passt jährlich an. Kundgemacht: LGBl. Nr. 115/2025
(2026: 13,50 Euro, verringert 10,00 Euro) und LGBl. Nr. 127/2026 (2027: 14,00 Euro, verringert 10,40 Euro). Beide
(§ 2 Abs 2): ‚Ein geringes Einkommen ist gegeben, wenn das durchschnittliche monatliche Nettoeinkommen des
Patienten zusammen mit den mit ihm im gemeinsamen Haushalt lebenden Personen unter dem 1,5-Fachen des Richtsatzes
gemäß § 293 ASVG liegt.‘ Welcher Richtsatz des § 293 ASVG gemeint ist, sagt die Verlautbarung nicht; er ist Eingabe.

## Geltungsbeginn

Erfasst sind Verpflegstage der Jahre 2026 und 2027. Die Verlautbarung für 2026 ist für Verpflegstage vor dem 1. Jänner
2027 weiter anzuwenden (LGBl. Nr. 127/2026, § 3 Abs 2).

## Rechtsprechung

Keine Entscheidung zu § 62 gefunden, die hier zitiert wird (RIS am 23. Dezember 2026). Gesucht mit ‚Kostenbeitrag
Krankenanstalt‘: VfGH (13 Treffer, 4 gelesen), Justiz (14 Treffer, 2 gelesen), VwGH (20 Treffer) und LVwG (49
Treffer), dort die Übersichten und einzelne Texte; die Abfragen nach der Norm lieferten beim VwGH und LVwG keine
Treffer. Die übrigen Treffer sind nicht gelesen. Ein Stand der Suche, kein Beweis, dass es keine gibt.

## Befunde

* **Verringerter Beitrag bei geringem Einkommen (`verringert_unter_voll`):** 2026 und 2027 liegt er unter dem vollen
  Beitrag.
* **Die Einkommensgrenze (`geringesEinkommen`, ausgewiesen: Definition mit Beispielen):** Genau das Eineinhalbfache des Richtsatzes reicht nicht.

## Nicht modelliert

* Der weitere Kostenbeitrag bei mitversicherten Angehörigen (§ 447f Abs 7 ASVG). Wie er sich zur Ausnahme für
  Beiträge nach Bundesrecht verhält, ist nicht geprüft.
* § 62 Abs 1 letzter Satz: ‚Bei Mehrlingsgeburten ist bei einer im Zusammenhang mit der Geburt stehenden
  Anstaltspflege der Kostenbeitrag nur für ein Kind einzuheben.‘ Lesart: Neben der Ausnahme für unter 18-Jährige
  (Abs 6) bleibt dem Satz kein erkennbarer Anwendungsfall.
* § 62 Abs 3 bis 5: weitere Beiträge und Datenübermittlung.
* Aufnahme- und Entlassungstag: § 62 sagt dazu nichts; die Zahl der Tage ist Eingabe.
* §§ 66 und 67: Gebührenrechnung und Fälligkeit, ohne Wirkung auf die Höhe.
* § 68: Behandlungskosten statt Kostenbeitrag für manche ausländische Staatsangehörige durch Verordnung; nicht für
  Pflichtversicherte und EWR-Angehörige. Die Verordnung ist nicht geprüft.
* Übrige Abschnitte (Errichtung, Betrieb, Organisation, Gebühren, Strafen, Schluss): ohne Wirkung auf § 62 Abs 1.
-/

-- Modultabelle: § 62 SKAG (Kostenbeitrag je Verpflegstag, verringert bei geringem Einkommen) | `verringert_unter_voll`

namespace AustrianLawLean.SKAG.Kostenbeitrag

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Krankenanstalten.Kostenbeitrag

/-- Der volle kundgemachte Betrag je Verpflegstag in Cent nach Jahr. @key 20000045/p62/abs2 -/
def satzVoll : Nat → Option Nat
  | 2026 => some 1350
  | 2027 => some 1400
  | _ => none

/-- Der verringerte kundgemachte Betrag bei geringem Einkommen in Cent nach Jahr. -/
def satzVerringert : Nat → Option Nat
  | 2026 => some 1000
  | 2027 => some 1040
  | _ => none

/-- § 2 Abs 2 der Verlautbarungen: Haushaltsnettoeinkommen unter dem 1,5-Fachen des Richtsatzes (in Cent). -/
def geringesEinkommen (haushaltNetto richtsatz : Nat) : Bool := 2 * haushaltNetto < 3 * richtsatz

/-- § 62 Abs 1 Satz 2: höchstens 28 Kalendertage je Kalenderjahr.
@key 20000045/p62/abs1/satz2 -/
def hoechstdauer : Nat := 28

/-- Die Voraussetzungen nach § 62 Abs 1 Satz 1.
@key 20000045/p62/abs1/satz1 -/
structure Pflicht where
  allgemeineKlasse : Bool
  /-- Gebührensätze zur Gänze von Sozialversicherung oder Kranken- oder Unfallfürsorgeeinrichtung. -/
  gebuehrenZurGaenze : Bool
  /-- Abgeltung durch den SAGES oder einen vergleichbaren Fonds eines anderen Landes. -/
  fonds : Bool

def Pflicht.pflichtig (p : Pflicht) : Bool := p.allgemeineKlasse && (p.gebuehrenZurGaenze || p.fonds)

/-- Ausnahmen nach § 62 Abs 1 lit a bis f. -/
structure Ausnahmen where
  /-- lit a: zum Zweck der Organspende stationär aufgenommen. -/
  organspende : Bool
  /-- lit b: nachweislich von der Rezeptgebühr befreit. -/
  rezeptgebuehrBefreit : Bool
  /-- lit c: Lehr- oder Berufsausbildungsverhältnis, Entgelt nicht über dem Richtsatz nach § 293 ASVG. -/
  ausbildungMitGeringemEntgelt : Bool
  /-- lit d: Sozialhilfe, 3. Abschnitt des Sozialunterstützungsgesetzes oder bis unmittelbar vor dem Aufenthalt
  Leistungen aus der Arbeitslosenversicherung. -/
  sozialOderArbeitslosenleistung : Bool
  /-- lit e: Schwangerschaftserkrankung, Entbindung, deren Folge. -/
  schwangerschaftEntbindung : Bool
  /-- lit f: Kostenbeitrag nach bundesgesetzlichen Bestimmungen. -/
  bundesrecht : Bool

/-- Eine der Ausnahmen liegt vor.
@key 20000045/p62/abs1/satz3
@key 20000045/p62/abs1/lita
@key 20000045/p62/abs1/litb
@key 20000045/p62/abs1/litc
@key 20000045/p62/abs1/litd
@key 20000045/p62/abs1/lite
@key 20000045/p62/abs1/litf -/
def Ausnahmen.befreit (a : Ausnahmen) : Wertung :=
  Wertung.ofBool (a.organspende || a.rezeptgebuehrBefreit || a.ausbildungMitGeringemEntgelt
    || a.sozialOderArbeitslosenleistung || a.schwangerschaftEntbindung || a.bundesrecht)

/-- Der Beitrag für die Tage eines Kalenderjahres, mit dem verringerten Betrag bei geringem Einkommen.
§ 62 Abs 6: nicht für unter 18-Jährige.
@key 20000045/p62/abs6
@key 20000045/p62/abs1/s1/satz1
@nicht-modelliert 20000045/p62/abs1/s1/satz2: Mehrlingsgeburten; neben Abs 6 ohne erkennbaren Anwendungsfall (Lesart).
@nicht-modelliert 20000045/p62/abs3: weiterer Beitrag von 1,45 Euro.
@nicht-modelliert 20000045/p62/abs4: weiterer Beitrag von 0,73 Euro.
@nicht-modelliert 20000045/p62/abs5: Datenübermittlung. -/
def betrag (jahr : Nat) (p : Pflicht) (a : Ausnahmen) (gering minderjaehrig : Bool) (tage vorher : Nat) : Beitrag :=
  Krankenanstalten.Kostenbeitrag.betrag (if gering then satzVerringert jahr else satzVoll jahr) hoechstdauer
    { tage := tage, vorher := vorher, pflichtig := p.pflichtig, minderjaehrig := minderjaehrig,
      befreit := a.befreit }

/-- In jedem erfassten Jahr liegt der verringerte Betrag unter dem vollen. -/
theorem verringert_unter_voll (jahr v g : Nat) (hv : satzVoll jahr = some v) (hg : satzVerringert jahr = some g) :
    g < v := by
  unfold satzVoll at hv
  unfold satzVerringert at hg
  split at hv <;> simp_all <;> omega

/-- Anwendung von `verringert_unter_voll`: 2026. -/
example : (1000 : Nat) < 1350 := verringert_unter_voll 2026 1350 1000 rfl rfl

/-- Musterfälle nur für die Beispiele. -/
def musterPflicht : Pflicht := ⟨true, true, false⟩
def musterAusnahmen : Ausnahmen := ⟨false, false, false, false, false, false⟩

example : betrag 2026 musterPflicht musterAusnahmen false false 40 0 = .cent 37800 := by decide
example : betrag 2026 musterPflicht musterAusnahmen true false 40 0 = .cent 28000 := by decide
example : betrag 2027 musterPflicht musterAusnahmen false false 1 0 = .cent 1400 := by decide
example : betrag 2027 musterPflicht musterAusnahmen true false 1 0 = .cent 1040 := by decide
example : betrag 2025 musterPflicht musterAusnahmen true false 1 0 = .keinBetragErfasst := by decide
example : betrag 2026 musterPflicht musterAusnahmen false false 1 27 = .cent 1350 := by decide
example : betrag 2026 musterPflicht musterAusnahmen false false 1 28 = .cent 0 := by decide
example : betrag 2028 musterPflicht musterAusnahmen false false 1 0 = .keinBetragErfasst := by decide
example : betrag 2026 musterPflicht musterAusnahmen false true 3 0 = .cent 0 := by decide
/-- Für nicht erfasste Jahre sagt das Modell auch bei Minderjährigen nichts. -/
example : betrag 2016 musterPflicht musterAusnahmen false true 3 0 = .keinBetragErfasst := by decide
example : betrag 2026 { musterPflicht with allgemeineKlasse := false } musterAusnahmen false false 3 0 = .cent 0 := by
  decide
example : betrag 2026 { musterPflicht with gebuehrenZurGaenze := false } musterAusnahmen false false 3 0
    = .cent 0 := by decide
example : betrag 2026 { musterPflicht with gebuehrenZurGaenze := false, fonds := true } musterAusnahmen
    false false 3 0 = .cent 4050 := by decide
example : betrag 2026 musterPflicht { musterAusnahmen with organspende := true } false false 3 0 = .cent 0 := by decide
example : betrag 2026 musterPflicht { musterAusnahmen with rezeptgebuehrBefreit := true } false false 3 0
    = .cent 0 := by decide
example : betrag 2026 musterPflicht { musterAusnahmen with ausbildungMitGeringemEntgelt := true } false false 3 0
    = .cent 0 := by decide
example : betrag 2026 musterPflicht { musterAusnahmen with sozialOderArbeitslosenleistung := true } false false 3 0
    = .cent 0 := by decide
example : betrag 2026 musterPflicht { musterAusnahmen with schwangerschaftEntbindung := true } false false 3 0
    = .cent 0 := by decide
example : betrag 2026 musterPflicht { musterAusnahmen with bundesrecht := true } false false 3 0 = .cent 0 := by decide
/-- Die Grenze: genau das 1,5-Fache ist kein geringes Einkommen, ein Cent darunter schon. -/
example : geringesEinkommen 150000 100000 = false := by decide
example : geringesEinkommen 149999 100000 = true := by decide

end AustrianLawLean.SKAG.Kostenbeitrag
