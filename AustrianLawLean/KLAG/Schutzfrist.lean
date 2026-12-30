import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Landesarchive.Schutzfrist

/-!
# Kärntner Landesarchivgesetz (K-LAG): Schutzfristen (§ 12 Abs 1 bis 3)

Keine Rechtsauskunft. Siehe README.

Angenommen ist eine betroffene Person je Archivgut; bei mehreren ist je Person zu prüfen, und die Frist ist erst abgelaufen,
wenn sie für alle `abgelaufen` ist.

Fassung: RIS, Landesrecht Kärnten, Kärntner Landesarchivgesetz – K-LAG, Gesetzesnummer `10000219`, Abruf vom 30. Dezember 2026.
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

* Nicht personenbezogene Archivalien sind 20 Jahre nach der letzten inhaltlichen Bearbeitung gesperrt (`lage`, Fall
  `beispielAkte`).
* Bei personenbezogenen Archivalien ohne Einwilligung gilt der spätere Tag aus allgemeiner Frist und Tod (Lesart Zusammentreffen,
  siehe `Landesarchive/Schutzfrist.lean`); ohne feststellbaren Tod endet die Sperre 110 Jahre nach der Geburt.
* Eine Einwilligung zu Lebzeiten nimmt die personenbezogene Regel weg; dann gilt nur die allgemeine Frist (Beispiel
  `beispielPersonEingewilligt`).

## Nicht modelliert

* § 12 Abs 8 (Verfahren nach dem Informationsfreiheitsgesetz) und Abs 9 (amtlicher Zugang auch innerhalb der Frist). § 12 Abs 4 bis 6
  rechnet `zugangVorAblauf`. Eine eigene Auskunft über die eigenen Daten regelt das K-LAG in den §§ 10 bis 15 nicht.
* § 12 Abs 7 (Teilzugang) und § 13 (Ausschluss vom Zugang, auch nach Ablauf der Frist), § 15 Abs 3 (Reproduktionen während der Frist): nicht Teil der Lage.
* § 7 und § 8 (Anbieten und Übernahme) und § 9 (Verwaltung und Sicherung der Archivalien, Erschließung als Grund für Zugangsbeschränkung); § 10 Abs 1 und 3 (Geheimhaltung, Zugangsregeln).

## Rechtsprechung

Abfrage am 30. Dezember 2026 nach „Archivalien“ und „Schutzfrist“ in den Rechtssätzen des Bundes- und Landesrechts (Justiz,
VfGH, VwGH, LVwG) sowie in den Entscheidungstexten: keine Treffer.

## Geltungsbeginn

Stichtag vor 2023-01-01: `nichtGeregelt` (die Fassung vor 2023 ist nicht verglichen).
-/

-- Modultabelle: § 12 Abs 1 bis 3 K-LAG (Schutzfrist 20 Jahre, Beginn, personenbezogene Archivalien) | `klag_vor_fassung`, `klag_zugang_beispiele`

namespace AustrianLawLean.KLAG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Landesarchive

/-- § 12 Abs 1: Schutzfrist in Jahren.
    @key 10000219/p12/abs1 -/
def schutzfristJahre : Nat := 20

/-- § 12 Abs 3 zweiter Satz: Jahre nach der Geburt, wenn der Todestag nicht feststellbar ist.
    @key 10000219/p12/abs3/satz2 -/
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
  /-- Von der Anstalt ins Eigentum übernommene Archivalien, für deren Zugang eine vereinbarte oder letztwillig verfügte Regelung
      besteht (§ 10 Abs 3): dann gilt diese. -/
  vertraglicheZugangsregel : Bool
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
    @key 10000219/p12/abs2
    @key 10000219/p12/abs3/satz1
    @nicht-modelliert 10000219/p12/abs7: Teilzugang zu den Archivalien ohne Versagungsgrund; Trennbarkeit und Aufwand im Einzelfall.
    @nicht-modelliert 10000219/p12/abs8: Verfahren nach dem Informationsfreiheitsgesetz; Verfahrensregel.
    @nicht-modelliert 10000219/p12/abs9: Amtlicher Zugang der Behörden und der übergebenden Stellen; nicht Teil des Antrags einer Privatperson. -/
def lage (a : Archivgut) (stichtag : Datum) : Lage :=
  if Datum.lt stichtag gilt_ab then .nichtGeregelt
  else if a.vertraglicheZugangsregel || a.andereRegelGesetzlich then .offen
  else
    let allgemein := jahrestag a.beginn schutzfristJahre
    let ausnahme := a.zurVeroeffentlichungBestimmt || a.vorUebergabeOeffentlich
    if a.personenbezogen && !a.eingewilligt then
      beiLebend a.tod (if ausnahme then personenLageOhne (nachTod nachGeburtJahre a.geburt a.tod) stichtag
      else personenLage allgemein (nachTod nachGeburtJahre a.geburt a.tod) stichtag)
    else if ausnahme then .keineSchutzfrist
    else an allgemein stichtag

/-- Ein Antrag auf Zugang vor Ablauf der Schutzfrist (§ 12 Abs 4 bis 6). -/
structure Antrag where
  /-- Ein Antrag ist gestellt (Abs 4). -/
  beantragt : Bool
  /-- Geheimhaltung aus den Gründen des Abs 5 lit a erforderlich und nicht anderes bestimmt. -/
  geheimhaltung : Grundlagen.Wertung.Wertung
  /-- Noch nicht hinreichend aufbereitet (Abs 5 lit b). -/
  nichtAufbereitet : Bool
  /-- Personenbezogene Archivalien (Abs 6). -/
  personenbezogen : Bool
  /-- Die betroffene Person, nach ihrem Tod ihre Angehörigen, hat zugestimmt (Abs 6 lit a). -/
  zustimmung : Bool
  /-- Das Interesse am Zugang überwiegt, der Zugang ist verhältnismäßig, anders nicht erreichbar und die Interessen sind gewahrt
      (Abs 6 lit b). -/
  interesseUeberwiegt : Grundlagen.Wertung.Wertung

/-- Die Versagungsgründe des Abs 5 und, bei personenbezogenen Archivalien, das Fehlen beider Wege des Abs 6. -/
def hindernis (a : Antrag) : Grundlagen.Wertung.Wertung :=
  Grundlagen.Wertung.Wertung.oder
    (Grundlagen.Wertung.Wertung.oder a.geheimhaltung (if a.nichtAufbereitet then .ja else .nein))
    (if a.personenbezogen && !a.zustimmung then Grundlagen.Wertung.Wertung.nicht a.interesseUeberwiegt else .nein)

/-- § 12 Abs 4 bis 6: Zugang vor Ablauf der Schutzfrist im Einzelfall auf Antrag („kann … gewährt werden“).
    @key 10000219/p12/abs4
    @key 10000219/p12/abs5
    @key 10000219/p12/abs6 -/
def zugangVorAblauf (a : Antrag) (stichtag : Datum) : Zugang :=
  if Datum.lt stichtag gilt_ab then .offen
  else zugang a.beantragt .ja (hindernis a) .moeglich

/-- Beispiel: Antrag auf eine nicht personenbezogene Akte ohne Versagungsgrund. -/
def beispielAntrag : Antrag :=
  { beantragt := true, geheimhaltung := .nein, nichtAufbereitet := false, personenbezogen := false, zustimmung := false,
    interesseUeberwiegt := .nein }

/-- Die Zustimmung oder das überwiegende Interesse öffnet bei personenbezogenen Archivalien den Weg; ohne beides bleibt er zu. -/
theorem klag_zugang_beispiele :
    zugangVorAblauf beispielAntrag ⟨2026, 12, 30⟩ = .moeglich ∧
    zugangVorAblauf { beispielAntrag with beantragt := false } ⟨2026, 12, 30⟩ = .ohneAntrag ∧
    zugangVorAblauf { beispielAntrag with geheimhaltung := .ja } ⟨2026, 12, 30⟩ = .versagt ∧
    zugangVorAblauf { beispielAntrag with geheimhaltung := .offen } ⟨2026, 12, 30⟩ = .offen ∧
    zugangVorAblauf { beispielAntrag with nichtAufbereitet := true } ⟨2026, 12, 30⟩ = .versagt ∧
    zugangVorAblauf { beispielAntrag with personenbezogen := true } ⟨2026, 12, 30⟩ = .versagt ∧
    zugangVorAblauf { beispielAntrag with personenbezogen := true, zustimmung := true } ⟨2026, 12, 30⟩ = .moeglich ∧
    zugangVorAblauf { beispielAntrag with personenbezogen := true, interesseUeberwiegt := .ja } ⟨2026, 12, 30⟩ = .moeglich ∧
    zugangVorAblauf { beispielAntrag with personenbezogen := true, interesseUeberwiegt := .offen } ⟨2026, 12, 30⟩ = .offen ∧
    zugangVorAblauf beispielAntrag ⟨2022, 12, 31⟩ = .offen := by
  decide

/-- Vor dem 2023-01-01 sagt das Modul nichts: `nichtGeregelt`. -/
theorem klag_vor_fassung (a : Archivgut) (s : Datum) (h : Datum.lt s gilt_ab = true) :
    lage a s = .nichtGeregelt := by
  unfold lage
  simp [h]

/-- Beispiel: Akte vom 1. März 2005, nicht personenbezogen; der Jahrestag ist der 1. März 2025 (vor der Fassung 2023 gibt es
    kein Ergebnis, daher ein jüngerer Beginn). -/
def beispielAkte : Archivgut :=
  { beginn := ⟨2005, 3, 1⟩, zurVeroeffentlichungBestimmt := false, vorUebergabeOeffentlich := false,
    vertraglicheZugangsregel := false, andereRegelGesetzlich := false, personenbezogen := false, eingewilligt := false,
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

/-- Zu Lebzeiten der betroffenen Person, ohne Einwilligung, gibt das Modell an keinem Stichtag frei: personenbezogene
    Archivalien „dürfen erst mit dem Tod“ zugänglich gemacht werden. -/
theorem klag_lebend_nie_frei (a : Archivgut) (s : Datum) (hp : a.personenbezogen = true) (he : a.eingewilligt = false)
    (ht : a.tod = .lebt) : lage a s ≠ .abgelaufen ∧ lage a s ≠ .keineSchutzfrist := by
  unfold lage beiLebend
  simp only [hp, he, ht]
  repeat' split
  all_goals simp_all

example : lage { beispielPerson with tod := .lebt } ⟨2026, 1, 1⟩ = .gesperrtBisTod := by decide
example : lage { beispielAkte with vertraglicheZugangsregel := true } ⟨2026, 1, 1⟩ = .offen := by decide
example : lage { beispielPerson with tod := .nichtFeststellbar } ⟨2040, 6, 1⟩ = .offen := by decide
example : lage { beispielPerson with tod := .nichtFeststellbar } ⟨2040, 6, 2⟩ = .abgelaufen := by decide
-- 29. Februar: die Kalenderrechnung klemmt auf das Monatsende.
example : jahrestag ⟨2004, 2, 29⟩ schutzfristJahre = ⟨2024, 2, 29⟩ := by decide

-- Am ersten Tag der Fassung gilt der Zugang schon.
example : zugangVorAblauf beispielAntrag gilt_ab ≠ .offen := by decide +kernel

end AustrianLawLean.KLAG
