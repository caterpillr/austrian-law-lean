import AustrianLawLean.Krankenanstalten.Kostenbeitrag
import AustrianLawLean.Krankenanstalten.Anstaltsart

/-!
# Steiermärkisches Krankenanstaltengesetz 2012: Kostenbeitrag je Verpflegstag (§ 74 StKAG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 23. Dezember 2026 (Gesetzesnummer 20000106): § 74 (`LST40022192`, seit 1. Jänner
2017, zuletzt geändert durch LGBl. Nr. 3/2018), § 73 (`LST40025315`). Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

* **§ 74 Abs 1 Satz 1:** „Von sozialversicherten Patientinnen/Patienten der allgemeinen Gebührenklasse, für deren
  Anstaltspflege als Sachleistung Gebührenersätze zur Gänze durch einen Träger der Sozialversicherung bzw. die
  LKF-Gebührenersätze durch den Gesundheitsfonds Steiermark getragen werden, ist durch den Rechtsträger der
  Krankenanstalt ein Kostenbeitrag in der Höhe von 3,63 Euro pro Verpflegstag einzuheben.“
* **Satz 2 und 3:** „Dieser Betrag ist pro Patientin/Patient für höchstens 28 Kalendertage in jedem Kalenderjahr
  einzuheben. Er ist auch für den Aufnahme- und Entlassungstag zu leisten, jedoch ist dieser Kostenbeitrag, wenn
  Aufnahme und Entlassung innerhalb von 24 Stunden liegen, nur einmal zu entrichten.“
* **§ 74 Abs 1 Z 4:** „Personen, bei denen eine besondere soziale Schutzbedürftigkeit gegeben ist.“ und
  „Jedenfalls ausgenommen von der Verpflichtung zur Entrichtung des Kostenbeitrages sind:“ (lit a, b).
* **§ 73 Abs 4 Satz 2:** „Bei Überstellung einer in Anstaltspflege befindlichen Person in eine andere
  Krankenanstalt hat nur die übernehmende Krankenanstalt Anspruch auf die Pflegegebühren
  (Pflegegebührenersätze) bzw. LKF-Gebühren und den Kostenbeitrag nach § 74 für diesen Tag.“
* **§ 82 Abs 2:** Fremde Staatsangehörige, für die Abs 1a nicht gilt, zahlen statt der Gebühren ‚sowie
  Kostenbeiträge‘ die tatsächlichen Behandlungskosten, mit Ausnahmen (Eingabe `behandlungskostenStattBeitrag`).

**Öffentlich oder privat:** § 74 steht bei den öffentlichen Anstalten; für gemeinnützige private gilt er nach § 105 Z 5
(`LST40025308`), für private ohne Gemeinnützigkeit nennt § 105 ihn nicht. Dort gibt `betrag` `offen`.

**Betrag:** Die 3,63 Euro sind der Ausgangsbetrag; § 74 Abs 3 valorisiert ihn jährlich. Kundgemacht: LGBl. Nr. 122/2025
(§ 1: ‚beträgt 10,30 Euro pro Verpflegstag ab 1. Jänner 2026‘) und LGBl. Nr. 120/2026 (§ 1: ‚beträgt 10,70 Euro pro
Verpflegstag ab 1. Jänner 2027‘). Die Verordnung 2026 gilt für Verpflegstage vor dem 1. Jänner 2027 weiter (§ 3 der neuen).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Organspende:** § 74 Abs 1 Z 3 nennt die Aufnahme ‚zum Zweck‘ der Organspende, § 27a Abs 1 KAKuG (`NOR40190593`) Anstaltspflege ‚im
  Zusammenhang‘ mit einer Organspende, also weiter (etwa Folgen der Spende). Das Modell folgt dem Landesgesetz.

## Geltungsbeginn

Erfasst sind nur Verpflegstage der Jahre 2026 und 2027 (LGBl. Nr. 122/2025 und Nr. 120/2026). Für frühere Tage gilt die Vorgängerverordnung
weiter (§ 3 der Verordnung), sie ist nicht modelliert. § 74 Abs 7 gilt seit 1. Jänner 2017.

## Rechtsprechung

Keine Entscheidung zu § 74 gefunden, die hier zitiert wird (RIS am 23. Dezember 2026). Gesucht mit ‚Kostenbeitrag
Krankenanstalt‘: VfGH (12 Treffer in den Entscheidungstexten, 4 gelesen), Justiz (14 Treffer, 2 gelesen), VwGH (20 Treffer) und LVwG (49
Treffer), dort die Übersichten und einzelne Texte; die Abfragen nach der Norm lieferten beim VwGH und LVwG keine
Treffer. Die übrigen Treffer sind nicht gelesen. Ein Stand der Suche, kein Beweis, dass es keine gibt.

Zum Verhältnis zu § 447f Abs 7 ASVG: VwGH 20. 2. 2008, 2007/08/0308, liest in den Beitrag nach Abs 7 keine Ausnahme wegen
sozialer Schutzbedürftigkeit hinein und gibt dabei den Ablehnungsbeschluss VfGH B 772/06-11 wieder, der die
krankenanstaltenrechtlichen Beiträge in einer Begründung zur Gleichheitsfrage so nennt:
ECLI:AT:VWGH:2008:2007080308.X00 »hier nur subsidiär eingreifenden«. Über die Ausnahmen der Ländergesetze sagt die Entscheidung nichts.

## Befunde

* **Höchstens 28 Tage je Jahr:** 2026 also höchstens 288,40 Euro (`stmk_hoechstens_2026` für einen Aufruf; zwei
  Aufenthalte mit richtig gezählten Vortagen teilen die 28 Tage, `zwei_aufenthalte`).
* **Unter 24 Stunden nur einmal (ausgewiesen: Definition nach § 74 Abs 1 Satz 3):** Eine Aufnahme am Abend mit Entlassung am nächsten Morgen kostet einen Tag
  (`verpflegstage`).

**Nachweis:** „Die Pflicht zum Nachweis der sozialen Schutzbedürftigkeit obliegt der Patientin/dem Patienten.“
Die Eingabe `schutzbeduerftig` ist das Ergebnis der Beurteilung; die bloße Behauptung genügt nicht.

## Nicht modelliert

* Der weitere Kostenbeitrag nach § 447f Abs 7 ASVG bei mitversicherten Angehörigen und bei nach dem BSVG Versicherten
  (`NOR40269465`: „Ausgenommen im ambulanten Bereich hat der (die) Versicherte bei Anstaltspflege eines Angehörigen nach diesem
  Bundesgesetz und nach dem BSVG und bei Anstaltspflege eines Versicherten nach dem BSVG an den Landesgesundheitsfonds einen
  Kostenbeitrag zu leisten.“) ist nicht modelliert. Lesart: Er ist ein Kostenbeitrag nach Bundesrecht und wird als Eingabe
  `bundesrecht` eingegeben (`Krankenanstalten.Vergleich.bauern_mit_bundesbeitrag`); das ist nicht entschieden. Zum Verhältnis
  siehe ‚Rechtsprechung‘.
* Eine Nacht über den Jahreswechsel (Aufnahme am 31. Dezember, Entlassung am 1. Jänner innerhalb von 24 Stunden):
  § 74 sagt nicht, zu welchem Jahr der eine Beitrag gehört; Jahr und Zahl der Tage sind Eingaben.
* § 74 Abs 2 und 4: Einbringung und Daten, keine Wirkung auf die Höhe.
* § 74 Abs 5 und 6: weitere Beiträge von 1,45 und 0,73 Euro.
* § 82 Abs 1 bis 1a, 3 ff., §§ 83 bis 85: Vorauszahlung, Einbringung, Verzugszinsen. Die Ausnahmen des § 82
  Abs 2 sind nicht einzeln modelliert (Eingabe, siehe oben).
* § 88, § 89, § 96: Leistungsabgeltung und Anspruchsdauer, § 74 bleibt unberührt.
* §§ 75 bis 79: Sondergebühren.
* Übrige Abschnitte (Errichtung, Betrieb, Organisation, Fonds, Strafen, Schluss): ohne Wirkung auf den Kostenbeitrag
  nach § 74 Abs 1.
-/

-- Modultabelle: § 74 StKAG (Kostenbeitrag je Verpflegstag) | `stmk_hoechstens_2026`

namespace AustrianLawLean.StKAG.Kostenbeitrag

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Krankenanstalten.Kostenbeitrag
open AustrianLawLean.Krankenanstalten

/-- Der kundgemachte Betrag je Verpflegstag in Cent nach Jahr (LGBl. Nr. 122/2025 für 2026, LGBl. Nr. 120/2026 für 2027).
@key 20000106/p74/abs3 -/
def satzCent : Nat → Option Nat
  | 2026 => some 1030
  | 2027 => some 1070
  | _ => none

/-- § 74 Abs 1 Satz 2: höchstens 28 Kalendertage je Kalenderjahr.
@key 20000106/p74/abs1/satz2 -/
def hoechstdauer : Nat := 28

/-- Die Voraussetzungen nach § 74 Abs 1 Satz 1.
@key 20000106/p74/abs1/satz1 -/
structure Pflicht where
  art : Anstaltsart
  sozialversichert : Bool
  allgemeineKlasse : Bool
  /-- Gebührenersätze zur Gänze durch einen Sozialversicherungsträger. -/
  ersaetzeSVTraeger : Bool
  /-- LKF-Gebührenersätze durch den Gesundheitsfonds Steiermark. -/
  lkfFonds : Bool
  /-- § 82 Abs 2: fremde Staatsangehörige, die (ohne Ausnahme dieser Bestimmung) statt des Kostenbeitrags die
  tatsächlichen Behandlungskosten zahlen. -/
  behandlungskostenStattBeitrag : Bool

def Pflicht.pflichtig (p : Pflicht) : Bool :=
  p.sozialversichert && p.allgemeineKlasse && (p.ersaetzeSVTraeger || p.lkfFonds)
    && !p.behandlungskostenStattBeitrag

/-- Ausnahmen nach § 74 Abs 1 Z 1 bis 4. -/
structure Ausnahmen where
  /-- Z 1: Kostenbeitrag nach anderen bundesgesetzlichen Regelungen. -/
  bundesrecht : Bool
  /-- Z 2: Mutterschaft, damit zusammenhängende Krankheit, Niederkunft. -/
  mutterschaft : Bool
  /-- Z 3: Organspende. -/
  organspende : Bool
  /-- Z 4 lit a: nachweislich von der Rezeptgebühr befreit. -/
  rezeptgebuehrBefreit : Bool
  /-- Z 4 lit b: Einkommen nicht über dem Richtsatz nach § 293 ASVG. -/
  einkommenBisRichtsatz : Bool
  /-- Z 4 Satz 1 und 2: besondere soziale Schutzbedürftigkeit nach den Verhältnissen (Wertung). -/
  schutzbeduerftig : Wertung

/-- Eine der Ausnahmen liegt vor. Lit a und b gelten jedenfalls, sonst entscheidet die Wertung.
@key 20000106/p74/abs1/satz4
@key 20000106/p74/abs1/z1-4 -/
def Ausnahmen.befreit (a : Ausnahmen) : Wertung :=
  Wertung.oder
    (Wertung.ofBool (a.bundesrecht || a.mutterschaft || a.organspende || a.rezeptgebuehrBefreit
      || a.einkommenBisRichtsatz))
    a.schutzbeduerftig

/-- § 74 Abs 1 Satz 3: Verpflegstage aus Aufnahme- und Entlassungstag (laufende Tagesnummern); `none` bei
unmöglichen Angaben (Entlassung vor Aufnahme; innerhalb von 24 Stunden bei zwei Tagen Abstand; mehr als 24
Stunden am selben Tag).
@key 20000106/p74/abs1/satz3
@nicht-modelliert 20000106/p73/abs1: Abgeltung durch Gebühren.
@nicht-modelliert 20000106/p73/abs2: Sonderaufwendungen.
@nicht-modelliert 20000106/p73/abs3: übrige Entgelte, ohne Wirkung auf den Kostenbeitrag.
@nicht-modelliert 20000106/p73/abs5: Zuschläge in der Sonderklasse.
@nicht-modelliert 20000106/p73/abs6: Entgelt für Begleitpersonen.
@nicht-modelliert 20000106/p73/abs7: Entgelt für Begleitpersonen. -/
def verpflegstage (auf ab : Nat) (innerhalb24h : Bool) : Option Nat :=
  if ab < auf then none
  else if innerhalb24h then (if ab ≤ auf + 1 then some 1 else none)
  else if ab = auf then none
  else some (kalendertage auf ab)

/-- Der Beitrag für die Tage eines Kalenderjahres. § 74 Abs 7: nicht für unter 18-Jährige.
@key 20000106/p74/abs7
@nicht-modelliert 20000106/p74/abs2: Einbringung, ohne Wirkung auf die Höhe.
@nicht-modelliert 20000106/p74/abs4: Datenbeschaffung der Rechtsträger.
@nicht-modelliert 20000106/p74/abs5: weiterer Beitrag von 1,45 Euro, nicht Teil des Kostenbeitrags nach Abs 1.
@nicht-modelliert 20000106/p74/abs6: weiterer Beitrag von 0,73 Euro, nicht Teil des Kostenbeitrags nach Abs 1. -/
def betrag (jahr : Nat) (p : Pflicht) (a : Ausnahmen) (minderjaehrig : Bool) (tage vorher : Nat) : Beitrag :=
  let b := Krankenanstalten.Kostenbeitrag.betrag (satzCent jahr) hoechstdauer
    { tage := tage, vorher := vorher, pflichtig := p.pflichtig, minderjaehrig := minderjaehrig,
      befreit := a.befreit }
  if p.art == .privat && b != .keinBetragErfasst then .offen else b

/-- 2026 ergibt kein Aufruf mehr als 288,40 Euro. -/
theorem stmk_hoechstens_2026 (p : Pflicht) (a : Ausnahmen) (m : Bool) (tage vorher c : Nat)
    (h : betrag 2026 p a m tage vorher = .cent c) : c ≤ 28840 := by
  unfold betrag at h
  simp only at h
  split at h
  · cases h
  unfold Krankenanstalten.Kostenbeitrag.betrag at h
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
def musterPflicht : Pflicht := ⟨.oeffentlich, true, true, true, false, false⟩
def musterAusnahmen : Ausnahmen := ⟨false, false, false, false, false, .nein⟩

example : betrag 2026 musterPflicht musterAusnahmen false 40 0 = .cent 28840 := by decide
/-- Anwendung von `stmk_hoechstens_2026`. -/
example : (28840 : Nat) ≤ 28840 :=
  stmk_hoechstens_2026 musterPflicht musterAusnahmen false 40 0 28840 (by decide)
example : betrag 2026 { musterPflicht with behandlungskostenStattBeitrag := true } musterAusnahmen false 3 0
    = .cent 0 := by decide
example : betrag 2026 musterPflicht musterAusnahmen false 1 27 = .cent 1030 := by decide
example : betrag 2026 musterPflicht musterAusnahmen false 1 28 = .cent 0 := by decide
/-- 2027: 10,70 Euro je Tag, höchstens 28 Tage; für 2028 ist kein Betrag erfasst. -/
example : betrag 2027 musterPflicht musterAusnahmen false 40 0 = .cent 29960 ∧
    betrag 2028 musterPflicht musterAusnahmen false 3 0 = .keinBetragErfasst := by decide
example : betrag 2025 musterPflicht musterAusnahmen false 3 0 = .keinBetragErfasst := by decide
example : betrag 2026 musterPflicht musterAusnahmen true 3 0 = .cent 0 := by decide
/-- § 74 Abs 7 gilt erst seit 1. Jänner 2017: für 2016 sagt das Modell auch bei Minderjährigen nichts. -/
example : betrag 2016 musterPflicht musterAusnahmen true 3 0 = .keinBetragErfasst := by decide
example : betrag 2026 { musterPflicht with sozialversichert := false } musterAusnahmen false 3 0 = .cent 0 := by decide
example : betrag 2026 { musterPflicht with allgemeineKlasse := false } musterAusnahmen false 3 0 = .cent 0 := by decide
example : betrag 2026 { musterPflicht with ersaetzeSVTraeger := false } musterAusnahmen false 3 0 = .cent 0 := by
  decide
example : betrag 2026 { musterPflicht with ersaetzeSVTraeger := false, lkfFonds := true } musterAusnahmen
    false 3 0 = .cent 3090 := by decide
example : betrag 2026 musterPflicht { musterAusnahmen with schutzbeduerftig := .offen } false 3 0 = .offen := by
  decide
example : betrag 2026 musterPflicht { musterAusnahmen with rezeptgebuehrBefreit := true, schutzbeduerftig := .offen }
    false 3 0 = .cent 0 := by decide
example : betrag 2026 musterPflicht { musterAusnahmen with bundesrecht := true } false 3 0 = .cent 0 := by decide
example : betrag 2026 musterPflicht { musterAusnahmen with mutterschaft := true } false 3 0 = .cent 0 := by decide
example : betrag 2026 musterPflicht { musterAusnahmen with organspende := true } false 3 0 = .cent 0 := by decide
example : betrag 2026 musterPflicht { musterAusnahmen with einkommenBisRichtsatz := true } false 3 0 = .cent 0 := by
  decide
example : betrag 2026 { musterPflicht with art := .privatGemeinnuetzig } musterAusnahmen false 3 0 = .cent 3090 := by decide
example : betrag 2026 { musterPflicht with art := .privat } musterAusnahmen false 3 0 = .offen := by decide
example : betrag 2028 { musterPflicht with art := .privat } musterAusnahmen false 3 0 = .keinBetragErfasst := by decide
example : verpflegstage 10 11 true = some 1 := by decide
example : verpflegstage 10 11 false = some 2 := by decide
example : verpflegstage 10 10 true = some 1 := by decide
example : verpflegstage 10 10 false = none := by decide
example : verpflegstage 10 12 true = none := by decide
example : verpflegstage 10 9 false = none := by decide

end AustrianLawLean.StKAG.Kostenbeitrag
