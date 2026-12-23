import AustrianLawLean.StVG.PflichtenGefangener
import AustrianLawLean.StVG.Strafzeit
import AustrianLawLean.StVG.SchwangerschaftUndKind
import AustrianLawLean.StVG.Vollzugsformen

/-!
# Aufnahme in den Strafvollzug (§§ 131, 132 StVG)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, StVG (Gesetzesnummer `10002135`): § 131 (`NOR40093810`), § 132 (`NOR40139150`).

Die §§ 131 und 132 gelten dem Sinne nach auch bei Freiheitsstrafen bis 18 Monate (§ 153 Abs 1, ohne Untergrenze); die §§ 154 und 156 treffen dafür keine abweichende Aufnahmeregel. Die Strafzeit ändert daher kein Ergebnis dieses Moduls, sie entscheidet nur, ob § 131 unmittelbar oder dem Sinne nach gilt (`anwendungDerAufnahmevorschriften`). Die im Wortlaut des § 131 Abs 1 genannte Strafzeit über 18 Monate ist damit keine Voraussetzung der Feststellung und Aufnahme. § 132 Abs 7 in der heutigen Fassung (Landespolizeidirektion) gilt seit 1. September 2012 (§ 181 Abs 24); davor gibt das Modul zu Abs 7 keine Antwort.

Zitate:
* **§ 131 StVG:**
  * § 131 Abs 1: „Findet sich jemand zur Einleitung des Vollzuges einer Freiheitsstrafe, deren Strafzeit achtzehn Monate übersteigt, im zuständigen Gefangenenhaus (§ 9 Abs. 1) während der Amtsstunden ein oder wird er zu diesem Zwecke dorthin vorgeführt oder überstellt, so ist festzustellen, ob er der Verurteilte sei; bejahendenfalls ist er als Strafgefangener aufzunehmen.“
  * § 131 Abs 2: „Die Vorschriften über die Aufnahme gelten dem Sinne nach auch für die Übernahme eines Verurteilten in den Strafvollzug.“
  * § 131 Abs 3 Satz 1: „Weibliche Verurteilte, denen das Recht auf die Pflege und Erziehung ihrer Kinder zusteht, dürfen diese nach Maßgabe des § 74 Abs. 2 bei sich behalten.“
  * § 131 Abs 3 Satz 2: „§ 74 Abs. 3 gilt auch für diese Fälle.“
* **§ 132 StVG:**
  * § 132 Abs 1 Satz 1: „Die Aufnahme ist in den dafür besonders vorgesehenen Räumen durchzuführen.“
  * § 132 Abs 1 Satz 2: „Die Strafgefangenen haben sich dabei zu entkleiden und sind zu durchsuchen; die Bestimmungen des § 102 Abs. 2 über Durchsuchungen sind dem Sinne nach anzuwenden.“
  * § 132 Abs 1 Satz 3: „Nach der Durchsuchung haben die Strafgefangenen ein Bad (§ 42 Abs. 3) zu nehmen und, soweit sie darüber nicht verfügen oder dies wünschen, Anstaltskleidung, Leibwäsche und die zur einfachen Körperpflege erforderlichen Gegenstände zu erhalten.“
  * § 132 Abs 2 Satz 1: „Gegenstände, die die Strafgefangenen mitbringen, sind ihnen nach Maßgabe der räumlichen Verhältnisse, insbesondere unter Bedachtnahme auf den Platzbedarf Mitgefangener, so weit zu belassen, als kein Mißbrauch zu befürchten und die erforderliche Überwachung möglich ist.“
  * § 132 Abs 2 Satz 2: „Erinnerungsstücke von persönlichem Wert und Gegenstände, die der Körperpflege dienen, soweit sie ungefährlich sind, Lichtbilder ihnen nahestehender Personen, der Ehering, eine Armband- oder Taschenuhr, eigene Wäsche nach Maßgabe des § 39 Abs. 1 sowie Gegenstände zur Ausschmückung des Haftraums im Sinne des § 40 Abs. 2 sind den Strafgefangenen jedenfalls zu belassen.“
  * § 132 Abs 2 Satz 3: „Ebenso sind den Strafgefangenen die grundlegende Schrift sowie ein Andachtsbuch und Andachtsgegenstände ihres Glaubensbekenntnisses zu belassen.“
  * § 132 Abs 2 Satz 4: „Im § 24 Abs. 3 genannte Gegenstände können den Strafgefangenen nur als Vergünstigung überlassen werden.“
  * § 132 Abs 2 Satz 5: „Die Überlassung von Nahrungs- und Genussmitteln ist nur in den in den §§ 30, 34 und 38 bestimmten Fällen gestattet.“
  * § 132 Abs 3 Satz 1: „Körperersatzstücke, orthopädische und andere Hilfsmittel, die die Strafgefangenen benützen, sind ihnen zu belassen, soweit sie dieser Gegenstände im Hinblick auf ihren Zustand bedürfen.“
  * § 132 Abs 3 Satz 2: „Entstehen hierüber Zweifel, so ist dazu der Anstaltsarzt zu hören.“
  * § 132 Abs 3 Satz 3: „Mitgeführte Arznei- und Heilmittel dürfen dem Strafgefangenen nur belassen werden, wenn dagegen nach der Erklärung des Anstaltsarztes vom Standpunkt der Gesundheitspflege keine Bedenken bestehen.“
  * § 132 Abs 4 Satz 1: „Bei der Aufnahme oder soweit dies sonst zu erkennungsdienstlichen Zwecken notwendig ist, dürfen auch gegen den Willen der Strafgefangenen von ihnen Lichtbilder und Fingerabdrücke aufgenommen und Messungen an ihnen vorgenommen werden.“
  * § 132 Abs 4 Satz 2: „Im übrigen ist den Sicherheitsbehörden die erkennungsdienstliche Behandlung der Strafgefangenen nach Maßgabe der Bestimmungen des Sicherheitspolizeigesetzes, BGBl. Nr. 566/1991, in der jeweils geltenden Fassung zu ermöglichen.“
  * § 132 Abs 5 Satz 1: „Die Strafgefangenen sind bei der Aufnahme oder alsbald danach ärztlich zu untersuchen.“
  * § 132 Abs 5 Satz 2: „Ist nach dem Ergebnis der Untersuchung anzunehmen, daß der Strafvollzug nachträglich aufzuschieben sei (§ 133), so ist davon das Vollzugsgericht zu verständigen.“
  * § 132 Abs 6: „Die aufgenommenen Strafgefangenen sind bis zur Entscheidung, wie die über sie verhängte Strafe an ihnen vollzogen werden soll (§ 134), so zu verwahren, daß ein schädlicher Einfluß auf sie durch Mitgefangene sowie ein schädlicher Einfluß durch sie auf Mitgefangene ausgeschlossen werden kann.“
  * § 132 Abs 7: „Von jeder Aufnahme eines Strafgefangenen ist die Landespolizeidirektion des Bundeslandes, in dem sich die Anstalt befindet, unter Anschluß von Ausfertigungen der nach Abs. 4 gewonnenen Unterlagen und einer Handschriftenprobe (§ 135 Abs. 2) zu verständigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026 (RIS, Justiz): §§ 131 und 132 je 0 Treffer. VwGH und VfGH nicht abgefragt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Erinnerungsstücke (§ 132 Abs 2 Satz 2):** Die Liste ist ‚jedenfalls‘ zu belassen; die Ungefährlichkeit verlangt der Text bei den Gegenständen der Körperpflege. Ob sie auch für Erinnerungsstücke gilt, ist nicht sicher; das Modell rechnet sie nur bei der Körperpflege (Lesart).

## Befunde

* **Was jedenfalls bleibt (`stvgAufnahmeGegenstaende`):** Ehering, Uhr und Lichtbilder nahestehender Personen bleiben auch dann, wenn Missbrauch oder mangelnde Überwachung sonst dagegen sprächen.

**Annahmen:** Tatfragen sind Eingaben. Die Durchsuchung nach § 102 Abs 2 (`StVG.Durchsuchung`) wird nur verwiesen, nicht neu gerechnet. ‚Ausgeschlossen‘ gibt das Modul nur aus, wo der Text verbietet oder begrenzt; ordnet ein Satz etwas nur an oder räumt er es ein, ist der andere Fall ‚nicht geregelt‘.

## Nicht modelliert

* @nicht-modelliert p132/abs1/satz1: Ort der Aufnahme (besonders vorgesehene Räume); Ordnungsvorschrift ohne Voraussetzung
* Die Art und Weise der Durchsuchung (§ 102 Abs 2, `StVG.Durchsuchung`) und die erkennungsdienstliche Behandlung nach dem Sicherheitspolizeigesetz.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 131, 132 StVG (Aufnahme, Gegenstände, Untersuchung, Verständigungen) | `stvgAufnahmeVoraussetzungen`, `stvgAufnahmeGegenstaende`, `stvgAufnahmeUntersuchung`

namespace AustrianLawLean.StVG.Aufnahme

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StVG.PflichtenGefangener (Folge)
open AustrianLawLean.StVG.Geltung
open AustrianLawLean.StVG.Strafzeit (Strafzeit)
open AustrianLawLean.StVG.Vollzugsformen (kurzstrafe)

/-- Wie gelten die Aufnahmevorschriften für diese Strafzeit? -/
inductive Anwendung where
  | unmittelbar
  /-- Dem Sinne nach (§ 153 Abs 1: Strafzeit bis 18 Monate). -/
  | demSinneNach
  deriving DecidableEq, Repr

/-- § 153 Abs 1: Die §§ 131 und 132 gelten bei Strafzeit bis 18 Monate dem Sinne nach, darüber unmittelbar (`StVG.Vollzugsformen.kurzstrafe`).
@key p131/abs1 -/
def anwendungDerAufnahmevorschriften (strafzeit : Strafzeit) : Anwendung := if kurzstrafe strafzeit then .demSinneNach else .unmittelbar

/-- § 131 Abs 1 (mit § 153 Abs 1): Die Identität ist festzustellen, wenn sich jemand während der Amtsstunden im zuständigen Gefangenenhaus einfindet oder dorthin vorgeführt
    oder überstellt wird; die Strafzeit ändert daran nichts.
@key p131/abs1 -/
def identitaetFeststellen (zustaendigesGefangenenhaus findetSichInAmtsstundenEin vorgefuehrtOderUeberstellt : Bool) : Folge :=
  Folge.angeordnet (Wertung.ofBool (zustaendigesGefangenenhaus && (findetSichInAmtsstundenEin || vorgefuehrtOderUeberstellt)))

/-- § 131 Abs 1 letzter Halbsatz (mit § 153 Abs 1): Als Strafgefangener aufzunehmen, wenn festgestellt ist, dass er der Verurteilte ist.
@key p131/abs1 -/
def alsStrafgefangenerAufnehmen (zustaendigesGefangenenhaus findetSichInAmtsstundenEin vorgefuehrtOderUeberstellt istDerVerurteilte : Bool) : Folge :=
  Folge.angeordnet (Wertung.ofBool (zustaendigesGefangenenhaus && (findetSichInAmtsstundenEin || vorgefuehrtOderUeberstellt) && istDerVerurteilte))

/-- § 131 Abs 2: Die Aufnahmevorschriften gelten auch für die Übernahme eines Verurteilten in den Strafvollzug.
@key p131/abs2 -/
def aufnahmevorschriftenAnwendbar (aufnahme uebernahmeInDenStrafvollzug : Bool) : Folge :=
  Folge.angeordnet (Wertung.ofBool (aufnahme || uebernahmeInDenStrafvollzug))

/-- § 131 Abs 3 Satz 1: Weibliche Verurteilte mit Pflege- und Erziehungsrecht dürfen ihre Kinder nach § 74 Abs 2 bei sich behalten.
@key p131/abs3/satz1 -/
def kindBeiAufnahmeBehalten (weiblich pflegeUndErziehungsrecht : Bool) (nachteilFuerKindZuBesorgen : Wertung) (geburt tag : Datum) : Folge :=
  AustrianLawLean.StVG.SchwangerschaftUndKind.kindBeiSichBehalten weiblich pflegeUndErziehungsrecht nachteilFuerKindZuBesorgen geburt tag

/-- § 131 Abs 3 Satz 2: § 74 Abs 3 gilt auch für diese Fälle: Die Anstalt sorgt für den Unterhalt des Kindes auf Kosten des Bundes.
@key p131/abs3/satz2 -/
def kindUnterhaltBeiAufnahme (kindBeiDerMutter : Bool) : Folge :=
  AustrianLawLean.StVG.SchwangerschaftUndKind.unterhaltDurchAnstaltAufKostenDesBundes kindBeiDerMutter

/-! ## § 132 Abs 1: Durchsuchung, Bad, Kleidung -/

/-- § 132 Abs 1 Satz 2: Bei der Aufnahme entkleiden und durchsuchen; § 102 Abs 2 gilt dem Sinne nach (`StVG.Durchsuchung`).
@key p132/abs1/satz2 -/
def beiAufnahmeDurchsuchen (aufnahme : Bool) : Folge := Folge.angeordnet (Wertung.ofBool aufnahme)

/-- § 132 Abs 1 Satz 3: Nach der Durchsuchung ist ein Bad (§ 42 Abs 3) zu nehmen.
@key p132/abs1/satz3 -/
def badNachDurchsuchungNehmen (nachDurchsuchung : Bool) : Folge := Folge.angeordnet (Wertung.ofBool nachDurchsuchung)

/-- § 132 Abs 1 Satz 3: Anstaltskleidung, Leibwäsche und Körperpflegegegenstände erhalten sie, soweit sie darüber nicht verfügen oder dies wünschen.
@key p132/abs1/satz3 -/
def anstaltskleidungAusgeben (nachDurchsuchung verfuegtDarueber wuenscht : Bool) : Folge :=
  Folge.angeordnet (Wertung.ofBool (nachDurchsuchung && (!verfuegtDarueber || wuenscht)))

/-! ## § 132 Abs 2 und 3: Gegenstände -/

/-- Arten mitgebrachter Gegenstände nach § 132 Abs 2 und 3. -/
inductive Gegenstand where
  /-- Erinnerungsstück von persönlichem Wert. -/
  | erinnerungsstueck
  /-- Gegenstand der Körperpflege. -/
  | koerperpflege
  /-- Lichtbild einer nahestehenden Person. -/
  | lichtbildNahestehender
  | ehering
  | armbandOderTaschenuhr
  /-- Eigene Wäsche (§ 39 Abs 1). -/
  | eigeneWaesche
  /-- Gegenstand zur Ausschmückung des Haftraums (§ 40 Abs 2). -/
  | haftraumschmuck
  /-- Grundlegende Schrift, Andachtsbuch oder Andachtsgegenstand des Glaubensbekenntnisses. -/
  | religioes
  /-- Gegenstand nach § 24 Abs 3 (nur als Vergünstigung). -/
  | verguenstigungsgegenstand
  /-- Nahrungs- oder Genussmittel. -/
  | nahrungsOderGenussmittel
  /-- Sonstiger mitgebrachter Gegenstand. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- § 132 Abs 2: Ist ein mitgebrachter Gegenstand zu belassen? Die ‚jedenfalls‘-Liste (Satz 2, Körperpflege nur ungefährlich) und die religiösen Gegenstände (Satz 3) bleiben;
    Gegenstände nach § 24 Abs 3 nur als Vergünstigung (Satz 4); Nahrungs- und Genussmittel nur in den Fällen der §§ 30, 34 und 38 (Satz 5); sonst nach Raum, ohne Missbrauchsgefahr
    und bei möglicher Überwachung (Satz 1). Gefährliche Körperpflegegegenstände fallen unter Satz 1.
@key p132/abs2/satz1
@key p132/abs2/satz2
@key p132/abs2/satz3
@key p132/abs2/satz4
@key p132/abs2/satz5 -/
def gegenstandBelassen (g : Gegenstand) (ungefaehrlich : Bool) (raumReicht keinMissbrauchZuBefuerchten ueberwachungMoeglich : Wertung)
    (verguenstigungGewaehrt fallDerParagraphen303438 : Bool) : Folge :=
  let satz1 := Folge.angeordnet (Wertung.und raumReicht (Wertung.und keinMissbrauchZuBefuerchten ueberwachungMoeglich))
  match g with
  | .erinnerungsstueck | .lichtbildNahestehender | .ehering | .armbandOderTaschenuhr | .eigeneWaesche | .haftraumschmuck | .religioes => .besteht
  | .koerperpflege => if ungefaehrlich then .besteht else satz1
  | .verguenstigungsgegenstand => Folge.nurWenn (Wertung.ofBool verguenstigungGewaehrt)
  | .nahrungsOderGenussmittel => Folge.nurWenn (Wertung.ofBool fallDerParagraphen303438)
  | .sonstiger => satz1

/-- § 132 Abs 3 Satz 1 und 2: Körperersatzstücke und Hilfsmittel bleiben, soweit ihr Zustand sie verlangt; bei Zweifeln ist der Anstaltsarzt zu hören.
@key p132/abs3/satz1 -/
def hilfsmittelBelassen (bedarf : Wertung) : Folge := Folge.angeordnet bedarf

/-- § 132 Abs 3 Satz 2: Zweifel über den Bedarf: Anstaltsarzt hören.
@key p132/abs3/satz2 -/
def anstaltsarztHoeren (zweifelUeberBedarf : Bool) : Folge := Folge.angeordnet (Wertung.ofBool zweifelUeberBedarf)

/-- § 132 Abs 3 Satz 3: Mitgeführte Arzneimittel nur, wenn nach Erklärung des Anstaltsarztes keine Bedenken bestehen.
@key p132/abs3/satz3 -/
def arzneimittelBelassen (anstaltsarztOhneBedenken : Wertung) : Folge := Folge.nurWenn anstaltsarztOhneBedenken

/-! ## § 132 Abs 4 bis 7 -/

/-- § 132 Abs 4 Satz 1: Lichtbilder, Fingerabdrücke und Messungen auch gegen den Willen, bei der Aufnahme oder soweit erkennungsdienstlich sonst notwendig (‚besteht‘: Befugnis).
@key p132/abs4/satz1 -/
def erkennungsdienstDarf (beiAufnahme : Bool) (sonstNotwendig : Wertung) : Folge :=
  Folge.angeordnet (Wertung.oder (Wertung.ofBool beiAufnahme) sonstNotwendig)

/-- § 132 Abs 4 Satz 2: Den Sicherheitsbehörden ist die erkennungsdienstliche Behandlung nach Maßgabe des Sicherheitspolizeigesetzes zu ermöglichen.
@key p132/abs4/satz2 -/
def sicherheitsbehoerdenErmoeglichen (voraussetzungenNachSpg : Wertung) : Folge := Folge.angeordnet voraussetzungenNachSpg

/-- § 132 Abs 5 Satz 1: Bei der Aufnahme oder alsbald danach ärztlich untersuchen.
@key p132/abs5/satz1 -/
def aerztlichUntersuchen (aufgenommen : Bool) : Folge := Folge.angeordnet (Wertung.ofBool aufgenommen)

/-- § 132 Abs 5 Satz 2: Ist nach der Untersuchung anzunehmen, dass der Vollzug nachträglich aufzuschieben sei (§ 133), ist das Vollzugsgericht zu verständigen.
@key p132/abs5/satz2 -/
def vollzugsgerichtVerstaendigen (aufschubAnzunehmen : Wertung) : Folge := Folge.angeordnet aufschubAnzunehmen

/-- § 132 Abs 6: Bis zur Entscheidung nach § 134 so verwahren, dass schädliche Einflüsse ausgeschlossen werden.
@key p132/abs6 -/
def bisKlassifizierungGetrennt (aufgenommen klassifizierungErfolgt : Bool) : Folge :=
  Folge.angeordnet (Wertung.ofBool (aufgenommen && !klassifizierungErfolgt))

/-- Stichtag des heutigen § 132 Abs 7. -/
def standP132Abs7 : Datum := ⟨2012, 9, 1⟩

/-- § 132 Abs 7: Von jeder Aufnahme ist die Landespolizeidirektion mit Unterlagen und Handschriftprobe zu verständigen.
@key p132/abs7 -/
def landespolizeidirektionVerstaendigen (tag : Datum) (aufnahme : Bool) : Option Folge :=
  (fassungAb standP132Abs7 standP132Abs7 tag).map fun _ => Folge.angeordnet (Wertung.ofBool aufnahme)

/-! ## Grenzfälle -/

/-- § 131 Abs 1 bis 3 mit § 153 Abs 1: Die Strafzeit ändert nichts an Feststellung und Aufnahme, nur an der Art der Anwendung. -/
theorem stvgAufnahmeVoraussetzungen :
    anwendungDerAufnahmevorschriften ⟨18, 0⟩ = .demSinneNach ∧ anwendungDerAufnahmevorschriften ⟨18, 1⟩ = .unmittelbar
      ∧ anwendungDerAufnahmevorschriften ⟨1, 0⟩ = .demSinneNach
      ∧ identitaetFeststellen true true false = .besteht ∧ identitaetFeststellen true false true = .besteht
      ∧ identitaetFeststellen true false false = .nichtGeregelt ∧ identitaetFeststellen false true true = .nichtGeregelt
      ∧ alsStrafgefangenerAufnehmen true true false true = .besteht ∧ alsStrafgefangenerAufnehmen true true false false = .nichtGeregelt
      ∧ alsStrafgefangenerAufnehmen true false true true = .besteht ∧ alsStrafgefangenerAufnehmen false true false true = .nichtGeregelt
      ∧ alsStrafgefangenerAufnehmen true false false true = .nichtGeregelt
      ∧ aufnahmevorschriftenAnwendbar true false = .besteht ∧ aufnahmevorschriftenAnwendbar false true = .besteht
      ∧ aufnahmevorschriftenAnwendbar false false = .nichtGeregelt := by decide

/-- § 131 Abs 3: Kind und Unterhalt wie nach § 74. -/
theorem stvgAufnahmeKind :
    kindBeiAufnahmeBehalten true true .nein ⟨2026, 1, 1⟩ ⟨2026, 6, 1⟩ = .besteht
      ∧ kindBeiAufnahmeBehalten false true .nein ⟨2026, 1, 1⟩ ⟨2026, 6, 1⟩ = .ausgeschlossen
      ∧ kindUnterhaltBeiAufnahme true = .besteht ∧ kindUnterhaltBeiAufnahme false = .ausgeschlossen := by decide

/-- § 132 Abs 2 und 3. -/
theorem stvgAufnahmeGegenstaende :
    gegenstandBelassen .ehering true .nein .nein .nein false false = .besteht
      ∧ gegenstandBelassen .armbandOderTaschenuhr true .nein .nein .nein false false = .besteht
      ∧ gegenstandBelassen .lichtbildNahestehender true .nein .nein .nein false false = .besteht
      ∧ gegenstandBelassen .erinnerungsstueck false .nein .nein .nein false false = .besteht
      ∧ gegenstandBelassen .eigeneWaesche true .nein .nein .nein false false = .besteht
      ∧ gegenstandBelassen .haftraumschmuck true .nein .nein .nein false false = .besteht
      ∧ gegenstandBelassen .religioes true .nein .nein .nein false false = .besteht
      ∧ gegenstandBelassen .koerperpflege true .nein .nein .nein false false = .besteht
      ∧ gegenstandBelassen .koerperpflege false .ja .nein .ja false false = .nichtGeregelt
      ∧ gegenstandBelassen .sonstiger true .ja .ja .ja false false = .besteht
      ∧ gegenstandBelassen .sonstiger true .nein .ja .ja false false = .nichtGeregelt
      ∧ gegenstandBelassen .sonstiger true .ja .nein .ja false false = .nichtGeregelt
      ∧ gegenstandBelassen .sonstiger true .ja .ja .nein false false = .nichtGeregelt
      ∧ gegenstandBelassen .sonstiger true .offen .ja .ja false false = .offen
      ∧ gegenstandBelassen .verguenstigungsgegenstand true .ja .ja .ja false true = .ausgeschlossen
      ∧ gegenstandBelassen .verguenstigungsgegenstand true .ja .ja .ja true false = .nichtAusgeschlossen
      ∧ gegenstandBelassen .nahrungsOderGenussmittel true .ja .ja .ja true false = .ausgeschlossen
      ∧ gegenstandBelassen .nahrungsOderGenussmittel true .ja .ja .ja false true = .nichtAusgeschlossen
      ∧ hilfsmittelBelassen .ja = .besteht ∧ hilfsmittelBelassen .nein = .nichtGeregelt
      ∧ anstaltsarztHoeren true = .besteht ∧ anstaltsarztHoeren false = .nichtGeregelt
      ∧ arzneimittelBelassen .ja = .nichtAusgeschlossen ∧ arzneimittelBelassen .nein = .ausgeschlossen := by decide

/-- § 132 Abs 1 und 4 bis 7. -/
theorem stvgAufnahmeUntersuchung :
    beiAufnahmeDurchsuchen true = .besteht ∧ beiAufnahmeDurchsuchen false = .nichtGeregelt
      ∧ badNachDurchsuchungNehmen true = .besteht ∧ badNachDurchsuchungNehmen false = .nichtGeregelt
      ∧ anstaltskleidungAusgeben true false false = .besteht ∧ anstaltskleidungAusgeben true true true = .besteht
      ∧ anstaltskleidungAusgeben true true false = .nichtGeregelt ∧ anstaltskleidungAusgeben false false true = .nichtGeregelt
      ∧ erkennungsdienstDarf true .nein = .besteht ∧ erkennungsdienstDarf false .ja = .besteht ∧ erkennungsdienstDarf false .nein = .nichtGeregelt
      ∧ sicherheitsbehoerdenErmoeglichen .ja = .besteht ∧ sicherheitsbehoerdenErmoeglichen .nein = .nichtGeregelt
      ∧ aerztlichUntersuchen true = .besteht ∧ aerztlichUntersuchen false = .nichtGeregelt
      ∧ vollzugsgerichtVerstaendigen .ja = .besteht ∧ vollzugsgerichtVerstaendigen .nein = .nichtGeregelt
      ∧ bisKlassifizierungGetrennt true false = .besteht ∧ bisKlassifizierungGetrennt true true = .nichtGeregelt
      ∧ bisKlassifizierungGetrennt false false = .nichtGeregelt
      ∧ landespolizeidirektionVerstaendigen ⟨2012, 9, 1⟩ true = some .besteht ∧ landespolizeidirektionVerstaendigen ⟨2012, 9, 1⟩ false = some .nichtGeregelt
      ∧ landespolizeidirektionVerstaendigen ⟨2012, 8, 31⟩ true = none := by decide

/-- Kind über zwei Jahre. -/
theorem stvgAufnahmeGrenzen : kindBeiAufnahmeBehalten true true .nein ⟨2026, 1, 1⟩ ⟨2028, 1, 2⟩ = .ausgeschlossen := by decide

end AustrianLawLean.StVG.Aufnahme
