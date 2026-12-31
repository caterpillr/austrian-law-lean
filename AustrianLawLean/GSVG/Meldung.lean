import AustrianLawLean.Grundlagen.Meldefrist

/-!
# GSVG: Meldungen, Auskunft, Strafe und Mittel (§§ 18 bis 24)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, CC BY 4.0. Gesetzesnummer `10008422`. GSVG § 18 (`NOR40182367`), § 19
(`NOR12098486`), § 20 (`NOR40233129`), § 21 (`NOR12098488`), § 22 (`NOR40123278`), § 23 (`NOR40146885`), § 24
(`NOR12098491`). BGBl. I Nr. 147/2026 ändert diese Paragraphen nicht.

Zitate:
* **§ 18 Abs 1 Satz 1 GSVG** (`NOR40182367`): „Die nach diesem Bundesgesetz Pflichtversicherten haben den Eintritt der
  Voraussetzungen für den Beginn und das Ende der Pflichtversicherung binnen einem Monat nach deren Eintritt dem
  Versicherungsträger zu melden.“
* **§ 20 Abs 1 Satz 1 und 2 GSVG:** „binnen zwei Wochen dem zuständigen Versicherungsträger anzuzeigen“ und „jede Aufnahme
  einer Erwerbstätigkeit sowie die Höhe des Erwerbseinkommens und jede Änderung der Höhe des Erwerbseinkommens binnen sieben
  Tagen zu melden“.
* **§ 22 Abs 1 Satz 1 GSVG:** „längstens binnen zwei Wochen wahrheitsgemäß Auskunft zu erteilen.“
* **§ 23 GSVG:** „mit Geld bis zu 440 €, im Falle der Uneinbringlichkeit mit Freiheitsstrafe bis zu zwei Wochen bestraft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VwGH 5. 6. 2024, Ra 2023/08/0078 (ECLI:AT:VWGH:2024:RA2023080078.L07): Die Meldung nach § 18 entscheidet, ob das Ende
nach § 7 Abs 4 Z 1 das Monatsende oder das Jahresende ist. Sonstige Rechtsprechung zu §§ 19 bis 24 nicht abgefragt.

## Spannungen

Keine aus Rechtsprechung oder Materialien belegt.

## Befunde

* **Befund:** Wer selbständig wird und dadurch nach dem GSVG pflichtversichert ist, hat binnen einem Monat zu melden
  (`gsvg_meldung_beispiele`).
* **Pensionsbezieher melden eine Erwerbstätigkeit binnen sieben Tagen (`erwerb_sieben_tage`).**
* **Die Höchststrafe für Meldeverstöße ist 440 Euro, ersatzweise zwei Wochen Haft (`strafrahmen_440`).**

## Mutationstest

`tools/mutiere.py`: 95 Mutanten, 75 gültig, alle getötet. Alle Sätze haben einen brechenden Mutanten.

## Nicht modelliert

* Wer pflichtversichert ist (§§ 2 und 4, siehe `GSVG.Pflicht` und `GSVG.Ausnahmen`), die Vordrucke selbst, die strengere
  Strafe nach anderen Bestimmungen.

@nicht-modelliert p18/abs4/satz1: Verständigungspflicht der Behörde an den Versicherungsträger, keine Pflicht der Versicherten
@nicht-modelliert p18/abs4/satz2: Übermittlung von Gewerberegisterdaten durch die Behörde, keine Pflicht der Versicherten
@nicht-modelliert p22/abs2: Ermächtigung des Trägers zur Anzeige bei Behörden, kein Recht oder Pflicht der Versicherten
@nicht-modelliert p24/t1: Aufzählung der Finanzierungsarten ohne eigene Rechtsfolge; die Beiträge rechnet GSVG.Beitrag

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 18 bis 24 GSVG, VwGH Ra 2023/08/0078 | `gsvg_meldung_beispiele`, `erwerb_sieben_tage`, `strafrahmen_440`

namespace AustrianLawLean.GSVG.Meldung

open AustrianLawLean.Grundlagen (Meldefrist)

/-- § 18 Abs 1 Satz 1: Frist der Meldung von Beginn oder Ende der Pflichtversicherung; `none`, wenn weder die
    Voraussetzungen des Beginns noch die des Endes eingetreten sind.
    @key p18/abs1/satz1 -/
def meldeFrist (beginnEingetreten endeEingetreten : Bool) : Option Meldefrist :=
  if beginnEingetreten || endeEingetreten then some (.monate 1) else none

/-- § 18 Abs 1 Satz 2: Die gleiche Meldepflicht hat der nach § 4 Ausgenommene bei Eintritt oder Wegfall des
    Ausnahmegrundes. `none`: kein solches Ereignis.
    @key p18/abs1/satz2 -/
def meldeFristAusgenommen (ausnahmeEingetreten ausnahmeWeggefallen : Bool) : Option Meldefrist :=
  if ausnahmeEingetreten || ausnahmeWeggefallen then some (.monate 1) else none

/-- § 18 Abs 1 Satz 3: Die Meldung an die Gewerbebehörde nach § 333 Abs 2 GewO 1994 für den Beginn steht der an den Träger
    gleich.
    @key p18/abs1/satz3 -/
def beginnGemeldet (anTraeger anGewerbebehoerde : Bool) : Bool := anTraeger || anGewerbebehoerde

/-- § 18 Abs 2: Alle für das Versicherungsverhältnis bedeutsamen Änderungen sind in derselben Frist bekanntzugeben.
    @key p18/abs2 -/
def meldeFristAenderung (bedeutsam : Bool) : Option Meldefrist := if bedeutsam then some (.monate 1) else none

/-- Wer die Meldung schuldet. -/
inductive Meldepflichtiger where
  | versicherte
  /-- Abs 3: Träger der Einrichtung, in der die Rehabilitationsausbildung erfolgt. -/
  | einrichtung
  | verteidigungsministerium
  | innenministerium
  | pensionsversicherungstraeger
  | krankenversicherungstraeger
  deriving DecidableEq, Repr

/-- Die Gruppen, für die eine andere Stelle meldet. -/
inductive Gruppe where
  | selbstMeldende
  | reha
  | wehrdienst
  | zivildienst
  | uebergangsgeld
  | erziehende
  | wochengeld
  | familienzeit
  deriving DecidableEq, Repr

/-- § 18 Abs 3 und 3a: Meldepflichtige Stelle.
    @key p18/abs3, p18/abs3a/satz1, p18/abs3a/z1, p18/abs3a/z2, p18/abs3a/z3, p18/abs3a/z4, p18/abs3a/z5, p18/abs3a/z6 -/
def meldepflichtiger : Gruppe → Meldepflichtiger
  | .selbstMeldende => .versicherte
  | .reha => .einrichtung
  | .wehrdienst => .verteidigungsministerium
  | .zivildienst => .innenministerium
  | .uebergangsgeld => .pensionsversicherungstraeger
  | .erziehende => .krankenversicherungstraeger
  | .wochengeld => .krankenversicherungstraeger
  | .familienzeit => .krankenversicherungstraeger

/-- § 19: Freiwillig Versicherte (§§ 8, 9, 12) melden bedeutsame Änderungen binnen der Frist des § 18 Abs 1; für die
    mitversicherten Familienangehörigen (§ 10) der Anmeldende.
    @key p19/t1/satz1, p19/t1/satz2 -/
def meldeFristFreiwillig (freiwilligOderMitversichert bedeutsam : Bool) : Option Meldefrist :=
  if freiwilligOderMitversichert && bedeutsam then some (.monate 1) else none

/-- Änderungen nach § 20 Abs 1. -/
inductive Aenderung where
  /-- Änderung der für den Fortbestand der Bezugsberechtigung maßgebenden Verhältnisse. -/
  | verhaeltnisse
  /-- Änderung des Wohnsitzes (auch des Anspruchsberechtigten): stets anzuzeigen, `massgebend` spielt keine Rolle. -/
  | wohnsitz
  /-- Aufnahme einer Erwerbstätigkeit oder Änderung des Erwerbseinkommens während eines Pensionsbezuges (außer Waisen). -/
  | erwerb
  /-- Einkommensänderung aus der jährlichen Rentenanpassung der Kriegsopfer- und Heeresversorgung. -/
  | rentenanpassungVersorgung
  deriving DecidableEq, Repr

/-- § 20 Abs 1 und 2: Anzeige der Leistungs- und Zahlungsempfänger; bei Antragstellern nur, wenn sie nachweislich belehrt
    wurden. `none`: keine Anzeigepflicht nach § 20 (Lesart: die Befreiung des Satz 3 betrifft die Anzeige dieser Änderung).
    @key p20/abs1/satz1, p20/abs1/satz2, p20/abs1/satz3, p20/abs2 -/
def anzeigeFrist (empfaengerOderBelehrterAntragsteller pensionOhneWaisen massgebend : Bool) (a : Aenderung) :
    Option Meldefrist :=
  if !empfaengerOderBelehrterAntragsteller then none
  else match a with
    | .verhaeltnisse => if massgebend then some (.wochen 2) else none
    | .wohnsitz => some (.wochen 2)
    | .erwerb => if pensionOhneWaisen && massgebend then some (.tage 7) else if massgebend then some (.wochen 2) else none
    | .rentenanpassungVersorgung => none

/-- § 21 Abs 1: Eine Meldung ist ordnungsgemäß, wenn sie mit Vordruck erstattet wird oder, auch ohne ihn, schriftlich oder
    elektronisch alle wesentlichen Angaben enthält.
    @key p21/abs1 -/
def ordnungsgemaess (vordruck schriftlichOderElektronisch alleWesentlichenAngaben : Bool) : Bool :=
  vordruck || (schriftlichOderElektronisch && alleWesentlichenAngaben)

/-- § 21 Abs 2: Bestätigung des Einlangens auf Verlangen, wenn der ausgefüllte und freigemachte Vordruck vorgelegt wird.
    @key p21/abs2 -/
def bestaetigungGeschuldet (verlangt vordruckAusgefuelltFrankiert : Bool) : Bool := verlangt && vordruckAusgefuelltFrankiert

/-- § 22 Abs 1, 3 und 4: Auskunft und Belege auf Anfrage binnen zwei Wochen (Abs 1); Abs 3 und 4 verlangen Auskunft zu §§ 27c
    und 29a und nennen selbst keine Frist; auf Anfrage gilt Abs 1 (Lesart). `none`: keine Anfrage.
    @key p22/abs1/satz1, p22/abs1/satz2, p22/abs1/satz3, p22/abs3, p22/abs4 -/
def auskunftFrist (angefragt : Bool) : Option Meldefrist := if angefragt then some (.wochen 2) else none

/-- § 23: Höchstes Strafmaß in Euro und Ersatzfreiheitsstrafe in Wochen, wenn keine strengere Strafe nach anderer
    Bestimmung gilt; `none`: kein Verstoß oder strengere Strafe anderswo.
    @key p23/t1 -/
def hoechststrafe (verstoss strengereAndereStrafe : Bool) : Option (Nat × Nat) :=
  if verstoss && !strengereAndereStrafe then some (440, 2) else none

/-- Befund: Pensionsbezieher melden Erwerbseinkommen binnen sieben Tagen, Änderungen der Verhältnisse binnen zwei Wochen;
    die jährliche Rentenanpassung der Versorgung ist nicht anzuzeigen. -/
theorem erwerb_sieben_tage :
    anzeigeFrist true true true .erwerb = some (.tage 7) ∧ anzeigeFrist true false true .erwerb = some (.wochen 2) ∧
    anzeigeFrist true true true .verhaeltnisse = some (.wochen 2) ∧ anzeigeFrist true true false .verhaeltnisse = none ∧
    anzeigeFrist true true false .wohnsitz = some (.wochen 2) ∧ anzeigeFrist false true true .wohnsitz = none ∧
    anzeigeFrist true true true .rentenanpassungVersorgung = none ∧ anzeigeFrist false true true .erwerb = none := by decide

/-- Befund: Ohne strengere Strafe höchstens 440 Euro, sonst nichts nach § 23. -/
theorem strafrahmen_440 :
    hoechststrafe true false = some (440, 2) ∧ hoechststrafe true true = none ∧ hoechststrafe false false = none := by decide

example : meldeFristAusgenommen true false = some (.monate 1) ∧ meldeFristAusgenommen false true = some (.monate 1) ∧
    meldeFristAusgenommen false false = none ∧ beginnGemeldet false true = true ∧ beginnGemeldet false false = false ∧
    meldeFristAenderung true = some (.monate 1) ∧ meldeFristAenderung false = none := by decide

example : meldepflichtiger .selbstMeldende = .versicherte ∧ meldepflichtiger .reha = .einrichtung ∧
    meldepflichtiger .wehrdienst = .verteidigungsministerium ∧ meldepflichtiger .zivildienst = .innenministerium ∧
    meldepflichtiger .uebergangsgeld = .pensionsversicherungstraeger ∧ meldepflichtiger .erziehende = .krankenversicherungstraeger ∧
    meldepflichtiger .wochengeld = .krankenversicherungstraeger ∧ meldepflichtiger .familienzeit = .krankenversicherungstraeger := by
  decide

example : meldeFristFreiwillig true true = some (.monate 1) ∧ meldeFristFreiwillig false true = none ∧
    meldeFristFreiwillig true false = none ∧ auskunftFrist true = some (.wochen 2) ∧ auskunftFrist false = none ∧
    ordnungsgemaess true false false = true ∧ ordnungsgemaess false true true = true ∧ ordnungsgemaess false true false = false ∧
    bestaetigungGeschuldet true true = true ∧ bestaetigungGeschuldet true false = false := by decide

theorem gsvg_meldung_beispiele :
    meldeFrist true false = some (.monate 1) ∧ meldeFrist false true = some (.monate 1) ∧ meldeFrist false false = none := by
  decide

end AustrianLawLean.GSVG.Meldung
