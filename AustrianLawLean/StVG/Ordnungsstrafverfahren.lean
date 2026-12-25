import AustrianLawLean.StVG.Geltung
import AustrianLawLean.StVG.PflichtenGefangener
import AustrianLawLean.StVG.Vollzugsbehoerden

/-!
# Verfahren bei Ordnungswidrigkeiten (§§ 116 und 116a StVG)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, StVG (Gesetzesnummer `10002135`): § 116 (`NOR40281229`, seit 1. November 2026), § 116a (`NOR40106140`, seit 18. Juni 2009). Früherer gelesener Stand des § 116: `NOR40203106` (25. Mai 2018 bis 31. Oktober 2026).

Zitate:
* **§ 116 StVG:**
  * § 116 Abs 1 Satz 1: „Über die Verhängung von Ordnungsstrafen hat unbeschadet der Bestimmung des § 108 die Vollzugsbehörde erster Instanz zu entscheiden.“
  * § 116 Abs 1 Satz 2: „Richtet sich die Ordnungswidrigkeit aber gegen die Person des Anstaltsleiters, so steht die Entscheidung dem Bundesministerium für Justiz zu.“
  * § 116 Abs 1 Satz 3: „Die Zuständigkeit bleibt auch erhalten, wenn der Strafgefangene während eines anhängigen Ordnungsstrafverfahrens in eine andere Anstalt überstellt wird.“
  * § 116 Abs 2: „Ist ein Strafgefangener einer mit einer Strafe zu ahndenden Ordnungswidrigkeit verdächtig und erscheint seine Absonderung von den übrigen Strafgefangenen zur Aufrechterhaltung der Sicherheit und Ordnung in der Anstalt oder zur Sicherung eines Beweismittels im Ordnungsstrafverfahren notwendig, so hat ihn der unmittelbar aufsichtführende Vollzugsbedienstete in einen Einzelraum oder, falls der Strafgefangene in Einzelhaft angehalten wird, in seinen Haftraum einzuweisen.“
  * § 116 Abs 3 Satz 1: „Wird ein Strafgefangener einer Ordnungswidrigkeit beschuldigt, wegen der eine Strafe zu verhängen wäre, so ist er zu dieser Anschuldigung zu hören.“
  * § 116 Abs 3 Satz 2: „Er hat auch das Recht weitere Erhebungen zu beantragen.“
  * § 116 Abs 3 Satz 3: „Soweit danach der Sachverhalt nicht genügend geklärt erscheint, sind weitere Erhebungen anzustellen.“
  * § 116 Abs 3 Satz 4: „Wäre nach dem Ergebnis dieser Erhebungen eine Strafe zu verhängen, so ist der Strafgefangene neuerlich zu hören.“
  * § 116 Abs 4 Satz 1: „Ein Straferkenntnis hat der Anstaltsleiter oder ein von ihm beauftragter Strafvollzugsbediensteter dem Strafgefangenen zu verkünden.“
  * § 116 Abs 4 Satz 2: „Richtet sich die Ordnungswidrigkeit gegen die Person des Anstaltsleiters, hat dessen Stellvertreter oder ein von diesem beauftragter Strafvollzugsbediensteter das Straferkenntnis zu verkünden.“
  * § 116 Abs 4 Satz 3: „Zugleich ist der Strafgefangene über die Möglichkeit einer Beschwerde (§ 120) zu belehren.“
  * § 116 Abs 4 Satz 4: „Auf sein Verlangen ist ihm eine schriftliche Ausfertigung des Erkenntnisses zuzustellen.“
  * § 116 Abs 4 Satz 5: „Der wesentliche Inhalt des Erkenntnisses ist in den Personalakten des Strafgefangenen ersichtlich zu machen.“
  * § 116 Abs 5: „Ist ein Strafgefangener der deutschen Sprache nicht hinreichend mächtig, so ist ihm im Ordnungsstrafverfahren die erforderliche Übersetzungshilfe zu leisten.“
  * § 116 Abs 6 Satz 1: „Soweit in diesem Bundesgesetz nichts anderes bestimmt wird, sind Strafen unverzüglich zu vollziehen.“
  * § 116 Abs 6 Satz 2: „Die Verfolgung von Ordnungswidrigkeiten und die Vollstreckung von verhängten Ordnungsstrafen ist während der Dauer eines Strafblocks und daran unmittelbar anschließender Zeiten einer Untersuchungshaft oder sonstiger behördlicher Anhaltungen nach § 173 Abs. 4 StPO zulässig.“
  * § 116 Abs 6 Satz 3: „Wurde die Vollstreckung einer Ordnungsstrafe nicht innerhalb von sechs Monaten nach Rechtskraft eingeleitet, ist die Ordnungsstrafe unter Bedachtnahme auf Abs. 7 neu festzusetzen.“
  * § 116 Abs 6 Satz 4: „Ist an einem Strafgefangenen die Strafe des Hausarrestes vollzogen worden, so darf eine solche Strafe an ihm erst wieder nach Verstreichen eines der Dauer des vollzogenen Hausarrestes entsprechenden Zeitraumes vollzogen werden.“
  * § 116 Abs 7 Satz 1: „Die erkennende Behörde (Abs. 1) kann die im § 109 Z 2 bis 5 angeführten Strafen ganz oder teilweise unbedingt oder unter Bestimmung einer Probezeit von einem bis zu sechs Monaten bedingt nachsehen, mildern oder mildernd umwandeln, wenn dies bei Berücksichtigung aller Umstände zweckmäßiger ist als der Vollzug oder weitere Vollzug der verhängten Strafe.“
  * § 116 Abs 7 Satz 2: „Die Probezeit endet spätestens mit der Entlassung aus der Strafhaft.“
  * § 116 Abs 7 Satz 3: „Wird der Strafgefangene innerhalb der Probezeit wegen einer weiteren Ordnungswidrigkeit schuldig erkannt, so ist die bedingte Nachsicht nach Anhörung des Strafgefangenen zu widerrufen und die Strafe zu vollziehen, sofern es nicht aus besonderen Gründen zweckmäßig erscheint, trotzdem von einem Widerruf abzusehen.“
  * § 116 Abs 7 Satz 4: „Wegen einer in der Probezeit begangenen Ordnungswidrigkeit kann der Widerruf auch noch binnen sechs Wochen nach Ablauf der Probezeit stattfinden.“
* **§ 116a StVG:**
  * § 116a Abs 1 Satz 1: „Eine gemäß § 108 Abs. 4 zu erlassende Ordnungsstrafverfügung muss enthalten:“
  * § 116a Abs 1 Z 1: „die Behörde, die die Ordnungsstrafverfügung erlässt;“
  * § 116a Abs 1 Z 2: „den Vor- und Familiennamen des Beschuldigten;“
  * § 116a Abs 1 Z 3: „die Tat, die als erwiesen angenommen ist, ferner die Zeit und den Ort ihrer Begehung;“
  * § 116a Abs 1 Z 4: „die hierdurch begangene Ordnungswidrigkeit;“
  * § 116a Abs 1 Z 5: „die verhängte Strafe und die angewendete Gesetzesbestimmung;“
  * § 116a Abs 1 Z 6: „die Belehrung über den Einspruch.“
  * § 116a Abs 2 Satz 1: „Die Bestimmung des § 116 Abs. 7 ist anzuwenden.“
  * § 116a Abs 2 Satz 2: „Im abgekürzten Verfahren fällt kein Verfahrenskostenbeitrag an.“
  * § 116a Abs 3 Satz 1: „Ordnungsstrafverfügungen sind nachweislich auszuhändigen.“
  * § 116a Abs 3 Satz 2: „Der Beschuldigte kann gegen die Ordnungsstrafverfügung Einspruch erheben.“
  * § 116a Abs 3 Satz 3: „§ 120 Abs. 2 gilt sinngemäß.“
  * § 116a Abs 3 Satz 4: „Wird ein Einspruch rechtzeitig erhoben, ist das Ordnungsstrafverfahren (§ 116) einzuleiten.“
  * § 116a Abs 4: „Wird ein Einspruch nicht oder nicht rechtzeitig erhoben, so ist die Ordnungsstrafverfügung zu vollziehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026: RIS Justiz unter den Normen § 116 StVG (4 Rechtssätze) und § 116a StVG (0 Treffer); VwGH zu § 116: 13 Treffer, alle Rechtssätze gelesen; VfGH: 0 Treffer.

* § 116 Abs 3, OLG Wien **RW0000946** (132Bs418/18t; Volltext geholt, nur der Rechtssatz ausgewertet): »Parteiengehör ist von Amts wegen, ausdrücklich, in förmlicher Weise, unter Einräumung einer angemessenen Frist und unter Beachtung des § 13a AVG einzuräumen. Die Verletzung des Parteiengehör kann durch die bloße Nichtgebrauchnahme vom Recht auf Akteneinsicht nicht heilen.« Das Modell verlangt die Anhörung als Pflicht, rechnet die Form nicht.
* § 116 Abs 4, VwGH **2007/06/0061** und **2008/06/0111** (nur die Rechtssätze gelesen): Nur die Verkündung durch das Organ des § 116 Abs 4 ist wirksam. Danach rechnet `verkuendungDurch`.
* § 116, OGH **RS0088438** (9Nds144/82; nur der Rechtssatz gelesen): § 116 Abs 1 letzter Satz schließt nur § 29a VStG im Ordnungsstrafverfahren aus; zum früheren Wortlaut.
* § 116 Abs 2, OGH **RS0088431** (12Os151/93; Volltext gelesen): »Hinsichtlich der Nichteinrechnung in die Strafzeit ist die Zeit einer als verwaltungsbehördliche Vorhaft (im Sinne des § 19 a VStG) angerechneten Absonderung einer tatsächlich im Hausarrest zugebrachten Zeit gleichzuachten.«

## Spannungen

**Formulierungsfragen ohne erkennbare Folge:**
* § 116 Abs 6 Satz 2 lässt Verfolgung und Vollstreckung während eines Strafblocks und anschließender Zeiten einer Untersuchungshaft oder behördlichen Anhaltung zu; er verweist auf § 173 Abs 4 StPO.
* § 116 Abs 6 Satz 3 ordnet bei Versäumung der sechs Monate die Neufestsetzung an, ohne zu sagen, was für vor dem 1. November 2026 rechtskräftige Strafen gilt; das Modell gibt dann ‚offen‘ aus.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* **Absonderung ohne Höchstdauer.** § 116 Abs 2 erlaubt die Absonderung eines Verdächtigen ohne eine Höchstdauer zu nennen.

## Befunde

* **Vor der Strafe zu hören, bei neuen Ergebnissen noch einmal (`stvgOrdnungsstrafverfahrenGehoer`):** Die Anhörung hängt an der Beschuldigung, nicht am Ausgang.
* **Fristen der Vollstreckung (`stvgSechsMonateUndSperrfrist`):** Ab 1. November 2026 ist eine nicht binnen sechs Monaten nach Rechtskraft eingeleitete Vollstreckung neu festzusetzen; nach Hausarrest gilt eine Sperre von der Dauer des verbüßten Arrests.
* **Bedingte Nachsicht (`stvgProbezeit`):** Probezeit ein bis sechs Monate, höchstens bis zur Entlassung; der Widerruf ist noch sechs Wochen nach ihrem Ablauf möglich.

**Annahmen:** Die Sechsmonatsfrist läuft mit Monatsrechnung ab der Rechtskraft und wird nicht auf den nächsten Werktag verschoben (Lesart, keine Verfahrensfrist einer Partei). Die Sperre nach Hausarrest läuft ab dem letzten vollzogenen Tag (Lesart). Die Einschätzung, ob eine Absonderung notwendig ist, die Verdachtslage und die Zweckmäßigkeit sind Wertungen.

## Nicht modelliert

* @nicht-modelliert p116/abs1/satz3: Die Zuständigkeit bleibt bei Überstellung während des Verfahrens; kein eigenes Merkmal.
* @nicht-modelliert p116/abs4/satz5: Vermerk im Personalakt.
* Der Beschwerdeweg (§ 120) steht im Beschwerde-Modul, ebenso die Einspruchsfrist nach § 116a Abs 3 Satz 3 (`Beschwerde.einspruchNachFrist`); `einspruchsFolge` nimmt die Rechtzeitigkeit entgegen.
* § 108 Abs 4 (Voraussetzungen der Ordnungsstrafverfügung) rechnet das Modul `StVG.Ordnungswidrigkeit`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 116 und 116a StVG (Ordnungsstrafverfahren, Vollstreckung, bedingte Nachsicht, Ordnungsstrafverfügung) | `stvgOrdnungsstrafverfahrenGehoer`, `stvgSechsMonateUndSperrfrist`, `stvgProbezeit`, `stvgOrdnungsstrafverfahrenStichtage`, `stvgOrdnungsstrafverfahrenGrenzfaelle`

namespace AustrianLawLean.StVG.Ordnungsstrafverfahren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StVG.PflichtenGefangener (Folge)
open AustrianLawLean.StVG.Geltung (fassungAb novelle2026)
open AustrianLawLean.StVG.Vollzugsbehoerden (Behoerde ersteInstanz obersteBehoerde)

def standP116 : Datum := ⟨2018, 5, 25⟩
def standP116a : Datum := ⟨2009, 6, 18⟩

/-! ## § 116 Abs 1, 2: Zuständigkeit und Absonderung -/

/-- § 116 Abs 1 Satz 1 und 2: Die erste Instanz entscheidet; gegen die Person des Anstaltsleiters das Justizministerium.
@key p116/abs1/satz1
@key p116/abs1/satz2 -/
def zustaendigeBehoerde (tag : Datum) (gegenDiePersonDesAnstaltsleiters : Bool) : Option Behoerde :=
  (fassungAb standP116 novelle2026 tag).map fun _ => if gegenDiePersonDesAnstaltsleiters then obersteBehoerde else ersteInstanz

/-- § 116 Abs 2: Wer einer zu ahndenden Ordnungswidrigkeit verdächtig ist, ist abzusondern, wenn es zur Sicherheit und Ordnung notwendig ist, seit 1. November 2026 auch zur Sicherung eines Beweismittels.
@key p116/abs2 -/
def abzusondern (tag : Datum) (verdachtEinerZuAhndenden sicherheitOderOrdnungNotwendig beweissicherungNotwendig : Wertung) : Option Folge :=
  (fassungAb standP116 novelle2026 tag).map fun f =>
    let grund := match f with
      | .neu => Wertung.oder sicherheitOderOrdnungNotwendig beweissicherungNotwendig
      | .alt => sicherheitOderOrdnungNotwendig
    match Wertung.und verdachtEinerZuAhndenden grund with
    | .ja => .besteht
    | .nein => .nichtGeregelt
    | .offen => .offen

/-- Wohin der Gefangene eingewiesen wird. -/
inductive Absonderungsraum where
  | einzelraum
  | eigenerHaftraum
  deriving DecidableEq, Repr

/-- § 116 Abs 2: In einen Einzelraum, bei Einzelhaft in den eigenen Haftraum.
@key p116/abs2 -/
def absonderungsraum (inEinzelhaft : Bool) : Absonderungsraum := if inEinzelhaft then .eigenerHaftraum else .einzelraum

/-! ## § 116 Abs 3: Gehör -/

/-- § 116 Abs 3 Satz 1: Wird er einer Ordnungswidrigkeit beschuldigt, wegen der eine Strafe zu verhängen wäre, ist er zu hören (Satz 2: und darf weitere Erhebungen beantragen).
@key p116/abs3/satz1
@key p116/abs3/satz2 -/
def anzuhoeren (tag : Datum) (beschuldigtStrafbarerOrdnungswidrigkeit : Wertung) : Option Folge :=
  (fassungAb standP116 novelle2026 tag).map fun _ => Folge.wenn beschuldigtStrafbarerOrdnungswidrigkeit

/-- § 116 Abs 3 Satz 3: Solange der Sachverhalt nicht genügend geklärt erscheint, ist weiter zu erheben.
@key p116/abs3/satz3 -/
def weitereErhebungen (tag : Datum) (sachverhaltGenuegendGeklaert : Wertung) : Option Folge :=
  (fassungAb standP116 novelle2026 tag).map fun _ => Folge.wenn (Wertung.nicht sachverhaltGenuegendGeklaert)

/-- § 116 Abs 3 Satz 4: Wäre nach den Erhebungen eine Strafe zu verhängen, ist er nochmals zu hören.
@key p116/abs3/satz4 -/
def neuerlichAnzuhoeren (tag : Datum) (nachErhebungenStrafeZuVerhaengen : Wertung) : Option Folge :=
  (fassungAb standP116 novelle2026 tag).map fun _ => Folge.wenn nachErhebungenStrafeZuVerhaengen

/-! ## § 116 Abs 4 bis 6: Verkündung und Vollzug -/

/-- Wer das Straferkenntnis verkündet. -/
inductive Organ where
  | anstaltsleiter
  | beauftragterDesAnstaltsleiters
  | stellvertreter
  | beauftragterDesStellvertreters
  | anderer
  deriving DecidableEq, Repr

/-- § 116 Abs 4 Satz 1 und 2: Anstaltsleiter oder Beauftragter; richtet sich die Ordnungswidrigkeit gegen den Anstaltsleiter, der Stellvertreter oder dessen Beauftragter.
@key p116/abs4/satz1
@key p116/abs4/satz2 -/
def verkuendungDurch (tag : Datum) (gegenDiePersonDesAnstaltsleiters : Bool) (organ : Organ) : Option Folge :=
  (fassungAb standP116 novelle2026 tag).map fun _ =>
    Folge.nurWenn (Wertung.ofBool (match organ with
      | .anstaltsleiter | .beauftragterDesAnstaltsleiters => !gegenDiePersonDesAnstaltsleiters
      | .stellvertreter | .beauftragterDesStellvertreters => gegenDiePersonDesAnstaltsleiters
      | .anderer => false))

/-- § 116 Abs 4 Satz 3: Zugleich ist über die Beschwerde nach § 120 zu belehren.
@key p116/abs4/satz3 -/
def belehrungUeberBeschwerde (tag : Datum) (erkenntnisVerkuendet : Bool) : Option Folge :=
  (fassungAb standP116 novelle2026 tag).map fun _ => Folge.wenn (Wertung.ofBool erkenntnisVerkuendet)

/-- § 116 Abs 4 Satz 4: Auf Verlangen ist eine schriftliche Ausfertigung zuzustellen.
@key p116/abs4/satz4 -/
def schriftlicheAusfertigungZuzustellen (tag : Datum) (verlangt : Bool) : Option Folge :=
  (fassungAb standP116 novelle2026 tag).map fun _ => Folge.wenn (Wertung.ofBool verlangt)

/-- § 116 Abs 5: Ohne hinreichende Deutschkenntnisse ist Übersetzungshilfe zu leisten.
@key p116/abs5 -/
def uebersetzungshilfe (tag : Datum) (deutschNichtHinreichend : Wertung) : Option Folge :=
  (fassungAb standP116 novelle2026 tag).map fun _ => Folge.wenn deutschNichtHinreichend

/-- § 116 Abs 6 Satz 1: Strafen sind unverzüglich zu vollziehen, soweit das Gesetz nichts anderes bestimmt.
@key p116/abs6/satz1 -/
def unverzueglichZuVollziehen (tag : Datum) (andereBestimmungDesGesetzes : Wertung) : Option Folge :=
  (fassungAb standP116 novelle2026 tag).map fun _ => Folge.wenn (Wertung.nicht andereBestimmungDesGesetzes)

/-- § 116 Abs 6 Satz 2 (seit 1. November 2026): Verfolgung und Vollstreckung sind während eines Strafblocks und daran anschließender Zeiten einer Untersuchungshaft oder sonstiger behördlicher Anhaltung zulässig.
@key p116/abs6/satz2 -/
def verfolgungWaehrendAnhaltung (tag : Datum) (waehrendStrafblockOderAnschliessenderAnhaltung : Bool) : Option Folge :=
  (fassungAb standP116 novelle2026 tag).map fun
    | .neu => if waehrendStrafblockOderAnschliessenderAnhaltung then .besteht else .nichtGeregelt
    | .alt => .nichtGeregelt

/-- § 116 Abs 6 Satz 3 (seit 1. November 2026): Ist die Vollstreckung nicht binnen sechs Monaten nach Rechtskraft eingeleitet, ist die Strafe neu festzusetzen.
Rechtskraft vor dem 1. November 2026: offen.
@key p116/abs6/satz3 -/
def neuFestzusetzen (tag rechtskraft : Datum) (eingeleitetAm : Option Datum) : Option Folge :=
  (fassungAb standP116 novelle2026 tag).map fun
    | .alt => .nichtGeregelt
    | .neu =>
      let ende := Datum.plusMonate rechtskraft 6
      let innerhalb := match eingeleitetAm with
        | some e => !Datum.lt ende e
        | none => !Datum.lt ende tag
      if innerhalb then .ausgeschlossen
      else if Datum.lt rechtskraft novelle2026 then .offen
      else .besteht

/-- § 116 Abs 6 Satz 4: Nach vollzogenem Hausarrest darf erst wieder nach Ablauf eines gleich langen Zeitraumes Hausarrest vollzogen werden. Tage als Zählwerte (`toTag`); `ende` ist der letzte vollzogene Tag.
@key p116/abs6/satz4 -/
def neuerHausarrestVollziehbar (ende beginn dauerTage : Nat) : Folge := Folge.wenn (Wertung.ofBool (decide (ende + dauerTage < beginn)))

/-! ## § 116 Abs 7: Nachsicht -/

/-- Strafen, die nachgesehen werden können. -/
inductive Nachsichtsgegenstand where
  | verweis
  /-- Die Strafen des § 109 Z 2 bis 5. -/
  | strafeNachZ2bis5
  deriving DecidableEq, Repr

/-- § 116 Abs 7 Satz 1: Nachsehen, mildern oder umwandeln nur bei den Strafen nach § 109 Z 2 bis 5 und nur, wenn es zweckmäßiger ist; nach § 116a Abs 2 auch im abgekürzten Verfahren.
@key p116/abs7/satz1
@key p116a/abs2/satz1 -/
def nachsichtZulaessig (tag : Datum) (g : Nachsichtsgegenstand) (zweckmaessigerAlsVollzug : Wertung) : Option Folge :=
  (fassungAb standP116 novelle2026 tag).map fun _ =>
    if g = .verweis then .ausgeschlossen else Folge.nurWenn zweckmaessigerAlsVollzug

/-- § 116 Abs 7 Satz 1: Die Probezeit dauert einen bis sechs Monate.
@key p116/abs7/satz1 -/
def probezeitDauerZulaessig (monate : Nat) : Folge := Folge.nurWenn (Wertung.ofBool (decide (1 ≤ monate ∧ monate ≤ 6)))

/-- § 116 Abs 7 Satz 2: Sie endet spätestens mit der Entlassung aus der Strafhaft.
@key p116/abs7/satz2 -/
def probezeitEnde (beginn : Datum) (monate : Nat) (entlassung : Option Datum) : Datum :=
  let ende := Datum.plusMonate beginn monate
  match entlassung with
  | some e => if Datum.lt e ende then e else ende
  | none => ende

/-- § 116 Abs 7 Satz 3: Bei Schuldspruch wegen einer weiteren Ordnungswidrigkeit in der Probezeit ist zu widerrufen, außer ein Absehen ist aus besonderen Gründen zweckmäßig. Die vorherige Anhörung ist ein Verfahrensschritt, keine Voraussetzung.
@key p116/abs7/satz3 -/
def widerrufNachsicht (schuldigWegenWeitererOrdnungswidrigkeitInProbezeit absehenZweckmaessig : Wertung) : Folge :=
  Folge.wenn (Wertung.und schuldigWegenWeitererOrdnungswidrigkeitInProbezeit (Wertung.nicht absehenZweckmaessig))

/-- § 116 Abs 7 Satz 4: Der Widerruf ist auch noch binnen sechs Wochen nach Ablauf der Probezeit möglich. `probezeitEndeTag` und `tag` als Zählwerte.
@key p116/abs7/satz4 -/
def widerrufZeitlichMoeglich (probezeitEndeTag tag : Nat) : Folge := Folge.nurWenn (Wertung.ofBool (decide (tag ≤ probezeitEndeTag + 42)))

/-! ## § 116a: Ordnungsstrafverfügung -/

/-- § 116a Abs 1: Behörde, Name, Tat mit Zeit und Ort, Ordnungswidrigkeit, Strafe und Bestimmung, Belehrung über den Einspruch.
@key p116a/abs1/satz1
@key p116a/abs1/z1
@key p116a/abs1/z2
@key p116a/abs1/z3
@key p116a/abs1/z4
@key p116a/abs1/z5
@key p116a/abs1/z6 -/
def verfuegungInhaltVollstaendig (tag : Datum) (behoerde name tatZeitOrt ordnungswidrigkeit strafeUndBestimmung belehrung : Bool) : Option Folge :=
  (fassungAb standP116a standP116a tag).map fun _ =>
    Folge.nurWenn (Wertung.ofBool (behoerde && name && tatZeitOrt && ordnungswidrigkeit && strafeUndBestimmung && belehrung))

/-- § 116a Abs 2 Satz 2: Im abgekürzten Verfahren fällt kein Verfahrenskostenbeitrag an.
@key p116a/abs2/satz2 -/
def verfahrenskostenbeitragImAbgekuerzten (tag : Datum) (abgekuerztesVerfahren : Bool) : Option Folge :=
  (fassungAb standP116a standP116a tag).map fun _ => if abgekuerztesVerfahren then .ausgeschlossen else .nichtGeregelt

/-- § 116a Abs 3 Satz 1: Die Verfügung ist nachweislich auszuhändigen.
@key p116a/abs3/satz1 -/
def nachweislicheAushaendigung (tag : Datum) (verfuegungErlassen : Bool) : Option Folge :=
  (fassungAb standP116a standP116a tag).map fun _ => Folge.wenn (Wertung.ofBool verfuegungErlassen)

/-- Was nach dem Einspruch geschieht. -/
inductive NachEinspruch where
  | ordnungsstrafverfahrenEinleiten
  | verfuegungVollziehen
  | offen
  deriving DecidableEq, Repr

/-- § 116a Abs 3 Satz 2 und 4, Abs 4: Bei rechtzeitigem Einspruch ist das Verfahren nach § 116 einzuleiten; ohne oder verspäteten Einspruch ist die Verfügung zu vollziehen. Die Frist rechnet `Beschwerde.einspruchNachFrist`.
@key p116a/abs3/satz2
@key p116a/abs3/satz4
@key p116a/abs4 -/
def einspruchsFolge (tag : Datum) (einspruchErhoben rechtzeitig : Wertung) : Option NachEinspruch :=
  (fassungAb standP116a standP116a tag).map fun _ =>
    match Wertung.und einspruchErhoben rechtzeitig with
    | .ja => .ordnungsstrafverfahrenEinleiten
    | .nein => .verfuegungVollziehen
    | .offen => .offen

/-! ## Sätze -/

/-- § 116 Abs 1 bis 4: Zuständigkeit, Absonderung, Gehör und Verkündung. -/
theorem stvgOrdnungsstrafverfahrenGehoer :
    zustaendigeBehoerde ⟨2026, 12, 23⟩ true = some .bundesministerium ∧ zustaendigeBehoerde ⟨2026, 12, 23⟩ false = some .anstaltsleiter
      ∧ abzusondern ⟨2026, 11, 1⟩ .ja .nein .ja = some .besteht ∧ abzusondern ⟨2026, 10, 31⟩ .ja .nein .ja = some .nichtGeregelt
      ∧ abzusondern ⟨2026, 11, 1⟩ .nein .ja .ja = some .nichtGeregelt ∧ absonderungsraum true = .eigenerHaftraum
      ∧ anzuhoeren ⟨2026, 12, 23⟩ .ja = some .besteht ∧ weitereErhebungen ⟨2026, 12, 23⟩ .ja = some .ausgeschlossen
      ∧ neuerlichAnzuhoeren ⟨2026, 12, 23⟩ .ja = some .besteht
      ∧ verkuendungDurch ⟨2026, 12, 23⟩ false .beauftragterDesAnstaltsleiters = some .nichtAusgeschlossen
      ∧ verkuendungDurch ⟨2026, 12, 23⟩ true .anstaltsleiter = some .ausgeschlossen
      ∧ verkuendungDurch ⟨2026, 12, 23⟩ true .stellvertreter = some .nichtAusgeschlossen
      ∧ belehrungUeberBeschwerde ⟨2026, 12, 23⟩ true = some .besteht ∧ schriftlicheAusfertigungZuzustellen ⟨2026, 12, 23⟩ false = some .ausgeschlossen
      ∧ uebersetzungshilfe ⟨2026, 12, 23⟩ .nein = some .ausgeschlossen ∧ unverzueglichZuVollziehen ⟨2026, 12, 23⟩ .nein = some .besteht := by
  decide +kernel

/-- § 116 Abs 6 Satz 2 bis 4: Sechs Monate an beiden Rändern, Altfälle offen, Sperre nach Hausarrest. -/
theorem stvgSechsMonateUndSperrfrist :
    neuFestzusetzen ⟨2027, 6, 2⟩ ⟨2026, 12, 1⟩ none = some .besteht ∧ neuFestzusetzen ⟨2027, 6, 1⟩ ⟨2026, 12, 1⟩ none = some .ausgeschlossen
      ∧ neuFestzusetzen ⟨2027, 7, 1⟩ ⟨2026, 12, 1⟩ (some ⟨2027, 6, 1⟩) = some .ausgeschlossen
      ∧ neuFestzusetzen ⟨2027, 7, 1⟩ ⟨2026, 12, 1⟩ (some ⟨2027, 6, 2⟩) = some .besteht
      ∧ neuFestzusetzen ⟨2027, 7, 1⟩ ⟨2026, 10, 1⟩ none = some .offen
      ∧ neuFestzusetzen ⟨2026, 10, 31⟩ ⟨2026, 1, 1⟩ none = some .nichtGeregelt
      ∧ verfolgungWaehrendAnhaltung ⟨2026, 11, 1⟩ true = some .besteht ∧ verfolgungWaehrendAnhaltung ⟨2026, 10, 31⟩ true = some .nichtGeregelt
      ∧ neuerHausarrestVollziehbar 100 110 10 = .ausgeschlossen ∧ neuerHausarrestVollziehbar 100 111 10 = .besteht := by
  decide +kernel

/-- § 116 Abs 7: Probezeit und Widerruf. -/
theorem stvgProbezeit :
    probezeitDauerZulaessig 0 = .ausgeschlossen ∧ probezeitDauerZulaessig 6 = .nichtAusgeschlossen ∧ probezeitDauerZulaessig 7 = .ausgeschlossen
      ∧ probezeitEnde ⟨2027, 1, 10⟩ 3 none = ⟨2027, 4, 10⟩ ∧ probezeitEnde ⟨2027, 1, 10⟩ 3 (some ⟨2027, 2, 1⟩) = ⟨2027, 2, 1⟩
      ∧ widerrufNachsicht .ja .nein = .besteht ∧ widerrufNachsicht .ja .ja = .ausgeschlossen
      ∧ widerrufZeitlichMoeglich 100 142 = .nichtAusgeschlossen ∧ widerrufZeitlichMoeglich 100 143 = .ausgeschlossen
      ∧ nachsichtZulaessig ⟨2026, 12, 23⟩ .verweis .ja = some .ausgeschlossen
      ∧ nachsichtZulaessig ⟨2026, 12, 23⟩ .strafeNachZ2bis5 .ja = some .nichtAusgeschlossen := by
  decide +kernel

/-- § 116a: Inhalt, Kosten, Einspruch. -/
theorem stvgStrafverfuegung :
    verfuegungInhaltVollstaendig ⟨2026, 12, 23⟩ true true true true true false = some .ausgeschlossen
      ∧ verfuegungInhaltVollstaendig ⟨2026, 12, 23⟩ true true true true true true = some .nichtAusgeschlossen
      ∧ verfahrenskostenbeitragImAbgekuerzten ⟨2026, 12, 23⟩ true = some .ausgeschlossen
      ∧ nachweislicheAushaendigung ⟨2026, 12, 23⟩ true = some .besteht
      ∧ einspruchsFolge ⟨2026, 12, 23⟩ .ja .ja = some .ordnungsstrafverfahrenEinleiten
      ∧ einspruchsFolge ⟨2026, 12, 23⟩ .nein .offen = some .verfuegungVollziehen
      ∧ einspruchsFolge ⟨2026, 12, 23⟩ .ja .nein = some .verfuegungVollziehen
      ∧ einspruchsFolge ⟨2026, 12, 23⟩ .ja .offen = some .offen := by
  decide +kernel

/-- Stichtage: Am Tag vor dem ältesten gelesenen Stand gibt keine Funktion eine Antwort, am ersten Tag dieses Standes schon. -/
theorem stvgOrdnungsstrafverfahrenStichtage :
    (zustaendigeBehoerde ⟨2018, 5, 24⟩ true).isNone = true ∧ (zustaendigeBehoerde ⟨2018, 5, 25⟩ true).isSome = true
      ∧ (abzusondern ⟨2018, 5, 24⟩ .ja .ja .ja).isNone = true ∧ (abzusondern ⟨2018, 5, 25⟩ .ja .ja .ja).isSome = true
      ∧ (anzuhoeren ⟨2018, 5, 24⟩ .ja).isNone = true ∧ (anzuhoeren ⟨2018, 5, 25⟩ .ja).isSome = true
      ∧ (weitereErhebungen ⟨2018, 5, 24⟩ .ja).isNone = true ∧ (weitereErhebungen ⟨2018, 5, 25⟩ .ja).isSome = true
      ∧ (neuerlichAnzuhoeren ⟨2018, 5, 24⟩ .ja).isNone = true ∧ (neuerlichAnzuhoeren ⟨2018, 5, 25⟩ .ja).isSome = true
      ∧ (verkuendungDurch ⟨2018, 5, 24⟩ true .anstaltsleiter).isNone = true ∧ (verkuendungDurch ⟨2018, 5, 25⟩ true .anstaltsleiter).isSome = true
      ∧ (belehrungUeberBeschwerde ⟨2018, 5, 24⟩ true).isNone = true ∧ (belehrungUeberBeschwerde ⟨2018, 5, 25⟩ true).isSome = true
      ∧ (schriftlicheAusfertigungZuzustellen ⟨2018, 5, 24⟩ true).isNone = true ∧ (schriftlicheAusfertigungZuzustellen ⟨2018, 5, 25⟩ true).isSome = true
      ∧ (uebersetzungshilfe ⟨2018, 5, 24⟩ .ja).isNone = true ∧ (uebersetzungshilfe ⟨2018, 5, 25⟩ .ja).isSome = true
      ∧ (unverzueglichZuVollziehen ⟨2018, 5, 24⟩ .ja).isNone = true ∧ (unverzueglichZuVollziehen ⟨2018, 5, 25⟩ .ja).isSome = true
      ∧ (verfolgungWaehrendAnhaltung ⟨2018, 5, 24⟩ true).isNone = true ∧ (verfolgungWaehrendAnhaltung ⟨2018, 5, 25⟩ true).isSome = true
      ∧ (neuFestzusetzen ⟨2018, 5, 24⟩ ⟨2027, 1, 1⟩ none).isNone = true ∧ (neuFestzusetzen ⟨2018, 5, 25⟩ ⟨2027, 1, 1⟩ none).isSome = true
      ∧ (nachsichtZulaessig ⟨2018, 5, 24⟩ .verweis .ja).isNone = true ∧ (nachsichtZulaessig ⟨2018, 5, 25⟩ .verweis .ja).isSome = true
      ∧ (verfuegungInhaltVollstaendig ⟨2009, 6, 17⟩ true true true true true true).isNone = true ∧ (verfuegungInhaltVollstaendig ⟨2009, 6, 18⟩ true true true true true true).isSome = true
      ∧ (verfahrenskostenbeitragImAbgekuerzten ⟨2009, 6, 17⟩ true).isNone = true ∧ (verfahrenskostenbeitragImAbgekuerzten ⟨2009, 6, 18⟩ true).isSome = true
      ∧ (nachweislicheAushaendigung ⟨2009, 6, 17⟩ true).isNone = true ∧ (nachweislicheAushaendigung ⟨2009, 6, 18⟩ true).isSome = true
      ∧ (einspruchsFolge ⟨2009, 6, 17⟩ .ja .ja).isNone = true ∧ (einspruchsFolge ⟨2009, 6, 18⟩ .ja .ja).isSome = true := by
  decide +kernel

/-- Grenzfälle: Absonderungsraum, Verkündung durch andere, Probezeit von einem bis sechs Monaten. -/
theorem stvgOrdnungsstrafverfahrenGrenzfaelle :
    absonderungsraum true = .eigenerHaftraum
      ∧ absonderungsraum false = .einzelraum
      ∧ verkuendungDurch ⟨2027, 1, 1⟩ false .anderer = some .ausgeschlossen
      ∧ probezeitDauerZulaessig 0 = .ausgeschlossen
      ∧ probezeitDauerZulaessig 1 = .nichtAusgeschlossen
      ∧ probezeitDauerZulaessig 6 = .nichtAusgeschlossen
      ∧ probezeitDauerZulaessig 7 = .ausgeschlossen
      ∧ neuFestzusetzen ⟨2027, 6, 1⟩ ⟨2026, 11, 1⟩ none ≠ some .offen := by
  decide +kernel

end AustrianLawLean.StVG.Ordnungsstrafverfahren
