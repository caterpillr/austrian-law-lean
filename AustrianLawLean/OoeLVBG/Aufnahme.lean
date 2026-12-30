import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung

/-!
# Oö. LVBG: Aufnahme und Vorrückung (§§ 3, 22)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Oberösterreich, Oö. Landes-Vertragsbedienstetengesetz, Gesetzesnummer `10000420`, abgerufen am
30. Dezember 2026, CC BY 4.0. § 3 (`LOO40018938`, seit 25. Mai 2018), § 22 (`LOO40022559`, seit 1. August 2021).

Zitate:
* **§ 3 Abs 1**: „ein Lebensalter von mindestens 17 Jahren.“
* **§ 3 Abs 4**: „kann von den Voraussetzungen des Abs. 1 Z 1, 3 und 4 abgesehen werden.“
* **§ 3 Abs 4**: „ein Lebensalter von mindestens 15 Jahren ausreicht.“
* **§ 22 Abs 1a**: „nach Ablauf einer zweijährigen Frist, jeweils gerechnet ab dem Tag der letzten Vorrückung.“
* **§ 22 Abs 2**: „maximal 4,5 Jahre an Erfahrungszeiten angerechnet werden können.“

## Geltungsbeginn

`aufnahme` gibt vor dem 25. Mai 2018 `none`; die Vorrückung nach zwei Jahren gilt ab dem 1. Jänner 2017.

## Rechtsprechung

Abgefragt am 30. 12. 2026 (‚Oö. LVBG §3‘ und ‚Oö. LVBG §22‘ bei Justiz und VwGH, nur Rechtssätze, keine Entscheidungstexte): kein
Treffer.

## Befunde

* **Die Handlungsfähigkeit ist nicht nachsehbar** (`handlungsfaehigkeit_ohne_nachsicht`): § 3 Abs 4 erlaubt das Absehen nur von den
  Z 1, 3 und 4.
* **Nicht unter 15** (`ooelvbg_unter_fuenfzehn`): Die Verordnung nach Abs 4 reicht bis 15; unter 15 bleibt nur das Absehen nach Abs 4 Satz 1.

## Lesarten

* Ein Alter ist mit dem Beginn des Geburtstags vollendet (§ 902 ABGB).
* Das Absehen nach Abs 4 Satz 1 ist Ermessen und nur möglich, wenn einer der genannten Gründe vorliegt (Eingabe `absehensGrund`).

## Nicht modelliert

* Die COVID-19-Sonderregeln für Fristen vom Frühjahr 2020 (keine Verfahrensfrist).
* § 3 Abs 2a (Arbeitsplatz für Menschen mit Behinderung), Abs 3 (Deutschkenntnisse: Teil der Eignung), Abs 3a und 3b
  (Strafregisterauskunft), Abs 5 und 6 (Zeiten vor dem 18. Lebensjahr, Übernahme).
* § 22 Abs 1 Satz 2 (Präklusion nach dem Oö. GG 2001), Abs 2 (übrige Regeln des Besoldungsdienstalters) und die Beförderungsrichtlinien;
  § 85 Oö. LVBG (Einstufung zum 1. Jänner 2017). `vorrueckungNachZwei` setzt voraus, dass § 22 gilt (kein Oö. GG 2001).
-/

-- Modultabelle: §§ 3, 22 Oö. LVBG (Aufnahmevoraussetzungen, Absehen, Vorrückung) | `handlungsfaehigkeit_ohne_nachsicht`, `ooelvbg_unter_fuenfzehn`

namespace AustrianLawLean.OoeLVBG.Aufnahme

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung

inductive Staat where
  | oesterreich
  /-- Personen nach § 2 Z 2 bis 4 Oö. BAG. -/
  | gleichgestellt
  | sonst
  deriving DecidableEq, Repr

structure Bewerbung where
  stichtag : Datum
  geburt : Datum
  staat : Staat
  /-- Die Verwendung ist Österreicherinnen und Österreichern vorbehalten (§ 11). -/
  vorbehalten : Wertung
  /-- Volle Handlungsfähigkeit, ausgenommen die Beschränkung wegen Minderjährigkeit. -/
  handlungsfaehig : Bool
  eignung : Wertung
  /-- Die Landesregierung hat für diese Verwendung 15 Jahre festgelegt. -/
  fuenfzehnFestgelegt : Bool
  /-- Keine geeigneten Bewerber, soziale Gründe oder eine gesetzliche Verpflichtung des Landes. -/
  absehensGrund : Wertung
  deriving Repr

inductive Ergebnis where
  /-- Alle Voraussetzungen erfüllt. Ein Anspruch auf Aufnahme folgt daraus nicht. -/
  | voraussetzungenErfuellt
  /-- Nur mit Absehen nach Abs 4, das im Ermessen liegt. -/
  | nurMitAbsehen
  | ausgeschlossen
  | offen
  deriving DecidableEq, Repr

/-- § 3 Abs 1 Z 1 mit Abs 2.
@key 10000420/p3/abs2 -/
def staatErfuellt (b : Bewerbung) : Wertung :=
  match b.staat with
  | .oesterreich => .ja
  | .gleichgestellt => b.vorbehalten.nicht
  | .sonst => .nein

/-- § 3 Abs 1 Z 4 mit Abs 4 Satz 2. -/
def alterErfuellt (b : Bewerbung) : Bool :=
  Datum.vollendetAmAnfang b.geburt b.stichtag (if b.fuenfzehnFestgelegt then 15 else 17)

/-- § 3 Abs 1, 2 und 4: die Aufnahmevoraussetzungen.
@key 10000420/p3/abs1
@key 10000420/p3/abs4
@nicht-modelliert 10000420/p3/abs2a: Bedachtnahme auf behindertengerechte Arbeitsplätze ohne eigene Rechtsfolge
@nicht-modelliert 10000420/p3/abs3: Deutschkenntnisse sind Teil der Eingabe `eignung`, das Maß je Verwendung liegt nicht vor
@nicht-modelliert 10000420/p3/abs3a: Pflicht des Dienstgebers zur Strafregisterauskunft, nicht ausgearbeitet
@nicht-modelliert 10000420/p3/abs3b: wendet Abs 3a auf weitere Dienstverhältnisse an
@nicht-modelliert 10000420/p3/abs5: Anrechnung von Zeiten vor 18, nicht ausgearbeitet
@nicht-modelliert 10000420/p3/abs6: Übernahme aus anderen Landesdienstverhältnissen, nicht ausgearbeitet -/
def aufnahme (b : Bewerbung) : Option Ergebnis :=
  if Datum.lt b.stichtag ⟨2018, 5, 25⟩ then none
  else some <|
    if !b.handlungsfaehig then .ausgeschlossen
    else match (staatErfuellt b).und (b.eignung.und (Wertung.ofBool (alterErfuellt b))) with
      | .ja => .voraussetzungenErfuellt
      | .offen => .offen
      | .nein =>
        match b.absehensGrund with
        | .ja => .nurMitAbsehen
        | .nein => .ausgeschlossen
        | .offen => .offen

/-- § 3 Abs 4: Ohne volle Handlungsfähigkeit hilft auch das Absehen nicht. -/
theorem handlungsfaehigkeit_ohne_nachsicht (b : Bewerbung) (h : b.handlungsfaehig = false)
    (ht : Datum.lt b.stichtag ⟨2018, 5, 25⟩ = false) : aufnahme b = some .ausgeschlossen := by
  simp [aufnahme, h, ht]

/-- Österreicherin, geboren am 15. Jänner 2000, geeignet. -/
def musterBewerbung : Bewerbung :=
  { stichtag := ⟨2027, 1, 15⟩, geburt := ⟨2000, 1, 15⟩, staat := .oesterreich, vorbehalten := .nein, handlungsfaehig := true,
    eignung := .ja, fuenfzehnFestgelegt := false, absehensGrund := .nein }

/-- Anwendung: ohne Handlungsfähigkeit, trotz Grund zum Absehen. -/
example : aufnahme { musterBewerbung with handlungsfaehig := false, absehensGrund := .ja } = some .ausgeschlossen :=
  handlungsfaehigkeit_ohne_nachsicht _ rfl (by decide)

/-- Wer noch nicht 15 ist, erfüllt die Altersvoraussetzung auch mit Verordnung nicht. -/
theorem ooelvbg_unter_fuenfzehn (b : Bewerbung) (h : Datum.vollendetAmAnfang b.geburt b.stichtag 15 = false)
    (h17 : Datum.vollendetAmAnfang b.geburt b.stichtag 17 = false) : aufnahme b ≠ some .voraussetzungenErfuellt := by
  have ha : alterErfuellt b = false := by
    unfold alterErfuellt
    split <;> assumption
  unfold aufnahme
  split
  · simp
  · split
    · simp
    · rw [ha]
      cases staatErfuellt b <;> cases b.eignung <;> cases b.absehensGrund <;> decide

/-- Anwendung: 14 Jahre alt, mit Verordnung. -/
example : aufnahme { musterBewerbung with geburt := ⟨2013, 1, 15⟩, fuenfzehnFestgelegt := true } ≠ some .voraussetzungenErfuellt :=
  ooelvbg_unter_fuenfzehn _ (by decide +kernel) (by decide +kernel)

/-- Alter, Staatsbürgerschaft, Eignung und Absehen. -/
theorem ooelvbg_aufnahme_beispiele :
    aufnahme musterBewerbung = some .voraussetzungenErfuellt ∧
    aufnahme { musterBewerbung with geburt := ⟨2010, 1, 15⟩ } = some .voraussetzungenErfuellt ∧
    aufnahme { musterBewerbung with geburt := ⟨2010, 1, 16⟩ } = some .ausgeschlossen ∧
    aufnahme { musterBewerbung with geburt := ⟨2012, 1, 15⟩, fuenfzehnFestgelegt := true } = some .voraussetzungenErfuellt ∧
    aufnahme { musterBewerbung with geburt := ⟨2012, 1, 16⟩, fuenfzehnFestgelegt := true } = some .ausgeschlossen ∧
    aufnahme { musterBewerbung with staat := .gleichgestellt } = some .voraussetzungenErfuellt ∧
    aufnahme { musterBewerbung with staat := .gleichgestellt, vorbehalten := .ja } = some .ausgeschlossen ∧
    aufnahme { musterBewerbung with staat := .gleichgestellt, vorbehalten := .offen } = some .offen ∧
    aufnahme { musterBewerbung with staat := .sonst, absehensGrund := .ja } = some .nurMitAbsehen ∧
    aufnahme { musterBewerbung with eignung := .offen } = some .offen ∧
    aufnahme { musterBewerbung with staat := .sonst, eignung := .offen } = some .ausgeschlossen ∧
    aufnahme { musterBewerbung with eignung := .nein, absehensGrund := .offen } = some .offen ∧
    aufnahme { musterBewerbung with stichtag := ⟨2018, 5, 24⟩ } = none := by
  decide +kernel

/-- § 22 Abs 1a: ob nach dem Ablauf von zwei Jahren seit der letzten Vorrückung am Tag vorgerückt ist, wenn es keine
Beförderungsrichtlinien gibt (mit Richtlinien: `none`, nicht modelliert).
@key 10000420/p22/abs1a/satz1
@nicht-modelliert 10000420/p22/abs1: Geltung nur ohne Oö. GG 2001 (Annahme dieser Funktionen), Präklusion nicht ausgearbeitet -/
def vorrueckungNachZwei (richtlinien : Bool) (letzte stichtag : Datum) : Option Bool :=
  if richtlinien || Datum.lt stichtag ⟨2017, 1, 1⟩ then none else some (Datum.le (letzte.plusJahre 2) stichtag)

/-- § 22 Abs 2: anrechenbare Erfahrungsmonate einer Vertragslehrkraft, die nach dem 31. Dezember 2016 eintritt.
@key 10000420/p22/abs2/satz3-4 -/
def erfahrungsMonate (eintritt : Datum) (monate : Nat) : Option Nat :=
  if Datum.le eintritt ⟨2016, 12, 31⟩ then none else some (min monate 54)

theorem vorrueckung_beispiele :
    vorrueckungNachZwei false ⟨2025, 7, 1⟩ ⟨2027, 7, 1⟩ = some true ∧
    vorrueckungNachZwei false ⟨2025, 7, 1⟩ ⟨2027, 6, 30⟩ = some false ∧
    vorrueckungNachZwei true ⟨2025, 7, 1⟩ ⟨2027, 7, 1⟩ = none ∧
    erfahrungsMonate ⟨2026, 9, 1⟩ 53 = some 53 ∧ erfahrungsMonate ⟨2026, 9, 1⟩ 55 = some 54 ∧
    erfahrungsMonate ⟨2016, 12, 31⟩ 55 = none ∧ erfahrungsMonate ⟨2017, 1, 1⟩ 120 = some 54 := by
  decide +kernel

end AustrianLawLean.OoeLVBG.Aufnahme
