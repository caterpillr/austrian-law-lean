import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Vorarlberger Campingplatzgesetz: Platzordnung, Pflichten des Inhabers, zusätzliche Auflagen, Einstellung, Überwachung (§§ 8, 10, 11, 13, 17, 18 Campingplatzgesetz)

Fassung: RIS, Landesrecht Vorarlberg, Fassung vom 28. Dezember 2026, CC BY 4.0. Campingplatzgesetz (Gesetzesnummer `20000745`): § 8 (`LVB40045789`), § 10 (`LVB40045791`), § 11 (`LVB40045792`), alle ab 11. Juli 2026, § 13 (`LVB40009529`, ab 1. Jänner 2014), § 1 (`LVB40045786`, ab 11. Juli 2026), § 17 (`LVB40009532`, ab 1. Jänner 2014), § 18 (`LVB40009521`, ab 11. September 1981).

Zitate:
* **§ 8 Abs 4 Campingplatzgesetz:** „Die Platzordnung ist an gut sichtbaren Stellen des Campingplatzes jedenfalls in Deutsch und Englisch anzubringen.“
* **§ 8 Abs 3 Campingplatzgesetz:** „Er hat sich die sofortige Auflösung des privatrechtlichen Vertrages über den Aufenthalt auf dem Campingplatz für den Fall der Missachtung dieser Bestimmungen vorzubehalten.“
* **§ 11 Campingplatzgesetz:** „Soweit die Auflagen nicht zur Vermeidung einer Gefährdung des Lebens oder der Gesundheit notwendig sind, müssen sie für den Inhaber wirtschaftlich zumutbar sein.“
* **§ 1 Abs 4 Campingplatzgesetz:** „Die Bestimmungen des § 2 Abs. 2 lit. c und § 11 gelten nicht für Campingplätze, die den gewerberechtlichen Vorschriften unterliegen.“
* **§ 18 Campingplatzgesetz:** „wenn dies zur Abwehr unmittelbar drohender Gefahren für das Leben oder die Gesundheit von Menschen erforderlich ist.“
* **§ 13 Abs 4 Campingplatzgesetz:** „Die Bestimmungen der Abs. 2 und 3 gelten sinngemäß für den Fall, dass der Betrieb des Campingplatzes nur vorübergehend ruht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Gelesen sind die §§ 20 bis 25 (Übergang und Inkrafttreten). §§ 8, 10 und 11 werden in der Fassung seit 11. Juli 2026 gerechnet, §§ 13, 17 und 18 seit 1. Jänner 2014 (ältere Fassungen nicht modelliert). Jede Funktion nimmt einen Stichtag und gibt davor `none`.

## Rechtsprechung

Abfrage im RIS am 28. Dezember 2026. Wie in `VbgCampG.Errichtung`; zu den §§ 8, 10, 11, 13, 17 und 18 keine gelesene Entscheidung.

## Befunde

* **Unzumutbare Auflagen sind nur zulässig, wenn sie Leben oder Gesundheit schützen (`unzumutbare_auflage`);** gewerberechtliche Plätze trifft § 11 nicht (§ 1 Abs 4).
* **Das Verzeichnis der Dauerstandplätze muss auf Verlangen vorgewiesen, nicht vorab gemeldet werden (`verzeichnis_auf_verlangen`).**
* **Ruht der Betrieb nur vorübergehend, gelten die Zustandspflichten ebenso (`ruhen_wie_einstellung`); ob dann auch zu melden ist, ist offen (Lesart).**

## Nicht modelliert

* § 8 Abs 3 (Vorbehalt der sofortigen Vertragsauflösung): eine Vertragsklausel, eine Folge; § 8 Abs 2 nennt seine vier Gegenstände nur „insbesondere“.
* § 10 Abs 2 (Betriebsbereitschaft, Sauberkeit, Beachtung) und Abs 3 (Verständigung schon bei Verdacht einer ansteckenden Krankheit).
* § 9 und § 12 stehen in `VbgCampG.Verfahren`; § 13 Abs 3 ist die Anordnung nach Abs 2 („erforderlichenfalls“); der Kostenersatz nach § 18 zweiter Satz; die Auskunftspflicht nach § 17.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 8, 10, 11, 13, 17, 18 Campingplatzgesetz Vorarlberg | `unzumutbare_auflage`, `verzeichnis_auf_verlangen`, `ruhen_wie_einstellung`, `platzordnung_ohne_vorschriften`, `zwang_nur_bei_gefahr`

namespace AustrianLawLean.VbgCampG.Betrieb

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- LGBl.Nr. 34/2026: seit 11. Juli 2026. -/
def seit2026 : Datum := ⟨2026, 7, 11⟩

/-! ## Platzordnung und Verzeichnis (§ 8) -/

/-- Die Platzordnung und ihre Veröffentlichung. -/
structure Ordnung where
  vorschriftenZusammengefasst : Bool
  einrichtungen : Bool
  laerm : Bool
  verkehrsflaechen : Bool
  aufenthaltsdauer : Bool
  deutschUndEnglischSichtbar : Bool

/-- § 8 Abs 1, 2 und 4: Genügt die Platzordnung? Sie fasst die melde-, abgaben-, jugendschutz-, sicherheits- und feuerpolizeilichen Vorschriften zusammen (Abs 1), regelt Einrichtungen, Lärm, Verkehrsflächen und Aufenthaltsdauer (Abs 2 Satz 2, „Insbesondere“) und hängt in Deutsch und Englisch aus (Abs 4). Fehlt eines davon: `nein`. Abs 2 Satz 1 verlangt darüber hinaus alle Benützungsbedingungen, die für einen sicheren und geordneten Betrieb erforderlich sind; ob alle drinstehen, ist die Wertung `erforderlicheBedingungen`. `none` vor dem 11. Juli 2026. -/
def ordnungGenuegt (stichtag : Datum) (o : Ordnung) (erforderlicheBedingungen : Wertung) : Option Wertung :=
  if Datum.lt stichtag seit2026 then none
  else some (if o.vorschriftenZusammengefasst && o.einrichtungen && o.laerm && o.verkehrsflaechen && o.aufenthaltsdauer && o.deutschUndEnglischSichtbar
    then erforderlicheBedingungen else .nein)

theorem platzordnung_ohne_vorschriften :
    ordnungGenuegt ⟨2026, 9, 1⟩ ⟨false, true, true, true, true, true⟩ .ja = some .nein ∧
      ordnungGenuegt ⟨2026, 9, 1⟩ ⟨true, false, true, true, true, true⟩ .ja = some .nein ∧
      ordnungGenuegt ⟨2026, 9, 1⟩ ⟨true, true, false, true, true, true⟩ .ja = some .nein ∧
      ordnungGenuegt ⟨2026, 9, 1⟩ ⟨true, true, true, false, true, true⟩ .ja = some .nein ∧
      ordnungGenuegt ⟨2026, 9, 1⟩ ⟨true, true, true, true, false, true⟩ .ja = some .nein ∧
      ordnungGenuegt ⟨2026, 9, 1⟩ ⟨true, true, true, true, true, false⟩ .ja = some .nein ∧
      ordnungGenuegt ⟨2026, 9, 1⟩ ⟨true, true, true, true, true, true⟩ .ja = some .ja ∧
      ordnungGenuegt ⟨2026, 9, 1⟩ ⟨true, true, true, true, true, true⟩ .offen = some .offen ∧
      ordnungGenuegt ⟨2026, 9, 1⟩ ⟨true, true, true, true, true, true⟩ .nein = some .nein ∧
      ordnungGenuegt ⟨2026, 7, 11⟩ ⟨true, true, true, true, true, true⟩ .ja = some .ja ∧
      ordnungGenuegt ⟨2026, 7, 10⟩ ⟨true, true, true, true, true, true⟩ .ja = none := by
  decide

/-- § 8 Abs 5: Das Verzeichnis über Anzahl und Lage der Dauerstandplätze ist zu führen und auf Verlangen vorzuweisen. Erfüllt, wenn es geführt wird und, sofern verlangt, vorgewiesen wird. `none` vor dem 11. Juli 2026. -/
def verzeichnisPflichtErfuellt (stichtag : Datum) (gefuehrt verlangt vorgewiesen : Bool) : Option Bool :=
  if Datum.lt stichtag seit2026 then none
  else some (gefuehrt && (!verlangt || vorgewiesen))

theorem verzeichnis_auf_verlangen :
    verzeichnisPflichtErfuellt ⟨2026, 9, 1⟩ true false false = some true ∧ verzeichnisPflichtErfuellt ⟨2026, 9, 1⟩ true true false = some false ∧
      verzeichnisPflichtErfuellt ⟨2026, 9, 1⟩ true true true = some true ∧ verzeichnisPflichtErfuellt ⟨2026, 9, 1⟩ false false false = some false ∧
      verzeichnisPflichtErfuellt ⟨2026, 7, 10⟩ true false false = none := by
  decide

/-! ## Pflichten des Inhabers (§ 10) -/

/-- § 10 Abs 1: Der Inhaber ist selbst erreichbar oder ein zuverlässiger Platzwart ist es; die Zuverlässigkeit (§ 7 Abs 1) ist die Eingabe `platzwartZuverlaessig`. `none` vor dem 11. Juli 2026. -/
def erreichbarkeitGenuegt (stichtag : Datum) (inhaberErreichbar platzwartErreichbar : Bool) (platzwartZuverlaessig : Wertung) : Option Wertung :=
  if Datum.lt stichtag seit2026 then none
  else some (if inhaberErreichbar then .ja else if platzwartErreichbar then platzwartZuverlaessig else .nein)

theorem platzwart_muss_zuverlaessig_sein :
    erreichbarkeitGenuegt ⟨2026, 9, 1⟩ false true .nein = some .nein ∧ erreichbarkeitGenuegt ⟨2026, 9, 1⟩ false true .ja = some .ja ∧
      erreichbarkeitGenuegt ⟨2026, 9, 1⟩ true false .nein = some .ja ∧ erreichbarkeitGenuegt ⟨2026, 9, 1⟩ false false .ja = some .nein ∧
      erreichbarkeitGenuegt ⟨2026, 7, 10⟩ true true .ja = none := by
  decide

/-! ## Zusätzliche Auflagen (§ 11) -/

/-- § 11 in Verbindung mit § 1 Abs 4: Ist eine zusätzliche Auflage festzusetzen? Für Plätze, die den gewerberechtlichen Vorschriften unterliegen (`gewerblich`), gilt § 11 nicht. Sonst nur, wenn die Interessen der Nachbarn trotz Einhaltung der Bewilligungen nicht hinreichend geschützt sind; ist die Auflage zur Vermeidung einer Gefahr für Leben oder Gesundheit nicht nötig, muss sie wirtschaftlich zumutbar sein. `none` vor dem 11. Juli 2026. -/
def auflageFestzusetzen (stichtag : Datum) (gewerblich : Bool) (schutzUnzureichend gefahrNoetig zumutbar : Wertung) : Option Wertung :=
  if Datum.lt stichtag seit2026 then none
  else some (if gewerblich then .nein else Wertung.und schutzUnzureichend (Wertung.oder gefahrNoetig zumutbar))

/-- **Satz:** Eine unzumutbare Auflage, die nicht Leben oder Gesundheit schützt, ist nicht festzusetzen; eine zum Schutz von Leben oder Gesundheit nötige schon, außer bei einem gewerberechtlichen Platz. -/
theorem unzumutbare_auflage :
    auflageFestzusetzen ⟨2026, 9, 1⟩ false .ja .nein .nein = some .nein ∧ auflageFestzusetzen ⟨2026, 9, 1⟩ false .ja .ja .nein = some .ja ∧
      auflageFestzusetzen ⟨2026, 9, 1⟩ false .nein .ja .ja = some .nein ∧ auflageFestzusetzen ⟨2026, 9, 1⟩ false .ja .nein .ja = some .ja ∧
      auflageFestzusetzen ⟨2026, 9, 1⟩ false .ja .offen .nein = some .offen ∧ auflageFestzusetzen ⟨2026, 9, 1⟩ true .ja .ja .ja = some .nein ∧
      auflageFestzusetzen ⟨2026, 7, 10⟩ false .ja .ja .ja = none := by
  decide

/-! ## Einstellung und Ruhen (§ 13) -/

/-- Zustand des Betriebs. -/
inductive Betrieb where
  | laeuft
  | ruht
  | eingestellt
  deriving DecidableEq, Repr

/-- § 13 in der Fassung LGBl.Nr. 44/2013: seit 1. Jänner 2014. -/
def seit2014 : Datum := ⟨2014, 1, 1⟩

/-- § 13 Abs 1: Ist die Meldung an die Behörde fällig? Bei Einstellung ja. Für das bloße Ruhen ordnet § 13 Abs 4 nur die Abs 2 und 3 an; zur Meldung schweigt er, daher `offen`. `none` vor dem 1. Jänner 2014. -/
def meldePflicht (stichtag : Datum) (b : Betrieb) : Option Wertung :=
  if Datum.lt stichtag seit2014 then none
  else some (match b with | .eingestellt => .ja | .ruht => .offen | .laeuft => .nein)

/-- § 13 Abs 2 und 4: Ist die Liegenschaft in einen Zustand zu versetzen, der Gesundheit, Landschafts- und Ortsbild nicht beeinträchtigt? Bei Einstellung und, sinngemäß, beim vorübergehenden Ruhen. `none` vor dem 1. Jänner 2014. -/
def zustandHerzustellen (stichtag : Datum) (b : Betrieb) : Option Bool :=
  if Datum.lt stichtag seit2014 then none
  else some (match b with | .laeuft => false | _ => true)

theorem ruhen_wie_einstellung :
    let t : Datum := ⟨2026, 9, 1⟩
    zustandHerzustellen t .ruht = some true ∧ zustandHerzustellen t .eingestellt = some true ∧ zustandHerzustellen t .laeuft = some false ∧
      meldePflicht t .ruht = some .offen ∧ meldePflicht t .eingestellt = some .ja ∧ meldePflicht t .laeuft = some .nein ∧ meldePflicht ⟨2013, 12, 31⟩ .eingestellt = none ∧
      zustandHerzustellen ⟨2013, 12, 31⟩ .ruht = none := by
  decide

/-! ## Überwachung und Zwangsgewalt (§§ 17, 18) -/

/-- § 17: Ist Zutritt zu gewähren? Den Organen der Behörde (samt Zeugen und Sachverständigen) zur Prüfung der Einhaltung „jederzeit“; der Tageszeit nach ist nichts weiter verlangt, deshalb hat die Funktion keine Eingabe dafür. `none` vor dem 1. Jänner 2014. -/
def zutrittZuGewaehren (stichtag : Datum) (organOderZugezogen zurPruefung : Bool) : Option Bool :=
  if Datum.lt stichtag seit2014 then none
  else some (organOderZugezogen && zurPruefung)

/-- **Satz:** Der Anspruch auf Zutritt setzt beide Merkmale voraus. -/
theorem zutritt_zur_pruefung :
    zutrittZuGewaehren ⟨2026, 9, 1⟩ true true = some true ∧ zutrittZuGewaehren ⟨2026, 9, 1⟩ true false = some false ∧
      zutrittZuGewaehren ⟨2026, 9, 1⟩ false true = some false ∧ zutrittZuGewaehren ⟨2013, 12, 31⟩ true true = none := by
  decide

/-- § 18 (Zwangsbefugnisse ohne vorausgegangenes Verfahren; zur Vollstreckung von Bescheiden sagt er nichts): Unmittelbare Befehls- und Zwangsgewalt ohne vorausgegangenes Verfahren zur Herstellung des Zustands nach § 12 Abs 1 zweiter Satz, Abs 2 und § 14 ist nur zulässig, wenn sie zur Abwehr unmittelbar drohender Gefahren für Leben oder Gesundheit erforderlich ist. `none` vor dem 1. Jänner 2014 (früher nicht modelliert, obwohl der Paragraph seit 1981 gilt: die Bezugsbestimmungen sind älter nicht geprüft). -/
def zwangsgewaltZulaessig (stichtag : Datum) (zustandNachPar12Oder14 : Bool) (unmittelbareGefahr erforderlich : Wertung) : Option Wertung :=
  if Datum.lt stichtag seit2014 then none
  else some (if zustandNachPar12Oder14 then Wertung.und unmittelbareGefahr erforderlich else .nein)

theorem zwang_nur_bei_gefahr :
    zwangsgewaltZulaessig ⟨2026, 9, 1⟩ true .ja .ja = some .ja ∧ zwangsgewaltZulaessig ⟨2026, 9, 1⟩ true .nein .ja = some .nein ∧
      zwangsgewaltZulaessig ⟨2026, 9, 1⟩ false .ja .ja = some .nein ∧ zwangsgewaltZulaessig ⟨2026, 9, 1⟩ true .offen .ja = some .offen := by
  decide

end AustrianLawLean.VbgCampG.Betrieb
