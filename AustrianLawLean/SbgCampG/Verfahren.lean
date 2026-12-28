import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Campingplatzgesetz (S.CampG): Bewilligungsfrist, Einstellung, Erlöschen, Wohnmobil-Campingplätze und Übergang (§ 7 Abs 2, § 11 Abs 3, § 12, § 12a Abs 4 und 6, § 16 Abs 12)

Fassung: RIS, Landesrecht Salzburg, Fassung vom 25. Dezember 2026, CC BY 4.0. Salzburger Campingplatzgesetz (Gesetzesnummer `20000849`). § 7 `LSB40014882`, § 12 `LSB40014887` (beide seit 1. 7. 2013), § 11 `LSB40031104`, § 12a `LSB40031107` (seit 1. 8. 2026), § 16 `LSB40031106`. Gelesene frühere Fassungen von § 11: `LSB40014886` (2013) und `LSB40026100` (bis 31. 7. 2026, ohne Z 4).

Zitate (wörtlich):
* **§ 7 Abs 2 S.CampG:** „Die Bewilligung erlischt, wenn das Vorhaben nicht binnen fünf Jahren nach Eintritt der Rechtkraft verwirklicht ist.“
* **§ 12 Abs 3 S.CampG:** „Die Fristen gemäß Abs 1 lit c und Abs 2 können über Ansuchen einmalig um zwei Jahre verlängert werden, wenn dafür besonders berücksichtigungswürdige Gründe glaubhaft gemacht werden.“
* **§ 12a Abs 4 S.CampG:** „Das Aufstellen von Zelten, Wohnwägen und Mobilheimen sowie des handelsüblichen Zubehörs dazu ist nicht gestattet.“
* **§ 12a Abs 6 S.CampG (zweiter Satz):** „Wird innerhalb von vier Wochen ab vollständiger Anzeige der Betrieb nicht untersagt oder teilt die Behörde schon vorher schriftlich mit, dass eine Untersagung des Betriebs nicht beabsichtigt ist, darf mit dem Betrieb begonnen werden.“
* **§ 16 Abs 12 S.CampG (zweiter Satz):** „Bis zur rechtskräftigen Entscheidung über das fristgerecht eingebrachte Ansuchen gilt der Betrieb des Campingplatzes als vorläufig zulässig.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Das Gesetz gilt seit 1. Juli 2013 (§ 16 Abs 1). § 11 Abs 3 Z 4 und § 12a gelten seit 1. August 2026 (LGBl Nr 64/2026, § 16 Abs 10); am 1. August 2026 anhängige Verfahren führen das alte Recht (§ 16 Abs 11).

## Rechtsprechung

Abgefragt am 25. Dezember 2026 im RIS (VwGH, VfGH und LVwG, Suchwort ‚Campingplatzgesetz‘). Zu den hier modellierten Bestimmungen keine Entscheidung gefunden (die VwGH- und LVwG-Treffer zu Salzburg betreffen § 2 und § 13).

## Befunde

* **Fünf Jahre für das Vorhaben (`vorhaben_fuenf_jahre`).**
* **Das Betriebsrecht erlischt nicht durch Zeitablauf (`erloeschen_nur_mit_bescheid`):** Auch nach mehr als drei Jahren ohne Betrieb erlischt es erst mit dem Feststellungsbescheid.
* **Eine Bestrafung nach der strengsten Gruppe genügt, sonst drei (`z4_schwelle`):** Ab 1. August 2026; die Einstellung ist auch dann nur eine Befugnis, die Behörde kann androhen oder befristen.
* **Vier Wochen für Wohnmobil-Campingplätze (`wohnmobil_vier_wochen`).**
* **Alte Anlagen dürfen während des Verfahrens weiterbetrieben werden (`uebergang_vorlaeufig`):** nur bei Ansuchen bis 1. Dezember 2026. Wer noch kein Ansuchen gestellt hat, ist in der offenen Frist `offen`.

**Angemessene Frist (§ 12 Abs 2):** Die Beseitigung innerhalb der Höchstfrist ist nur rechtzeitig, wenn sie auch die angemessene Frist wahrt; das ist eine Wertung (`beseitigungRechtzeitig`).

**Annahmen (Lesarten):** (1) Ein Fristende an einem Wochenende oder Feiertag: ob es sich verschiebt, ist offen (beide Enden, dazwischen `offen`). (2) Mehr als drei Jahre heißt mehr als 36 angefangene Monate: genau drei Jahre sind 36, jeder Tag darüber beginnt den 37. (3) Bei § 11 Abs 3 Z 4 zählen Bestrafungen für Taten ab dem 1. August 2026 sicher; ältere (nach den damaligen Strafgruppen) sind `offen`. (4) Die Einstellung nach § 11 Abs 3 bleibt Ermessen: `ja` heißt nur, dass ein Grund vorliegt.

## Nicht modelliert

Das Herstellen eines hygienischen Zustandes (§ 12 Abs 2 erster Satz) und das Campieren außerhalb (§ 13, `SbgCampG.Ausserhalb`). Ansuchen, Verhandlung und Anforderungen (§§ 4, 5) stehen in `SbgCampG.Bewilligung`, Betriebsaufnahme, Bestandrechte, Pflichten, der Mängelbehebungsauftrag und Teile der §§ 8 bis 11 in `SbgCampG.Betrieb`, Ausstattung und Untersagungsgründe der Wohnmobil-Campingplätze (§ 12a Abs 2, 3 und 7) in `SbgCampG.Wohnmobil`, die Übergangsregeln für anhängige Verfahren und Bestand (§ 16) in `SbgCampG.Uebergang`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 7 Abs 2, § 11 Abs 3, § 12 Abs 1 bis 3, § 12a Abs 4 und 6, § 16 Abs 12 S.CampG | `vorhaben_fuenf_jahre`, `erloeschen_nur_mit_bescheid`, `z4_schwelle`, `wohnmobil_vier_wochen`, `uebergang_vorlaeufig`

namespace AustrianLawLean.SbgCampG.Verfahren

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende fristendeAvg33)

/-- Inkrafttreten (§ 16 Abs 1). -/
def inKraft : Datum := ⟨2013, 7, 1⟩

/-- Inkrafttreten des LGBl Nr 64/2026 (§ 16 Abs 10). -/
def novelle2026 : Datum := ⟨2026, 8, 1⟩

/-- Ein rechnerisches Ende, mit oder ohne Verschiebung (Annahme 1). -/
def endeMitOderOhne (rechnerisch : Datum) : Ende :=
  Ende.aus rechnerisch.toTag (fristendeAvg33 rechnerisch).toTag

/-! ## Verwirklichung des Vorhabens (§ 7 Abs 2) -/

/-- § 7 Abs 2: ist das am `verwirklicht` fertige Vorhaben innerhalb von fünf Jahren ab Rechtskraft verwirklicht? `offen` für Bewilligungen vor
    dem 1. Juli 2013 (altes Recht). -/
def vorhabenRechtzeitig (rechtskraft verwirklicht : Datum) : Wertung :=
  if Datum.lt rechtskraft inKraft || Datum.lt verwirklicht inKraft then .offen
  else (endeMitOderOhne (Datum.plusJahre rechtskraft 5)).rechtzeitig verwirklicht.toTag

theorem vorhaben_fuenf_jahre :
    vorhabenRechtzeitig ⟨2021, 3, 1⟩ ⟨2026, 3, 1⟩ = .ja ∧ vorhabenRechtzeitig ⟨2021, 3, 1⟩ ⟨2026, 3, 3⟩ = .nein ∧
      vorhabenRechtzeitig ⟨2021, 3, 1⟩ ⟨2026, 3, 2⟩ = .offen ∧ vorhabenRechtzeitig ⟨2012, 3, 1⟩ ⟨2013, 3, 1⟩ = .offen := by
  decide +kernel

/-! ## Einstellung des Betriebs (§ 11 Abs 3) -/

/-- Die Gründe für eine Einstellung. -/
structure Gruende where
  /-- Z 1: einem Mängelbehebungsauftrag nicht fristgerecht entsprochen. -/
  auftragNichtEntsprochen : Bool
  /-- Z 2: notwendig zur Abwehr von Gefahren für Gäste oder ihre Sachen. (Wertung.) -/
  gefahr : Wertung
  /-- Z 3: keine Bewilligung oder wesentlich abgewichen. -/
  ohneBewilligung : Bool
  /-- Ein Wohnmobil-Campingplatz braucht keine Bewilligung (§ 12a Abs 1): Z 3 greift dann nicht, außer im Altverfahren (§ 16 Abs 11). -/
  wohnmobilPlatz : Bool
  /-- Z 4: Bestrafungen (ohne getilgte, § 55 VStG) mit Rahmen 10 000 Euro für Taten ab dem 1. August 2026. -/
  strafen10 : Nat
  /-- Z 4: Bestrafungen mit Rahmen 25 000 Euro für Taten ab dem 1. August 2026. -/
  strafen25 : Nat
  /-- Z 4: Bestrafungen für ältere Taten. -/
  aeltereStrafen : Nat
  /-- Z 4: ist weiteres vorschriftswidriges Verhalten zu befürchten? (Wertung.) -/
  weiteresBefuerchtet : Wertung

/-- Z 4 ohne die Befürchtung: drei Strafen der mittleren oder eine der strengsten Gruppe; `offen`, wenn nur ältere Strafen die Schwelle erreichen
    könnten (Annahme 3). -/
def z4Schwelle (g : Gruende) : Wertung :=
  if 1 ≤ g.strafen25 || 3 ≤ g.strafen10 then .ja
  else if 0 < g.aeltereStrafen then .offen else .nein

/-- § 11 Abs 3: liegt ein Grund vor, die Einstellung anzuordnen? `none` vor 2013. `verfahrenAlt`: das Verfahren war am 1. August 2026
    anhängig (§ 16 Abs 11); dann gelten weder Z 4 noch die Wohnmobil-Ausnahme des § 12a, wie vor dem 1. August 2026. -/
def einstellungsgrund (stichtag : Datum) (verfahrenAlt : Bool) (g : Gruende) : Option Wertung :=
  if Datum.lt stichtag inKraft then none
  else
    let ohne := g.ohneBewilligung && !(g.wohnmobilPlatz && !Datum.lt stichtag novelle2026 && !verfahrenAlt)
    let alt := Wertung.oder (Wertung.ofBool (g.auftragNichtEntsprochen || ohne)) g.gefahr
    some (if Datum.lt stichtag novelle2026 || verfahrenAlt then alt
      else alt.oder ((z4Schwelle g).und g.weiteresBefuerchtet))

/-- Ein Betrieb ohne jeden Grund. -/
def musterGruende : Gruende := ⟨false, .nein, false, false, 0, 0, 0, .ja⟩

theorem z4_schwelle :
    einstellungsgrund ⟨2026, 9, 1⟩ false { musterGruende with strafen10 := 2 } = some .nein ∧
      einstellungsgrund ⟨2026, 9, 1⟩ false { musterGruende with strafen10 := 3 } = some .ja ∧
      einstellungsgrund ⟨2026, 9, 1⟩ false { musterGruende with strafen25 := 1 } = some .ja ∧
      einstellungsgrund ⟨2026, 9, 1⟩ false { musterGruende with strafen25 := 1, weiteresBefuerchtet := .nein } = some .nein ∧
      einstellungsgrund ⟨2026, 7, 31⟩ false { musterGruende with strafen25 := 1 } = some .nein ∧
      einstellungsgrund ⟨2026, 9, 1⟩ true { musterGruende with strafen25 := 1 } = some .nein ∧
      einstellungsgrund ⟨2026, 9, 1⟩ false { musterGruende with aeltereStrafen := 3 } = some .offen ∧
      einstellungsgrund ⟨2013, 6, 30⟩ false musterGruende = none ∧
      einstellungsgrund ⟨2013, 7, 1⟩ false musterGruende = some .nein ∧
      einstellungsgrund ⟨2026, 8, 1⟩ false { musterGruende with strafen25 := 1 } = some .ja := by
  decide +kernel

theorem andere_gruende :
    einstellungsgrund ⟨2015, 1, 1⟩ false { musterGruende with auftragNichtEntsprochen := true } = some .ja ∧
      einstellungsgrund ⟨2015, 1, 1⟩ false { musterGruende with ohneBewilligung := true } = some .ja ∧
      einstellungsgrund ⟨2015, 1, 1⟩ false { musterGruende with gefahr := .offen } = some .offen ∧
      einstellungsgrund ⟨2026, 9, 1⟩ false { musterGruende with ohneBewilligung := true, wohnmobilPlatz := true } = some .nein ∧
      einstellungsgrund ⟨2015, 1, 1⟩ false musterGruende = some .nein := by
  decide +kernel

/-- § 16 Abs 10 und 11, Grenztage: Der Wohnmobilplatz ohne Bewilligung ist bis 31. Juli 2026 ein Grund nach Z 3, ab 1. August 2026 nur im
    Altverfahren. -/
theorem altverfahren_grenze :
    einstellungsgrund ⟨2026, 7, 31⟩ false { musterGruende with ohneBewilligung := true, wohnmobilPlatz := true } = some .ja ∧
      einstellungsgrund ⟨2026, 7, 31⟩ true { musterGruende with ohneBewilligung := true, wohnmobilPlatz := true } = some .ja ∧
      einstellungsgrund ⟨2026, 8, 1⟩ false { musterGruende with ohneBewilligung := true, wohnmobilPlatz := true } = some .nein ∧
      einstellungsgrund ⟨2026, 8, 1⟩ true { musterGruende with ohneBewilligung := true, wohnmobilPlatz := true } = some .ja := by
  decide +kernel

/-! ## Erlöschen des Betriebsrechts (§ 12) -/

/-- § 12 Abs 1: warum das Betriebsrecht erlöschen kann. `nichtAusgeuebt` zählt angefangene Monate (drei Jahre und ein Tag sind 37), `verlaengert` die Verlängerung nach Abs 3. -/
inductive Anlass where
  | verzicht
  | einstellungAngeordnet (gaenzlich befristet : Bool)
  | nichtAusgeuebt (monate : Nat) (bescheid verlaengert : Bool)
  deriving DecidableEq, Repr

/-- § 12 Abs 1: ist das Betriebsrecht erloschen? Bei einer nur teilweisen oder befristeten Einstellung (§ 11 Abs 3) sagt lit b nichts Näheres:
    `offen`. -/
def betriebsrechtErloschen : Anlass → Wertung
  | .verzicht => .ja
  | .einstellungAngeordnet gaenzlich befristet => if gaenzlich && !befristet then .ja else .offen
  | .nichtAusgeuebt monate bescheid verlaengert => Wertung.ofBool (bescheid && decide ((if verlaengert then 60 else 36) < monate))

theorem erloeschen_nur_mit_bescheid :
    betriebsrechtErloschen (.nichtAusgeuebt 120 false false) = .nein ∧ betriebsrechtErloschen (.nichtAusgeuebt 36 true false) = .nein ∧
      betriebsrechtErloschen (.nichtAusgeuebt 37 true false) = .ja ∧ betriebsrechtErloschen (.nichtAusgeuebt 60 true true) = .nein ∧
      betriebsrechtErloschen (.nichtAusgeuebt 61 true true) = .ja ∧ betriebsrechtErloschen .verzicht = .ja := by
  decide

theorem erloeschen_durch_einstellung :
    betriebsrechtErloschen (.einstellungAngeordnet true false) = .ja ∧ betriebsrechtErloschen (.einstellungAngeordnet false false) = .offen ∧
      betriebsrechtErloschen (.einstellungAngeordnet true true) = .offen := by
  decide

/-- § 12 Abs 2 und 3: sind die Einrichtungen am `beseitigt` rechtzeitig entfernt? Sie sind binnen angemessener Frist, längstens binnen drei
    (verlängert fünf) Jahren ab Erlöschen zu beseitigen. `binnenAngemessenerFrist`: hat die Beseitigung die im Einzelfall angemessene Frist
    gewahrt? (Wertung.) Nach der Höchstfrist ist die Antwort `nein`, davor entscheidet diese Wertung. -/
def beseitigungRechtzeitig (erloschen beseitigt : Datum) (verlaengert : Bool) (binnenAngemessenerFrist : Wertung) : Wertung :=
  if Datum.lt erloschen inKraft || Datum.lt beseitigt inKraft then .offen
  else ((endeMitOderOhne (Datum.plusJahre erloschen (if verlaengert then 5 else 3))).rechtzeitig beseitigt.toTag).und binnenAngemessenerFrist

theorem beseitigung_grenze :
    beseitigungRechtzeitig ⟨2023, 4, 10⟩ ⟨2026, 4, 10⟩ false .ja = .ja ∧ beseitigungRechtzeitig ⟨2023, 4, 10⟩ ⟨2026, 4, 13⟩ false .ja = .nein ∧
      beseitigungRechtzeitig ⟨2023, 4, 10⟩ ⟨2024, 1, 10⟩ false .nein = .nein ∧
      beseitigungRechtzeitig ⟨2023, 4, 10⟩ ⟨2024, 1, 10⟩ false .offen = .offen ∧
      beseitigungRechtzeitig ⟨2023, 4, 10⟩ ⟨2026, 4, 13⟩ false .offen = .nein ∧
      beseitigungRechtzeitig ⟨2023, 4, 10⟩ ⟨2028, 4, 10⟩ true .ja = .ja ∧ beseitigungRechtzeitig ⟨2023, 4, 10⟩ ⟨2028, 4, 11⟩ true .ja = .nein ∧
      beseitigungRechtzeitig ⟨2013, 7, 1⟩ ⟨2013, 7, 1⟩ false .ja = .ja ∧
      beseitigungRechtzeitig ⟨2012, 1, 1⟩ ⟨2014, 1, 1⟩ false .ja = .offen ∧
      beseitigungRechtzeitig ⟨2014, 1, 1⟩ ⟨2012, 1, 1⟩ false .ja = .offen := by
  decide +kernel

/-! ## Wohnmobil-Campingplätze (§ 12a) -/

/-- Was aufgestellt werden soll. -/
inductive Unterkunft where
  /-- `festerTank`: mit fest verbautem, geschlossenem Abwasser- und Fäkaltank oder Kassettentoilette (§ 2 Z 2a). -/
  | wohnmobil (festerTank : Bool)
  | zelt
  | wohnwagen
  | mobilheim
  | zubehoer
  deriving DecidableEq, Repr

/-- § 12a Abs 4 und § 2 Z 2a: darf die Unterkunft auf einem Wohnmobil-Campingplatz aufgestellt werden? Zubehör meint das zu Zelten, Wohnwagen und
    Mobilheimen. Ein Wohnmobil ohne festen Tank oder Kassettentoilette liegt außerhalb des Zwecks des Platzes, ein Verbot steht nicht da: `offen`.
    `none` vor dem 1. August 2026 (den Abschnitt gibt es seit dann). -/
def aufWohnmobilPlatz (stichtag : Datum) (u : Unterkunft) : Option Wertung :=
  if Datum.lt stichtag novelle2026 then none else some (match u with
    | .wohnmobil true => .ja
    | .wohnmobil false => .offen
    | _ => .nein)

theorem wohnmobil_nur_wohnmobil :
    aufWohnmobilPlatz ⟨2026, 9, 1⟩ (.wohnmobil true) = some .ja ∧ aufWohnmobilPlatz ⟨2026, 9, 1⟩ (.wohnmobil false) = some .offen ∧
      aufWohnmobilPlatz ⟨2026, 9, 1⟩ .zelt = some .nein ∧ aufWohnmobilPlatz ⟨2026, 9, 1⟩ .wohnwagen = some .nein ∧
      aufWohnmobilPlatz ⟨2026, 9, 1⟩ .mobilheim = some .nein ∧ aufWohnmobilPlatz ⟨2026, 9, 1⟩ .zubehoer = some .nein ∧
      aufWohnmobilPlatz ⟨2026, 7, 31⟩ .zelt = none := by
  decide

/-- Vier Wochen ab vollständiger Anzeige. -/
def vierWochen (vollstaendig : Datum) : Ende :=
  endeMitOderOhne (Datum.plusTage vollstaendig 28)

/-- § 12a Abs 6: darf mit dem Betrieb begonnen werden? `untersagtAm` ist die Zustellung einer Untersagung, `mitgeteiltAm` die schriftliche
    Mitteilung, dass keine Untersagung beabsichtigt ist. Eine nach der Frist zugestellte Untersagung ist `offen`. `none` vor dem 1. August 2026. -/
def betriebsbeginn (vollstaendig tag : Datum) (untersagtAm mitgeteiltAm : Option Datum) : Option Wertung :=
  if Datum.lt vollstaendig novelle2026 then none
  else some (
    if Datum.lt tag vollstaendig then .nein
    else
      let mitgeteilt := match mitgeteiltAm with | some m => Datum.le m tag | none => false
      let frist := (vierWochen vollstaendig).rechtzeitig tag.toTag
      let ablauf : Wertung := match frist with | .ja => .nein | .nein => .ja | .offen => .offen
      let nurMitteilung := if mitgeteilt then Wertung.ja else ablauf
      match untersagtAm with
      | some u =>
        if Datum.le u tag then
          match (vierWochen vollstaendig).rechtzeitig u.toTag with
          | .ja => .nein
          | _ => .offen
        else nurMitteilung
      | none => nurMitteilung)

theorem wohnmobil_vier_wochen :
    betriebsbeginn ⟨2026, 9, 7⟩ ⟨2026, 10, 5⟩ none none = some .nein ∧
      betriebsbeginn ⟨2026, 9, 7⟩ ⟨2026, 10, 6⟩ none none = some .ja ∧
      betriebsbeginn ⟨2026, 9, 7⟩ ⟨2026, 9, 10⟩ none (some ⟨2026, 9, 10⟩) = some .ja ∧
      betriebsbeginn ⟨2026, 9, 7⟩ ⟨2026, 11, 1⟩ (some ⟨2026, 9, 30⟩) none = some .nein ∧
      betriebsbeginn ⟨2026, 9, 7⟩ ⟨2026, 11, 1⟩ (some ⟨2026, 10, 30⟩) none = some .offen ∧
      betriebsbeginn ⟨2026, 7, 31⟩ ⟨2026, 9, 1⟩ none none = none := by
  decide +kernel

/-! ## Übergang für bisher bewilligungsfreie Anlagen (§ 16 Abs 12) -/

/-- Die vier Monate ab dem 1. August 2026: 1. Dezember 2026, ein Dienstag. -/
def ansuchenEnde : Datum := Datum.plusMonate novelle2026 4

/-- § 16 Abs 12: ist der Betrieb einer am 1. August 2026 bestehenden, bisher bewilligungsfreien Anlage, die jetzt ein Campingplatz ist, am
    Stichtag vorläufig zulässig? `angesucht` der Tag des Ansuchens, `entschieden` der Tag der Rechtskraft der Entscheidung. `none` außerhalb der
    Regel (kein solcher Altbetrieb oder vor dem 1. August 2026). -/
def vorlaeufigZulaessig (altbetrieb : Bool) (tag : Datum) (angesucht entschieden : Option Datum) : Option Wertung :=
  if !altbetrieb || Datum.lt tag novelle2026 then none
  else some (
    match angesucht with
    | some a =>
      if Datum.lt ansuchenEnde a then (if Datum.lt ansuchenEnde tag then .nein else .offen)
      else match entschieden with
        | some e => if Datum.lt e tag then .nein else .ja
        | none => .ja
    | none => if Datum.lt ansuchenEnde tag then .nein else .offen)

theorem uebergang_vorlaeufig :
    ansuchenEnde = ⟨2026, 12, 1⟩ ∧
      vorlaeufigZulaessig true ⟨2027, 3, 1⟩ (some ⟨2026, 12, 1⟩) none = some .ja ∧
      vorlaeufigZulaessig true ⟨2027, 3, 1⟩ (some ⟨2026, 12, 2⟩) none = some .nein ∧
      vorlaeufigZulaessig true ⟨2026, 11, 30⟩ (some ⟨2026, 12, 2⟩) none = some .offen ∧
      vorlaeufigZulaessig true ⟨2027, 3, 1⟩ (some ⟨2026, 10, 1⟩) (some ⟨2027, 2, 1⟩) = some .nein ∧
      vorlaeufigZulaessig true ⟨2026, 11, 30⟩ none none = some .offen ∧
      vorlaeufigZulaessig true ⟨2026, 12, 2⟩ none none = some .nein ∧
      vorlaeufigZulaessig false ⟨2026, 12, 2⟩ none none = none := by
  decide +kernel

end AustrianLawLean.SbgCampG.Verfahren
