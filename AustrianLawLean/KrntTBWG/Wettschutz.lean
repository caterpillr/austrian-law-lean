import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärnten: K-TBWG, Schutz der Wettkunden (§§ 9a, 9b, 9c, 10, 10a)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, Gesetzesnummer 10000213, geltende Fassung am 29. Dezember 2026.
§ 9a (LKT40014417), § 9b (LKT40014418), § 9c (LKT40014419), alle ab 17. Dezember 2019; § 10 (LKT40011248) und § 10a
(LKT40011249) ab 1. Jänner 2017. 
## Geltungsbeginn

§§ 9a bis 9c gelten in den genannten Fassungen ab dem 17. Dezember 2019, §§ 10 und 10a ab dem 1. Jänner 2017. Jede Funktion
nimmt den Stichtag und gibt davor `none`. Frühere Fassungen und die Übergangsbestimmungen des § 14 sind nicht modelliert.
Keine der Funktionen rechnet eine Verfahrens- oder Verjährungsfrist; die Hemmung im Frühjahr 2020 betrifft die Sperrdauer
nach § 9b Abs 5 nicht (Frist des materiellen Rechts).

Zitate (wörtlich, gekürzt mit …):
* **§ 9a Abs 4 Z 6**: „in der Zeit von 2 Uhr bis 8 Uhr keine Teilnahme an einer Wette ermöglichen.“
* **§ 9b Abs 1 Z 1**: „am Abschluss von Wetten im Sinne dieses Gesetzes nicht teilnehmen …“
* **§ 9b Abs 2**: „… für Wetten, bei denen der Wetteinsatz pro Wettabschluss einen Geldbetrag von 70 Euro übersteigt, eine laufende nummerierte Wettkundenkarte auszustellen.“
* **§ 9b Abs 5**: „Die Aufhebung einer Sperre ist frühestens nach zwei Jahren und nur auf schriftliches Verlangen der gesperrten Person möglich.“
* **§ 9c Abs 2 Z 2**: „bei Wettumsätzen in der Höhe von 2.000 Euro oder mehr pro Wettteilnehmer und Tag …“
* **§ 10**: „Die Bewilligung ist erstmals auf die Dauer von höchstens drei Jahren zu erteilen.“
* **§ 10a Abs 2**: „Wetten während eines laufenden Ereignisses (Livewetten), ausgenommen Livewetten auf eine Teil-Spielzeit nach dem Reglement der betreffenden Sportart oder das Endergebnis, sind verboten.“

## Lesarten

* **Sperrzeit.** „von 2 Uhr bis 8 Uhr“: ab 2:00 gesperrt, ab 8:00 wieder offen.
* **‚Minderjährig‘** heißt unter 18 Jahren (§ 21 Abs 2 ABGB).
* **Aufhebung der Sperre.** „frühestens nach zwei Jahren und nur auf schriftliches Verlangen“ sind notwendige Bedingungen.
  `aufhebungMoeglich` sagt deshalb nur `nein` (vor dem zweiten Jahrestag oder ohne Verlangen) oder `offen`. Ob danach
  aufgehoben wird, regelt Abs 5 nicht; das Unternehmen kann Personen ohne Angabe von Gründen ausschließen (Abs 5 Satz 3), und wer
  die Annahme der Gefährdung nicht widerlegt, ist zu sperren (Abs 8).
* **Beginn der Sperre.** Das Gesetz sagt nicht, ab wann die zwei Jahre zählen. Lesart: ab dem Tag, an dem die schriftliche
  Mitteilung beim Wettunternehmen einlangt.
* **Erstbewilligung.** „höchstens drei Jahren“: Ob der dritte Jahrestag selbst noch zählt, ist `offen`.

## Rechtsprechung

* Keine Auslegung der §§ 9a bis 10a gefunden (Suche nach dem Titel des Gesetzes, Stand 29. Dezember 2026; die Treffer bei
  Lvwg betreffen die Bewilligungspflicht und Straferkenntnisse, §§ 1 bis 3 und 12).

## Befunde

* Kärnten verlangt die Karte bei mehr als 70 Euro je Wettabschluss (§ 9b Abs 2); ein Höchsteinsatz steht in den modellierten
  Bestimmungen nicht.

## Nicht modelliert

* § 9b Abs 8 und Abs 5 Satz 3 (Sperre durch das Unternehmen): kein Rechenergebnis, siehe ‚Lesarten‘.
* § 9a Abs 1 bis 4 (Terminalbegriff, Anzeige, Gutachten; die Genehmigungsfiktion des Abs 5 steht in `KrntTBWG.Terminals`), § 9b Abs 2 bis 6 im Übrigen
  (Karteninhalt, Verzeichnisse, Fortbildung), § 9b Abs 7 bis 10, § 9c im Übrigen (Verweise auf das FM-GwG), § 10 Satz 2 und 3 (Auflagen),
  § 10a Abs 1 (verbotene Ereignisse). Die Verjährung nach § 12g steht in `KrntTBWG.Terminals`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 9a, 9b, 9c, 10, 10a K-TBWG | `ohne_verlangen_keine_aufhebung`

namespace AustrianLawLean.KrntTBWG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Beginn der modellierten Fassung der §§ 9a bis 9c. -/
def schutzAb : Datum := ⟨2019, 12, 17⟩

/-- Beginn der modellierten Fassung der §§ 10 und 10a. -/
def nebenAb : Datum := ⟨2017, 1, 1⟩

/-- § 9b Abs 1: Sind Minderjährige von der Wette auszuschließen? `alter` in vollendeten Jahren. `some false` heißt nur:
    Das Alter steht nicht entgegen (Sperren sind gesondert). -/
def ausschlussWegenAlter (stichtag : Datum) (alter : Nat) : Option Bool :=
  if Datum.lt stichtag schutzAb then none else some (decide (alter < 18))

/-- § 9b Abs 2: Ist eine Wettkundenkarte auszustellen (Einsatz je Wettabschluss über 70 Euro)? -/
def karteNoetigKaernten (stichtag : Datum) (einsatzCent : Nat) : Option Bool :=
  if Datum.lt stichtag schutzAb then none else some (decide (7000 < einsatzCent))

/-- § 9b Abs 5: Steht am Tag `stichtag` die Aufhebung einer Selbstsperre entgegen? `nein` vor dem zweiten Jahrestag des
    Einlangens oder ohne schriftliches Verlangen; sonst `offen`, nie `ja` (siehe Kopf). -/
def aufhebungMoeglich (sperreAm stichtag : Datum) (schriftlichesVerlangen : Bool) : Option Wertung :=
  if Datum.lt stichtag schutzAb then none
  else some (if !schriftlichesVerlangen then .nein
    else if Datum.lt stichtag (sperreAm.plusJahre 2) then .nein
    else .offen)

/-- § 9a Abs 4 Z 6: Liegt die Uhrzeit in der Sperrzeit der Wettterminals? `minute`: Minuten seit Mitternacht; `none`
    auch, wenn es diese Uhrzeit nicht gibt. -/
def terminalSperrzeit (stichtag : Datum) (minute : Nat) : Option Bool :=
  if Datum.lt stichtag schutzAb ∨ 1440 ≤ minute then none else some (decide (120 ≤ minute) && decide (minute < 480))

/-- § 9c Abs 2 Z 2: Sind die weiteren Sorgfaltspflichten anzuwenden (2 000 Euro oder mehr je Teilnehmer und Tag)?
    `umsatzCent` ist bei anscheinend zusammenhängenden Vorgängen deren Summe, auch über mehrere Tage (Lesart). `some false`: nur
    dieser Auslöser greift nicht. -/
def tagesUmsatzSchwelle (stichtag : Datum) (umsatzCent : Nat) : Option Bool :=
  if Datum.lt stichtag schutzAb then none else some (decide (200000 ≤ umsatzCent))

/-- § 10: Hält eine erstmalige Bewilligung von `von` bis `ende` die Höchstdauer von drei Jahren ein? `stichtag` ist der
    Tag der Erteilung. -/
def erstdauerZulaessig (stichtag von ende : Datum) : Option Wertung :=
  if Datum.lt stichtag nebenAb ∨ Datum.lt ende von then none
  else some (if Datum.lt ende (von.plusJahre 3) then .ja else if Datum.lt (von.plusJahre 3) ende then .nein else .offen)

/-- Gegenstand einer Livewette (§ 10a Abs 2). -/
inductive LiveWette where
  | teilSpielzeit
  | endergebnis
  | sonstiges
  deriving DecidableEq, Repr

/-- § 10a Abs 2: Ist die Livewette verboten? `some false` heißt nur: Abs 2 verbietet sie nicht (Abs 1 bleibt). -/
def liveVerboten (stichtag : Datum) (w : LiveWette) : Option Bool :=
  if Datum.lt stichtag nebenAb then none else some (decide (w = .sonstiges))

/-! ## Sätze und Beispiele -/

example : ausschlussWegenAlter ⟨2026, 12, 29⟩ 17 = some true ∧ ausschlussWegenAlter ⟨2026, 12, 29⟩ 18 = some false ∧
    ausschlussWegenAlter ⟨2019, 12, 16⟩ 17 = none := by decide

/-- Genau 70 Euro brauchen noch keine Karte. -/
example : karteNoetigKaernten ⟨2026, 12, 29⟩ 7000 = some false ∧ karteNoetigKaernten ⟨2026, 12, 29⟩ 7001 = some true := by
  decide

/-- Die Fassung gilt ab dem 17. Dezember 2019. -/
example : aufhebungMoeglich ⟨2017, 1, 1⟩ ⟨2019, 12, 17⟩ true = some .offen ∧
    aufhebungMoeglich ⟨2017, 1, 1⟩ ⟨2019, 12, 16⟩ true = none := by decide

/-- Sperre vom 1. März 2027: vor dem 1. März 2029 nicht, ab dem Jahrestag offen; ohne Verlangen nie. -/
example :
    aufhebungMoeglich ⟨2027, 3, 1⟩ ⟨2029, 2, 28⟩ true = some .nein ∧
    aufhebungMoeglich ⟨2027, 3, 1⟩ ⟨2029, 3, 1⟩ true = some .offen ∧
    aufhebungMoeglich ⟨2027, 3, 1⟩ ⟨2029, 3, 2⟩ true = some .offen ∧
    aufhebungMoeglich ⟨2027, 3, 1⟩ ⟨2035, 1, 1⟩ false = some .nein := by decide

example : terminalSperrzeit ⟨2026, 12, 29⟩ 119 = some false ∧ terminalSperrzeit ⟨2026, 12, 29⟩ 120 = some true ∧
    terminalSperrzeit ⟨2026, 12, 29⟩ 479 = some true ∧ terminalSperrzeit ⟨2026, 12, 29⟩ 480 = some false ∧
    terminalSperrzeit ⟨2026, 12, 29⟩ 1440 = none := by decide

/-- Genau 2 000 Euro genügen („oder mehr“). -/
example : tagesUmsatzSchwelle ⟨2026, 12, 29⟩ 199999 = some false ∧
    tagesUmsatzSchwelle ⟨2026, 12, 29⟩ 200000 = some true := by decide

example : erstdauerZulaessig ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2029, 12, 31⟩ = some .ja ∧
    erstdauerZulaessig ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2030, 1, 1⟩ = some .offen ∧
    erstdauerZulaessig ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2030, 1, 2⟩ = some .nein := by decide

example : liveVerboten ⟨2026, 12, 29⟩ .teilSpielzeit = some false ∧ liveVerboten ⟨2026, 12, 29⟩ .endergebnis = some false ∧
    liveVerboten ⟨2026, 12, 29⟩ .sonstiges = some true := by decide

/-- Ohne schriftliches Verlangen wird eine Sperre nie aufgehoben, gleich wie lange sie dauert. -/
theorem ohne_verlangen_keine_aufhebung (a s : Datum) (w : Wertung) (h : aufhebungMoeglich a s false = some w) :
    w = .nein := by
  unfold aufhebungMoeglich at h
  split at h
  · cases h
  · simpa using h.symm

end AustrianLawLean.KrntTBWG
