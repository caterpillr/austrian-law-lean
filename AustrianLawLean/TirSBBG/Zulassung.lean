import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Tiroler Sozialbetreuungsberufegesetz: Stufen, Mindestalter, Eignung, Ausbildungsumfang, Fortbildung, Strafen

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Gesamttext in Kraft am 29. Dezember 2026, Gesetzesnummer 20000398 (Tirol). Modelliert werden
die Paragraphen mit ihren Dokumentnummern: § 5 LTI40026036, § 8 LTI40052293, § 11 LTI40052295, § 12 LTI40043058,
§ 13 LTI40026044, § 14 LTI40026045, § 15 LTI40044654, § 16 LTI40034956, § 19 LTI40052296, § 20 LTI40043062,
§ 21 LTI40026052, § 22 LTI40043063, § 45 LTI40026076, § 59 LTI40039738. Die jüngste Änderung dieser Stellen ist
vom 24. Mai 2025 (§§ 8, 11, 19); Vorfassungen sind nicht modelliert (siehe `## Geltungsbeginn`).

§ 5 (Heimhelfer, Ausschnitt): „Die Berufsbezeichnung „Heimhelfer“ bzw. „Heimhelferin“ darf nur von Personen geführt werden, die
a) das 18. Lebensjahr vollendet haben und“ (es folgt b: persönliche und fachliche Eignung).

§ 8 (Fach-Sozialbetreuer, Ausschnitt): „darf nur von Personen geführt werden, die a) das 18. Lebensjahr vollendet haben und
b) die für die Erfüllung der diesem Schwerpunkt entsprechenden Aufgaben (§ 7) erforderliche persönliche (§ 12) und fachliche (§ 15)
Eignung besitzen.“

§ 13 Abs 1 (Ausschnitt): „Nicht vertrauenswürdig ist, a) wer wegen einer oder mehrerer mit Vorsatz begangener strafbarer Handlungen
zu einer mehr als einjährigen Freiheitsstrafe verurteilt wurde, solange die Verurteilung nicht getilgt ist, und b) wenn nach der Eigenart
der strafbaren Handlung und nach der Persönlichkeit der verurteilten Person die Begehung der gleichen oder einer ähnlichen strafbaren
Handlung bei Ausübung eines Sozialbetreuungsberufes zu befürchten ist.“

§ 59 Abs 1 (Ausschnitt): „... mit einer Geldstrafe bis zu 500,– Euro zu bestrafen.“ Abs 2: „... mit einer Geldstrafe bis zu 5.000.– Euro zu bestrafen.“

## Geltungsbeginn

`altersErfuellt` und `darfFuehren` rechnen erst ab dem 24. Mai 2025 (`geltungsbeginn`, die jüngste Änderung der modellierten
Stellen); davor steht `offen`. Die übrigen Funktionen haben keinen Stichtag und gelten für die gelesene Fassung. Die Ausbildungsumfänge (§§ 19 bis 22) und die Fortbildung (§ 45) sind für den Stichtag nicht
gegen ältere Fassungen geprüft: LTI40043062 und LTI40043063 gelten seit 22. November 2019, LTI40026076 seit 1. Februar 2009.

## Befunde

* **Mindestalter 18 für alle Stufen (§ 5 lit a, § 8 lit a, § 11 lit a):** Anders als in Niederösterreich (19 und 20 Jahre) gibt es
  nur die eine Altersgrenze. `tir_mindestalter_einheitlich` entfaltet diese Tabelle (ausgewiesen).
* **„Darf nur“ nennt notwendige Bedingungen (§ 5, § 8, § 11):** Das Ergebnis `darfFuehren` ist nie `ja` (`tir_darfFuehren_nie_ja`).
  Ist eine Bedingung verletzt, gibt es `nein`; sonst `offen`. Es steht nur fest, dass keine der geprüften Bedingungen im Weg steht.
  Die Ausbildungsnachweise nach § 15 Abs 2 und die Verfahren nach § 16 sind nicht modelliert.
* **Übergangsrecht (§§ 46 bis 51):** Wer danach als fachlich geeignet gilt oder anerkannt ist, braucht „abweichend“ von der
  fachlichen Eignung nach § 15 Abs 1 weder den Lehrgang noch eine weitere Berechtigung; das ist die Eingabe `ueberfuehrt`.
* **Vertrauenswürdigkeit verlangt beide Teile („und“, § 13 Abs 1):** Eine getilgte Verurteilung macht nicht untauglich; ohne
  feste Verurteilung ist das Ergebnis `nein`, sonst entscheidet die Prognose nach lit b (`offen`, wenn sie offen ist).
* **Nachweise nicht älter als drei Monate (§ 13 Abs 3, § 14 Abs 2):** Die Frist betrifft nur die Vorlage eines Nachweises, nicht die Eignung selbst, und geht daher nicht in `darfFuehren` ein. Die Frist ist eine Lesart. Sie endet drei Monate nach der
  Ausstellung am gleichen Tag; fehlt dieser Tag im Zielmonat, gilt der letzte Tag des Monats (Klemmregel wie `plusMonate`). Der
  folgende Tag ist dann `offen`, weil der Text die Klemmregel nicht ausdrücklich nennt. Ebenso `offen` sind die Tage bis zum
  nächsten Werktag, wenn die Frist an einem Samstag, Sonntag oder Feiertag endet (ob sie sich verschiebt, sagt der Text nicht).
* **Fortbildung 16 Stunden für Heimhelfer, 32 für die übrigen Stufen, je zwei Jahre (§ 45 Abs 2):** Die Verdopplung zeigt
  `tir_fortbildung_halb`.
* **Strafen:** § 59 Abs 1 bis 500 € (Führen ohne Berechtigung oder trotz Untersagung), Abs 2 bis 5 000 € (Ausbildung ohne
  Bewilligung). Die Höchstbeträge stehen in Cent; `strafe_ausbildung_hoeher` zeigt die Ordnung.

## Rechtsprechung

* Suche im RIS (Stand 29. 12. 2026): zum Titel ‚Tiroler Sozialbetreuungsberufegesetz‘ keine Entscheidung in VwGH, LVwG und VfGH.
  Die gerechneten Lesarten (Klemmregel bei den drei Monaten, Prognose nach § 13 Abs 1 lit b) sind daher unbelegt.

## Nicht modelliert

* § 1 bis § 4 und § 6 bis § 7, § 9 bis § 10 (Geltungsbereich, Berufsbilder, Tätigkeitsbereiche): keine Zulassung.
* § 15 Abs 1 lit a Z 2 und § 17 (Anerkennung ausländischer Ausbildungen nach dem Tiroler EU-Berufsangelegenheiten-Gesetz;
  ausländische Bezeichnungen): nur als Eingabe `ausbildung`.
* § 14 Abs 1 Satz 2 (Unionsbürger, Herkunftsstaat): nicht gerechnet; die Vorlage ist Eingabe.
* § 16 (Untersagung und Wiederzulassung durch Bescheid, Abs 1 Nachweisfrist): Eingabe `untersagt`; die angemessene Frist ist nicht festgelegt.
* §§ 20 Abs 1 lit b, 21 Abs 1 und 22 Abs 1 lit b: die Aufteilung auf mehrere Ausbildungsjahre ist als Mindestangabe im Gesetz (`zumindest`, `mindestens`);
  nur die Summen sind gerechnet.
* §§ 23 bis 35 (Ausbildungsbewilligung, Aufsicht, Lehrgangsordnung): noch nicht modelliert, darunter die Aufnahme in den Lehrgang
  (§ 32) und das Wiederholen (§ 33). § 3 Abs 2 (Tätigkeit nach Stufen) ebenfalls nicht.
* §§ 36 bis 44 (Prüfungen, Zeugnisse, Anrechnung, Verordnungsermächtigung, gleichwertige Ausbildungen): noch nicht modelliert.
* §§ 46 bis 51 (Überführung bestehender Ausbildungen): nur als Eingabe `ueberfuehrt`; die Voraussetzungen je Ausbildung sind
  nicht modelliert. §§ 52 bis 54 (Aufschulungslehrgänge): nicht modelliert.
* § 56 (personenbezogene Daten), § 60 (Unionsrecht), § 61 (Inkrafttreten): keine Rechtsfolge für die Zulassung.
* § 59 Abs 2 in den Verweisen auf §§ 52 und 53: Aufschulungslehrgänge sind nicht modelliert. § 59 Abs 1 verweist auf
  „§§ 5 Abs. 1, 8 Abs. 1 oder 11 Abs. 1“; die gelesenen §§ 5, 8 und 11 sind nicht in Absätze gegliedert.

Stellen ohne Modell:

@nicht-modelliert 20000398/p13/abs2: Nachweis durch Strafregisterbescheinigung oder eidesstattliche Erklärung: Form des Nachweises; die Tatsachen sind Eingaben.
@nicht-modelliert 20000398/p14/abs1: Nachweis durch ärztliches Zeugnis (mit Herkunftsstaat): Form des Nachweises; die Eignung ist Eingabe.
@nicht-modelliert 20000398/p15/abs2: Nachweis der fachlichen Eignung durch Unterlagen: Form des Nachweises.
@nicht-modelliert 20000398/p16/abs1, 20000398/p16/abs3, 20000398/p16/abs4: Nachweisverlangen mit angemessener Frist, Wiederzulassung und Zuständigkeit: Verfahren; die Untersagung ist eine Eingabe.
@nicht-modelliert 20000398/p19/abs1/satz1, 20000398/p20/abs1/satz1, 20000398/p21/abs1/satz1, 20000398/p21/abs1/satz2, 20000398/p21/abs1/s1, 20000398/p22/abs1/satz1: Einleitungen und Aufteilung auf Ausbildungsjahre: Mindestangaben, nur die Summen werden gerechnet.
@nicht-modelliert 20000398/p19/abs2, 20000398/p20/abs2, 20000398/p21/abs2, 20000398/p22/abs2: Ausbildungsinhalte und Module: Aufzählung ohne Zahl; die Stunden je Modul stehen in der Verordnung (`TirSBBAV.Ausbildung`).
@nicht-modelliert 20000398/p19/abs4, 20000398/p20/abs3, 20000398/p20/abs4, 20000398/p21/abs3, 20000398/p22/abs3, 20000398/p22/abs4: Integrierte Ausbildung und Aufteilung der Praxis auf Bereiche: die Stunden sind in der Verordnung geprüft, hier nicht gerechnet.
@nicht-modelliert 20000398/p45/abs1, 20000398/p45/abs3, 20000398/p45/abs4: Pflicht zur Fortbildung dem Grunde nach, Begriff der Fortbildung und Nachweis: ohne eigene Zahl.

-/
-- Modultabelle: §§ 5, 8, 11 (Mindestalter, Berufsbezeichnung), §§ 12 bis 16 (Eignung, Nachweise, Untersagung), §§ 19 bis 22 (Ausbildungsumfang), § 45 (Fortbildung), § 59 (Strafen) | `tir_darfFuehren_nie_ja`, `nachweis_30_nov_ende_28_feb`

namespace AustrianLawLean.TirSBBG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Geltungsbeginn der modellierten Fassung: jüngste Änderung der Stellen (§§ 8, 11, 19; 24. Mai 2025). Davor `offen`. -/
def geltungsbeginn : Datum := { jahr := 2025, monat := 5, tag := 24 }

/-- Die Stufen: Heimhelfer (§ 5, Lehrgang § 19), Fach-Sozialbetreuer (§ 8, Lehrgang § 20), Diplom-Sozialbetreuer A, BA, BB
    (§ 11, Aufbau § 21) und Diplom-Sozialbetreuer F (§ 11, Lehrgang § 22). -/
inductive Stufe where
  | heimhelfer
  | fach
  | diplomAufbau
  | diplomF
  deriving DecidableEq, Repr

/-- Mindestalter für das Führen der Berufsbezeichnung (§ 5 lit a, § 8 lit a, § 11 lit a).

    @key 20000398/p5/lita, 20000398/p8/lita, 20000398/p11/lita -/
def mindestalter : Stufe → Nat
  | .heimhelfer => 18
  | .fach => 18
  | .diplomAufbau => 18
  | .diplomF => 18

/-- Ausgewiesen (entfaltet die Tabelle). -/
theorem tir_mindestalter_einheitlich : ∀ s, mindestalter s = 18 := by
  intro s
  cases s <;> rfl

/-- Theoretische Ausbildung in Unterrichtseinheiten (§ 19 Abs 1 lit a, § 20 Abs 1 lit a, § 21 Abs 1 lit a, § 22 Abs 1 lit a).
    „zumindest“ (§ 20, § 22) ist hier die Untergrenze; die Diplom-Stufen A, BA, BB sind der weiterführende Teil nach § 21.

    @key 20000398/p19/abs1/lita, 20000398/p20/abs1/lita, 20000398/p21/abs1/lita, 20000398/p22/abs1/lita -/
def theorieUE : Stufe → Nat
  | .heimhelfer => 200
  | .fach => 1200
  | .diplomAufbau => 600
  | .diplomF => 1800

/-- Praktische Ausbildung in Stunden (§ 19 Abs 1 lit b, § 20 Abs 1 lit b, § 21 Abs 1 lit b, § 22 Abs 1 lit b).

    @key 20000398/p19/abs1/litb, 20000398/p20/abs1/litb, 20000398/p21/abs1/litb, 20000398/p22/abs1/litb -/
def praxisStunden : Stufe → Nat
  | .heimhelfer => 200
  | .fach => 1200
  | .diplomAufbau => 600
  | .diplomF => 1800

/-- Davon ambulant (§ 19 Abs 3).

    @key 20000398/p19/abs3 -/
def heimhelferAmbulant : Nat := 120

/-- Davon (teil-)stationär (§ 19 Abs 3). -/
def heimhelferStationaer : Nat := 80

/-- Fortbildungspflicht in Stunden innerhalb von zwei Jahren (§ 45 Abs 2 lit a bis c).

    @key 20000398/p45/abs2 -/
def fortbildungStunden : Stufe → Nat
  | .heimhelfer => 16
  | .fach => 32
  | .diplomAufbau => 32
  | .diplomF => 32

theorem heimhelfer_praxis_teilt : heimhelferAmbulant + heimhelferStationaer = praxisStunden .heimhelfer := by decide

theorem tir_fortbildung_halb : 2 * fortbildungStunden .heimhelfer = fortbildungStunden .fach := by decide

theorem diplomF_mehr_als_fach : theorieUE .fach < theorieUE .diplomF := by decide

/-- Ist das Mindestalter am `stichtag` vollendet? Am Geburtstag `ja`, am Tag davor `nein` (Konvention `vollendetAmAnfang`,
    wie in `NOeSBG` und `SbgSBG`). Vor dem `geltungsbeginn` `offen`. -/
def altersErfuellt (s : Stufe) (geburt stichtag : Datum) : Wertung :=
  if !Datum.le geltungsbeginn stichtag then .offen
  else if Datum.vollendetAmAnfang geburt stichtag (mindestalter s) then .ja
  else .nein

/-- Tatsachen aus dem Strafregister (Pflichtfelder, keine Voreinstellung; § 13 Abs 1 lit a). -/
structure Strafakte where
  /-- Die Verurteilung betrifft eine mit Vorsatz begangene Tat. -/
  vorsaetzlich : Bool
  /-- Die Verurteilung lautet auf mehr als ein Jahr Freiheitsstrafe. -/
  mehrAlsEinJahr : Bool
  /-- Die Verurteilung ist getilgt. -/
  getilgt : Bool

/-- Der Tatbestand des § 13 Abs 1 lit a als feststehende Tatsache. -/
def verurteilungTatbestand (a : Strafakte) : Bool :=
  a.vorsaetzlich && a.mehrAlsEinJahr && !a.getilgt

/-- Nicht vertrauenswürdig nach § 13 Abs 1 („und“: lit a und lit b). Fehlt lit a fest, ist das Ergebnis `nein`; sonst
    entscheidet die Prognose nach lit b.

    @key 20000398/p13/abs1 -/
def nichtVertrauenswuerdig (a : Strafakte) (prognose : Wertung) : Wertung :=
  if verurteilungTatbestand a then prognose else .nein

/-- Ist ein Nachweis nicht älter als drei Monate, wenn er am `vorlage`-Tag vorgelegt wird (§ 13 Abs 3, § 14 Abs 2)?
    Lesart: Die Frist endet am gleichen Tag drei Monate nach der Ausstellung (`plusMonate`). Ist dieser Tag im Zielmonat
    nicht vorhanden und daher geklemmt, ist der folgende Tag `offen` (der Text nennt die Klemmregel nicht); danach `nein`.

    @key 20000398/p13/abs3, 20000398/p14/abs2 -/
def nachweisFrist (ausgestellt vorlage : Datum) : Wertung :=
  let ende := Datum.plusMonate ausgestellt 3
  if Datum.le vorlage ende then .ja
  else if ende.tag < ausgestellt.tag && Datum.le vorlage (Datum.folgetag ende) then .offen
  else if Datum.le vorlage (Fristende.fristendeAvg33 ende) then .offen
  else .nein

/-- Beispiel: Ausgestellt am 30. November 2026, vorgelegt am 28. Februar 2027 (letzter Tag der Frist): `ja`. -/
theorem nachweis_30_nov_ende_28_feb :
    nachweisFrist ⟨2026, 11, 30⟩ ⟨2027, 2, 28⟩ = .ja := by decide

/-- Beispiel: Vorlage am 1. März 2027 liegt in der geklemmten Lesart nach dem Ende: `offen`. -/
theorem nachweis_1_maerz_offen :
    nachweisFrist ⟨2026, 11, 30⟩ ⟨2027, 3, 1⟩ = .offen := by decide

/-- Beispiel: Ausgestellt am 30. November 2026, vorgelegt am 2. März 2027: `nein`. -/
theorem nachweis_2_maerz_nein :
    nachweisFrist ⟨2026, 11, 30⟩ ⟨2027, 3, 2⟩ = .nein := by decide

/-- Ausgestellt am 27. November 2026, Ende Samstag, 27. Februar 2027: Montag, 1. März, ist `offen`, der 2. März `nein`. -/
theorem nachweis_wochenende_offen :
    nachweisFrist ⟨2026, 11, 27⟩ ⟨2027, 3, 1⟩ = .offen ∧ nachweisFrist ⟨2026, 11, 27⟩ ⟨2027, 3, 2⟩ = .nein := by decide +kernel

/-- Tatsachen über die Person (Pflichtfelder, keine Voreinstellung). -/
structure Person where
  /-- § 12 lit a: handlungsfähig in allen Belangen im Hinblick auf die Berufsausübung. -/
  handlungsfaehig : Bool
  /-- § 12 lit c und § 14 Abs 1: gesundheitliche Eignung durch ärztliches Zeugnis. -/
  gesundheitlich : Bool
  /-- § 12 lit d: ausreichende Kenntnisse der deutschen Sprache. -/
  sprache : Bool
  /-- § 15 Abs 1 lit a: Ausbildungslehrgang (§§ 19 bis 22) absolviert, gleichwertig (§ 43), anerkannt (§ 44) oder nach dem Tiroler
      EU-Berufsangelegenheiten-Gesetz anerkannt (Z 2). -/
  ausbildung : Bool
  /-- § 15 Abs 1 lit b: Berufsberechtigung nach gesundheitsrechtlichen Vorschriften des Bundes; `true`, wo der Tätigkeitsbereich
      keine verlangt. -/
  berufsberechtigung : Bool
  /-- §§ 46 bis 51: gilt für diese Bezeichnung als fachlich geeignet oder ist als gleichwertig anerkannt (Übergangsrecht). -/
  ueberfuehrt : Bool
  /-- § 16 Abs 2: aufrechte Untersagung des Führens durch Bescheid. -/
  untersagt : Bool
  /-- § 13 Abs 1 lit a: die Strafregister-Tatsachen. -/
  strafakte : Strafakte

/-- Darf die Berufsbezeichnung geführt werden (§ 5, § 8, § 11)? Die Bedingungen sind notwendig, nicht hinreichend: Das Ergebnis ist nie
    `ja` (`tir_darfFuehren_nie_ja`). `nein` bei einer verletzten Bedingung (Alter, Eignung nach § 12 und § 15, Untersagung,
    nicht vertrauenswürdig); sonst `offen`, weil der Text mit dem Erfüllen der Bedingungen noch
    nicht erlaubt. Vor dem `geltungsbeginn` `offen`.

    @key 20000398/p5/t1, 20000398/p5/litb, 20000398/p5/s1, 20000398/p8/t1, 20000398/p8/litb, 20000398/p11/t1, 20000398/p11/litb, 20000398/p12/t1, 20000398/p12/lita, 20000398/p12/litb, 20000398/p12/litc, 20000398/p12/litd, 20000398/p15/abs1, 20000398/p16/abs2 -/
def darfFuehren (s : Stufe) (geburt stichtag : Datum) (p : Person) (prognose : Wertung) : Wertung :=
  if !Datum.le geltungsbeginn stichtag then .offen
  else if p.untersagt then .nein
  else if altersErfuellt s geburt stichtag = .nein then .nein
  else if !p.handlungsfaehig || !p.gesundheitlich || !p.sprache || !(p.ueberfuehrt || (p.ausbildung && p.berufsberechtigung)) then .nein
  else match nichtVertrauenswuerdig p.strafakte prognose with
    | .ja => .nein
    | _ => .offen

/-- Ein `ja` gibt `darfFuehren` nie aus: „darf nur“ nennt notwendige Bedingungen (§ 5, § 8, § 11). -/
theorem tir_darfFuehren_nie_ja (s : Stufe) (geburt stichtag : Datum) (p : Person) (prognose : Wertung) :
    darfFuehren s geburt stichtag p prognose ≠ .ja := by
  unfold darfFuehren
  repeat' split
  all_goals simp_all

/-- Beispielperson ohne Lehrgang und ohne Überführung. -/
def musterPerson : Person :=
  { handlungsfaehig := true, gesundheitlich := true, sprache := true, ausbildung := false, berufsberechtigung := true,
    ueberfuehrt := false, untersagt := false, strafakte := { vorsaetzlich := false, mehrAlsEinJahr := false, getilgt := false } }

/-- Ohne fachliche Eignung `nein`, mit Überführung (§§ 46 bis 51) `offen`, bei Untersagung `nein`. -/
theorem tir_darfFuehren_ueberfuehrt :
    darfFuehren .fach ⟨1980, 1, 1⟩ ⟨2026, 6, 1⟩ musterPerson .nein = .nein ∧
    darfFuehren .fach ⟨1980, 1, 1⟩ ⟨2026, 6, 1⟩ { musterPerson with ueberfuehrt := true } .nein = .offen ∧
    darfFuehren .fach ⟨1980, 1, 1⟩ ⟨2026, 6, 1⟩ { musterPerson with ueberfuehrt := true, untersagt := true } .nein = .nein ∧
    darfFuehren .fach ⟨1980, 1, 1⟩ ⟨2026, 6, 1⟩
      { musterPerson with ueberfuehrt := true, strafakte := { vorsaetzlich := true, mehrAlsEinJahr := true, getilgt := false } } .ja
      = .nein := by decide +kernel

/-- Straftaten nach § 59. -/
inductive Tat where
  /-- § 59 Abs 1 lit a und lit b: Berufsbezeichnung ohne Berechtigung oder trotz Untersagung. -/
  | fuehrenOhne
  /-- § 59 Abs 2: Ausbildungslehrgang ohne Ausbildungsbewilligung. -/
  | ausbildungOhne
  deriving DecidableEq, Repr

/-- Höchstbetrag der Geldstrafe in Cent (§ 59 Abs 1: 500,– Euro; Abs 2: 5.000,– Euro).

    @key 20000398/p59/abs1, 20000398/p59/abs2 -/
def hoechstbetragCent : Tat → Nat
  | .fuehrenOhne => 50000
  | .ausbildungOhne => 500000

theorem strafe_ausbildung_hoeher : hoechstbetragCent .fuehrenOhne < hoechstbetragCent .ausbildungOhne := by decide

/-- Grenzfall: am Geburtstag (25. Juni 2025, 18 Jahre, nach dem Geltungsbeginn) ist das Alter vollendet. -/
theorem tir_alter_am_geburtstag :
    altersErfuellt .heimhelfer ⟨2007, 6, 25⟩ ⟨2025, 6, 25⟩ = .ja := by decide

/-- Grenzfall: am Vortag (24. Juni 2025) ist das 18. Lebensjahr noch nicht vollendet. -/
theorem tir_alter_am_vortag :
    altersErfuellt .heimhelfer ⟨2007, 6, 25⟩ ⟨2025, 6, 24⟩ = .nein := by decide

/-- Grenzfall: am Tag vor dem Geltungsbeginn (23. Mai 2025) ist das Ergebnis `offen`. -/
theorem tir_alter_vor_geltung :
    altersErfuellt .fach ⟨2007, 3, 1⟩ ⟨2025, 5, 23⟩ = .offen := by decide

end AustrianLawLean.TirSBBG
