import AustrianLawLean.FSG.Probezeit4
import AustrianLawLean.Grundlagen.MaterielleFrist
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.FSG.Stichtag

/-!
# Heeresführerschein (§ 22 FSG)

Wer beim Bundesheer oder in der Heeresverwaltung einen Heeresführerschein erworben hat, kann ein Jahr nach dem Ausscheiden den zivilen Führerschein beantragen.

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0: § 22 (`NOR40277347`) FSG, Gesetzesnummer `10012723`. § 1 Abs 1a Z 6 lässt für Heeresfahrzeuge §§ 22, 37 und 38 gelten (`FSG/Geltung1`). Die Regeln werden ab dem
1. Oktober 2015 gerechnet: Die Fassung dieses Tages (`NOR40172248`) unterscheidet sich von der geltenden nur in den Bezeichnungen der Ministerien. Die Regel über das Erlöschen (Abs 7a) nimmt keinen Tag und gilt für den
heutigen Text.

§ 22 Abs 7 FSG: „Der Besitzer einer Heereslenkberechtigung kann bis zum Ablauf eines Jahres nach seinem Ausscheiden aus dem Präsenzstand des Bundesheeres oder aus der Heeresverwaltung beantragen, eine Lenkberechtigung
gemäß diesem Bundesgesetz erteilt zu bekommen. Diese Lenkberechtigung gilt als Ersterteilung und unterliegt den Bestimmungen des § 4 über den Probeführerschein sowie den Bestimmungen der §§ 4a bis 4c über die zweite
Ausbildungsphase.“

## Rechtsprechung

Abgefragt am 27. 12. 2026: VwGH zur Norm „FSG 1997 §22“ (7 Rechtssätze, vier zu einer Disziplinarsache, zwei zu § 22 Abs 3, einer zu Abs 7 und der Führerschein-Richtlinie; nur die Trefferliste gesehen) und OGH „FSG §22“.

## Annahmen

* Die Frist von einem Jahr ist eine Handlungsfrist; ob ein freier Tag sie verlängert, ist offen (bis zu vier Tage danach).

## Nicht modelliert

* @nicht-modelliert 10012723/p22/abs1/satz1: Ermächtigung des Heerespersonalamts.
* @nicht-modelliert 10012723/p22/abs1/satz2: Gebührenfreiheit.
* @nicht-modelliert 10012723/p22/abs3/satz1: Prüfung durch das Heerespersonalamt.
* @nicht-modelliert 10012723/p22/abs3/satz2: Beschränkungen und Auflagen.
* @nicht-modelliert 10012723/p22/abs3/satz3: abweichende Regelungen.
* @nicht-modelliert 10012723/p22/abs3/satz4: Zahlencodes.
* @nicht-modelliert 10012723/p22/abs3/satz5: zusätzliche Codes.
* @nicht-modelliert 10012723/p22/abs4: Entziehungsverfahren.
* @nicht-modelliert 10012723/p22/abs5/satz1: Anwendung von § 39 (`FSG/VorlaeufigeAbnahme39`) und §§ 16 bis 17 auf Heeresführerscheine.
* @nicht-modelliert 10012723/p22/abs5/satz2: besonders geschulte Organe.
* @nicht-modelliert 10012723/p22/abs6: Verständigung des Heerespersonalamts.
* @nicht-modelliert 10012723/p22/abs8/satz1: Verordnungsermächtigung.
* @nicht-modelliert 10012723/p22/abs8/z1: Ausbildungsvorschriften.
* @nicht-modelliert 10012723/p22/abs8/z2: Prüfungsvorschriften.
* @nicht-modelliert 10012723/p22/abs8/z3: Fahrzeuge.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 22 FSG (Heeresführerschein: Zivilfahrten, D ab 20, ein Jahr nach dem Ausscheiden, Erlöschen) | `fsg_heer_faelle`, `fsg_heer_frist`, `fsg_heer_erloeschen`

set_option autoImplicit false

namespace AustrianLawLean.FSG.Heer22

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 22 Abs 2: Darf mit dem Heeresführerschein ein anderes als ein Heeresfahrzeug gelenkt werden? Nur, wenn es im Einzelfall erforderlich ist, die Bescheinigung mitgeführt wird und die Klasse passt.

* @key 10012723/p22/abs2 -/
def anderesFahrzeug (erforderlichImEinzelfall : Wertung) (bescheinigungMit klasseDeckt : Bool) : Wertung :=
  und erforderlichImEinzelfall (ofBool (bescheinigungMit && klasseDeckt))

/-- § 22 Abs 3 Satz 6: Ist das Alter für die Heereslenkberechtigung D erreicht (20. Lebensjahr vollendet)? Vor dem 1. Oktober 2015 `offen`.

* @key 10012723/p22/abs3/satz6 -/
def heerKlasseDAlter (geburt tag : Datum) : Wertung := FSG.Stichtag.seit ⟨2015, 10, 1⟩ tag (ofBool (Datum.vollendetAmAnfang geburt tag 20))

/-- § 22 Abs 7 Satz 1: Ist der Antrag auf den zivilen Führerschein noch rechtzeitig? Bis ein Jahr nach dem Ausscheiden; in den vier Tagen danach offen (freie Tage).

* @key 10012723/p22/abs7/satz1 -/
def antragRechtzeitig (ausscheiden antrag : Datum) : Wertung :=
  FSG.Stichtag.seit ⟨2015, 10, 1⟩ antrag
    (Grundlagen.MaterielleFrist.inFristVerschiebungOffen Grundlagen.Fristende.argKalender (ausscheiden.plusJahre 1) antrag)

/-- § 22 Abs 7 Satz 2: Die neue Lenkberechtigung gilt als Ersterteilung; die Probezeit läuft ab ihr (`FSG/Probezeit4`), auch wenn schon der Heeresführerschein bestand. Die zweite Ausbildungsphase (§§ 4a bis 4c) gehört dazu,
    rechnet aber nicht hier. Vor dem 1. Oktober 2015 (Erteilung) `offen`.

* @key 10012723/p22/abs7/satz2 -/
def probezeitNachUmschreibung (erteilung tag : Datum) : Wertung := FSG.Stichtag.seit ⟨2015, 10, 1⟩ erteilung (ofBool ((Probezeit4.probezeit erteilung).enthaelt tag))

/-- § 22 Abs 7a: Ist die Heereslenkberechtigung erloschen? Nach einer Entziehung über 18 Monate, durch Zeitablauf oder durch Tod.

* @key 10012723/p22/abs7a/satz1
* @key 10012723/p22/abs7a/z1
* @key 10012723/p22/abs7a/z2
* @key 10012723/p22/abs7a/z3 -/
def erloschen (entziehungMonate : Nat) (entziehungAbgelaufen zeitablauf tod : Bool) : Bool :=
  (decide (18 < entziehungMonate) && entziehungAbgelaufen) || zeitablauf || tod

/-- Zivilfahrt nur mit allen drei Bedingungen; D ab 20. -/
theorem fsg_heer_faelle :
    anderesFahrzeug .ja true true = .ja ∧ anderesFahrzeug .nein true true = .nein ∧ anderesFahrzeug .ja false true = .nein ∧ anderesFahrzeug .ja true false = .nein ∧
    anderesFahrzeug .offen true true = .offen ∧ heerKlasseDAlter ⟨2006, 3, 1⟩ ⟨2026, 3, 1⟩ = .ja ∧ heerKlasseDAlter ⟨2006, 3, 2⟩ ⟨2026, 3, 1⟩ = .nein ∧
    heerKlasseDAlter ⟨1990, 1, 1⟩ ⟨2015, 10, 1⟩ = .ja ∧ heerKlasseDAlter ⟨1990, 1, 1⟩ ⟨2015, 9, 30⟩ = .offen := by
  decide

/-- Ein Jahr nach dem Ausscheiden noch rechtzeitig; vier Tage offen; danach zu spät. Die Probezeit läuft drei Jahre ab der neuen Erteilung. -/
theorem fsg_heer_frist :
    antragRechtzeitig ⟨2026, 3, 2⟩ ⟨2027, 3, 2⟩ = .ja ∧ antragRechtzeitig ⟨2026, 3, 2⟩ ⟨2027, 3, 20⟩ = .nein ∧ antragRechtzeitig ⟨2015, 3, 1⟩ ⟨2015, 9, 30⟩ = .offen ∧
    probezeitNachUmschreibung ⟨2026, 3, 1⟩ ⟨2029, 3, 1⟩ = .ja ∧ probezeitNachUmschreibung ⟨2026, 3, 1⟩ ⟨2029, 3, 2⟩ = .nein ∧
    probezeitNachUmschreibung ⟨2015, 10, 1⟩ ⟨2016, 1, 1⟩ = .ja ∧ probezeitNachUmschreibung ⟨2015, 9, 30⟩ ⟨2016, 1, 1⟩ = .offen := by
  decide +kernel

/-- Entziehung: genau 18 Monate löschen nicht; mehr erst nach ihrem Ablauf; Zeitablauf und Tod immer. -/
theorem fsg_heer_erloeschen :
    erloschen 18 true false false = false ∧ erloschen 19 true false false = true ∧ erloschen 19 false false false = false ∧ erloschen 0 false true false = true ∧
    erloschen 0 false false true = true := by
  decide

/-- Ab dem 1. Oktober 2015 wird gerechnet. -/
theorem fsg_heer_stichtag : antragRechtzeitig ⟨2015, 3, 1⟩ ⟨2015, 10, 1⟩ = .ja := by
  decide +kernel

end AustrianLawLean.FSG.Heer22
