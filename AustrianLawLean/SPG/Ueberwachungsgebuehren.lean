import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Wer zahlt für die Polizei bei einer Veranstaltung? (§§ 5a, 5b, 27a SPG)

Fassung: RIS, Sicherheitspolizeigesetz (Gesetzesnummer `10005792`), geltende Fassung am 26. Dezember 2026. § 5a (`NOR40060681`) in Kraft ab 1. Juli 2005, § 5b (`NOR12065559`) in Kraft ab 1. August 1996,
§ 27a (`NOR12065560`) in Kraft ab 1. Juli 1996.

* **Besondere Überwachung:** Die Polizei überwacht gefährdete Veranstaltungen, Menschen und Sachen, soweit sich die Verantwortlichen nicht selbst ausreichend schützen.
* **Gebühr:** Sie fällt nur an, wenn die Überwachung mit Bescheid angeordnet oder bewilligt wurde und die Veranstaltung Erwerbszwecken dient, Eintritt kostet oder nicht allen offensteht.
* **Wer zahlt:** In der Regel der Veranstalter. Hat ein anderer die Überwachung beantragt oder schuldhaft verursacht, zahlt dieser.
* **Frei** sind anerkannte Kirchen und Religionsgesellschaften, politische Parteien und ausländische Vertretungen.

## Rechtsprechung

Gesucht in der Judikatur des OGH und des VwGH nach §§ 5a, 5b und 27a SPG; die neuesten und die meistzitierten Rechtssätze gelesen.

* **VwGH 2013/01/0060** (Dokumentnummer `JWR_2013010060_20131217X01`): »Ohne vorherige bescheidmäßige Anordnung besonderer Überwachungsdienste dürfen Überwachungsgebühren daher nicht eingehoben werden«.
* **VwGH Ra 2021/01/0049** (`ECLI:AT:VWGH:2021:RA2021010049.L01`): Überwacht werden gefährdete Vorhaben, Menschen oder Sachen. Sie »sind demnach nicht Gefahrenquelle, sondern Objekt der Gefährdung«.
* **VwGH Ra 2021/01/0049** (`ECLI:AT:VWGH:2021:RA2021010049.L09`): Verschulden heißt wie im Zivilrecht, dass jemand »es an der gehörigen Aufmerksamkeit oder dem gehörigen Fleiß fehlen lassen« hat, und dieses Verhalten muss Ursache der Überwachung sein.
* **VwGH Ra 2021/01/0049** (`ECLI:AT:VWGH:2021:RA2021010049.L08`): Das Verschulden »ist vielmehr erst im Verfahren nach § 5b SPG zu beurteilen«, nicht schon bei der Anordnung.
* **VwGH Ra 2017/01/0301** (Dokumentnummer `JWR_2017010301_20171017L02`): Zwischen Amateur- und Profisport unterscheidet das SPG bei der Anordnung nicht.
* **VwGH Ro 2014/01/0024** (Dokumentnummer `JWR_2014010024_20140522J02`): Wer den Bescheid über die Anordnung rechtskräftig werden lässt, kann sich gegen die Zahl der Beamten bei der Vorschreibung der Gebühr nicht mehr wehren.

## Befunde

* **Ohne Bescheid keine Gebühr** (`spg_gebuehr`): Kommt die Polizei von sich aus, ohne die Überwachung vorher mit Bescheid anzuordnen, kostet das den Veranstalter nichts.
* **Gratis für alle** (`spg_gebuehr`): Ein Fest ohne Eintritt und ohne Erwerbszweck, zu dem jeder kommen darf, ist gebührenfrei. Bei einer geschlossenen Feier ist es anders.
* **Fans des Gastvereins** (`spg_wer_zahlt`): Hat ein anderer die Überwachung verschuldet, zahlt er statt des Veranstalters. Mehrere haften gemeinsam für das Ganze.
* **Wohin das Geld fließt** (`spg_gebuehr_empfaenger`): An den, der die Beamten bezahlt, bei der Bundespolizei also an den Bund und bei der Gemeindewache an die Gemeinde.

## Auslegung

* **Statt oder neben dem Veranstalter:** Nach § 5b Abs 3 Satz 2 sind die Gebühren „von dieser“ anderen Person „zu tragen“. Das Modell liest das so, dass der Veranstalter dann nicht zahlt.
* **Der Veranstalter beantragt selbst:** Dann bleibt es beim Veranstalter; `andererBeantragt` ist nein.

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung wieder.

## Nicht modelliert

* @nicht-modelliert p5a/abs3/satz1: Maßstab für die Höhe der Gebührensätze; die Beträge stehen in Verordnungen.
* @nicht-modelliert p5b/abs2: Parteistellung der Behörde, die die Beamten führt.
* Anordnung der Überwachung mit Bescheid (§ 48a SPG).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5a, 5b, 27a SPG, VwGH 2013/01/0060, Ra 2021/01/0049, Ra 2017/01/0301, Ro 2014/01/0024 | `spg_ueberwachung`, `spg_gebuehr`, `spg_gebuehr_befreit`, `spg_wer_zahlt`, `spg_gebuehr_empfaenger`

namespace AustrianLawLean.SPG.Ueberwachungsgebuehren

open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-- § 27a: Muss die Polizei besonders überwachen? `gefaehrdet`: Vorhaben, Mensch oder Sache ist gefährdet. `schuetztSichSelbst`: Der Verantwortliche sorgt mit zumutbaren Vorkehrungen ausreichend vor.
    `hinnehmbar`: Die Gefahr kann hingenommen werden.
    * @key p27a/t1 -/
def mussUeberwachen (gefaehrdet schuetztSichSelbst hinnehmbar : Wertung) : Wertung := und gefaehrdet (und (nicht schuetztSichSelbst) (nicht hinnehmbar))

inductive Veranstalter where
  /-- Gesetzlich anerkannte Kirche oder Religionsgesellschaft. -/
  | anerkannteKirche
  | politischePartei
  /-- In Österreich akkreditierte Vertretung eines anderen Staates. -/
  | auslaendischeVertretung
  | anderer
  deriving DecidableEq, Repr

structure Vorhaben where
  veranstalter : Veranstalter
  /-- Die Überwachung wurde mit Bescheid angeordnet oder bewilligt. -/
  bescheid : Bool
  /-- Das Vorhaben dient, wenn auch nur mittelbar, Erwerbsinteressen. -/
  erwerbsinteresse : Wertung
  /-- Zuseher oder Besucher zahlen Eintritt. -/
  eintritt : Bool
  /-- Jeder darf teilnehmen. -/
  offenFuerAlle : Bool
  /-- Die Überwachung schützt Verfassungsorgane oder ausländische Vertreter (§ 22 Abs 1 Z 2 und 3). -/
  staatsschutz : Bool
  deriving DecidableEq, Repr

/-- § 5a Abs 1 und 2: Fällt eine Überwachungsgebühr an?
    * @key p5a/abs1
    * @key p5a/abs2/satz1
    * @key p5a/abs2/satz2 -/
def Vorhaben.gebuehr (v : Vorhaben) : Wertung :=
  und (ofBool (v.bescheid && v.veranstalter == .anderer && !v.staatsschutz)) (oder v.erwerbsinteresse (ofBool (v.eintritt || !v.offenFuerAlle)))

/-- Von wem die Gebühr verlangt wird. -/
inductive Zahler where
  | veranstalter
  /-- Eine andere Person, die die Überwachung beantragt hat. -/
  | antragsteller
  /-- Eine andere Person, die sie verschuldet hat. -/
  | verursacher
  deriving DecidableEq, Repr

/-- § 5b Abs 3: Muss diese Person zahlen? Erfüllen mehrere die Voraussetzung, haftet jede für das Ganze.
    `andererBeantragt`: Eine andere Person hat die Überwachung beantragt. `andererVerschuldet`: Eine andere Person hat sie durch ihr Verschulden verursacht.
    * @key p5b/abs3/satz1
    * @key p5b/abs3/satz2
    * @key p5b/abs3/satz3 -/
def zahlt (andererBeantragt : Bool) (andererVerschuldet : Wertung) : Zahler → Wertung
  | .veranstalter => nicht (oder (ofBool andererBeantragt) andererVerschuldet)
  | .antragsteller => ofBool andererBeantragt
  | .verursacher => andererVerschuldet

/-- Wessen Beamte überwachen. -/
inductive Wache where
  | bundespolizei
  | gemeindewache
  deriving DecidableEq, Repr

inductive Koerperschaft where
  | bund
  | gemeinde
  deriving DecidableEq, Repr

/-- § 5b Abs 1 Satz 2: Wer bekommt das Geld?
    * @key p5b/abs1/satz2 -/
def empfaenger : Wache → Koerperschaft
  | .bundespolizei => .bund
  | .gemeindewache => .gemeinde

inductive Verordnungsgeber where
  | innenministerium
  | landesregierung
  deriving DecidableEq, Repr

/-- § 5a Abs 3 Satz 2: Wer legt die Höhe der Gebühr fest?
    * @key p5a/abs3/satz2
    * @key p5a/abs3/z1
    * @key p5a/abs3/z2 -/
def setztGebuehrFest : Wache → Verordnungsgeber
  | .bundespolizei => .innenministerium
  | .gemeindewache => .landesregierung

/-- § 5b Abs 1 Satz 1: Muss die Behörde, die die Überwachung angeordnet oder bewilligt hat, die Gebühr mit Bescheid vorschreiben? Nur, wenn sie geschuldet und nicht ohnehin bezahlt ist.
    * @key p5b/abs1/satz1 -/
def mussVorschreiben (geschuldet : Wertung) (bezahlt : Bool) : Wertung := und geschuldet (ofBool (!bezahlt))

/-- Überwacht wird, was gefährdet ist und sich nicht selbst schützt, wenn die Gefahr nicht hinzunehmen ist. -/
theorem spg_ueberwachung :
    mussUeberwachen ja nein nein = ja ∧ mussUeberwachen ja ja nein = nein ∧ mussUeberwachen nein nein nein = nein ∧ mussUeberwachen ja nein ja = nein ∧
    mussUeberwachen ja nein offen = offen := by
  decide

/-- Befund: Ohne Bescheid keine Gebühr. Ein offenes Fest ohne Eintritt und Erwerbszweck ist frei; Eintritt, Erwerbszweck oder geschlossener Kreis genügen je für sich. -/
theorem spg_gebuehr :
    let v : Vorhaben := ⟨.anderer, true, nein, false, true, false⟩
    v.gebuehr = nein ∧ { v with eintritt := true }.gebuehr = ja ∧ { v with erwerbsinteresse := ja }.gebuehr = ja ∧ { v with offenFuerAlle := false }.gebuehr = ja ∧
    { v with eintritt := true, bescheid := false }.gebuehr = nein ∧ { v with eintritt := true, staatsschutz := true }.gebuehr = nein ∧
    { v with erwerbsinteresse := offen }.gebuehr = offen ∧ mussVorschreiben ja false = ja ∧ mussVorschreiben ja true = nein ∧ mussVorschreiben nein false = nein := by
  decide

/-- Kirchen, Parteien und ausländische Vertretungen zahlen nie. -/
theorem spg_gebuehr_befreit (v : Vorhaben) (h : v.veranstalter ≠ .anderer) : v.gebuehr = nein := by
  obtain ⟨a, b, e, i, o, s⟩ := v
  cases a <;> cases b <;> cases e <;> cases i <;> cases o <;> cases s <;> first | rfl | exact absurd rfl h

/-- Befund: Ohne einen anderen zahlt der Veranstalter. Hat ein anderer die Überwachung beantragt oder verschuldet, zahlt er statt des Veranstalters. -/
theorem spg_wer_zahlt :
    zahlt false nein .veranstalter = ja ∧ zahlt false nein .antragsteller = nein ∧ zahlt false ja .veranstalter = nein ∧ zahlt false ja .verursacher = ja ∧
    zahlt true nein .veranstalter = nein ∧ zahlt true nein .antragsteller = ja ∧ zahlt true ja .antragsteller = ja ∧ zahlt true ja .verursacher = ja ∧
    zahlt false offen .veranstalter = offen := by
  decide

/-- Befund: Das Geld bekommt, wer die Beamten bezahlt. Die Höhe legt für die Bundespolizei das Innenministerium fest, für die Gemeindewache die Landesregierung. -/
theorem spg_gebuehr_empfaenger :
    empfaenger .bundespolizei = .bund ∧ empfaenger .gemeindewache = .gemeinde ∧ setztGebuehrFest .bundespolizei = .innenministerium ∧
    setztGebuehrFest .gemeindewache = .landesregierung := by
  decide

end AustrianLawLean.SPG.Ueberwachungsgebuehren
