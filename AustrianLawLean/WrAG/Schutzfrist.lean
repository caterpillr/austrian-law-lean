import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Landesarchive.Schutzfrist

/-!
# Wiener Archivgesetz: Schutzfristen, Verkürzung, Einsicht und Auskunft (§§ 7, 10, 11)

Keine Rechtsauskunft. Siehe README.

Angenommen ist eine betroffene Person je Archivgut; bei mehreren ist je Person zu prüfen, und die Frist ist erst abgelaufen,
wenn sie für alle `abgelaufen` ist.

Fassung: RIS, Landesrecht Wien, Wiener Archivgesetz, Gesetzesnummer `20000162`, Abruf vom 30. Dezember 2026:
§ 7 (`LWI40003110`), § 10 (`LWI40012711`, in Kraft seit 2018-05-25), § 11 (`LWI40012712`). Die Fassung vom 2024-06-01 hat denselben Wortlaut von § 10 (abgerufen am 30. Dezember 2026).
Die Fassung 2014 bis 2018 ist nicht verglichen: vor dem 2018-05-25 gibt `lage` `nichtGeregelt`.

Zitate (Wortlaut der Fassung LWI40012711):
* § 10 Abs 1: „So weit gesetzlich nichts anderes bestimmt ist, darf das Archivgut erst 30 Jahre nach der letzten inhaltlichen
  Bearbeitung zur Benützung freigegeben werden.“
* § 10 Abs 2: Archivgut, das „schutzwürdige personenbezogene Daten einschließlich personenbezogene Daten besonderer Kategorien im
  Sinne des Art. 9 der DSGVO“ enthält, unterliegt einer verlängerten Schutzfrist, „die erst mit dem Tod der betroffenen Person
  endet“, es sei denn, die betroffene Person hat in eine Einsichtnahme schon zu Lebzeiten ausdrücklich eingewilligt. „Ist der
  Todestag nicht feststellbar, endet die Schutzfrist 110 Jahre nach der Geburt der betreffenden Person.“ Die Bestimmungen des
  Personenstandsgesetzes bleiben unberührt.

## Befunde

* Archivgut ohne personenbezogene Daten ist 30 Jahre nach der letzten inhaltlichen Bearbeitung gesperrt (Beispiel `beispielAkte`).
* Schutzwürdige personenbezogene Daten: frei erst mit dem Tod, sonst 110 Jahre nach der Geburt; die allgemeine Frist gilt
  daneben (Lesart Zusammentreffen, siehe `Landesarchive/Schutzfrist.lean`). Beispiel `beispielPerson`.
* Ob die Daten schutzwürdig sind, ist eine Wertung. Ist sie offen, bleibt eine laufende allgemeine Frist `laeuft` (die Wertung kann
  nur verlängern); sonst steht `offen`, und nicht „nein“ (`mitOffenerWertung`).
* Unterlagen, die vor der Ablieferung öffentlich zugänglich waren, bleiben es (§ 9 Abs 2): `keineSchutzfrist`.

## Verkürzung, Einsicht und Auskunft

`zugangVorAblauf` rechnet die Verkürzung der Schutzfrist nach § 10 Abs 3, `zugangFunktionstraeger` § 7 Abs 3 Satz 4 und 5,
`auskunftsanspruch` § 11 Abs 1 und 3 (Auskunft über die eigenen Daten). Vor dem 2018-05-25 sagen die Funktionen `offen`.

## Nicht modelliert

* § 10 Abs 4 (Auflagen), Abs 5 (Nachlässe und Depotgut nach Übernahmevertrag; `lage` gibt dort `offen`) und Abs 6 (Benützung
  innerhalb der Frist zu amtlichen oder gerichtlichen Zwecken).
* § 11 Abs 2 (Einsicht statt Auskunft) und Abs 4 (Gegendarstellung); § 7 Abs 1 und 2 (Übernahme).
* Das Personenstandsgesetz, auf das § 10 Abs 2 am Ende verweist: nicht geprüft.

## Rechtsprechung

Abfrage am 30. Dezember 2026 nach „Archivgesetz“ und „Archivgut“ in den Rechtssätzen und Entscheidungstexten (Justiz, VfGH, VwGH,
LVwG): keine Treffer.

## Geltungsbeginn

Stichtag vor 2018-05-25: `nichtGeregelt`.
-/

-- Modultabelle: § 10 Abs 1 und 2 Wiener Archivgesetz (Schutzfrist 30 Jahre, schutzwürdige personenbezogene Daten mit Tod, offene Wertung) | `wr_vor_fassung`, `wr_zugang_beispiele`

namespace AustrianLawLean.WrAG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Landesarchive

/-- § 10 Abs 1: allgemeine Schutzfrist in Jahren; dieselbe Zahl ab dem Ausscheiden bei Archivgut nach § 7 Abs 3.
    @key 20000162/p10@LWI40012711/abs1
    @key 20000162/p7@LWI40003110/abs3 -/
def schutzfristJahre : Nat := 30

/-- § 10 Abs 2 zweiter Satz: Jahre nach der Geburt, wenn der Todestag nicht feststellbar ist.
    @key 20000162/p10@LWI40012711/abs2
    @nicht-modelliert 20000162/p7@LWI40003110/abs1: Einblick in die angebotenen Unterlagen und Festlegung mit Bescheid; Übernahmeverfahren.
    @nicht-modelliert 20000162/p7@LWI40003110/abs2: Festlegung bei maschinenlesbaren Unterlagen; Übernahmeverfahren. -/
def nachGeburtJahre : Nat := 110

/-- Erster Tag der Fassung LWI40012711 (2018-05-25). -/
def gilt_ab : Datum := ⟨2018, 5, 25⟩

/-- Eingabe für ein Archivgut. Tatsachen sind Pflichtfelder; die Wertung „schutzwürdig“ ist eine Wertung und hat keine
    Voreinstellung. -/
structure Archivgut where
  /-- Letzte inhaltliche Bearbeitung (Abs 1). -/
  beginn : Datum
  /-- Beim Landeshauptmann, den Mitgliedern der Landesregierung oder Bezirksvorstehern angefallenes Archivgut (§ 7 Abs 3):
      eigene Frist ab dem Ausscheiden. -/
  funktionstraegerUnterlagen : Bool
  /-- Ausscheiden aus der Funktion (nur gelesen bei Archivgut nach § 7 Abs 3). -/
  ausscheiden : Datum
  /-- Nachlass oder Depotgut: die Einsicht richtet sich nach dem Übernahmevertrag (§ 10 Abs 5). -/
  vertraglicheZugangsregel : Bool
  /-- Gesetzlich anderes bestimmt (Abs 1, „So weit gesetzlich nichts anderes bestimmt ist“). -/
  andereRegelGesetzlich : Bool
  /-- Unterlagen, die vor der Ablieferung an das Wiener Stadt- und Landesarchiv öffentlich zugänglich waren (§ 9 Abs 2). -/
  vorAblieferungOeffentlich : Bool
  /-- Schutzwürdige personenbezogene Daten (Abs 2): eine Wertung. -/
  schutzwuerdig : Grundlagen.Wertung.Wertung
  /-- Einwilligung der betroffenen Person zu Lebzeiten in die Einsichtnahme (Abs 2). -/
  eingewilligt : Bool
  /-- Geburt der betreffenden Person (nur gelesen, wenn schutzwürdig). -/
  geburt : Datum
  /-- Todesangabe (nur gelesen, wenn schutzwürdig). -/
  tod : Tod

/-- Lage eines Archivguts am Stichtag nach § 10 Abs 1 und 2 und § 7 Abs 3 Wiener Archivgesetz (siehe Kopf zu den Lesarten). Bei
    Archivgut nach § 7 Abs 3 läuft die Frist ab dem Ausscheiden aus der Funktion. -/
def lage (a : Archivgut) (stichtag : Datum) : Lage :=
  if Datum.lt stichtag gilt_ab then .nichtGeregelt
  else if a.vertraglicheZugangsregel then .offen
  else if a.vorAblieferungOeffentlich then .keineSchutzfrist
  else if a.andereRegelGesetzlich then .offen
  else
    let allgemein := jahrestag (if a.funktionstraegerUnterlagen then a.ausscheiden else a.beginn) schutzfristJahre
    match a.schutzwuerdig with
    | .nein => an allgemein stichtag
    | .offen => mitOffenerWertung allgemein stichtag
    | .ja =>
      if a.eingewilligt then an allgemein stichtag
      else beiLebend a.tod (personenLage allgemein (nachTod nachGeburtJahre a.geburt a.tod) stichtag)

/-- Ein Antrag auf Verkürzung der Schutzfrist (§ 10 Abs 3). -/
structure Antrag where
  /-- Ein Antrag ist gestellt. -/
  beantragt : Bool
  /-- Zweck der wissenschaftlichen Forschung oder besonders berücksichtigungswürdige persönliche Gründe eines Betroffenen. -/
  zweck : Grundlagen.Wertung.Wertung
  /-- Gesetzliche Vorschriften oder unionsrechtliche Bestimmungen stehen entgegen (Abs 3 Z 1). -/
  gesetzEntgegen : Bool
  /-- Überwiegende schutzwürdige öffentliche oder private Interessen stehen entgegen (Abs 3 Z 2). -/
  interessenEntgegen : Grundlagen.Wertung.Wertung

/-- § 10 Abs 3: Der Magistrat kann die Schutzfrist auf Antrag mit Bescheid verkürzen.
    @key 20000162/p10@LWI40012711/abs3
    @nicht-modelliert 20000162/p10@LWI40012711/abs4: Auflagen der Bewilligung; Ermessen.
    @nicht-modelliert 20000162/p10@LWI40012711/abs5: Einsicht in Nachlässe und Depotgut nach dem Übernahmevertrag.
    @nicht-modelliert 20000162/p10@LWI40012711/abs6: Benützung zu amtlichen oder gerichtlichen Zwecken. -/
def zugangVorAblauf (a : Antrag) (stichtag : Datum) : Zugang :=
  if Datum.lt stichtag gilt_ab then .offen
  else zugang a.beantragt a.zweck
    (Grundlagen.Wertung.Wertung.oder (if a.gesetzEntgegen then .ja else .nein) a.interessenEntgegen) .moeglich

/-- § 7 Abs 3 Satz 4 und 5: Einsicht in Archivgut aus Funktionen innerhalb der Frist „nur mit Zustimmung“ des seinerzeitigen
    Funktionsinhabers; stirbt er in der Frist, gilt § 10 (hier `offen`).
    @key 20000162/p7@LWI40003110/abs3 -/
def zugangFunktionstraeger (zustimmung verstorben : Bool) (stichtag : Datum) : Zugang :=
  if Datum.lt stichtag gilt_ab then .offen
  else if verstorben then .offen
  else if zustimmung then .moeglich else .ohneAntrag

/-- § 11 Abs 1 und 3: Auskunft über die eigenen Daten auf Antrag.
    @key 20000162/p11@LWI40012712/abs1
    @key 20000162/p11@LWI40012712/abs3
    @nicht-modelliert 20000162/p11@LWI40012712/abs2: Einsicht statt Auskunft, wenn der Erhaltungszustand es erlaubt; Wahl der Stelle.
    @nicht-modelliert 20000162/p11@LWI40012712/abs4: Gegendarstellung zu falschen Tatsachenbehauptungen; eigenes Recht ohne Frist. -/
def auskunftsanspruch (beantragt erschlossen angaben : Bool) (aufwandImVerhaeltnis entgegen : Grundlagen.Wertung.Wertung)
    (stichtag : Datum) : Grundlagen.Wertung.Wertung :=
  if Datum.lt stichtag gilt_ab then .offen
  else if beantragt then auskunft erschlossen angaben aufwandImVerhaeltnis entgegen else .nein

/-- Beispiel: Forschungsantrag ohne Hindernis. -/
def beispielAntrag : Antrag :=
  { beantragt := true, zweck := .ja, gesetzEntgegen := false, interessenEntgegen := .nein }

/-- Verkürzung, Einsicht und Auskunft an Beispielen. -/
theorem wr_zugang_beispiele :
    zugangVorAblauf beispielAntrag ⟨2026, 12, 30⟩ = .moeglich ∧
    zugangVorAblauf { beispielAntrag with beantragt := false } ⟨2026, 12, 30⟩ = .ohneAntrag ∧
    zugangVorAblauf { beispielAntrag with zweck := .nein } ⟨2026, 12, 30⟩ = .versagt ∧
    zugangVorAblauf { beispielAntrag with gesetzEntgegen := true } ⟨2026, 12, 30⟩ = .versagt ∧
    zugangVorAblauf { beispielAntrag with interessenEntgegen := .offen } ⟨2026, 12, 30⟩ = .offen ∧
    zugangVorAblauf beispielAntrag ⟨2018, 5, 24⟩ = .offen ∧
    zugangFunktionstraeger true false ⟨2026, 12, 30⟩ = .moeglich ∧
    zugangFunktionstraeger false false ⟨2026, 12, 30⟩ = .ohneAntrag ∧
    zugangFunktionstraeger true true ⟨2026, 12, 30⟩ = .offen ∧
    zugangFunktionstraeger true false ⟨2018, 5, 24⟩ = .offen ∧
    auskunftsanspruch true true true .ja .nein ⟨2026, 12, 30⟩ = .ja ∧
    auskunftsanspruch false true true .ja .nein ⟨2026, 12, 30⟩ = .nein ∧
    auskunftsanspruch true true true .ja .nein ⟨2018, 5, 24⟩ = .offen := by
  decide

/-- Vor dem 2018-05-25 sagt das Modul nichts: `nichtGeregelt`. -/
theorem wr_vor_fassung (a : Archivgut) (s : Datum) (h : Datum.lt s gilt_ab = true) :
    lage a s = .nichtGeregelt := by
  unfold lage
  simp [h]

/-- Beispiel: Akte vom 1. März 2000, nicht schutzwürdig; der Jahrestag ist der 1. März 2030. -/
def beispielAkte : Archivgut :=
  { beginn := ⟨2000, 3, 1⟩, funktionstraegerUnterlagen := false, ausscheiden := ⟨1900, 1, 1⟩, vertraglicheZugangsregel := false, andereRegelGesetzlich := false, vorAblieferungOeffentlich := false, schutzwuerdig := .nein, eingewilligt := false,
    geburt := ⟨1900, 1, 1⟩, tod := .offen }

example : lage beispielAkte ⟨2025, 9, 1⟩ = .laeuft ⟨2030, 3, 1⟩ := by decide
example : lage beispielAkte ⟨2030, 3, 1⟩ = .offen := by decide
example : lage beispielAkte ⟨2030, 3, 2⟩ = .abgelaufen := by decide
example : lage { beispielAkte with schutzwuerdig := .offen } ⟨2025, 9, 1⟩ = .laeuft ⟨2030, 3, 1⟩ := by decide
example : lage { beispielAkte with beginn := ⟨1990, 3, 1⟩, schutzwuerdig := .offen } ⟨2025, 9, 1⟩ = .offen := by decide
example : lage { beispielAkte with vorAblieferungOeffentlich := true } ⟨2025, 9, 1⟩ = .keineSchutzfrist := by decide

/-- Beispiel: schutzwürdige personenbezogene Daten; Beginn 2000 (allgemeine Frist 2030), Geburt 1930, Tod 10. Mai 2024: der spätere Tag ist der 1. März 2030. -/
def beispielPerson : Archivgut :=
  { beispielAkte with schutzwuerdig := .ja, geburt := ⟨1930, 6, 1⟩, tod := .bekannt ⟨2024, 5, 10⟩ }

example : lage beispielPerson ⟨2025, 9, 1⟩ = .laeuft ⟨2030, 3, 1⟩ := by decide
example : lage { beispielPerson with tod := .nichtFeststellbar } ⟨2025, 9, 1⟩ = .laeuft ⟨2040, 6, 1⟩ := by decide
example : lage { beispielPerson with tod := .offen } ⟨2025, 9, 1⟩ = .laeuft ⟨2030, 3, 1⟩ := by decide

/-- Zu Lebzeiten gibt das Modell schutzwürdiges Archivgut ohne Einwilligung an keinem Stichtag als abgelaufen aus, solange es
    nicht schon vor der Ablieferung öffentlich war. -/
theorem wr_lebend_nie_abgelaufen (a : Archivgut) (s : Datum) (hw : a.schutzwuerdig = .ja) (he : a.eingewilligt = false)
    (ht : a.tod = .lebt) : lage a s ≠ .abgelaufen := by
  unfold lage beiLebend
  simp only [hw, he, ht]
  repeat' split
  all_goals simp_all

example : lage { beispielPerson with tod := .lebt } ⟨2031, 1, 1⟩ = .gesperrtBisTod := by decide
example : lage { beispielAkte with vertraglicheZugangsregel := true } ⟨2026, 1, 1⟩ = .offen := by decide
example : lage { beispielAkte with funktionstraegerUnterlagen := true, ausscheiden := ⟨2018, 3, 1⟩ } ⟨2048, 2, 28⟩ = .laeuft ⟨2048, 3, 1⟩ := by decide
example : lage { beispielPerson with tod := .nichtFeststellbar } ⟨2040, 6, 1⟩ = .offen := by decide
example : lage { beispielPerson with tod := .nichtFeststellbar } ⟨2040, 6, 2⟩ = .abgelaufen := by decide
example : jahrestag ⟨2000, 2, 29⟩ schutzfristJahre = ⟨2030, 2, 28⟩ := by decide

-- Am ersten Tag der Fassung gelten die Zugänge schon.
example : zugangVorAblauf beispielAntrag gilt_ab ≠ .offen ∧ zugangFunktionstraeger true false gilt_ab ≠ .offen ∧
    auskunftsanspruch true true true .ja .nein gilt_ab ≠ .offen := by decide +kernel
-- Mit Einwilligung gilt dieselbe allgemeine Frist wie bei nicht schutzwürdigem Archivgut.
example : lage { beispielAkte with schutzwuerdig := .ja, eingewilligt := true } ⟨2050, 1, 1⟩ = lage beispielAkte ⟨2050, 1, 1⟩ := by decide +kernel

end AustrianLawLean.WrAG
