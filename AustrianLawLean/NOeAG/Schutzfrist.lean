import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Landesarchive.Schutzfrist

/-!
# NÖ Archivgesetz (NÖ AG): Schutzfristen, Zugang vor Ablauf und Auskunft (§§ 11 bis 13)

Keine Rechtsauskunft. Siehe README.

Angenommen ist eine betroffene Person je Archivgut; bei mehreren ist je Person zu prüfen, und die Frist ist erst abgelaufen,
wenn sie für alle `abgelaufen` ist.

Fassung: RIS, Landesrecht Niederösterreich, NÖ Archivgesetz, Gesetzesnummer `20001006`, Abruf vom 30. Dezember 2026:
§ 11 (`LNO40032026`), § 12 (`LNO40079793`, in Kraft seit 2025-09-01), § 13 (`LNO40032028`). Die Fassung 2018-05-25 bis 2025-08-31 hatte in Absatz 3 einen
weiteren Tatbestand: Sie nannte ‚personenbezogene Daten einschließlich besonderer Kategorien personenbezogener Daten‘; die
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

## Zugang vor Ablauf und Auskunft

`zugangVorAblauf` rechnet § 13 Abs 4 und 6 (Nutzung vor Ablauf auf schriftlichen Antrag), `zugangFunktionstraeger` § 13 Abs 5,
`auskunftsanspruch` § 11 Abs 1 und 3 (Auskunft über die eigenen Daten). Beide Vorschriften gelten in der gelesenen Fassung; die
Funktionen sagen vor dem 2025-09-01 `offen`, weil die ältere Fassung nicht verglichen ist.

## Nicht modelliert

* § 13 Abs 1 bis 3 (Nutzung nach Ablauf, Vereinbarungen, Nachweis des Interesses), Abs 7 (Bescheid über die Versagung) und Abs 8
  (Haftung). § 11 Abs 2 (Nutzung statt Auskunft) und Abs 4 (Gegendarstellung).
* § 9 (Verschluss bei Übergabe personenbezogener Daten): nicht Teil der Lage.

## Rechtsprechung

Abfrage am 30. Dezember 2026 nach „Archivgesetz“ und „Archivgut“ in den Rechtssätzen und Entscheidungstexten (Justiz, VfGH, VwGH,
LVwG): keine Treffer.

## Geltungsbeginn

Stichtag vor 2025-09-01: `nichtGeregelt`. Die Fassung 2018 bis 2025 ist nicht als Lage modelliert.
-/

-- Modultabelle: § 12 Abs 1 bis 3 NÖ AG (Schutzfrist 30 Jahre, besondere Kategorien mit Tod) | `noe_vor_fassung`, `noe_zugang_beispiele`

namespace AustrianLawLean.NOeAG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Landesarchive

/-- § 12 Abs 1: allgemeine Schutzfrist in Jahren; dieselbe Zahl ab dem Ausscheiden bei Archivgut nach § 9 Abs 2 (Abs 4).
    @key 20001006/p12/abs1
    @key 20001006/p12/abs4 -/
def schutzfristJahre : Nat := 30

/-- § 12 Abs 3 zweiter Satz: Jahre nach der Geburt, wenn der Todestag nicht feststellbar ist.
    @key 20001006/p12/abs3 -/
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
  /-- Ausscheiden des Funktionsträgers aus der Funktion (nur gelesen bei Unterlagen nach § 9 Abs 2). -/
  ausscheiden : Datum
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

/-- Lage eines Archivguts am Stichtag nach § 12 NÖ AG (siehe Kopf zu den Lesarten). Archivgut nach § 9 Abs 2: die Frist läuft ab
    dem Ausscheiden (Abs 4); die Ausnahme ‚vorher öffentlich zugänglich‘ des Abs 1 nennt Abs 4 nicht und gilt dafür nicht (Lesart).
    @key 20001006/p12/abs2 -/
def lage (a : Archivgut) (stichtag : Datum) : Lage :=
  if Datum.lt stichtag gilt_ab then .nichtGeregelt
  else if a.andereRegelGesetzlich then .offen
  else
    let allgemein := jahrestag (if a.funktionstraegerUnterlagen then a.ausscheiden else a.beginn) schutzfristJahre
    let ausnahme := a.vorUebernahmeOeffentlich && !a.funktionstraegerUnterlagen
    match a.kategorie with
    | .keine => if ausnahme then .keineSchutzfrist else an allgemein stichtag
    | .sonstigePersonenbezogen => if ausnahme then .keineSchutzfrist else an allgemein stichtag
    | .besonders =>
      if a.eingewilligt then (if ausnahme then .keineSchutzfrist else an allgemein stichtag)
      else beiLebend a.tod (if ausnahme then personenLageOhne (nachTod nachGeburtJahre a.geburt a.tod) stichtag
      else personenLage allgemein (nachTod nachGeburtJahre a.geburt a.tod) stichtag)

/-- Ein schriftlicher Antrag auf Nutzung vor Ablauf der Schutzfrist (§ 13 Abs 4). -/
structure Antrag where
  /-- Ein schriftlicher Antrag ist gestellt. -/
  schriftlich : Bool
  /-- Zweck der wissenschaftlichen Forschung oder besonders berücksichtigungswürdige persönliche Gründe. -/
  zweck : Grundlagen.Wertung.Wertung
  /-- Gesetzliche Vorschriften stehen entgegen (Abs 4 Z 1). -/
  gesetzEntgegen : Bool
  /-- Überwiegende schutzwürdige öffentliche oder private Interessen stehen entgegen (Abs 4 Z 2). -/
  interessenEntgegen : Grundlagen.Wertung.Wertung
  /-- Die Nutzung ist nach Abs 6 unzulässig (Datenschutz, Rechte Dritter, Gefährdung, fehlende Zustimmungen, Aufwand, persönliche
      oder öffentliche Interessen). -/
  unzulaessig : Grundlagen.Wertung.Wertung

/-- § 13 Abs 4 und 6: Nutzung vor Ablauf der Schutzfrist auf schriftlichen Antrag („kann … gestattet werden“).
    @key 20001006/p13/abs4
    @key 20001006/p13/abs6
    @nicht-modelliert 20001006/p13/abs1: Nutzung nach Ablauf der Frist nach Maßgabe der Benutzungsordnung; die Frist rechnet `lage`.
    @nicht-modelliert 20001006/p13/abs2: Vereinbarungen über Depotgut und Auflagen aus dem Erwerb bleiben unberührt.
    @nicht-modelliert 20001006/p13/abs3: Das Archiv darf den Nachweis eines berechtigten Interesses verlangen; Befugnis.
    @nicht-modelliert 20001006/p13/abs7: Bescheid der Landesregierung über die Versagung auf Antrag; Verfahren.
    @nicht-modelliert 20001006/p13/abs8: Haftung der Nutzer; Rechtsfolge außerhalb der Frist. -/
def zugangVorAblauf (a : Antrag) (stichtag : Datum) : Zugang :=
  if Datum.lt stichtag gilt_ab then .offen
  else zugang a.schriftlich a.zweck
    (Grundlagen.Wertung.Wertung.oder (if a.gesetzEntgegen then .ja else .nein)
      (Grundlagen.Wertung.Wertung.oder a.interessenEntgegen a.unzulaessig)) .moeglich

/-- § 13 Abs 5: Unterlagen aus den Büros nach § 9 Abs 2 vor Ablauf der Frist: mit schriftlicher Genehmigung des ehemaligen
    Funktionsträgers oder einer von ihm namhaft gemachten Person („kann … gestattet werden“).
    @key 20001006/p13/abs5 -/
def zugangFunktionstraeger (genehmigung : Bool) (stichtag : Datum) : Zugang :=
  if Datum.lt stichtag gilt_ab then .offen
  else if genehmigung then .moeglich else .ohneAntrag

/-- § 11 Abs 1 und 3: Auskunft über die eigenen Daten auf schriftlichen Antrag, soweit sie nicht schon einem gesetzlichen
    Auskunftsrecht unterliegen.
    @key 20001006/p11/abs1
    @key 20001006/p11/abs3
    @nicht-modelliert 20001006/p11/abs2: Nutzung statt Auskunft auch innerhalb der Schutzfrist; Wahl des Archivs.
    @nicht-modelliert 20001006/p11/abs4: Gegendarstellung zu falschen Tatsachenbehauptungen; eigenes Recht ohne Frist.
    @nicht-modelliert 20001006/p11/abs5: Bescheid über die Verweigerung der Auskunft oder Gegendarstellung; Verfahren.
    @nicht-modelliert 20001006/p11/abs6: Weitergehende Rechte nach der Datenschutz-Grundverordnung bleiben unberührt. -/
def auskunftsanspruch (schriftlich erschlossen angaben : Bool) (aufwandImVerhaeltnis entgegen : Grundlagen.Wertung.Wertung)
    (stichtag : Datum) : Grundlagen.Wertung.Wertung :=
  if Datum.lt stichtag gilt_ab then .offen
  else if schriftlich then auskunft erschlossen angaben aufwandImVerhaeltnis entgegen else .nein

/-- Beispiel: Forschungsantrag ohne Hindernis. -/
def beispielAntrag : Antrag :=
  { schriftlich := true, zweck := .ja, gesetzEntgegen := false, interessenEntgegen := .nein, unzulaessig := .nein }

/-- Zugang und Auskunft an Beispielen; jede Voraussetzung wirkt, `offen` bleibt `offen`. -/
theorem noe_zugang_beispiele :
    zugangVorAblauf beispielAntrag ⟨2026, 12, 30⟩ = .moeglich ∧
    zugangVorAblauf { beispielAntrag with schriftlich := false } ⟨2026, 12, 30⟩ = .ohneAntrag ∧
    zugangVorAblauf { beispielAntrag with zweck := .nein } ⟨2026, 12, 30⟩ = .versagt ∧
    zugangVorAblauf { beispielAntrag with gesetzEntgegen := true } ⟨2026, 12, 30⟩ = .versagt ∧
    zugangVorAblauf { beispielAntrag with interessenEntgegen := .ja } ⟨2026, 12, 30⟩ = .versagt ∧
    zugangVorAblauf { beispielAntrag with unzulaessig := .offen } ⟨2026, 12, 30⟩ = .offen ∧
    zugangVorAblauf beispielAntrag ⟨2025, 8, 31⟩ = .offen ∧
    zugangFunktionstraeger true ⟨2026, 12, 30⟩ = .moeglich ∧ zugangFunktionstraeger false ⟨2026, 12, 30⟩ = .ohneAntrag ∧
    zugangFunktionstraeger true ⟨2025, 8, 31⟩ = .offen ∧
    auskunftsanspruch true true true .ja .nein ⟨2026, 12, 30⟩ = .ja ∧
    auskunftsanspruch false true true .ja .nein ⟨2026, 12, 30⟩ = .nein ∧
    auskunftsanspruch true true true .ja .nein ⟨2025, 8, 31⟩ = .offen := by
  decide

/-- Vor dem 2025-09-01 sagt das Modul nichts: `nichtGeregelt`. -/
theorem noe_vor_fassung (a : Archivgut) (s : Datum) (h : Datum.lt s gilt_ab = true) :
    lage a s = .nichtGeregelt := by
  unfold lage
  simp [h]

/-- Beispiel: Akte vom 1. März 2000, keine besonderen Kategorien; der Jahrestag ist der 1. März 2030. -/
def beispielAkte : Archivgut :=
  { beginn := ⟨2000, 3, 1⟩, vorUebernahmeOeffentlich := false, funktionstraegerUnterlagen := false, ausscheiden := ⟨1900, 1, 1⟩, andereRegelGesetzlich := false, kategorie := .keine,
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
example : lage { beispielAkte with funktionstraegerUnterlagen := true, ausscheiden := ⟨2018, 3, 1⟩ } ⟨2048, 2, 28⟩ = .laeuft ⟨2048, 3, 1⟩ := by decide
example : lage { beispielAkte with funktionstraegerUnterlagen := true, ausscheiden := ⟨1990, 3, 1⟩, vorUebernahmeOeffentlich := true } ⟨2026, 1, 1⟩ = .abgelaufen := by decide
example : lage beispielBesonders ⟨2040, 6, 1⟩ = .offen := by decide
example : lage beispielBesonders ⟨2040, 6, 2⟩ = .abgelaufen := by decide
example : jahrestag ⟨2000, 2, 29⟩ schutzfristJahre = ⟨2030, 2, 28⟩ := by decide

-- Am ersten Tag der Fassung gelten die Zugänge schon.
example : zugangVorAblauf beispielAntrag gilt_ab ≠ .offen ∧ zugangFunktionstraeger true gilt_ab ≠ .offen ∧
    auskunftsanspruch true true true .ja .nein gilt_ab ≠ .offen := by decide +kernel
-- Frist vor Übernahme öffentlich, Todestag nicht feststellbar: es zählen die Jahre ab der Geburt, nicht die allgemeine Schutzfrist.
example : lage { beispielAkte with kategorie := .besonders, vorUebernahmeOeffentlich := true, geburt := ⟨1950, 1, 1⟩, tod := .nichtFeststellbar }
    ⟨2030, 1, 1⟩ = an ⟨2060, 1, 1⟩ ⟨2030, 1, 1⟩ := by decide +kernel

end AustrianLawLean.NOeAG
