import AustrianLawLean.StVG.PflichtenGefangener
import AustrianLawLean.StVG.Aufschub
import AustrianLawLean.StVG.BedingteEntlassung

/-!
# Nachträglicher Aufschub und vorläufiges Absehen bei Ausreisepflicht (§§ 133, 133b StVG)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, StVG (Gesetzesnummer `10002135`): § 133 (`NOR12037146`), § 133b (`NOR40281253`).

§ 133b ist mit der Strafvollzugsnovelle 2026 am 1. November 2026 in Kraft getreten (§ 181 Abs 34; in den Fassungen vom 28. Februar 2023 und 31. Oktober 2026 kennt das RIS keinen § 133b). Davor gibt das Modul dazu ‚nicht geregelt‘ aus. § 133 ist in der heutigen Fassung seit 1. Jänner 2011 gelesen.

Zitate:
* **§ 133 StVG:**
  * § 133 Abs 1: „Stellt sich nachträglich heraus, daß die Einleitung des Strafvollzuges wegen Vollzugsuntauglichkeit aufzuschieben gewesen wäre, und bestehen die dafür maßgebenden Umstände fort, so ist § 5 dem Sinne nach anzuwenden.“
  * § 133 Abs 2: „Ebenso ist vorzugehen, wenn ein Strafgefangener während der Haft schwer erkrankt, einen Unfall mit schweren Folgen erleidet oder in einen sonstigen schweren körperlichen oder geistigen Schwächezustand verfällt und anzunehmen ist, daß sein Zustand mit naher Lebensgefahr verbunden ist oder für immer oder für lange Zeit fortbestehen wird.“
  * § 133 Abs 3: „Die Entscheidung über den nachträglichen Aufschub steht dem Vollzugsgericht zu (§ 16 Abs. 2 Z 9).“
* **§ 133b StVG:**
  * § 133b Abs 1: „Liegen die Voraussetzungen des § 133a Abs. 1 mit Ausnahme der Z 2 vor, so kann das Vollzugsgericht (§ 16 Abs. 2 Z 10) vom weiteren Vollzug der Strafe auch dann vorläufig absehen, wenn der Verurteilte zur Ausreise verpflichtet ist und es sich nicht um einen EWR-Bürger, Schweizer Bürger, begünstigten Drittstaatsangehörigen oder Inhaber eines Aufenthaltstitels … Daueraufenthalt-EU … eines anderen Mitgliedstaates der Europäischen Union handelt.“
  * § 133b Abs 2: „§ 133a Abs. 2, 3 und 6 ist anzuwenden.“
  * § 133b Abs 3 Satz 1: „Der Anstaltsleiter hat die zuständige Fremdenbehörde vom vorläufigen Absehen nach Abs. 1 zu informieren.“
  * § 133b Abs 3 Satz 2: „Die zuständige Fremdenbehörde hat den Verurteilten von der Justizanstalt zu übernehmen und die Abschiebung sicherzustellen.“
  * § 133b Abs 3 Satz 3: „Diese erfolgt nach den Bestimmungen des Fremdenpolizeigesetzes 2005. Über den Vollzug der Abschiebung hat die zuständige Fremdenbehörde die Justizanstalt sowie das Vollzugsgericht zu informieren.“
  * § 133b Abs 3 Satz 4: „Kann die Abschiebung aus tatsächlichen oder rechtlichen Gründen nicht vollzogen werden oder kommt sie aus sonstigen Gründen nicht zustande oder kehrt der Verurteilte während der Dauer des Einreiseverbotes in das Bundesgebiet zurück, so ist er von den Organen des öffentlichen Sicherheitsdienstes wieder in Haft zu nehmen und in die nächstgelegene Justizanstalt zu überstellen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. und 24. Dezember 2026 (RIS). Rechtssätze: Justiz § 133 4 Treffer, § 133b 0; VwGH und VfGH zu § 133b je 0. Entscheidungstexte zu ‚§ 133 StVG‘: Justiz 71 Treffer (nicht einzeln gelesen), VwGH 0; VfGH nicht durchsucht.
* **§ 133, OGH RS0088473:** »Eine bei Strafantritt vorhanden gewesene Krankheit rechtfertigt eine Beschlußfassung nach § 133 StVG nur dann, wenn sie schon beim Strafantritt Vollzugsuntauglichkeit nach § 5 StVG begründet hat.«
* **§ 133 Abs 1, OGH RS0087459:** Für den nachträglichen Aufschub ist das Vollzugsgericht erst mit dem Strafantritt zuständig; davor gilt § 7 (siehe `StVG.Aufschub.zustaendig`).
* **§ 133, OGH RS0087254:** Die Zuständigkeit als Vollzugsgericht beginnt erst mit dem Strafantritt, nicht mit der Anordnung (Begriffe, `StVG.Begriffe`).
* **§ 133, OGH RS0087419:** betrifft den Strafvollzug an Blinden (nur Überschrift, ohne Regel); nicht einschlägig für die Rechnung.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Einreiseverbot oder Aufenthaltsverbot (§ 133b Abs 3 Satz 4):** Die Wiederinhaftnahme nennt nur die Rückkehr während des Einreiseverbotes; § 133a Abs 5 nennt auch das Aufenthaltsverbot. Das Modell rechnet bei § 133b eine Rückkehr während eines bloßen Aufenthaltsverbotes als ‚nicht geregelt‘.
* **§ 133b Abs 2 und § 133a Abs 6:** Verwiesen wird auf § 133a Abs 6 (Strafe als vollzogen mit Ablauf oder Aufhebung des Verbotes, `strafeGiltAlsVollzogen`); die Fremdenbehörde verständigt davon die Justizanstalt. Ob das auch nach einer neuerlichen Inhaftnahme gilt, sagt der Text nicht (offen).

## Befunde

* **Ausreisepflicht ohne Bereitschaft (`stvgAbsehenAusreiseVoraussetzungen`):** § 133b verlangt die Voraussetzungen des § 133a Abs 1 ohne die Z 2 (Bereitschaft zur Ausreise) und gilt nicht für EWR-Bürger, Schweizer Bürger, begünstigte Drittstaatsangehörige und Inhaber von ‚Daueraufenthalt-EU‘.

**Annahmen:** § 133b Abs 1 rechnet § 133a Abs 1 und 2 über `StVG.BedingteEntlassung.absehen` mit unterstellter Bereitschaft (Z 2 entfällt). Ob Daueraufenthalt, Verbot und Hindernisse vorliegen, sind Eingaben. ‚Ausgeschlossen‘ gibt das Modul nur aus, wo der Text verbietet oder begrenzt; ordnet ein Satz etwas nur an oder räumt er es ein, ist der andere Fall ‚nicht geregelt‘.

## Nicht modelliert

* @nicht-modelliert p133b/abs3/satz2: Übernahme und Abschiebung durch die Fremdenbehörde; Zuständigkeitssatz ohne zusätzliche Voraussetzung
* Die Verständigungen der Fremdenbehörde nach § 133a Abs 3 Satz 1 und Abs 6 Satz 1 (über § 133b Abs 2 anzuwenden; Zuständigkeitssätze ohne eigene Voraussetzung).
* Die Abschiebung nach dem Fremdenpolizeigesetz 2005 und die Information der Justizanstalt und des Vollzugsgerichts über ihren Vollzug.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 133, 133b StVG (nachträglicher Aufschub, vorläufiges Absehen bei Ausreisepflicht), OGH RS0088473, RS0087459 | `stvgNachtraeglicherAufschub`, `stvgAbsehenAusreiseVoraussetzungen`, `stvgAbsehenAusreiseFolgen`

namespace AustrianLawLean.StVG.AbsehenAusreise

open AustrianLawLean.Grundlagen
open AustrianLawLean.AVG.Fristen (Tag)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StVG.PflichtenGefangener (Folge)
open AustrianLawLean.StVG.Geltung
open AustrianLawLean.StVG.Strafzeit (Vollzug)
open AustrianLawLean.StVG.BedingteEntlassung (Absehen absehen)

/-! ## § 133 -/

/-- § 133 Abs 1: Stellt sich nachträglich heraus, dass die Einleitung wegen Vollzugsuntauglichkeit aufzuschieben gewesen wäre, und dauern die Umstände an, gilt § 5 dem Sinne nach.
@key p133/abs1 -/
def nachtraeglichWegenUntauglichkeit (haetteAufgeschobenWerdenMuessen umstaendeDauernAn : Wertung) : Folge :=
  Folge.angeordnet (Wertung.und haetteAufgeschobenWerdenMuessen umstaendeDauernAn)

/-- § 133 Abs 2: Ebenso bei schwerer Erkrankung, Unfall mit schweren Folgen oder sonstigem schweren Schwächezustand während der Haft, wenn naher Lebensgefahr oder langer
    Fortbestand anzunehmen ist.
@key p133/abs2 -/
def nachtraeglichWegenErkrankung (schwerErkrankt unfallMitSchwerenFolgen sonstigerSchwererSchwaechezustand naheLebensgefahr fortbestandFuerLange : Wertung) : Folge :=
  Folge.angeordnet (Wertung.und (Wertung.oder schwerErkrankt (Wertung.oder unfallMitSchwerenFolgen sonstigerSchwererSchwaechezustand))
    (Wertung.oder naheLebensgefahr fortbestandFuerLange))

/-- § 133 Abs 3: Über den nachträglichen Aufschub entscheidet das Vollzugsgericht (§ 16 Abs 2 Z 9); ein Aufschub nach § 133 setzt Strafantritt voraus (davor § 7, RS0087459).
@key p133/abs3 -/
def nachtraeglicherAufschubBeimVollzugsgericht (strafeAngetreten : Bool) : Folge := Folge.nurWenn (Wertung.ofBool strafeAngetreten)

/-! ## § 133b -/

/-- Stichtag: § 133b gilt seit 1. November 2026. -/
def p133bAb : Datum := ⟨2026, 11, 1⟩

/-- § 133b Abs 1: Vorläufiges Absehen trotz Ausreisepflicht: die Voraussetzungen des § 133a Abs 1 ohne Z 2 (mit Abs 2), Ausreisepflicht und kein ausgenommener Status.
    ‚Besteht‘ heißt hier nur: Das Vollzugsgericht darf (‚kann‘) absehen; anders als bei § 133a gibt es keine Pflicht. Vor dem 1. November 2026: nicht geregelt. Keine Antwort,
    wenn der Strafantritt vor dem 1. Jänner 2000 liegt.
@key p133b/abs1
@key p133b/abs2 -/
def vorlaeufigAbsehen (tag : Datum) (v : Vollzug) (t : Tag) (verbot hindernisfrei listendelikt schwereVerlangtVollzug ausreisepflichtig
    ausgenommenerStatus : Bool) : Option Folge :=
  if !tageRechenbar [v.antritt] then none
  else some (
    if Datum.lt tag p133bAb then .nichtGeregelt
    else if !ausreisepflichtig || ausgenommenerStatus then .nichtGeregelt
    else match absehen v t verbot true hindernisfrei listendelikt schwereVerlangtVollzug with
      | .vorlaeufigAbzusehen => .besteht
      | .ausgeschlossenWegenSchwereDerTat => .ausgeschlossen
      | _ => .nichtGeregelt)

/-- § 133b Abs 2 mit § 133a Abs 3 Satz 2: Der Anstaltsleiter informiert Gefangene mit Einreise- oder Aufenthaltsverbot, die die Voraussetzungen innerhalb des nächsten
    Vierteljahres erreichen.
@key p133b/abs2 -/
def informationDesGefangenen (tag : Datum) (verbot erreichtVoraussetzungenImNaechstenVierteljahr : Bool) : Folge :=
  if Datum.lt tag p133bAb then .nichtGeregelt else Folge.angeordnet (Wertung.ofBool (verbot && erreichtVoraussetzungenImNaechstenVierteljahr))

/-- § 133b Abs 3 Satz 1: Der Anstaltsleiter informiert die Fremdenbehörde vom vorläufigen Absehen.
@key p133b/abs3/satz1 -/
def fremdenbehoerdeInformieren (tag : Datum) (abgesehen : Bool) : Folge :=
  if Datum.lt tag p133bAb then .nichtGeregelt else Folge.angeordnet (Wertung.ofBool abgesehen)

/-- § 133b Abs 3 Satz 3: Die Abschiebung richtet sich nach dem FPG; über ihren Vollzug hat die Fremdenbehörde Justizanstalt und Vollzugsgericht zu informieren.
@key p133b/abs3/satz3 -/
def ueberAbschiebungInformieren (tag : Datum) (abschiebungVollzogen : Bool) : Folge :=
  if Datum.lt tag p133bAb then .nichtGeregelt else Folge.angeordnet (Wertung.ofBool abschiebungVollzogen)

/-- § 133b Abs 2 mit § 133a Abs 6 Satz 2: Mit Ablauf oder Aufhebung des Einreise- oder Aufenthaltsverbotes gilt die Freiheitsstrafe als vollzogen, wenn vom Vollzug
    vorläufig abgesehen wurde. Lesart: Wurde der Verurteilte vorher wieder in Haft genommen (§ 133b Abs 3 Satz 4), ist offen, ob das noch gilt.
@key p133b/abs2 -/
def strafeGiltAlsVollzogen (tag : Datum) (vorlaeufigAbgesehen verbotAbgelaufenOderAufgehoben wiederInHaftGenommen : Bool) : Folge :=
  if Datum.lt tag p133bAb then .nichtGeregelt
  else if !(vorlaeufigAbgesehen && verbotAbgelaufenOderAufgehoben) then .nichtGeregelt
  else if wiederInHaftGenommen then .offen
  else .besteht

/-- Warum jemand wieder in Haft kommen kann. -/
inductive Rueckkehr where
  /-- Die Abschiebung kann nicht vollzogen werden oder kommt aus sonstigen Gründen nicht zustande. -/
  | abschiebungScheitert
  /-- Rückkehr während der Dauer eines Einreiseverbotes. -/
  | rueckkehrWaehrendEinreiseverbot
  /-- Rückkehr während eines bloßen Aufenthaltsverbotes (§ 133b Abs 3 nennt es nicht). -/
  | rueckkehrWaehrendAufenthaltsverbot
  /-- Rückkehr nach Ablauf des Verbotes. -/
  | rueckkehrNachAblauf
  deriving DecidableEq, Repr

/-- § 133b Abs 3 Satz 4: Wann ist der Verurteilte wieder in Haft zu nehmen und zu überstellen?
@key p133b/abs3/satz4 -/
def wiederInHaft (tag : Datum) (r : Rueckkehr) : Folge :=
  if Datum.lt tag p133bAb then .nichtGeregelt
  else match r with
    | .abschiebungScheitert | .rueckkehrWaehrendEinreiseverbot => .besteht
    | .rueckkehrWaehrendAufenthaltsverbot | .rueckkehrNachAblauf => .nichtGeregelt

/-! ## Grenzfälle -/

/-- § 133: Aufschub nach Strafantritt. -/
theorem stvgNachtraeglicherAufschub :
    nachtraeglichWegenUntauglichkeit .ja .ja = .besteht ∧ nachtraeglichWegenUntauglichkeit .ja .nein = .nichtGeregelt
      ∧ nachtraeglichWegenUntauglichkeit .nein .ja = .nichtGeregelt ∧ nachtraeglichWegenUntauglichkeit .offen .ja = .offen
      ∧ nachtraeglichWegenErkrankung .ja .nein .nein .ja .nein = .besteht ∧ nachtraeglichWegenErkrankung .nein .ja .nein .nein .ja = .besteht
      ∧ nachtraeglichWegenErkrankung .nein .nein .ja .nein .ja = .besteht ∧ nachtraeglichWegenErkrankung .nein .nein .nein .ja .ja = .nichtGeregelt
      ∧ nachtraeglichWegenErkrankung .ja .ja .ja .nein .nein = .nichtGeregelt
      ∧ nachtraeglicherAufschubBeimVollzugsgericht true = .nichtAusgeschlossen ∧ nachtraeglicherAufschubBeimVollzugsgericht false = .ausgeschlossen := by decide

/-- § 133b Abs 1: Ausreisepflicht und Status, Voraussetzungen des § 133a ohne Bereitschaft; 12 Monate Strafzeit ab 1. Jänner 2026 (zwei Drittel erreicht) und ab 1. April 2026 (nur die Hälfte). -/
theorem stvgAbsehenAusreiseVoraussetzungen :
    let v : Vollzug := { antritt := ⟨2026, 1, 1⟩, strafzeit := ⟨12, 0⟩ }
    let v2 : Vollzug := { antritt := ⟨2026, 4, 1⟩, strafzeit := ⟨12, 0⟩ }
    let t := Datum.toTag ⟨2026, 11, 2⟩
    vorlaeufigAbsehen ⟨2026, 11, 2⟩ v t true true false false true false = some .besteht
      ∧ vorlaeufigAbsehen ⟨2026, 11, 2⟩ v t true true false false false false = some .nichtGeregelt
      ∧ vorlaeufigAbsehen ⟨2026, 11, 2⟩ v t true true false false true true = some .nichtGeregelt
      ∧ vorlaeufigAbsehen ⟨2026, 11, 2⟩ v t false true false false true false = some .nichtGeregelt
      ∧ vorlaeufigAbsehen ⟨2026, 11, 2⟩ v t true false false false true false = some .nichtGeregelt
      ∧ vorlaeufigAbsehen ⟨2026, 11, 2⟩ v t true true true true true false = some .besteht
      ∧ vorlaeufigAbsehen ⟨2026, 11, 2⟩ v2 t true true true true true false = some .ausgeschlossen
      ∧ vorlaeufigAbsehen ⟨2026, 11, 2⟩ v2 t true true true false true false = some .besteht
      ∧ vorlaeufigAbsehen ⟨2026, 11, 2⟩ v2 t true true false true true false = some .besteht
      ∧ vorlaeufigAbsehen ⟨2026, 11, 2⟩ v (Datum.toTag ⟨2026, 3, 1⟩) true true false false true false = some .nichtGeregelt
      ∧ vorlaeufigAbsehen ⟨2026, 10, 31⟩ v t true true false false true false = some .nichtGeregelt := by decide

/-- § 133a Abs 6 Satz 2: Mit Ablauf des Verbotes gilt die Strafe als vollzogen. -/
theorem stvgAbsehenAusreiseVollzogen :
    strafeGiltAlsVollzogen ⟨2026, 11, 1⟩ true true false = .besteht ∧ strafeGiltAlsVollzogen ⟨2026, 11, 1⟩ false true false = .nichtGeregelt
      ∧ strafeGiltAlsVollzogen ⟨2026, 11, 1⟩ true false false = .nichtGeregelt ∧ strafeGiltAlsVollzogen ⟨2026, 11, 1⟩ true true true = .offen
      ∧ strafeGiltAlsVollzogen ⟨2026, 10, 31⟩ true true false = .nichtGeregelt := by decide

/-- Strafantritt vor dem 1. Jänner 2000: keine Antwort. -/
theorem stvgAbsehenAusreiseVorZweitausend :
    vorlaeufigAbsehen ⟨2026, 11, 2⟩ { antritt := ⟨1999, 12, 31⟩, strafzeit := ⟨360, 0⟩ } 0 true true false false true false = none
      ∧ vorlaeufigAbsehen ⟨2026, 11, 2⟩ { antritt := ⟨2000, 1, 1⟩, strafzeit := ⟨12, 0⟩ } 0 true true false false true false = some .nichtGeregelt := by decide

/-- § 133b Abs 2 und 3: Information und Wiederinhaftnahme. -/
theorem stvgAbsehenAusreiseFolgen :
    informationDesGefangenen ⟨2026, 11, 1⟩ true true = .besteht ∧ informationDesGefangenen ⟨2026, 11, 1⟩ false true = .nichtGeregelt
      ∧ informationDesGefangenen ⟨2026, 11, 1⟩ true false = .nichtGeregelt ∧ informationDesGefangenen ⟨2026, 10, 31⟩ true true = .nichtGeregelt
      ∧ fremdenbehoerdeInformieren ⟨2026, 11, 1⟩ true = .besteht ∧ fremdenbehoerdeInformieren ⟨2026, 11, 1⟩ false = .nichtGeregelt
      ∧ fremdenbehoerdeInformieren ⟨2026, 10, 31⟩ true = .nichtGeregelt
      ∧ ueberAbschiebungInformieren ⟨2026, 11, 1⟩ true = .besteht ∧ ueberAbschiebungInformieren ⟨2026, 11, 1⟩ false = .nichtGeregelt
      ∧ ueberAbschiebungInformieren ⟨2026, 10, 31⟩ true = .nichtGeregelt
      ∧ wiederInHaft ⟨2026, 11, 1⟩ .abschiebungScheitert = .besteht ∧ wiederInHaft ⟨2026, 11, 1⟩ .rueckkehrWaehrendEinreiseverbot = .besteht
      ∧ wiederInHaft ⟨2026, 11, 1⟩ .rueckkehrWaehrendAufenthaltsverbot = .nichtGeregelt ∧ wiederInHaft ⟨2026, 11, 1⟩ .rueckkehrNachAblauf = .nichtGeregelt
      ∧ wiederInHaft ⟨2026, 10, 31⟩ .abschiebungScheitert = .nichtGeregelt := by decide

/-- Der erste Tag der Geltung des § 133b. -/
theorem stvgAbsehenAusreiseStichtag :
    vorlaeufigAbsehen ⟨2026, 11, 1⟩ { antritt := ⟨2026, 1, 1⟩, strafzeit := ⟨12, 0⟩ } (Datum.toTag ⟨2026, 11, 1⟩) true true false false true false = some .besteht := by decide

end AustrianLawLean.StVG.AbsehenAusreise
