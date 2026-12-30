import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Landesarchive.Schutzfrist

/-!
# Wiener Archivgesetz: Schutzfristen (§ 10 Abs 1 und 2)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Wien, Wiener Archivgesetz, Gesetzesnummer 20000162, Abruf vom 30. Dezember 2026. § 10 in der Fassung
LWI40012711 (in Kraft seit 2018-05-25). Die Fassung vom 2024-06-01 hat denselben Wortlaut von § 10 (abgerufen am 30. Dezember 2026).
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

* Archivgut ohne personenbezogene Daten ist, soweit gesetzlich nichts anderes bestimmt ist, 30 Jahre nach der letzten inhaltlichen Bearbeitung gesperrt (Beispiel `beispielAkte`).
* Schutzwürdige personenbezogene Daten: frei erst mit dem Tod, sonst 110 Jahre nach der Geburt; die allgemeine Frist gilt
  daneben (Lesart Zusammentreffen, siehe `Landesarchive/Schutzfrist.lean`). Beispiel `beispielPerson`.
* Ob die Daten schutzwürdig sind, ist eine Wertung. Ist sie offen, bleibt eine laufende allgemeine Frist `laeuft` (die Wertung kann
  nur verlängern). Nach der allgemeinen Frist steht `abgelaufen`, wenn die Person eingewilligt hat oder auch die Regel nach
  dem Tod abgelaufen ist (dann ist die Wertung unerheblich), sonst `offen`.
* Lebt die betroffene Person und hat sie nicht eingewilligt, ist bei schutzwürdigen Daten gesperrt (`gesperrtBisTod`).
* Für Archivgut aus Funktionen nach § 7 Abs 3 gibt `lage` `nichtGeregelt` (Eingabe `ausFunktion`); für Nachlässe und
  Depotgut `offen`, weil sich die Einsicht nach dem Übernahmevertrag richtet (§ 10 Abs 5, Eingabe `nachlassOderDepot`).
* Anders als K-LAG, NÖ AG und Oö. Archivgesetz kennt § 10 Abs 2 keine Aufwandsklausel: `Tod.nichtFeststellbar` heißt hier
  nur „nicht feststellbar“.
* Unterlagen, die vor der Ablieferung öffentlich zugänglich waren, bleiben es (§ 9 Abs 2): `keineSchutzfrist`.

## Nicht modelliert

* Mehrere betroffene Personen: `lage` gilt für genau eine; für jede eigens aufrufen.
* § 10 Abs 3 (Verkürzung der Schutzfrist für Forschung oder aus persönlichen Gründen durch Bescheid): eigener Antrag und Bescheid.
* § 10 Abs 4 (Auflagen) und Abs 6 (Benützung innerhalb der Frist zu amtlichen oder gerichtlichen Zwecken): nicht Teil der
  Lage. Der Inhalt eines Übernahmevertrags (§ 10 Abs 5) ist nicht modelliert.
* § 7 Abs 3 (Unterlagen aus Funktionen, 30 Jahre nach dem Ausscheiden gesondert unter Verschluss): eigener Beginn; `lage` kennt ihn nicht und gibt
  `nichtGeregelt`.
* § 9 Abs 3 (Einschränkung oder Versagung der Benützung, auch nach Ablauf der Frist) und § 12 (Regelungen über Zugang und Benützung): nicht Teil der Lage.
* Das Personenstandsgesetz, auf das § 10 Abs 2 am Ende verweist: nicht geprüft.

## Rechtsprechung

Abfrage am 30. Dezember 2026 nach „Archivgesetz“ und „Archivgut“ in den Rechtssätzen und Entscheidungstexten (Justiz, VfGH, VwGH,
LVwG): keine Treffer.

## Geltungsbeginn

Stichtag vor 2018-05-25: `nichtGeregelt`.
-/

-- Modultabelle: § 10 Abs 1 und 2 Wiener Archivgesetz (Schutzfrist 30 Jahre, schutzwürdige personenbezogene Daten mit Tod, offene Wertung) | `wr_vor_fassung`, `beispielAkte`, `beispielPerson`

namespace AustrianLawLean.WrAG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Landesarchive

/-- § 10 Abs 1: allgemeine Schutzfrist in Jahren. -/
def schutzfristJahre : Nat := 30

/-- § 10 Abs 2 zweiter Satz: Jahre nach der Geburt, wenn der Todestag nicht feststellbar ist. -/
def nachGeburtJahre : Nat := 110

/-- Erster Tag der Fassung LWI40012711 (2018-05-25). -/
def gilt_ab : Datum := ⟨2018, 5, 25⟩

/-- Eingabe für ein Archivgut. Tatsachen sind Pflichtfelder; die Wertung „schutzwürdig“ ist eine Wertung und hat keine
    Voreinstellung. -/
structure Archivgut where
  /-- Letzte inhaltliche Bearbeitung (Abs 1). -/
  beginn : Datum
  /-- Archivgut aus Funktionen nach § 7 Abs 3 (Landeshauptmann, Mitglieder der Landesregierung, Bezirksvorsteher). Die Frist läuft ab dem Ausscheiden; diesen Beginn kennt die Eingabe nicht. -/
  ausFunktion : Bool
  /-- Nachlass oder Depotgut: die Einsicht richtet sich nach dem Übernahmevertrag (§ 10 Abs 5). -/
  nachlassOderDepot : Bool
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

/-- Lage eines Archivguts am Stichtag nach § 10 Abs 1 und 2 Wiener Archivgesetz (siehe Kopf zu den Lesarten).
@key 20000162/p10/abs1
@key 20000162/p10/abs2/satz1-2
@key 20000162/p10/abs5
@nicht-modelliert 20000162/p10/abs2/satz3: Personenstandsgesetz bleibt unberührt; dessen Fristen sind nicht geprüft
@nicht-modelliert 20000162/p10/abs3: Verkürzung der Schutzfrist mit Bescheid; Einzelfallprüfung
@nicht-modelliert 20000162/p10/abs4: Auflagen der Bewilligung; Einzelfall
@nicht-modelliert 20000162/p10/abs6: Benützung zu amtlichen oder gerichtlichen Zwecken -/
def lage (a : Archivgut) (stichtag : Datum) : Lage :=
  if Datum.lt stichtag gilt_ab then .nichtGeregelt
  else if a.ausFunktion then .nichtGeregelt
  else if a.vorAblieferungOeffentlich then .keineSchutzfrist
  else if a.nachlassOderDepot then .offen
  else if a.andereRegelGesetzlich then .offen
  else
    let allgemein := jahrestag a.beginn schutzfristJahre
    match a.schutzwuerdig with
    | .nein => an allgemein stichtag
    | .offen =>
      if a.eingewilligt then an allgemein stichtag
      else match personenLage allgemein (nachTod nachGeburtJahre a.geburt a.tod) stichtag with
        | .abgelaufen => .abgelaufen
        | _ => mitOffenerWertung allgemein stichtag
    | .ja =>
      if a.eingewilligt then an allgemein stichtag
      else mitLebender a.tod (personenLage allgemein (nachTod nachGeburtJahre a.geburt a.tod) stichtag)

/-- Vor dem 2018-05-25 sagt das Modul nichts: `nichtGeregelt` (entfaltet nur die erste Prüfung von `lage`). -/
theorem wr_vor_fassung (a : Archivgut) (s : Datum) (h : Datum.lt s gilt_ab = true) :
    lage a s = .nichtGeregelt := by
  unfold lage
  simp [h]

/-- Beispiel: Akte vom 1. März 2000, nicht schutzwürdig; der Jahrestag ist der 1. März 2030. -/
def beispielAkte : Archivgut :=
  { beginn := ⟨2000, 3, 1⟩, ausFunktion := false, nachlassOderDepot := false, andereRegelGesetzlich := false,
    vorAblieferungOeffentlich := false, schutzwuerdig := .nein, eingewilligt := false,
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

-- Beispiele: offene Schutzwürdigkeit nach der allgemeinen Frist; Einwilligung oder abgelaufene Regel nach dem Tod macht die
-- Wertung unerheblich.
example : lage { beispielAkte with beginn := ⟨1990, 3, 1⟩, schutzwuerdig := .offen, eingewilligt := true } ⟨2025, 9, 1⟩
    = .abgelaufen := by decide
example : lage { beispielAkte with beginn := ⟨1990, 3, 1⟩, schutzwuerdig := .offen, tod := .bekannt ⟨2000, 1, 1⟩ } ⟨2025, 9, 1⟩
    = .abgelaufen := by decide
example : lage { beispielAkte with beginn := ⟨1990, 3, 1⟩, schutzwuerdig := .offen, tod := .lebt } ⟨2025, 9, 1⟩ = .offen := by decide

-- Beispiele: lebende Person, Unterlagen aus einer Funktion, Nachlass.
example : lage { beispielPerson with tod := .lebt } ⟨2031, 1, 1⟩ = .gesperrtBisTod := by decide
example : lage { beispielPerson with tod := .lebt, eingewilligt := true } ⟨2031, 1, 1⟩ = .abgelaufen := by decide
example : lage { beispielAkte with ausFunktion := true } ⟨2030, 3, 2⟩ = .nichtGeregelt := by decide
example : lage { beispielAkte with nachlassOderDepot := true } ⟨2030, 3, 2⟩ = .offen := by decide

-- Beispiele: der 110-Jahres-Tag (1. Juni 2040).
example : lage { beispielPerson with tod := .nichtFeststellbar } ⟨2040, 5, 31⟩ = .laeuft ⟨2040, 6, 1⟩ := by decide
example : lage { beispielPerson with tod := .nichtFeststellbar } ⟨2040, 6, 1⟩ = .offen := by decide
example : lage { beispielPerson with tod := .nichtFeststellbar } ⟨2040, 6, 2⟩ = .abgelaufen := by decide
example : lage { beispielPerson with geburt := ⟨1932, 2, 29⟩, tod := .nichtFeststellbar } ⟨2042, 2, 28⟩ = .offen := by decide

-- Beispiele: Beginn am 29. Februar 2004; 30 Jahre später endet die Frist am 28. Februar 2034.
example : lage { beispielAkte with beginn := ⟨2004, 2, 29⟩ } ⟨2034, 2, 27⟩ = .laeuft ⟨2034, 2, 28⟩ := by decide
example : lage { beispielAkte with beginn := ⟨2004, 2, 29⟩ } ⟨2034, 2, 28⟩ = .offen := by decide
example : lage { beispielAkte with beginn := ⟨2004, 2, 29⟩ } ⟨2034, 3, 1⟩ = .abgelaufen := by decide

end AustrianLawLean.WrAG
