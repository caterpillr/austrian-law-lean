import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Landesarchive.Schutzfrist

/-!
# Oö. Archivgesetz: Schutzfristen (§ 5 Abs 1 bis 3)

Keine Rechtsauskunft. Siehe README.

Angenommen ist eine betroffene Person je Archivgut; bei mehreren ist je Person zu prüfen, und die Frist ist erst abgelaufen,
wenn sie für alle `abgelaufen` ist.

Fassung: RIS, Landesrecht Oberösterreich, Oö. Archivgesetz, Gesetzesnummer 20000258, Abruf vom 30. Dezember 2026. § 5 in der
Fassung LOO40026192 (in Kraft seit 2025-09-01). Gegenüber der Fassung vom 2018-05-25 bis 2025-08-31 ist in Absatz 1
die Vereinbarung neu hinzugekommen („oder durch Vereinbarung anderes bestimmt ist“, Anm. LGBl. Nr. 60/2025). Vor dem 2025-09-01
gibt `lage` `nichtGeregelt`.

Zitate (Wortlaut der Fassung LOO40026192):
* § 5 Abs 1: „Öffentliches Archivgut unterliegt einer Schutzfrist von 30 Jahren“, soweit nicht gesetzlich oder durch Vereinbarung
  anderes bestimmt ist und soweit es nicht vor seiner Übergabe bereits öffentlich zugänglich war.
* § 5 Abs 2: „Die Schutzfrist beginnt mit der letzten inhaltlichen Bearbeitung der Unterlagen zu laufen.“ Sind die Unterlagen
  aktenmäßig zusammengefasst, bestimmt sich dieser Zeitpunkt nach dem Datum des jüngsten Schriftstückes des Aktes.
* § 5 Abs 3: Öffentliches Archivgut mit besonderen Kategorien personenbezogener Daten, Daten über strafrechtliche Verurteilungen
  und Straftaten oder Daten für Zwecke der Sicherheitspolizei unterliegt einer verlängerten Schutzfrist. „Diese endet mit dem Tod
  der betroffenen Person“, es sei denn, diese hat einer Einsichtnahme schon zu Lebzeiten ausdrücklich eingewilligt. „endet die
  Schutzfrist 100 Jahre nach der Geburt der betroffenen Person“, wenn der Todestag nicht oder nur mit großem Aufwand feststellbar ist.

## Befunde

* Öffentliches Archivgut ist 30 Jahre nach der letzten inhaltlichen Bearbeitung gesperrt (Beispiel `beispielAkte`).
* Besondere Kategorien und Strafdaten: frei erst mit dem Tod, sonst 100 Jahre nach der Geburt; die allgemeine Frist gilt daneben
  (Lesart Zusammentreffen, siehe `Landesarchive/Schutzfrist.lean`). Beispiel `beispielBesonders`.
* Eine Vereinbarung kann nach Absatz 1 eine andere Frist bestimmen. Ihren Inhalt kennt das Modell nicht: die Funktion sagt `offen`, außer die
  verlängerte Frist des Absatzes 3 läuft sicher noch.
* Sonstiges Archivgut von öffentlichem Interesse (§ 2 Z 2) ist nicht öffentliches Archivgut im Sinne des § 5: die 30 Jahre gelten
  dafür nicht; die Funktion sagt `offen` (Eingabe `oeffentlichesArchivgut`).

## Nicht modelliert

* § 5 Abs 4 (Unterlagen aus den Büros der Regierungsmitglieder, der Landtagspräsidien, der Klubs und der Bürgermeister, Frist ab dem
  Ausscheiden aus der Funktion): eigener Beginn, eigene Prüfung; für solche Unterlagen
  (Eingabe `funktionstraegerUnterlagen`) gibt `lage` `nichtGeregelt`.
* § 6 bis § 8 (Benutzung vor Ablauf im Einzelfall, Frist für die Mitteilung, Gegendarstellung): nicht Teil der Lage. Dazu gehören
  § 6 Abs 1 Satz 2 (Benutzung durch die Übergeberin oder den Übergeber), Abs 2 und 5 (Benutzung auch nach Ablauf unter Bedingungen)
  und § 7 Abs 2 (Deposita).
* Übergangsrecht LGBl. Nr. 60/2025 (Art. II Abs 2: anhängige Übergaben und Verfahren nach den bisher geltenden Vorschriften):
  nicht modelliert; er betrifft die am 1. 9. 2025 anhängigen Übergaben,
  Anträge, Begehren und Verfahren.
* Die Vereinbarung steht im Wortlaut nur bei Absatz 1 (Lesart): läuft die verlängerte Frist des Absatzes 3 sicher noch,
  sagt `lage` `laeuft`, sonst `offen`.

## Rechtsprechung

Abfrage am 30. Dezember 2026 nach „Archivgesetz“ und „Archivgut“ in den Rechtssätzen und Entscheidungstexten (Justiz, VfGH, VwGH,
LVwG): keine Treffer.

## Geltungsbeginn

Stichtag vor 2025-09-01: `nichtGeregelt` (die Fassung 2018 bis 2025 ist nicht als Lage modelliert).
-/

-- Modultabelle: § 5 Abs 1 bis 3 Oö. Archivgesetz (Schutzfrist 30 Jahre, Vereinbarung offen, besondere Kategorien mit 100 Jahren) | `ooe_vor_fassung`, `beispielAkte`, `beispielBesonders`

namespace AustrianLawLean.OOeAG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Landesarchive

/-- § 5 Abs 1: allgemeine Schutzfrist in Jahren. -/
def schutzfristJahre : Nat := 30

/-- § 5 Abs 3 zweiter Satz: Jahre nach der Geburt, wenn der Todestag nicht feststellbar ist. -/
def nachGeburtJahre : Nat := 100

/-- Erster Tag der Fassung LOO40026192 (2025-09-01). -/
def gilt_ab : Datum := ⟨2025, 9, 1⟩

/-- Eingabe für ein Archivgut. Tatsachen sind Pflichtfelder. -/
structure Archivgut where
  /-- Letzte inhaltliche Bearbeitung bzw. jüngstes Schriftstück einer Akte (Abs 2). -/
  beginn : Datum
  /-- Vor der Übergabe bereits öffentlich zugänglich (Abs 1). -/
  vorUebergabeOeffentlich : Bool
  /-- Öffentliches Archivgut im Sinne des Absatzes 1 (sonstiges Archivgut von öffentlichem Interesse fällt nicht unter § 5, § 2 Z 2). -/
  oeffentlichesArchivgut : Bool
  /-- Unterlagen aus den Büros der Regierungsmitglieder, Landtagspräsidien, Klubs, Bürgermeister oder Stadtsenatsmitglieder
      (§ 5 Abs 4): eigene Frist ab dem Ausscheiden. -/
  funktionstraegerUnterlagen : Bool
  /-- Gesetzlich anderes bestimmt (Abs 1). -/
  andereRegelGesetzlich : Bool
  /-- Durch Vereinbarung anderes bestimmt (Abs 1, seit 2025-09-01). -/
  vereinbarung : Bool
  /-- Besondere Kategorien personenbezogener Daten, Strafdaten oder Daten für Zwecke der Sicherheitspolizei (Abs 3). -/
  besonders : Bool
  /-- Einwilligung der betroffenen Person zu Lebzeiten in die Einsichtnahme (Abs 3). -/
  eingewilligt : Bool
  /-- Geburt der betroffenen Person (nur gelesen, wenn besonders). -/
  geburt : Datum
  /-- Todesangabe (nur gelesen, wenn besonders). -/
  tod : Tod

/-- Lage eines Archivguts am Stichtag nach § 5 Abs 1 bis 3 Oö. Archivgesetz (siehe Kopf zu den Lesarten). -/
def lage (a : Archivgut) (stichtag : Datum) : Lage :=
  if Datum.lt stichtag gilt_ab then .nichtGeregelt
  else if a.funktionstraegerUnterlagen then .nichtGeregelt
  else if !a.oeffentlichesArchivgut then .offen
  else if a.andereRegelGesetzlich then .offen
  else if a.vereinbarung then
    if a.besonders && !a.eingewilligt then
      beiLebend a.tod (match nachTod nachGeburtJahre a.geburt a.tod with
        | some t => mitOffenerWertung t stichtag
        | none => .offen)
    else .offen
  else
    let allgemein := jahrestag a.beginn schutzfristJahre
    let ausnahme := a.vorUebergabeOeffentlich
    if a.besonders && !a.eingewilligt then
      beiLebend a.tod (if ausnahme then personenLageOhne (nachTod nachGeburtJahre a.geburt a.tod) stichtag
      else personenLage allgemein (nachTod nachGeburtJahre a.geburt a.tod) stichtag)
    else if ausnahme then .keineSchutzfrist
    else an allgemein stichtag

/-- Vor dem 2025-09-01 sagt das Modul nichts: `nichtGeregelt`. -/
theorem ooe_vor_fassung (a : Archivgut) (s : Datum) (h : Datum.lt s gilt_ab = true) :
    lage a s = .nichtGeregelt := by
  unfold lage
  simp [h]

/-- Beispiel: öffentliches Archivgut, Beginn 1. März 2000, keine Vereinbarung; der Jahrestag ist der 1. März 2030. -/
def beispielAkte : Archivgut :=
  { beginn := ⟨2000, 3, 1⟩, vorUebergabeOeffentlich := false, oeffentlichesArchivgut := true, funktionstraegerUnterlagen := false, andereRegelGesetzlich := false, vereinbarung := false,
    besonders := false, eingewilligt := false, geburt := ⟨1900, 1, 1⟩, tod := .offen }

example : lage beispielAkte ⟨2025, 9, 1⟩ = .laeuft ⟨2030, 3, 1⟩ := by decide
example : lage beispielAkte ⟨2030, 3, 1⟩ = .offen := by decide
example : lage beispielAkte ⟨2030, 3, 2⟩ = .abgelaufen := by decide
example : lage beispielAkte ⟨2025, 8, 31⟩ = .nichtGeregelt := by decide
example : lage { beispielAkte with vereinbarung := true } ⟨2026, 1, 1⟩ = .offen := by decide

/-- Beispiel: sonstiges Archivgut (§ 2 Z 2), nicht öffentlich im Sinne des § 5: `offen`. -/
example : lage { beispielAkte with oeffentlichesArchivgut := false } ⟨2026, 1, 1⟩ = .offen := by decide

/-- Beispiel: besondere Kategorien, Akte von 1994 (allgemeine Frist bis 2024-03-01), Geburt 1930 am 1. Juni, Tod unbekannt:
    die Sperre endet 100 Jahre nach der Geburt, am 1. Juni 2030. -/
def beispielBesonders : Archivgut :=
  { beispielAkte with beginn := ⟨1994, 3, 1⟩, besonders := true, geburt := ⟨1930, 6, 1⟩, tod := .nichtFeststellbar }

example : lage beispielBesonders ⟨2025, 9, 1⟩ = .laeuft ⟨2030, 6, 1⟩ := by decide

-- Beispiel: Einwilligung zu Lebzeiten nimmt die besondere Regel weg; die allgemeine Frist (2024-03-01) ist vorbei.
example : lage { beispielBesonders with eingewilligt := true } ⟨2025, 9, 1⟩ = .abgelaufen := by decide

/-- Zu Lebzeiten gibt das Modell Archivgut mit den Daten des Absatzes 3 ohne Einwilligung an keinem Stichtag frei, auch
    nicht bei einer Vereinbarung. -/
theorem ooe_lebend_nie_frei (a : Archivgut) (s : Datum) (hk : a.besonders = true) (he : a.eingewilligt = false)
    (ht : a.tod = .lebt) : lage a s ≠ .abgelaufen ∧ lage a s ≠ .keineSchutzfrist := by
  unfold lage beiLebend
  simp only [hk, he, ht]
  repeat' split
  all_goals simp_all

example : lage { beispielBesonders with tod := .lebt } ⟨2026, 1, 1⟩ = .gesperrtBisTod := by decide
example : lage { beispielBesonders with vereinbarung := true } ⟨2026, 1, 1⟩ = .laeuft ⟨2030, 6, 1⟩ := by decide
example : lage { beispielBesonders with vereinbarung := true } ⟨2031, 1, 1⟩ = .offen := by decide
example : lage { beispielAkte with funktionstraegerUnterlagen := true } ⟨2040, 1, 1⟩ = .nichtGeregelt := by decide
example : lage beispielBesonders ⟨2030, 6, 1⟩ = .offen := by decide
example : lage beispielBesonders ⟨2030, 6, 2⟩ = .abgelaufen := by decide
example : jahrestag ⟨2000, 2, 29⟩ schutzfristJahre = ⟨2030, 2, 28⟩ := by decide

end AustrianLawLean.OOeAG
