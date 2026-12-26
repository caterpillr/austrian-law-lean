import AustrianLawLean.Krankenanstalten.Kostenbeitrag

/-!
# Oö. Krankenanstaltengesetz 1997: Kostenbeitrag je Pflegetag (§ 52 Oö. KAG 1997)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 23. Dezember 2026 (Gesetzesnummer 10000568): § 52 (`LOO40018298`, seit 1. Jänner
2017, LGBl. Nr. 97/2017). Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

* **§ 52 Abs 1 Satz 1:** „Von Patienten der allgemeinen Gebührenklasse, für deren Anstaltspflege entweder
  LKF-Gebührenersätze durch den Oö. Gesundheitsfonds oder Pflegegebühren(ersätze) zur Gänze (ohne Selbstbehalt)
  durch einen Träger der Sozialversicherung oder durch eine sonstige Körperschaft des öffentlichen Rechts als
  Krankenfürsorgeeinrichtung getragen werden, ist durch die Träger der öffentlichen Krankenanstalten ein
  Kostenbeitrag in der Höhe von 7,82 Euro pro Pflegetag einzuheben.“
* **Satz 2 und 3:** „Dieser Beitrag ist pro Patient für höchstens 25 Kalendertage in jedem Kalenderjahr einzuheben.
  Er ist auch für den Aufnahme- und Entlassungstag zu leisten; bei Überstellung in eine andere öffentliche
  Krankenanstalt innerhalb Oberösterreichs hat nur die übernehmende Krankenanstalt Anspruch auf den Kostenbeitrag
  für diesen Tag.“

**Betrag:** 7,82 Euro ist der Ausgangsbetrag; § 52 Abs 2 valorisiert ihn jährlich. Kundgemacht: LGBl. Nr. 101/2025
(§ 3 Abs 1: ‚13,42 Euro pro Pflegetag‘ ab 1. Jänner 2026) und LGBl. Nr. 108/2026 (§ 3 Abs 1: ‚13,89 Euro pro
Pflegetag‘ ab 1. Jänner 2027).

**Lesart (Tage):** Die Höchstdauer zählt in Kalendertagen, der Beitrag je Pflegetag; das Modell zählt beides als
dieselben Tage. § 52 hat keine Regel für Aufnahme und Entlassung innerhalb von 24 Stunden; nach dem Wortlaut sind
Aufnahme- und Entlassungstag beide zu leisten.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **§ 52 Abs 1 Oö. KAG und das Grundsatzgesetz stehen in Spannung.** Ausnahme für Ausnahme:
  * Kostenbeitrag nach anderen bundesgesetzlichen Regelungen: in § 52 Abs 1 Z 1 bis 5 nicht genannt.
  * Mutterschaft, damit zusammenhängende Krankheit, Folge der Geburt: Z 5 deckt sich (‚Geburt‘ statt ‚Niederkunft‘).
  * Organspende: Z 4 nennt Patienten, die ‚zum Zweck der Organspende stationär aufgenommen wurden‘; das Grundsatzgesetz sagt ‚im
    Zusammenhang mit einer Organspende‘ (weiter, etwa Folgen der Spende).
  * Besondere soziale Schutzbedürftigkeit: § 52 Abs 1 nennt nur einzelne Gruppen (Rezeptgebührenbefreiung, Sozialhilfe,
    Behindertenhilfe), keine allgemeine Ausnahme.

  **Grundsatzgesetz:** § 27a Abs 1 Satz 3 KAKuG (`NOR40190593`): „Von der Kostenbeitragspflicht sind jedenfalls Personen, für die
  bereits ein Kostenbeitrag nach anderen bundesgesetzlichen Regelungen geleistet wird, die Anstaltspflege im Fall der Mutterschaft, im
  Krankheitsfall im Zusammenhang mit der Mutterschaft oder als Folge der Niederkunft in Anspruch nehmen, die Anstaltspflege im
  Zusammenhang mit einer Organspende in Anspruch nehmen, sowie jene Personen ausgenommen, für die eine besondere soziale
  Schutzbedürftigkeit gegeben ist, wobei die Familien-, Einkommens- und Vermögensverhältnisse sowie die Art und Dauer der Erkrankung
  zu berücksichtigen sind.“

  Ob § 52 grundsatzgesetzkonform auszulegen ist, ist nicht entschieden (keine Entscheidung dazu gefunden). **Modell:** Wortlaut des
  Landesgesetzes; wer unter eine nur im Grundsatzgesetz genannte Gruppe fällt, bekommt dort einen Betrag (`ooe_ohne_grundsatzausnahme`).

## Geltungsbeginn

Erfasst sind Pflegetage der Jahre 2026 und 2027.

**Voraussetzung (ausgewiesene Annahme):** § 52 Abs 1 verpflichtet ‚die Träger der öffentlichen Krankenanstalten‘.
Das Modell setzt eine öffentliche Krankenanstalt voraus; über andere sagt es nichts. Die Verordnung 2026 ist auf Sachverhalte vor dem 1. Jänner 2027 weiter
anzuwenden (LGBl. Nr. 108/2026, § 4).

## Rechtsprechung

Keine Entscheidung zu § 52 gefunden, die hier zitiert wird (RIS am 23. Dezember 2026). Gesucht mit ‚Kostenbeitrag
Krankenanstalt‘: VfGH (12 Treffer in den Entscheidungstexten, 4 gelesen), Justiz (14 Treffer, 2 gelesen), VwGH (20 Treffer) und LVwG (49
Treffer), dort die Übersichten und einzelne Texte; die Abfragen nach der Norm lieferten beim VwGH und LVwG keine
Treffer. Die übrigen Treffer sind nicht gelesen. Ein Stand der Suche, kein Beweis, dass es keine gibt.

Zum Verhältnis zu § 447f Abs 7 ASVG: VwGH 20. 2. 2008, 2007/08/0308, liest in den Beitrag nach Abs 7 keine Ausnahme wegen
sozialer Schutzbedürftigkeit hinein und gibt dabei den Ablehnungsbeschluss VfGH B 772/06-11 wieder, der die
krankenanstaltenrechtlichen Beiträge in einer Begründung zur Gleichheitsfrage so nennt:
ECLI:AT:VWGH:2008:2007080308.X00 »hier nur subsidiär eingreifenden«. Über die Ausnahmen der Ländergesetze sagt die Entscheidung nichts.

## Befunde

* **Nur 25 Tage:** Oberösterreich hebt den Beitrag höchstens 25 Tage im Jahr ein, 2026 also höchstens 335,50 Euro
  (`ooe_hoechstens_2026` für einen Aufruf, `zwei_aufenthalte` für zwei Aufenthalte).
* **Vorbehalt:** Wer über ein Bundesgesetz bereits einen Kostenbeitrag zahlt oder besonders schutzbedürftig ist, ohne zu einer
  Gruppe der Z 1 bis 5 zu gehören (etwa Befreiung von der Rezeptgebühr), muss nach dem Oö. Gesetz trotzdem zahlen; das Bundesgesetz, nach dem sich die Länder richten sollen, sieht eine Befreiung vor (siehe ‚Spannungen‘).

## Nicht modelliert

* Der weitere Kostenbeitrag nach § 447f Abs 7 ASVG bei mitversicherten Angehörigen und bei nach dem BSVG Versicherten
  (`NOR40269465`). § 52 kennt dafür keine Ausnahme (siehe ‚Spannungen‘).
* § 52 Abs 3 und 4: weitere Beiträge (1,45 und 0,73 Euro). § 52 Abs 5: Einbringung und Datenbeschaffung.
* § 52 Abs 6 für die Beiträge nach Abs 3 und 4 (nur Abs 1 ist modelliert).
* §§ 51 und 53 bis 56 (Pflege- und Sondergebühren, Einbringung) stehen in `OoeKAG.Gebuehren`; §§ 57 und 58 (Festsetzung) nicht.
* § 63 Abs 2: Die Landesregierung kann durch Verordnung für ausländische Staatsangehörige Behandlungskosten statt
  des Kostenbeitrags vorsehen, mit Ausnahmen. **Annahme:** Keine solche Verordnung greift; sie ist nicht geprüft.
* § 64 Abs 2: ein weiterer Kostenbeitrag des Versicherten bei Anstaltspflege eines anspruchsberechtigten
  Angehörigen und bei nach dem BSVG Versicherten selbst („Bei Anstaltspflege eines anspruchsberechtigten Angehörigen eines nach dem
  ASVG oder nach dem Bauern-Sozialversicherungsgesetz Versicherten und bei Anstaltspflege eines Versicherten nach dem
  Bauern-Sozialversicherungsgesetz hat der (die) Versicherte einen Kostenbeitrag zu leisten“, `LOO40015307`), neben § 52; nicht
  modelliert. Wie er sich zu § 447f Abs 7 ASVG verhält, ist nicht geprüft.
* § 56 (mit § 52 Abs 5 sinngemäß): Einspruch gegen die Vorschreibung, siehe `Fragen/Krankenanstalten.lean`.
* §§ 18, 66, 68: Ethikkommission bzw. Abgeltung, ohne Wirkung auf die Höhe nach § 52.
* Übergangsrecht: §§ 97 bis 104 (Einzelfassungen, RIS, 23. 12. 2026) und die Inkrafttretensregeln der Novellen
  LGBl. Nr. 126/2024 und 64/2025 enthalten keine Regel zu § 52; § 103 (Übergangsbestimmungen) nennt weder § 52
  noch den Kostenbeitrag.
* Übrige Bestimmungen des Gesetzes: nicht durchgesehen (die Gesamtfassung war im RIS nicht abrufbar; die
  Volltextsuche nach Formen von ‚Kostenbeitrag‘ zeigte nur die genannten).
-/

-- Modultabelle: § 52 Oö. KAG 1997 (Kostenbeitrag je Pflegetag) | `ooe_hoechstens_2026`

namespace AustrianLawLean.OoeKAG.Kostenbeitrag

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Krankenanstalten.Kostenbeitrag

/-- Der kundgemachte Betrag je Pflegetag in Cent nach Jahr.
@key 10000568/p52/abs2 -/
def satzCent : Nat → Option Nat
  | 2026 => some 1342
  | 2027 => some 1389
  | _ => none

/-- § 52 Abs 1 Satz 2: höchstens 25 Kalendertage je Kalenderjahr.
@key 10000568/p52/abs1/satz3 -/
def hoechstdauer : Nat := 25

/-- Die Voraussetzungen nach § 52 Abs 1 Satz 1.
@key 10000568/p52/abs1/satz1
@key 10000568/p52/abs1/satz2 -/
structure Pflicht where
  allgemeineKlasse : Bool
  /-- LKF-Gebührenersätze durch den Oö. Gesundheitsfonds. -/
  lkfFonds : Bool
  /-- Pflegegebühren zur Gänze (ohne Selbstbehalt) durch Sozialversicherung oder Krankenfürsorgeeinrichtung. -/
  gebuehrenZurGaenze : Bool

def Pflicht.pflichtig (p : Pflicht) : Bool := p.allgemeineKlasse && (p.lkfFonds || p.gebuehrenZurGaenze)

/-- Ausnahmen nach § 52 Abs 1 Z 1 bis 5. -/
structure Ausnahmen where
  /-- Z 1: nachweislich von der Rezeptgebühr befreit. -/
  rezeptgebuehrBefreit : Bool
  /-- Z 2: Anspruch auf Hilfe zur Sicherung des Lebensbedarfes nach sozialhilferechtlichen Bestimmungen. -/
  lebensbedarfHilfe : Bool
  /-- Z 3: im Rahmen der Behindertenhilfe ständig in Einrichtungen der Behindertenhilfe untergebracht. -/
  behindertenhilfeStaendig : Bool
  /-- Z 4: zum Zweck der Organspende stationär aufgenommen. -/
  organspende : Bool
  /-- Z 5: Mutterschaft, damit zusammenhängende Krankheit, Geburt. -/
  mutterschaft : Bool

/-- Eine der Ausnahmen liegt vor.
@key 10000568/p52/abs1/satz5
@key 10000568/p52/abs1/z1-5 -/
def Ausnahmen.befreit (a : Ausnahmen) : Wertung :=
  Wertung.ofBool (a.rezeptgebuehrBefreit || a.lebensbedarfHilfe || a.behindertenhilfeStaendig || a.organspende
    || a.mutterschaft)

/-- § 52 Abs 1 Satz 3: Aufnahme- und Entlassungstag zählen beide; `none`, wenn die Entlassung vor der Aufnahme
liegt. @key 10000568/p52/abs1/satz4 -/
def pflegetage (auf ab : Nat) : Option Nat := if ab < auf then none else some (kalendertage auf ab)

/-- Der Beitrag für die Tage eines Kalenderjahres. § 52 Abs 6: nicht für unter 18-Jährige.
@key 10000568/p52/abs6
@nicht-modelliert 10000568/p52/abs1/s1: Fundstellenvermerk des RIS, kein Normtext.
@nicht-modelliert 10000568/p52/abs3: weiterer Beitrag von 1,45 Euro.
@nicht-modelliert 10000568/p52/abs4: weiterer Beitrag von 0,73 Euro.
@nicht-modelliert 10000568/p52/abs5: Einbringung und Datenbeschaffung, ohne Wirkung auf die Höhe. -/
def betrag (jahr : Nat) (p : Pflicht) (a : Ausnahmen) (minderjaehrig : Bool) (tage vorher : Nat) : Beitrag :=
  Krankenanstalten.Kostenbeitrag.betrag (satzCent jahr) hoechstdauer
    { tage := tage, vorher := vorher, pflichtig := p.pflichtig, minderjaehrig := minderjaehrig,
      befreit := a.befreit }

/-- Ohne Ausnahme aus § 52 Abs 1 Z 1 bis 5 ergibt § 52 einen Betrag, auch wenn das Grundsatzgesetz befreien würde
(besondere soziale Schutzbedürftigkeit, Kostenbeitrag nach Bundesrecht; ausgewiesen: folgt aus der Definition). -/
theorem ooe_ohne_grundsatzausnahme (tage : Nat) (h : 1 ≤ tage) :
    betrag 2026 ⟨true, true, false⟩ ⟨false, false, false, false, false⟩ false tage 0
      = .cent (1342 * min tage 25) := by
  have hz : min tage 25 ≠ 0 := by omega
  simp [betrag, Krankenanstalten.Kostenbeitrag.betrag, satzCent, hoechstdauer, Pflicht.pflichtig, Ausnahmen.befreit,
    Wertung.ofBool, Krankenanstalten.Kostenbeitrag.zaehltage, hz]

/-- 2026 ergibt kein Aufruf mehr als 335,50 Euro. -/
theorem ooe_hoechstens_2026 (p : Pflicht) (a : Ausnahmen) (m : Bool) (tage vorher c : Nat)
    (h : betrag 2026 p a m tage vorher = .cent c) : c ≤ 33550 := by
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
def musterPflicht : Pflicht := ⟨true, true, false⟩
def musterAusnahmen : Ausnahmen := ⟨false, false, false, false, false⟩

example : betrag 2026 musterPflicht musterAusnahmen false 40 0 = .cent 33550 := by decide
/-- Anwendung von `ooe_hoechstens_2026`. -/
example : (33550 : Nat) ≤ 33550 :=
  ooe_hoechstens_2026 musterPflicht musterAusnahmen false 40 0 33550 (by decide)
/-- Anwendung: 3 Tage. -/
example : betrag 2026 ⟨true, true, false⟩ ⟨false, false, false, false, false⟩ false 3 0 = .cent (1342 * 3) :=
  ooe_ohne_grundsatzausnahme 3 (by decide)
example : betrag 2027 musterPflicht musterAusnahmen false 40 0 = .cent 34725 := by decide
example : betrag 2026 musterPflicht musterAusnahmen false 1 24 = .cent 1342 := by decide
example : betrag 2026 musterPflicht musterAusnahmen false 1 25 = .cent 0 := by decide
example : betrag 2025 musterPflicht musterAusnahmen false 3 0 = .keinBetragErfasst := by decide
example : betrag 2028 musterPflicht musterAusnahmen false 3 0 = .keinBetragErfasst := by decide
example : betrag 2026 musterPflicht musterAusnahmen true 3 0 = .cent 0 := by decide
/-- Für nicht erfasste Jahre sagt das Modell auch bei Minderjährigen nichts. -/
example : betrag 2016 musterPflicht musterAusnahmen true 3 0 = .keinBetragErfasst := by decide
example : betrag 2026 { musterPflicht with allgemeineKlasse := false } musterAusnahmen false 3 0 = .cent 0 := by decide
example : betrag 2026 { musterPflicht with lkfFonds := false } musterAusnahmen false 3 0 = .cent 0 := by decide
example : betrag 2026 { musterPflicht with lkfFonds := false, gebuehrenZurGaenze := true } musterAusnahmen
    false 3 0 = .cent 4026 := by decide
example : betrag 2026 musterPflicht { musterAusnahmen with rezeptgebuehrBefreit := true } false 3 0 = .cent 0 := by
  decide
example : betrag 2026 musterPflicht { musterAusnahmen with lebensbedarfHilfe := true } false 3 0 = .cent 0 := by
  decide
example : betrag 2026 musterPflicht { musterAusnahmen with behindertenhilfeStaendig := true } false 3 0
    = .cent 0 := by decide
example : betrag 2026 musterPflicht { musterAusnahmen with organspende := true } false 3 0 = .cent 0 := by decide
example : betrag 2026 musterPflicht { musterAusnahmen with mutterschaft := true } false 3 0 = .cent 0 := by decide
example : pflegetage 10 11 = some 2 := by decide
example : pflegetage 10 10 = some 1 := by decide
example : pflegetage 10 9 = none := by decide

end AustrianLawLean.OoeKAG.Kostenbeitrag
