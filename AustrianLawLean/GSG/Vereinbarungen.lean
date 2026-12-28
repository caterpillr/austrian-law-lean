import AustrianLawLean.GSG.Gewebebank

/-!
# Gewebebank: Vereinbarungen, Übertragung und Einfuhr ohne Vertrag (§ 11 GSG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 28. Dezember 2026, CC BY 4.0, Gewebesicherheitsgesetz (GSG), Gesetzesnummer `20005698`:
§ 11 (`NOR40188218`).

Zitat (RIS, geltende Fassung):
* **§ 11 Abs 3 GSG:** Eine Übertragung vorbehaltener Tätigkeiten „ist nur zulässig, wenn der Betrieb über eine Bewilligung gemäß
  § 22 oder eine entsprechende Bewilligung einer zuständigen Behörde einer anderen Vertragspartei des Abkommens über den
  Europäischen Wirtschaftsraum verfügt“, oder wenn er, außerhalb des Europäischen Wirtschaftsraumes gelegen, die vorgeschriebenen
  Standards einhalten kann.
* **§ 11 Abs 3a GSG:** „Die Verteilung von Zellen oder Gewebe kann auch einem Betrieb übertragen werden, der über keine
  Bewilligung nach § 22 verfügt.“
* **§ 11 Abs 7 GSG:** Die Pflicht zur Vereinbarung mit Drittstaatslieferanten „gilt nicht bei einmaligen Einfuhren und im
  Zusammenhang mit Einfuhren von hämatopoetischen Stammzellen für die Behandlung lebensbedrohlicher Erkrankungen.“
* **§ 11 Abs 8 GSG:** Inspektionsrecht „während der Laufzeit der schriftlichen Vereinbarung und für die Dauer von zwei Jahren nach
  ihrer Beendigung“.

## Rechtsprechung

Suchweg: siehe `GSG/Aufsicht.lean`.

## Befunde

* Bei einem Betrieb im Europäischen Wirtschaftsraum ohne Bewilligung steht § 11 Abs 3 der Übertragung vorbehaltener Tätigkeiten
  entgegen; bei einem Betrieb außerhalb schon dann nicht, wenn er die Standards einhalten kann (`drittstaat_milder`). Die Bedingung
  ist nur notwendig, deshalb ergibt sich daraus nie ein Ja. Für die Verteilung braucht es keine Bewilligung.
* Ohne Vereinbarung mit dem Drittstaatslieferanten ist eine Einfuhr in drei Fällen zulässig: einmalige Einfuhr, hämatopoetische
  Stammzellen bei lebensbedrohlicher Erkrankung und Notfall (Abs 9); im Notfall nur, wenn er dringend ist (`ohne_vertrag_drei_wege`).

## Geltungsbeginn

Frühere Fassungen, gelesen am 28. Dezember 2026: § 11 bis 15. Juli 2009 (`NOR40096678`, ohne Abs 3a), bis 6. Dezember 2016
(`NOR40107321`) und bis 28. April 2017 (`NOR40188206`, mit Abs 9, Abs 7 und 8 noch nicht in Kraft). Abs 3 und 5 lauten in diesen
Fassungen wie heute. § 11 Abs 7 und 8 gelten nach § 37a Abs 1 seit 29. April 2017 (BGBl. I Nr. 105/2016). Die Funktionen dazu und
zu Abs 9 (er weicht von Abs 7 ab) geben davor `none`. Das übrige GSG gilt seit 20. März 2008.

## Nicht modelliert

* § 11 Abs 1 und 2 (Inhalt der Vereinbarungen), Abs 4 (Liste der Vereinbarungen), Abs 5 (Inhalt; Weitergabe nur mit schriftlicher Genehmigung), Abs 6 (Inhalt, Vorlage auf
  Verlangen), § 11 Abs 8 (Anforderungen des Anhangs E).
* Ob der Drittstaatsbetrieb die Standards einhalten kann und ob ein Notfall vorliegt: Wertungen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 11 GSG: Übertragung vorbehaltener Tätigkeiten, Einfuhr ohne Vereinbarung, Inspektionsrecht nach Vertragsende | `drittstaat_milder`, `ohne_vertrag_drei_wege`

namespace AustrianLawLean.GSG.Vereinbarungen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GSG.Einrichtung (inkrafttreten einfuhrRegelAb)
open AustrianLawLean.GSG.Gewebebank (abs3aAb)

/-- Der Betrieb, dem etwas übertragen werden soll. -/
inductive Auftragnehmer where
  /-- Mit Bewilligung nach § 22. -/
  | bewilligtInland
  /-- Mit entsprechender Bewilligung einer anderen EWR-Vertragspartei. -/
  | bewilligtEwr
  /-- Im EWR, ohne Bewilligung. -/
  | unbewilligtEwr
  /-- Außerhalb des EWR; `haeltStandards` ist die Wertung, ob er die Standards einhalten kann. -/
  | drittstaat (haeltStandards : Wertung)
  deriving DecidableEq, Repr

/-- § 11 Abs 3 und 3a: was diese beiden Absätze zur Übertragung einer vorbehaltenen Tätigkeit sagen. `nurVerteilung` ist die Verteilung von Zellen oder
Geweben, für die Abs 3a seit 16. Juli 2009 die Bewilligung nicht verlangt (für den Betrieb gilt dann § 15 Abs 2 sinngemäß); davor
gilt für sie die Regel des Abs 3. `none` vor dem 20. März 2008. Abs 3 ist eine nur notwendige Bedingung („ist nur zulässig,
wenn“): Ein Verstoß gibt `nein`, sonst bleibt es `offen`, denn die übrigen Voraussetzungen (etwa Abs 2 und 5) sind nicht geprüft.
`ja` gibt es nur für die Verteilung nach der Erlaubnis des Abs 3a. -/
def uebertragungGedeckt (stichtag : Datum) (a : Auftragnehmer) (nurVerteilung : Bool) : Option Wertung :=
  if Datum.lt stichtag inkrafttreten then none
  else some (
    if nurVerteilung && Datum.le abs3aAb stichtag then .ja
    else match a with
      | .bewilligtInland => .offen
      | .bewilligtEwr => .offen
      | .unbewilligtEwr => .nein
      | .drittstaat h => if h = .nein then .nein else .offen)

/-- Die Lage bei einer Einfuhr ohne Vereinbarung mit dem Drittstaatslieferanten. -/
structure Einfuhr where
  /-- Einmalige Einfuhr. -/
  einmalig : Bool
  /-- Hämatopoetische Stammzellen zur Behandlung lebensbedrohlicher Erkrankungen. -/
  blutstammzellenLebensbedrohlich : Bool
  /-- Unvorhergesehen nach dem Stand der medizinischen Wissenschaft dringend zur Lebensrettung oder gegen eine schwere
  Gesundheitsgefahr eines Empfängers erforderlich (Abs 9). -/
  notfall : Wertung := .offen
  deriving DecidableEq, Repr

/-- § 11 Abs 7 und 9: ob die Einfuhr ohne schriftliche Vereinbarung an dieser Regel nicht scheitert. Das entbindet nicht von
§ 12 (Bewilligung, Unterlagen, gleichwertige Standards). `none` vor dem 29. April 2017. -/
def ohneVereinbarungZulaessig (stichtag : Datum) (e : Einfuhr) : Option Wertung :=
  if Datum.lt stichtag einfuhrRegelAb then none
  else some (if e.einmalig || e.blutstammzellenLebensbedrohlich then .ja else e.notfall)

/-- § 11 Abs 9 Satz 2: im Notfall sind die Gründe zu dokumentieren und auf die Gleichwertigkeit zu achten. Pflicht nur, wenn die
Einfuhr allein auf den Notfall gestützt wird und dieser feststeht. -/
def notfallDokumentationFeststehend (e : Einfuhr) : Bool :=
  !e.einmalig && !e.blutstammzellenLebensbedrohlich && e.notfall == .ja

/-- § 11 Abs 8 Satz 3: Ende des Inspektionsrechts, das in der Vereinbarung festzuschreiben ist: zwei Jahre nach Vertragsende. Ob
ein Ende an einem freien Tag verschoben wird, sagt der Text nicht; hier läuft ein bloßer Zeitraum ab (Lesart). `none` für eine
Vereinbarung, die vor dem 29. April 2017 endete. -/
def inspektionsrechtBesteht (ende : Option Datum) (stichtag : Datum) : Option Bool :=
  if Datum.lt stichtag einfuhrRegelAb then none
  else match ende with
    | none => some true
    | some e => if Datum.lt e einfuhrRegelAb then none else some (Datum.le stichtag (e.plusJahre 2))

/-! ## Sätze -/

/-- Im EWR steht Abs 3 ohne Bewilligung entgegen, außerhalb steht er bei der Fähigkeit zur Einhaltung nicht entgegen; die
Verteilung braucht keine Bewilligung. -/
theorem drittstaat_milder :
    uebertragungGedeckt ⟨2026, 1, 1⟩ .unbewilligtEwr false = some .nein ∧
    uebertragungGedeckt ⟨2026, 1, 1⟩ (.drittstaat .ja) false = some .offen ∧
    uebertragungGedeckt ⟨2026, 1, 1⟩ (.drittstaat .nein) false = some .nein ∧
    uebertragungGedeckt ⟨2026, 1, 1⟩ (.drittstaat .offen) false = some .offen ∧
    uebertragungGedeckt ⟨2026, 1, 1⟩ .bewilligtEwr false = some .offen ∧
    uebertragungGedeckt ⟨2026, 1, 1⟩ .bewilligtInland false = some .offen ∧
    uebertragungGedeckt ⟨2026, 1, 1⟩ .unbewilligtEwr true = some .ja ∧
    uebertragungGedeckt ⟨2009, 7, 15⟩ .unbewilligtEwr true = some .nein ∧
    uebertragungGedeckt ⟨2009, 7, 16⟩ .unbewilligtEwr true = some .ja ∧
    uebertragungGedeckt ⟨2008, 3, 19⟩ .bewilligtInland false = none ∧
    uebertragungGedeckt ⟨2008, 3, 20⟩ .unbewilligtEwr false = some .nein := by decide

/-- Drei Wege ohne Vereinbarung; ohne einen von ihnen ist die Einfuhr gesperrt. -/
theorem ohne_vertrag_drei_wege :
    ohneVereinbarungZulaessig ⟨2026, 1, 1⟩ ⟨true, false, .nein⟩ = some .ja ∧
    ohneVereinbarungZulaessig ⟨2026, 1, 1⟩ ⟨false, true, .nein⟩ = some .ja ∧
    ohneVereinbarungZulaessig ⟨2026, 1, 1⟩ ⟨false, false, .ja⟩ = some .ja ∧
    ohneVereinbarungZulaessig ⟨2026, 1, 1⟩ ⟨false, false, .nein⟩ = some .nein ∧
    ohneVereinbarungZulaessig ⟨2026, 1, 1⟩ ⟨false, false, .offen⟩ = some .offen ∧
    ohneVereinbarungZulaessig ⟨2017, 4, 28⟩ ⟨true, false, .nein⟩ = none := by decide

/-- Zu dokumentieren ist nur, wo die Einfuhr allein auf dem Notfall ruht. -/
theorem notfall_doku :
    notfallDokumentationFeststehend ⟨false, false, .ja⟩ = true ∧ notfallDokumentationFeststehend ⟨true, false, .ja⟩ = false ∧
    notfallDokumentationFeststehend ⟨false, true, .ja⟩ = false ∧ notfallDokumentationFeststehend ⟨false, false, .nein⟩ = false := by decide

/-- Zwei Jahre nach dem Ende: am Jahrestag besteht das Recht noch, am Tag danach nicht. -/
theorem inspektionsrecht_grenze :
    inspektionsrechtBesteht (some ⟨2020, 6, 30⟩) ⟨2022, 6, 30⟩ = some true ∧
    inspektionsrechtBesteht (some ⟨2020, 6, 30⟩) ⟨2022, 7, 1⟩ = some false ∧
    inspektionsrechtBesteht none ⟨2060, 1, 1⟩ = some true ∧
    inspektionsrechtBesteht (some ⟨2017, 4, 28⟩) ⟨2018, 1, 1⟩ = none := by decide

end AustrianLawLean.GSG.Vereinbarungen
