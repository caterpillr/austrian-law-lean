import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Landesarchive.Schutzfrist

/-!
# Oö. Archivgesetz: Schutzfristen, Benutzung vor Ablauf und Auskunft (§§ 5 bis 7)

Keine Rechtsauskunft. Siehe README.

Angenommen ist eine betroffene Person je Archivgut; bei mehreren ist je Person zu prüfen, und die Frist ist erst abgelaufen,
wenn sie für alle `abgelaufen` ist.

Fassung: RIS, Landesrecht Oberösterreich, Oö. Archivgesetz, Gesetzesnummer `20000258`, Abruf vom 30. Dezember 2026:
§ 5 (`LOO40026192`, in Kraft seit 2025-09-01), § 6 (`LOO40026193`), § 7 (`LOO40026194`). Gegenüber der Fassung vom 2018-05-25 bis 2025-08-31 ist in Absatz 1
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

## Benutzung vor Ablauf und Auskunft

`zugangVorAblauf` rechnet § 6 Abs 1 Satz 2, Abs 3 und 5, `zugangFunktionstraeger` § 6 Abs 4, `auskunftsanspruch` § 7 Abs 1 und 3;
die Acht-Wochen-Fristen (Abs 3 und 6, § 7 Abs 1) prüft `achtWochenEingehalten`. Die Fassungen vor dem 2025-09-01 sind nicht
verglichen; die Funktionen sagen davor `offen`.

## Nicht modelliert

* § 6 Abs 2 (Einschränkung der Benutzung, auch nach Ablauf), Abs 6 Satz 2 und 3 (Inhalt der Mitteilung, Bescheidantrag) und Abs 7
  (Benutzungsordnung). § 7 Abs 2 (Benutzung statt Auskunft) und Abs 4 (Gegendarstellung). § 8 (Dokumentation der Übergabe).
* Übergangsrecht LGBl. Nr. 60/2025 (Art. II Abs 2: anhängige Übergaben, Anträge und Verfahren nach den bisher geltenden
  Vorschriften): nicht modelliert.
* Die Vereinbarung steht im Wortlaut nur bei Absatz 1 (Lesart): läuft die verlängerte Frist des Absatzes 3 sicher noch,
  sagt `lage` `laeuft`, sonst `offen`.

## Rechtsprechung

Abfrage am 30. Dezember 2026 nach „Archivgesetz“ und „Archivgut“ in den Rechtssätzen und Entscheidungstexten (Justiz, VfGH, VwGH,
LVwG): keine Treffer.

## Geltungsbeginn

Stichtag vor 2025-09-01: `nichtGeregelt` (die Fassung 2018 bis 2025 ist nicht als Lage modelliert).
-/

-- Modultabelle: § 5 Abs 1 bis 3 Oö. Archivgesetz (Schutzfrist 30 Jahre, Vereinbarung offen, besondere Kategorien mit 100 Jahren) | `ooe_vor_fassung`, `ooe_zugang_beispiele`

namespace AustrianLawLean.OOeAG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Landesarchive

/-- § 5 Abs 1: allgemeine Schutzfrist in Jahren.
    @key 20000258/p5@LOO40026192/abs1 -/
def schutzfristJahre : Nat := 30

/-- § 5 Abs 3 zweiter Satz: Jahre nach der Geburt, wenn der Todestag nicht feststellbar ist.
    @key 20000258/p5@LOO40026192/abs3 -/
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
  /-- Ausscheiden aus der Funktion oder Auflösung des Klubs (nur gelesen bei Unterlagen nach § 5 Abs 4). -/
  ausscheiden : Datum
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

/-- Lage eines Archivguts am Stichtag nach § 5 Abs 1 bis 4 Oö. Archivgesetz (siehe Kopf zu den Lesarten). Unterlagen nach Abs 4:
    die Frist beginnt mit dem Ausscheiden; ob die Ausnahme ‚vorher öffentlich zugänglich‘ des Abs 1 auch für sie gilt, sagt der
    Text nicht: dann `offen`.
    @key 20000258/p5@LOO40026192/abs2
    @key 20000258/p5@LOO40026192/abs4/satz2
    @nicht-modelliert 20000258/p5@LOO40026192/abs4/satz1: Übergabe der Unterlagen an das Archiv nach dem Ausscheiden; Pflicht ohne Frist.
    @nicht-modelliert 20000258/p5@LOO40026192/abs4/satz3: Gesonderte versiegelte Aufbewahrung; Organisation.
    @nicht-modelliert 20000258/p5@LOO40026192/abs4/satz4: Gesicherte Datenspeicherung; Organisation. -/
def lage (a : Archivgut) (stichtag : Datum) : Lage :=
  if Datum.lt stichtag gilt_ab then .nichtGeregelt
  else if a.funktionstraegerUnterlagen && a.vorUebergabeOeffentlich then .offen
  else if !a.oeffentlichesArchivgut then .offen
  else if a.andereRegelGesetzlich then .offen
  else if a.vereinbarung then
    if a.besonders && !a.eingewilligt then
      beiLebend a.tod (match nachTod nachGeburtJahre a.geburt a.tod with
        | some t => mitOffenerWertung t stichtag
        | none => .offen)
    else .offen
  else
    let allgemein := jahrestag (if a.funktionstraegerUnterlagen then a.ausscheiden else a.beginn) schutzfristJahre
    let ausnahme := a.vorUebergabeOeffentlich
    if a.besonders && !a.eingewilligt then
      beiLebend a.tod (if ausnahme then personenLageOhne (nachTod nachGeburtJahre a.geburt a.tod) stichtag
      else personenLage allgemein (nachTod nachGeburtJahre a.geburt a.tod) stichtag)
    else if ausnahme then .keineSchutzfrist
    else an allgemein stichtag

/-- Ein Benutzungsbegehren vor Ablauf der Schutzfrist (§ 6 Abs 3). -/
structure Antrag where
  /-- Die Benutzung wird von der Übergeberin oder dem Übergeber selbst verlangt (§ 6 Abs 1 Satz 2). -/
  uebergeber : Bool
  /-- Das Begehren ist schriftlich gestellt. -/
  schriftlich : Bool
  /-- Zweck der wissenschaftlichen Forschung oder besonders berücksichtigungswürdige persönliche Gründe. -/
  zweck : Grundlagen.Wertung.Wertung
  /-- Gesetzliche Vorschriften stehen entgegen (Abs 3 Z 1). -/
  gesetzEntgegen : Bool
  /-- Überwiegende schutzwürdige öffentliche oder private Interessen stehen entgegen (Abs 3 Z 2). -/
  interessenEntgegen : Grundlagen.Wertung.Wertung
  /-- Die Benutzung ist nach Abs 5 nicht zulässig (Sicherheit, Rechte Dritter, Gefährdung, fehlende Zustimmungen). -/
  unzulaessig : Grundlagen.Wertung.Wertung

/-- § 6 Abs 1 Satz 2, Abs 3 und 5: Benutzung vor Ablauf der Schutzfrist; auf Begehren „ist zu ermöglichen“. Die Übergeberin oder
    der Übergeber darf auch innerhalb der Frist benutzen („zulässig“), außer Abs 5 schließt die Benutzung aus.
    @key 20000258/p6@LOO40026193/abs1/satz2
    @key 20000258/p6@LOO40026193/abs3
    @key 20000258/p6@LOO40026193/abs5
    @nicht-modelliert 20000258/p6@LOO40026193/abs1/satz1: Benutzung nach Ablauf; die Frist rechnet `lage`.
    @nicht-modelliert 20000258/p6@LOO40026193/abs2: Einschränkung oder Versagung bei Verstoß gegen die Benutzungsordnung, anderweitig erreichbarem Zweck oder Aufwand; Ermessen.
    @nicht-modelliert 20000258/p6@LOO40026193/abs7: Benutzungsordnung; Verordnungsermächtigung. -/
def zugangVorAblauf (a : Antrag) (stichtag : Datum) : Zugang :=
  if Datum.lt stichtag gilt_ab then .offen
  else if a.uebergeber then
    zugang true .ja a.unzulaessig .moeglich
  else zugang a.schriftlich a.zweck
    (Grundlagen.Wertung.Wertung.oder (if a.gesetzEntgegen then .ja else .nein)
      (Grundlagen.Wertung.Wertung.oder a.interessenEntgegen a.unzulaessig)) .zuErmoeglichen

/-- § 6 Abs 4: Unterlagen nach § 5 Abs 4 vor Ablauf der Frist „nur“ mit Einwilligung der seinerzeitigen Funktionsinhaberin, des
    Funktionsinhabers oder des Klubs; nach dem Tod der Person in der Frist entscheidet ein Organ (hier `offen`).
    @key 20000258/p6@LOO40026193/abs4 -/
def zugangFunktionstraeger (eingewilligt verstorben : Bool) (stichtag : Datum) : Zugang :=
  if Datum.lt stichtag gilt_ab then .offen
  else if verstorben then .offen
  else if eingewilligt then .moeglich else .ohneAntrag

/-- § 6 Abs 3 und 6: Ermöglicht oder schriftlich mitgeteilt ist binnen acht Wochen nach Einlangen des Begehrens zu handeln.
    @key 20000258/p6@LOO40026193/abs6/satz1
    @nicht-modelliert 20000258/p6@LOO40026193/abs6/satz2: Inhalt der Mitteilung.
    @nicht-modelliert 20000258/p6@LOO40026193/abs6/satz3: Bescheid kann auch nach unterbliebener Mitteilung beantragt werden.
    @nicht-modelliert 20000258/p6@LOO40026193/abs6/satz4-5: Anmerkung zur Novelle. -/
def benutzungRechtzeitig (einlangen tag : Datum) : Grundlagen.Wertung.Wertung :=
  if Datum.lt einlangen gilt_ab then .offen else achtWochenEingehalten einlangen tag

/-- § 7 Abs 1 Satz 2 und Abs 5 Satz 1: Auskunft oder schriftliche Mitteilung der Verweigerung binnen acht Wochen nach Einlangen.
    @key 20000258/p7@LOO40026194/abs1/satz2
    @key 20000258/p7@LOO40026194/abs5/satz1 -/
def auskunftRechtzeitig (einlangen tag : Datum) : Grundlagen.Wertung.Wertung :=
  if Datum.lt einlangen gilt_ab then .offen else achtWochenEingehalten einlangen tag

/-- § 7 Abs 1 und 3: Auskunft über die eigenen Daten auf schriftliches Begehren, soweit sie nicht schon einem gesetzlichen
    Auskunftsrecht unterliegen; binnen acht Wochen (`achtWochenEingehalten`).
    @key 20000258/p7@LOO40026194/abs1
    @key 20000258/p7@LOO40026194/abs3
    @nicht-modelliert 20000258/p7@LOO40026194/abs2: Benutzung statt Auskunft auch innerhalb der Schutzfrist; Wahl des Archivs.
    @nicht-modelliert 20000258/p7@LOO40026194/abs4: Gegendarstellung zu falschen Tatsachenbehauptungen; eigenes Recht ohne Frist.
    @nicht-modelliert 20000258/p7@LOO40026194/abs5/satz2-3: Inhalt der Mitteilung und Antrag auf Bescheid; Verfahren.
    @nicht-modelliert 20000258/p7@LOO40026194/abs5/satz4-5: Anmerkung zur Novelle.
    @nicht-modelliert 20000258/p7@LOO40026194/abs6: Weitergehende Rechte nach der Datenschutz-Grundverordnung bleiben unberührt. -/
def auskunftsanspruch (schriftlich erschlossen angaben : Bool) (aufwandImVerhaeltnis entgegen : Grundlagen.Wertung.Wertung)
    (stichtag : Datum) : Grundlagen.Wertung.Wertung :=
  if Datum.lt stichtag gilt_ab then .offen
  else if schriftlich then auskunft erschlossen angaben aufwandImVerhaeltnis entgegen else .nein

/-- Beispiel: Forschungsbegehren ohne Hindernis. -/
def beispielAntrag : Antrag :=
  { uebergeber := false, schriftlich := true, zweck := .ja, gesetzEntgegen := false, interessenEntgegen := .nein, unzulaessig := .nein }

/-- Benutzung, Auskunft und Fristen an Beispielen. -/
theorem ooe_zugang_beispiele :
    zugangVorAblauf beispielAntrag ⟨2026, 12, 30⟩ = .zuErmoeglichen ∧
    zugangVorAblauf { beispielAntrag with schriftlich := false } ⟨2026, 12, 30⟩ = .ohneAntrag ∧
    zugangVorAblauf { beispielAntrag with zweck := .nein } ⟨2026, 12, 30⟩ = .versagt ∧
    zugangVorAblauf { beispielAntrag with gesetzEntgegen := true } ⟨2026, 12, 30⟩ = .versagt ∧
    zugangVorAblauf { beispielAntrag with interessenEntgegen := .offen } ⟨2026, 12, 30⟩ = .offen ∧
    zugangVorAblauf { beispielAntrag with unzulaessig := .ja } ⟨2026, 12, 30⟩ = .versagt ∧
    zugangVorAblauf { beispielAntrag with uebergeber := true, schriftlich := false, zweck := .nein } ⟨2026, 12, 30⟩ = .moeglich ∧
    zugangVorAblauf { beispielAntrag with uebergeber := true, unzulaessig := .ja } ⟨2026, 12, 30⟩ = .versagt ∧
    zugangVorAblauf beispielAntrag ⟨2025, 8, 31⟩ = .offen ∧
    zugangFunktionstraeger true false ⟨2026, 12, 30⟩ = .moeglich ∧
    zugangFunktionstraeger false false ⟨2026, 12, 30⟩ = .ohneAntrag ∧
    zugangFunktionstraeger true true ⟨2026, 12, 30⟩ = .offen ∧
    zugangFunktionstraeger true false ⟨2025, 8, 31⟩ = .offen ∧
    benutzungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 26⟩ = .ja ∧ benutzungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 27⟩ = .nein ∧
    benutzungRechtzeitig ⟨2025, 8, 31⟩ ⟨2025, 9, 1⟩ = .offen ∧
    auskunftRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 26⟩ = .ja ∧ auskunftRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 27⟩ = .nein ∧
    auskunftRechtzeitig ⟨2025, 8, 31⟩ ⟨2025, 9, 1⟩ = .offen ∧
    auskunftsanspruch true true true .ja .nein ⟨2026, 12, 30⟩ = .ja ∧
    auskunftsanspruch false true true .ja .nein ⟨2026, 12, 30⟩ = .nein ∧
    auskunftsanspruch true true true .ja .nein ⟨2025, 8, 31⟩ = .offen := by
  decide +kernel

/-- Vor dem 2025-09-01 sagt das Modul nichts: `nichtGeregelt`. -/
theorem ooe_vor_fassung (a : Archivgut) (s : Datum) (h : Datum.lt s gilt_ab = true) :
    lage a s = .nichtGeregelt := by
  unfold lage
  simp [h]

/-- Beispiel: öffentliches Archivgut, Beginn 1. März 2000, keine Vereinbarung; der Jahrestag ist der 1. März 2030. -/
def beispielAkte : Archivgut :=
  { beginn := ⟨2000, 3, 1⟩, vorUebergabeOeffentlich := false, oeffentlichesArchivgut := true, funktionstraegerUnterlagen := false, ausscheiden := ⟨1900, 1, 1⟩, andereRegelGesetzlich := false, vereinbarung := false,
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
example : lage { beispielAkte with funktionstraegerUnterlagen := true, ausscheiden := ⟨2018, 3, 1⟩ } ⟨2048, 2, 28⟩ = .laeuft ⟨2048, 3, 1⟩ := by decide
example : lage { beispielAkte with funktionstraegerUnterlagen := true, ausscheiden := ⟨2018, 3, 1⟩, vorUebergabeOeffentlich := true } ⟨2026, 1, 1⟩ = .offen := by decide
example : lage beispielBesonders ⟨2030, 6, 1⟩ = .offen := by decide
example : lage beispielBesonders ⟨2030, 6, 2⟩ = .abgelaufen := by decide
example : jahrestag ⟨2000, 2, 29⟩ schutzfristJahre = ⟨2030, 2, 28⟩ := by decide

-- Am ersten Tag der Fassung gelten die Zugänge schon.
example : zugangVorAblauf beispielAntrag gilt_ab ≠ .offen ∧ zugangFunktionstraeger true false gilt_ab ≠ .offen ∧
    benutzungRechtzeitig gilt_ab gilt_ab ≠ .offen ∧ auskunftRechtzeitig gilt_ab gilt_ab ≠ .offen ∧
    auskunftsanspruch true true true .ja .nein gilt_ab ≠ .offen := by decide +kernel
-- Vereinbarung mit Einwilligung: keine Aussage; ohne Einwilligung zählt der Tod.
example : lage { beispielAkte with vereinbarung := true, besonders := true, eingewilligt := true, tod := .bekannt ⟨2000, 1, 1⟩ } ⟨2050, 1, 1⟩
    = .offen := by decide +kernel
example : lage { beispielAkte with besonders := true, vorUebergabeOeffentlich := true, geburt := ⟨1950, 1, 1⟩, tod := .nichtFeststellbar }
    ⟨2030, 1, 1⟩ = an ⟨2050, 1, 1⟩ ⟨2030, 1, 1⟩ := by decide +kernel

-- Vereinbarung ohne besondere Daten: keine Aussage, auch wenn die Person lebt.
example : lage { beispielAkte with vereinbarung := true, tod := .lebt } ⟨2050, 1, 1⟩ = .offen := by decide +kernel

end AustrianLawLean.OOeAG
