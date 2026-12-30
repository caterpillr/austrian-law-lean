import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Landesarchive.Schutzfrist

/-!
# Kärntner Landesarchivgesetz (K-LAG): Schutzfristen (§ 12 Abs 1 bis 3)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, Kärntner Landesarchivgesetz – K-LAG, Gesetzesnummer 10000219, Abruf vom 30. Dezember 2026.
§ 12 in der Fassung LKT40020422 (in Kraft seit 2025-09-01). Die Absätze 1 bis 3 haben in der Fassung vom 2023-01-01 bis 2025-08-31 denselben Wortlaut, deshalb beginnt die Funktion am 2023-01-01. Frühere Fassungen sind nicht verglichen: vor dem 2023-01-01 gibt `lage` `nichtGeregelt`.

Zitate (Wortlaut der Fassung LKT40020422):
* § 12 Abs 1: „Archivalien unterliegen einer Schutzfrist von 20 Jahren“, soweit nicht gesetzlich anderes bestimmt ist oder die
  Archivalien bereits im Zeitpunkt ihrer Entstehung zur Veröffentlichung bestimmt oder vor ihrer Übergabe an die Anstalt
  bereits öffentlich zugänglich waren.
* § 12 Abs 2: „Der Lauf der Schutzfrist beginnt mit dem Datum der letzten inhaltlichen Bearbeitung der Unterlagen.“ Sind die
  Unterlagen aktenmäßig zusammengefasst, ist das Datum des jüngsten Schriftstücks maßgeblich.
* § 12 Abs 3: Personenbezogene Archivalien „dürfen erst mit dem Tod der betroffenen Person zugänglich gemacht werden“, es sei
  denn, die betroffene Person hat in eine Einsichtnahme schon zu Lebzeiten ausdrücklich eingewilligt. „endet die Schutzfrist
  110 Jahre nach der Geburt der betroffenen Person“, wenn der Todestag nicht oder nur mit unverhältnismäßigem Aufwand
  festzustellen ist.

## Befunde

* Nicht personenbezogene Archivalien sind, soweit keine Ausnahme des Abs 1 greift, 20 Jahre nach der letzten inhaltlichen
  Bearbeitung gesperrt (`lage`, Fall `beispielAkte`).
* Bei personenbezogenen Archivalien ohne Einwilligung gilt der spätere Tag aus allgemeiner Frist und Tod (Lesart Zusammentreffen,
  siehe `Landesarchive/Schutzfrist.lean`); ohne feststellbaren Tod endet die Sperre 110 Jahre nach der Geburt.
* Eine Einwilligung zu Lebzeiten nimmt die personenbezogene Regel weg; dann gilt nur die allgemeine Frist (Beispiel
  `beispielPersonEingewilligt`).

* Lebt die betroffene Person und hat sie nicht eingewilligt, ist gesperrt (`gesperrtBisTod`).
* Bestehen für übernommene Archivalien (§ 5 Abs 2) rechtsgeschäftlich vereinbarte oder letztwillig verfügte Zugangsregeln,
  gelten diese (§ 10 Abs 3: „gelten hinsichtlich des Zugangs zu diesen sowohl zu amtlichen als auch zu nichtamtlichen Zwecken
  die besonderen Zugangsregelungen“); ihren Inhalt kennt das Modell nicht: `offen`.

## Nicht modelliert

* Mehrere betroffene Personen: `lage` gilt für genau eine; für jede eigens aufrufen.
* § 12 Abs 4 bis 6 (Zugang vor Ablauf der Frist im Einzelfall, Versagungsgründe, Geheimhaltung, Erschließung): eigene Prüfung,
  wenn der Zugang im Einzelfall beantragt wird. § 12 Abs 9 (amtlicher Zugang auch innerhalb der Frist) ist ebenfalls nicht geprüft.
* § 12 Abs 7 (Teilzugang) und § 13 (Ausschluss vom Zugang, auch nach Ablauf der Frist), § 15 Abs 3 (Reproduktionen während der Frist): nicht Teil der Lage.
* § 7 und § 8 (Anbieten und Übernahme) und § 9 (Verwaltung und Sicherung der Archivalien, Erschließung als Grund für Zugangsbeschränkung); § 10 Abs 1 (Geheimhaltungsverpflichtungen); der
  Inhalt besonderer Zugangsregeln nach § 10 Abs 3.

## Rechtsprechung

Abfrage am 30. Dezember 2026 nach „Archivalien“ und „Schutzfrist“ in den Rechtssätzen des Bundes- und Landesrechts (Justiz,
VfGH, VwGH, LVwG) sowie in den Entscheidungstexten: keine Treffer.

## Geltungsbeginn

Stichtag vor 2023-01-01: `nichtGeregelt` (die Fassung vor 2023 ist nicht verglichen). Der Verweis auf die 2025-09-01-Fassung des
übrigen § 12 betrifft nur die nicht modellierten Absätze.
-/

-- Modultabelle: § 12 Abs 1 bis 3 K-LAG (Schutzfrist 20 Jahre, Beginn, personenbezogene Archivalien) | `klag_vor_fassung`, `beispielAkte`, `beispielPerson`

namespace AustrianLawLean.KLAG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Landesarchive

/-- § 12 Abs 1: Schutzfrist in Jahren. -/
def schutzfristJahre : Nat := 20

/-- § 12 Abs 3 zweiter Satz: Jahre nach der Geburt, wenn der Todestag nicht feststellbar ist. -/
def nachGeburtJahre : Nat := 110

/-- Erster Tag, an dem die Absätze 1 bis 3 in dieser Form gelten (Fassung ab 2023-01-01). -/
def gilt_ab : Datum := ⟨2023, 1, 1⟩

/-- Eingabe für ein Archivgut. Tatsachen sind Pflichtfelder; Voreinstellungen gibt es nicht. -/
structure Archivgut where
  /-- Letzte inhaltliche Bearbeitung bzw. jüngstes Schriftstück einer Akte (Abs 2). -/
  beginn : Datum
  /-- Im Zeitpunkt der Entstehung zur Veröffentlichung bestimmt (Abs 1). -/
  zurVeroeffentlichungBestimmt : Bool
  /-- Vor der Übergabe an die Anstalt bereits öffentlich zugänglich (Abs 1). -/
  vorUebergabeOeffentlich : Bool
  /-- Nach § 5 Abs 2 in das Eigentum der Anstalt übernommen und dabei besondere Zugangsregeln vereinbart oder letztwillig
      verfügt (§ 10 Abs 3). -/
  uebernahmeRegel : Bool
  /-- Gesetzlich anderes bestimmt (Abs 1, „soweit nicht gesetzlich anderes bestimmt ist“). -/
  andereRegelGesetzlich : Bool
  /-- Personenbezogene Archivalien (Abs 3). -/
  personenbezogen : Bool
  /-- Einwilligung der betroffenen Person zu Lebzeiten in die Einsichtnahme (Abs 3). -/
  eingewilligt : Bool
  /-- Geburt der betroffenen Person (nur gelesen, wenn personenbezogen). -/
  geburt : Datum
  /-- Todesangabe (nur gelesen, wenn personenbezogen). -/
  tod : Tod

/-- Lage eines Archivguts am Stichtag nach § 12 Abs 1 bis 3 K-LAG (siehe Kopf zu den Lesarten).
@key 10000219/p12/abs1
@key 10000219/p12/abs2
@key 10000219/p12/abs3
@nicht-modelliert 10000219/p12/abs4: Zugang vor Ablauf der Frist auf Antrag; Einzelfallprüfung
@nicht-modelliert 10000219/p12/abs5: Gründe gegen den vorzeitigen Zugang; Einzelfallprüfung
@nicht-modelliert 10000219/p12/abs6: vorzeitiger Zugang zu personenbezogenen Archivalien; Zustimmung und Interessenabwägung im Einzelfall
@nicht-modelliert 10000219/p12/abs7: teilweiser Zugang; Einzelfallprüfung
@nicht-modelliert 10000219/p12/abs8: Verfahren nach dem Informationsfreiheitsgesetz
@nicht-modelliert 10000219/p12/abs9: Zugang zu amtlichen Zwecken -/
def lage (a : Archivgut) (stichtag : Datum) : Lage :=
  if Datum.lt stichtag gilt_ab then .nichtGeregelt
  else if a.uebernahmeRegel then .offen
  else if a.andereRegelGesetzlich then .offen
  else
    let allgemein := jahrestag a.beginn schutzfristJahre
    let ausnahme := a.zurVeroeffentlichungBestimmt || a.vorUebergabeOeffentlich
    if a.personenbezogen && !a.eingewilligt then
      if ausnahme then mitLebender a.tod (personenLageOhne (nachTod nachGeburtJahre a.geburt a.tod) stichtag)
      else mitLebender a.tod (personenLage allgemein (nachTod nachGeburtJahre a.geburt a.tod) stichtag)
    else if ausnahme then .keineSchutzfrist
    else an allgemein stichtag

/-- Vor dem 2023-01-01 sagt das Modul nichts: `nichtGeregelt` (entfaltet nur die erste Prüfung von `lage`). -/
theorem klag_vor_fassung (a : Archivgut) (s : Datum) (h : Datum.lt s gilt_ab = true) :
    lage a s = .nichtGeregelt := by
  unfold lage
  simp [h]

/-- Beispiel: Akte vom 1. März 2005, nicht personenbezogen; der Jahrestag ist der 1. März 2025 (vor der Fassung 2023 gibt es
    kein Ergebnis, daher ein jüngerer Beginn). -/
def beispielAkte : Archivgut :=
  { beginn := ⟨2005, 3, 1⟩, zurVeroeffentlichungBestimmt := false, vorUebergabeOeffentlich := false,
    uebernahmeRegel := false, andereRegelGesetzlich := false, personenbezogen := false, eingewilligt := false,
    geburt := ⟨1900, 1, 1⟩, tod := .offen }

example : lage beispielAkte ⟨2025, 2, 28⟩ = .laeuft ⟨2025, 3, 1⟩ := by decide
example : lage beispielAkte ⟨2025, 3, 1⟩ = .offen := by decide
example : lage beispielAkte ⟨2025, 3, 2⟩ = .abgelaufen := by decide
example : lage beispielAkte ⟨2022, 12, 31⟩ = .nichtGeregelt := by decide
example : lage { beispielAkte with vorUebergabeOeffentlich := true } ⟨2025, 3, 2⟩ = .keineSchutzfrist := by decide

/-- Beispiel: Personalakte. Allgemeine Frist ab 2000-01-01 endet 2020-01-01; der Tod am 10. Mai 2024 ist später. -/
def beispielPerson : Archivgut :=
  { beispielAkte with beginn := ⟨2000, 1, 1⟩, personenbezogen := true, geburt := ⟨1930, 6, 1⟩, tod := .bekannt ⟨2024, 5, 10⟩ }

example : lage beispielPerson ⟨2024, 5, 9⟩ = .laeuft ⟨2024, 5, 10⟩ := by decide
example : lage beispielPerson ⟨2024, 5, 10⟩ = .offen := by decide
example : lage beispielPerson ⟨2024, 5, 11⟩ = .abgelaufen := by decide

/-- Beispiel: Einwilligung zu Lebzeiten nimmt die personenbezogene Regel weg; allgemeine Frist (2020-01-01) ist abgelaufen. -/
def beispielPersonEingewilligt : Archivgut := { beispielPerson with eingewilligt := true }

example : lage beispielPersonEingewilligt ⟨2024, 5, 9⟩ = .abgelaufen := by decide

/-- Beispiel: ohne feststellbaren Tod endet die Sperre 110 Jahre nach der Geburt (1930 + 110 = 2040). -/
example : lage { beispielPerson with tod := .nichtFeststellbar } ⟨2024, 5, 9⟩ = .laeuft ⟨2040, 6, 1⟩ := by decide

-- Beispiele: lebende Person ohne Einwilligung (nach der allgemeinen Frist gesperrt), mit Einwilligung; besondere Zugangsregeln.
example : lage { beispielPerson with tod := .lebt } ⟨2025, 1, 1⟩ = .gesperrtBisTod := by decide
example : lage { beispielPersonEingewilligt with tod := .lebt } ⟨2025, 1, 1⟩ = .abgelaufen := by decide
example : lage { beispielPerson with tod := .lebt, vorUebergabeOeffentlich := true } ⟨2025, 1, 1⟩ = .gesperrtBisTod := by decide
example : lage { beispielAkte with uebernahmeRegel := true } ⟨2025, 3, 2⟩ = .offen := by decide

-- Beispiele: der 110-Jahres-Tag (1. Juni 2040) und eine Geburt am 29. Februar 1932 (Ende 28. Februar 2042).
example : lage { beispielPerson with tod := .nichtFeststellbar } ⟨2040, 5, 31⟩ = .laeuft ⟨2040, 6, 1⟩ := by decide
example : lage { beispielPerson with tod := .nichtFeststellbar } ⟨2040, 6, 1⟩ = .offen := by decide
example : lage { beispielPerson with tod := .nichtFeststellbar } ⟨2040, 6, 2⟩ = .abgelaufen := by decide
example : lage { beispielPerson with geburt := ⟨1932, 2, 29⟩, tod := .nichtFeststellbar } ⟨2042, 2, 28⟩ = .offen := by decide

-- Beispiele: Beginn am 29. Februar 2004; 20 Jahre später ist wieder ein Schaltjahr.
example : lage { beispielAkte with beginn := ⟨2004, 2, 29⟩ } ⟨2024, 2, 28⟩ = .laeuft ⟨2024, 2, 29⟩ := by decide
example : lage { beispielAkte with beginn := ⟨2004, 2, 29⟩ } ⟨2024, 2, 29⟩ = .offen := by decide
example : lage { beispielAkte with beginn := ⟨2004, 2, 29⟩ } ⟨2024, 3, 1⟩ = .abgelaufen := by decide

end AustrianLawLean.KLAG
