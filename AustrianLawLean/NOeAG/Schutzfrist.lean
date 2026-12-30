import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Landesarchive.Schutzfrist

/-!
# NÖ Archivgesetz (NÖ AG): Schutzfristen (§ 12 Abs 1 bis 3)

Keine Rechtsauskunft. Siehe README.

Angenommen ist eine betroffene Person je Archivgut; bei mehreren ist je Person zu prüfen, und die Frist ist erst abgelaufen,
wenn sie für alle `abgelaufen` ist.

Fassung: RIS, Landesrecht Niederösterreich, NÖ Archivgesetz, Gesetzesnummer 20001006, Abruf vom 30. Dezember 2026. § 12 in der
Fassung LNO40079793 (in Kraft seit 2025-09-01). Die Fassung 2018-05-25 bis 2025-08-31 hatte in Absatz 3 einen
weiteren Tatbestand: Sie nannte „personenbezogene Daten einschließlich besonderer Kategorien personenbezogener Daten“; die
heutige Fassung nennt nur „besondere Kategorien personenbezogener Daten“ und die Strafdaten und Sicherheitsdaten.
Vor dem 2025-09-01 gibt `lage` `nichtGeregelt`. Der Wortlaut des Absatzes 3 nennt seit diesem Tag nur noch besondere
Kategorien, Strafdaten und Sicherheitsdaten; „sonstige“ personenbezogene Daten fallen deshalb unter Absatz 1 (Lesart).

Zitate (Wortlaut der Fassung LNO40079793):
* § 12 Abs 1: „eine allgemeine Schutzfrist von 30 Jahren“, soweit gesetzlich nichts anderes bestimmt ist und soweit dieses vor
  Übernahme durch das Archiv nicht bereits öffentlich zugänglich war.
* § 12 Abs 2: „Die Schutzfrist beginnt mit dem Zeitpunkt der letzten inhaltlichen Bearbeitung der Unterlagen.“
* § 12 Abs 3: Archivgut mit „besondere Kategorien personenbezogener Daten“ oder Daten über strafrechtliche Verurteilungen und
  Straftaten oder für Zwecke der Sicherheitspolizei unterliegt einer verlängerten Schutzfrist. „Diese endet mit dem Tod der
  betroffenen Person“, es sei denn, diese hat einer Einsichtnahme schon zu Lebzeiten ausdrücklich eingewilligt. „endet die
  Schutzfrist 110 Jahre nach der Geburt der betroffenen Person“, wenn der Todestag nicht oder nur mit großem Aufwand feststellbar ist.

## Befunde

* Allgemein gilt eine Schutzfrist von 30 Jahren ab der letzten inhaltlichen Bearbeitung (Beispiel `beispielAkte`).
* Besondere Kategorien und Strafdaten: frei erst mit dem Tod, sonst 110 Jahre nach der Geburt; die allgemeine Frist gilt daneben
  (Lesart Zusammentreffen, siehe `Landesarchive/Schutzfrist.lean`). Beispiel `beispielBesonders`.
* Sonstige personenbezogene Daten: nach Abs 1 die allgemeine Frist, weil Abs 3 sie seit 2025-09-01 nicht mehr nennt (Lesart,
  im Kopf begründet). Beispiel `beispielSonstige`.

## Nicht modelliert

* § 12 Abs 4 (Archivgut nach § 9 Abs 2, Frist 30 Jahre ab dem Ausscheiden des Funktionsträgers): eigener Beginn; für solches
  Archivgut (Eingabe `funktionstraegerUnterlagen`) gibt `lage` `nichtGeregelt`.
* § 12 Abs 5 bis 8 (Zugang vor Ablauf im Einzelfall, Versagung, Verständigung): nicht Teil der Lage.
* § 9 (Verschluss bei Übergabe personenbezogener Daten nach der DSGVO), § 13 Abs 2, 4 bis 7 (Ausschluss und Nutzung auch nach
  Ablauf der Frist) und § 13 Abs 6 (Nutzung unzulässig).

## Rechtsprechung

Abfrage am 30. Dezember 2026 nach „Archivgesetz“ und „Archivgut“ in den Rechtssätzen und Entscheidungstexten (Justiz, VfGH, VwGH,
LVwG): keine Treffer.

## Geltungsbeginn

Stichtag vor 2025-09-01: `nichtGeregelt`. Die Fassung 2018 bis 2025 ist nicht als Lage modelliert.
-/

-- Modultabelle: § 12 Abs 1 bis 3 NÖ AG (Schutzfrist 30 Jahre, besondere Kategorien mit Tod) | `noe_vor_fassung`, `beispielAkte`, `beispielBesonders`

namespace AustrianLawLean.NOeAG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Landesarchive

/-- § 12 Abs 1: allgemeine Schutzfrist in Jahren. -/
def schutzfristJahre : Nat := 30

/-- § 12 Abs 3 zweiter Satz: Jahre nach der Geburt, wenn der Todestag nicht feststellbar ist. -/
def nachGeburtJahre : Nat := 110

/-- Erster Tag der Fassung LNO40079793 (2025-09-01). -/
def gilt_ab : Datum := ⟨2025, 9, 1⟩

/-- Art der Unterlagen für § 12 Abs 3 (Tatsachen, je Archivgut einzutragen). -/
inductive Kategorie where
  /-- Keine der Angaben des Absatzes 3 trifft zu. -/
  | keine
  /-- Sonstige personenbezogene Daten (Wortlaut seit 2025-09-01 nennt sie nicht). -/
  | sonstigePersonenbezogen
  /-- Besondere Kategorien personenbezogener Daten, Strafdaten oder Daten für Zwecke der Sicherheitspolizei. -/
  | besonders
  deriving DecidableEq, Repr

/-- Eingabe für ein Archivgut. Tatsachen sind Pflichtfelder. -/
structure Archivgut where
  /-- Letzte inhaltliche Bearbeitung bzw. jüngstes Schriftstück einer Akte (Abs 2). -/
  beginn : Datum
  /-- Vor der Übernahme durch das Archiv bereits öffentlich zugänglich (Abs 1). -/
  vorUebernahmeOeffentlich : Bool
  /-- Archivgut aus den Büros der Regierungsmitglieder oder Landtagspräsidien (§ 9 Abs 2): eigene Frist ab dem Ausscheiden
      (§ 12 Abs 4). -/
  funktionstraegerUnterlagen : Bool
  /-- Gesetzlich anderes bestimmt (Abs 1). -/
  andereRegelGesetzlich : Bool
  /-- Art der Unterlagen (Abs 3). -/
  kategorie : Kategorie
  /-- Einwilligung der betroffenen Person zu Lebzeiten in die Einsichtnahme (Abs 3). -/
  eingewilligt : Bool
  /-- Geburt der betroffenen Person (nur gelesen, wenn besonders). -/
  geburt : Datum
  /-- Todesangabe (nur gelesen, wenn besonders). -/
  tod : Tod

/-- Lage eines Archivguts am Stichtag nach § 12 Abs 1 bis 3 NÖ AG (siehe Kopf zu den Lesarten). -/
def lage (a : Archivgut) (stichtag : Datum) : Lage :=
  if Datum.lt stichtag gilt_ab then .nichtGeregelt
  else if a.funktionstraegerUnterlagen then .nichtGeregelt
  else if a.andereRegelGesetzlich then .offen
  else
    let allgemein := jahrestag a.beginn schutzfristJahre
    let ausnahme := a.vorUebernahmeOeffentlich
    match a.kategorie with
    | .keine => if ausnahme then .keineSchutzfrist else an allgemein stichtag
    | .sonstigePersonenbezogen => if ausnahme then .keineSchutzfrist else an allgemein stichtag
    | .besonders =>
      if a.eingewilligt then (if ausnahme then .keineSchutzfrist else an allgemein stichtag)
      else beiLebend a.tod (if ausnahme then personenLageOhne (nachTod nachGeburtJahre a.geburt a.tod) stichtag
      else personenLage allgemein (nachTod nachGeburtJahre a.geburt a.tod) stichtag)

/-- Vor dem 2025-09-01 sagt das Modul nichts: `nichtGeregelt`. -/
theorem noe_vor_fassung (a : Archivgut) (s : Datum) (h : Datum.lt s gilt_ab = true) :
    lage a s = .nichtGeregelt := by
  unfold lage
  simp [h]

/-- Beispiel: Akte vom 1. März 2000, keine besonderen Kategorien; der Jahrestag ist der 1. März 2030. -/
def beispielAkte : Archivgut :=
  { beginn := ⟨2000, 3, 1⟩, vorUebernahmeOeffentlich := false, funktionstraegerUnterlagen := false, andereRegelGesetzlich := false, kategorie := .keine,
    eingewilligt := false, geburt := ⟨1900, 1, 1⟩, tod := .offen }

example : lage beispielAkte ⟨2025, 9, 1⟩ = .laeuft ⟨2030, 3, 1⟩ := by decide
example : lage beispielAkte ⟨2030, 3, 1⟩ = .offen := by decide
example : lage beispielAkte ⟨2030, 3, 2⟩ = .abgelaufen := by decide
example : lage beispielAkte ⟨2025, 8, 31⟩ = .nichtGeregelt := by decide
example : lage { beispielAkte with kategorie := .sonstigePersonenbezogen } ⟨2026, 1, 1⟩ = .laeuft ⟨2030, 3, 1⟩ := by decide

/-- Beispiel: sonstige personenbezogene Daten, Akte von 2000: die allgemeine Frist (2030) gilt. -/
def beispielSonstige : Archivgut := { beispielAkte with kategorie := .sonstigePersonenbezogen }

example : lage beispielSonstige ⟨2026, 1, 1⟩ = .laeuft ⟨2030, 3, 1⟩ := by decide

/-- Beispiel: besondere Kategorien, Akte von 1994 (allgemeine Frist bis 2024-03-01), Geburt 1930, Tod unbekannt: die Sperre endet
    110 Jahre nach der Geburt, am 1. Juni 2040. -/
def beispielBesonders : Archivgut :=
  { beispielAkte with beginn := ⟨1994, 3, 1⟩, kategorie := .besonders, geburt := ⟨1930, 6, 1⟩, tod := .nichtFeststellbar }

example : lage beispielBesonders ⟨2025, 9, 1⟩ = .laeuft ⟨2040, 6, 1⟩ := by decide

-- Beispiel: wie oben, aber der Tod am 10. Mai 2024 ist bekannt; allgemeine Frist und Tod sind beide vorbei.
example : lage { beispielBesonders with tod := .bekannt ⟨2024, 5, 10⟩ } ⟨2025, 9, 1⟩ = .abgelaufen := by decide

-- Beispiel: Todesangabe noch offen; das Ergebnis ist offen.
example : lage { beispielBesonders with tod := .offen } ⟨2025, 9, 1⟩ = .offen := by decide

/-- Zu Lebzeiten gibt das Modell Archivgut mit den Daten des Absatzes 3 ohne Einwilligung an keinem Stichtag frei. -/
theorem noe_lebend_nie_frei (a : Archivgut) (s : Datum) (hk : a.kategorie = .besonders) (he : a.eingewilligt = false)
    (ht : a.tod = .lebt) : lage a s ≠ .abgelaufen ∧ lage a s ≠ .keineSchutzfrist := by
  unfold lage beiLebend
  simp only [hk, he, ht]
  repeat' split
  all_goals simp_all

example : lage { beispielBesonders with tod := .lebt } ⟨2026, 1, 1⟩ = .gesperrtBisTod := by decide
example : lage { beispielAkte with funktionstraegerUnterlagen := true } ⟨2040, 1, 1⟩ = .nichtGeregelt := by decide
example : lage beispielBesonders ⟨2040, 6, 1⟩ = .offen := by decide
example : lage beispielBesonders ⟨2040, 6, 2⟩ = .abgelaufen := by decide
example : jahrestag ⟨2000, 2, 29⟩ schutzfristJahre = ⟨2030, 2, 28⟩ := by decide

end AustrianLawLean.NOeAG
