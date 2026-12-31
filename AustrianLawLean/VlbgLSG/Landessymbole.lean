import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Vorarlberger Gesetz über die Landessymbole (LS-G): Führung des Landeswappens, Verleihung, Erlöschen, Widerruf, Strafe

Keine Rechtsauskunft. Siehe README.

Fassung: § 4 (`LVB40000245`), § 5 (`LVB40000254`), § 9 (`LVB40000249`) und § 11 (`LVB40000255`), Gesetzesnummer `20000018`
(Landesrecht Vorarlberg). Wortlaut aus dem RIS, Fassungen am 31. Dezember 2026. § 5 und § 11 gelten in dieser Fassung seit
1. Jänner 2014 (LGBl. Nr. 44/2013, Anm. zu § 5 und § 11). Die früheren Fassungen sind nicht gelesen: Für Zeitpunkte vor dem 1. Jänner 2014
geben die Funktionen, die § 5 oder § 11 betreffen, `offen` bzw. `none`.

Modelliert:
* § 4 Abs 1 und 2: das Verbot, das Landeswappen ohne Grundlage zu führen (`fuehrungVerboten`).
* § 5 Abs 1: die Verleihung „kann … verliehen werden, wenn“, mit den Voraussetzungen (`verleihungMoeglich`).
* § 5 Abs 4: das Erlöschen mit dem Tod oder mit dem Ende der juristischen Person (`erlischt`).
* § 5 Abs 5: der Widerruf, der zu erfolgen hat (`widerrufPflicht`).
* § 9 Abs 1 und 2 (Siegel): die Unzulässigkeit der Verwendung, wenn sie geeignet ist, eine staatliche Berechtigung vorzutäuschen oder das Ansehen zu
  beeinträchtigen (`verwendungUnzulaessig`).
* § 11 Abs 1: Geldstrafe bis zu 2.000 Euro (`geldstrafeZulaessig`, in Cent).

Nicht modelliert: § 2 (Begriffe Führung und Verwendung; die Führung setzt den Eindruck einer staatlichen Berechtigung voraus,
das ist eine Wertung und liegt beim Aufrufer), § 3 (Wappen: Beschreibung in Anlagen), § 5 Abs 2 (Umfang der Führung, den der Bescheid
festlegen „kann“), § 5 Abs 3 (Unübertragbarkeit, ein Verbot ohne Rechenregel), § 6 (Landessiegel: Recht zur Führung und Verwahrung
des Prägestocks; die Befugnis des § 6 Abs 4 ist eine Liste von Organen ohne Rechenregel), § 7 (Landeshymne), § 8 (Landesfarben und
Dienstflagge), § 10 (Untersagung: folgt aus einem Verstoß, eine Identität), § 11 Abs 2 und 3 (Versuch, Verfall), § 12 (Behörde:
Landesregierung, soweit nichts anderes bestimmt), § 13 (Übergangsbestimmungen: Bewilligungen nach dem Wappengesetz von 1936 gelten als
Rechte nach § 5). Die Strafe nach § 11 Abs 1 gilt nur, soweit die Tat nicht nach anderen Verwaltungsvorschriften zu ahnden
ist; das ist nicht gerechnet.

## Lesarten (nicht im Wortlaut entschieden)

* **Verleihung ist Ermessen.** „Kann … verliehen werden, wenn …“: Die Voraussetzungen sind notwendig, eine Verleihung folgt daraus nicht.
  Die Antwort ist `nein` oder `offen`, nie `ja`.
* **Die Voraussetzungen des § 5 Abs 1 als Verknüpfung.** Die öffentlichen Interessen des Landes müssen gefördert werden, und dazu entweder
  lit a (Aufgaben des Landes übertragen) oder lit b (gemeinnützige Tätigkeit). Die Antwort folgt der Kleene-Verknüpfung.
* **Erlöschen nach § 5 Abs 4 bei juristischen Personen.** „Wenn sie zu bestehen aufhört“ liest die Funktion als Ende der Person
  (Löschung oder Abschluss der Abwicklung), nicht als Auflösung allein und nicht als Wegfall einzelner Voraussetzungen; der Wortlaut
  sagt dazu nicht mehr. Die Lesart ist nicht gerichtlich bestätigt.
* **Ein Tatsachenausdruck schlägt die Wertungen.** Steht eine Tatsache des § 5 Abs 5 (lit b, d) fest, ist der Widerruf `ja`.

## Annahmen

* Die Tatsachen sind Pflichtfelder ohne Voreinstellung; die Wertungen auch.
* Die Geldstrafe ist der verhängte Betrag in Cent; eine Untergrenze hat das Gesetz nicht. Das VStG § 31 (Verfolgungsverjährung) ist nicht gerechnet.

## Geltungsbeginn

§ 5 und § 11 gelten in der Fassung seit 1. Jänner 2014. Vor diesem Tag geben `verleihungMoeglich`, `erlischt`, `widerrufPflicht`
und `geldstrafeZulaessig` `offen` bzw. `none`. Die §§ 4 und 9 stehen im RIS seit 1996 unverändert.

## Rechtsprechung

Keine Entscheidung im RIS gefunden: Die Suche nach dem Titel ‚Gesetz über die Landessymbole‘ ergab keinen Rechtssatz (Vwgh, Lvwg, Vfgh;
Abruf 2026-12-30). Die Lesarten oben sind daher nicht gerichtlich bestätigt.

## Befunde

* Ohne Grundlage nach § 4 Abs 1 ist die Führung verboten; mit einem Verleihungsbescheid nach § 5 nicht (`vlbgLSG_fuehrung_ohne_grundlage`).
* Die Verleihung ist nie zwingend (`vlbgLSG_verleihung_kann`).
* Der Höchstbetrag der Geldstrafe ist 2.000 Euro (200 000 Cent) ab 2014 (`vlbgLSG_geldstrafe_grenze`).

## Stand der Suche

Keine Materialien gelesen. Die Fassung vor 2014 ist nicht geprüft.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4, 5, 9, 11 LS-G Vorarlberg (Landessymbole) | `vlbgLSG_fuehrung_ohne_grundlage`, `vlbgLSG_verleihung_kann`, `vlbgLSG_geldstrafe_grenze`

namespace AustrianLawLean.VlbgLSG.Landessymbole

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Beginn der Fassung von § 5 und § 11 (LGBl. Nr. 44/2013, Inkrafttreten 1. Jänner 2014).
    @nicht-modelliert p5/abs2: Umfang der Führung im Bescheid, Sache des Verleihungsbescheids.
    @nicht-modelliert p5/abs3: Unübertragbarkeit, ein Verbot ohne Rechenregel.
    @nicht-modelliert p11/abs2: Versuch ist strafbar, ohne Zahl.
    @nicht-modelliert p11/abs3: Verfall, eine Rechtsfolge ohne Zahl. -/
def fassungBeginn : Datum := ⟨2014, 1, 1⟩

/-- Gilt die Fassung ab 2014 am Tag `stichtag`? -/
def inFassung (stichtag : Datum) : Bool := Datum.le fassungBeginn stichtag

/-- Die Grundlage, auf der jemand das Landeswappen führen darf (§ 4 Abs 1 und 2).
    @key p4/abs1
    @key p4/abs2 -/
inductive Befugnis where
  /-- Präsident des Landtages, Mitglieder der Landesregierung, Behörden, Ämter und Dienststellen des Landes (§ 4 Abs 1 lit a bis c). -/
  | organ
  /-- Verleihung nach § 5 Abs 1 (§ 4 Abs 1 lit d). -/
  | verliehen
  /-- Rechte aus anderen Rechtsvorschriften (§ 4 Abs 2). -/
  | andereRechtsvorschrift
  /-- Keine der Grundlagen. -/
  | keine
  deriving DecidableEq, Repr

/-- § 4 Abs 1: Das Recht zur Führung des Landeswappens steht nur den genannten Stellen zu. Ohne Grundlage ist die Führung verboten.
    `ja` heißt „verboten“, `nein` „nicht verboten“. `fuehrung` ist die Wertung, ob die Handlung eine Führung im Sinn des § 2 Abs 1 ist.
    @key p4/abs1 -/
def fuehrungVerboten (fuehrung : Wertung) (b : Befugnis) : Wertung :=
  let grundVerbot : Wertung :=
    match b with
    | .keine => ja
    | _ => nein
  und fuehrung grundVerbot

/-- § 5 Abs 1: Das Recht „kann … mit Bescheid verliehen werden, wenn“ die öffentlichen Interessen des Landes gefördert werden und
    entweder lit a (Aufgaben des Landes übertragen) oder lit b (gemeinnützige Tätigkeit) vorliegt. `interessen`, `gemeinnuetzig` sind
    Wertungen; `aufgabe` ist eine Tatsache. Die Antwort ist nie `ja`: die Verleihung ist Ermessen. `nein` heißt: die Voraussetzungen
    fehlen; sonst `offen`. Vor 2014 `offen`.
    @key p5/abs1 -/
def verleihungMoeglich (stichtag : Datum) (interessen : Wertung) (aufgabe : Bool) (gemeinnuetzig : Wertung) : Wertung :=
  if inFassung stichtag then
    match und interessen (oder (if aufgabe then ja else nein) gemeinnuetzig) with
    | nein => nein
    | _ => offen
  else offen

/-- § 5 Abs 4: Das verliehene Recht erlischt bei einer juristischen Person, wenn sie zu bestehen aufhört, bei einer physischen Person
    mit dem Tod. `eingetreten` ist die Tatsache dieses Endes. Vor 2014 `offen`.
    @key p5/abs4 -/
def erlischt (stichtag : Datum) (eingetreten : Bool) : Wertung :=
  if inFassung stichtag then (if eingetreten then ja else nein) else offen

/-- Die Tatsachen und Wertungen, an die § 5 Abs 5 den Widerruf knüpft. Pflichtfelder ohne Voreinstellung. -/
structure Widerrufslage where
  /-- lit a: die Voraussetzungen der Verleihung sind weggefallen (Wertung). -/
  voraussetzungWeggefallen : Wertung
  /-- lit b: „nachträglich bekannt wird, dass die Voraussetzungen für die Verleihung nicht gegeben waren“ (als Wertung geführt). -/
  voraussetzungenNieGegeben : Wertung
  /-- lit c: offenkundig ist ein missbräuchlicher Gebrauch zu befürchten (Wertung). -/
  missbrauchOffenkundig : Wertung
  /-- lit d: die Führung erfolgt abweichend von der erteilten Berechtigung (Tatsache). -/
  abweichend : Bool

/-- § 5 Abs 5: Das verliehene Recht ist mit Bescheid zu widerrufen, wenn einer der vier Gründe vorliegt. Eine festgestellte Tatsache
    (lit b, d) ergibt `ja`, sonst gilt die Kleene-Verknüpfung der Wertungen (lit a, c). Der Widerruf ist Pflicht. Vor 2014 `offen`.
    @key p5/abs5 -/
def widerrufPflicht (stichtag : Datum) (l : Widerrufslage) : Wertung :=
  if inFassung stichtag then
    if l.abweichend then ja
    else oder (oder l.voraussetzungWeggefallen l.voraussetzungenNieGegeben) l.missbrauchOffenkundig
  else offen

/-- § 9 Abs 1: Die Verwendung von Wappen, Landesflagge (samt Dienstflagge) oder Hymne ist unzulässig, soweit sie geeignet ist, eine
    staatliche Berechtigung oder die Betrauung mit öffentlichen Aufgaben vorzutäuschen oder das Ansehen des Landes zu beeinträchtigen.
    Die beiden Eignungen sind Wertungen; eine von ihnen genügt. Das Siegel (§ 9 Abs 2) ist ausnahmslos unzulässig (`siegel = true`).
    Die Fassung ist seit 1996 unverändert.
    @key p9/abs1
    @key p9/abs2 -/
def verwendungUnzulaessig (siegel : Bool) (taeuscht schadet : Wertung) : Wertung :=
  if siegel then ja else oder taeuscht schadet

/-- § 11 Abs 1: Strafe durch die Bezirkshauptmannschaft bis zu 2.000 Euro. `betragCent` ist die verhängte Strafe in Cent.
    `ja`: innerhalb der Grenze. Vor 2014 `none`. Eine Untergrenze hat das Gesetz nicht; das VStG ist nicht gerechnet.
    @key p11/abs1 -/
def geldstrafeZulaessig (stichtag : Datum) (betragCent : Nat) : Option Wertung :=
  if inFassung stichtag then some (if betragCent ≤ 200000 then ja else nein) else none

/-! ## Beispiele und Sätze -/

/-- Beispiel: Die Führung ohne Grundlage ist verboten; mit einem Verleihungsbescheid nicht. -/
theorem vlbgLSG_fuehrung_ohne_grundlage :
    fuehrungVerboten ja .keine = ja ∧ fuehrungVerboten ja .verliehen = nein := by decide

/-- Satz: Die Verleihung ist nie `ja`: Ist eine Voraussetzung ausgeschlossen, ist die Antwort `nein`, sonst `offen`. -/
theorem vlbgLSG_verleihung_kann (stichtag : Datum) (h : inFassung stichtag = true)
    (interessen gemeinnuetzig : Wertung) (aufgabe : Bool) :
    verleihungMoeglich stichtag interessen aufgabe gemeinnuetzig ≠ ja := by
  unfold verleihungMoeglich
  simp only [h, ite_true]
  split <;> simp

/-- Beispiel: Ohne öffentliches Interesse gibt es keine Verleihung; mit Interesse und einer Aufgabe des Landes ist sie offen. -/
theorem vlbgLSG_verleihung_beispiel :
    verleihungMoeglich ⟨2026, 12, 31⟩ nein false ja = nein ∧
    verleihungMoeglich ⟨2026, 12, 31⟩ ja true nein = offen := by decide

/-- Satz: Eine festgestellte Tatsache des § 5 Abs 5 ergibt den Widerruf, auch bei offenen Wertungen. -/
theorem vlbgLSG_widerruf_tatsache :
    widerrufPflicht ⟨2026, 12, 31⟩
      { voraussetzungWeggefallen := offen, voraussetzungenNieGegeben := offen, missbrauchOffenkundig := offen,
        abweichend := true } = ja := by decide

/-- Satz: Die Geldstrafe bis 2.000 Euro ist ab 2014 in der Grenze zulässig (200 000 Cent), der nächste Cent-Betrag nicht; vor
    2014 gibt es keine Antwort. -/
theorem vlbgLSG_geldstrafe_grenze :
    geldstrafeZulaessig ⟨2014, 1, 1⟩ 200000 = some ja ∧ geldstrafeZulaessig ⟨2014, 1, 1⟩ 200001 = some nein ∧
    geldstrafeZulaessig ⟨2013, 12, 31⟩ 200000 = none := by decide

/-- Beispiel: Eine Verwendung, die eine staatliche Berechtigung vortäuscht, ist unzulässig, auch wenn die Schädigung des Ansehens
    offen ist. -/
theorem vlbgLSG_verwendung_beispiel :
    verwendungUnzulaessig false ja offen = ja ∧ verwendungUnzulaessig true nein nein = ja := by decide

end AustrianLawLean.VlbgLSG.Landessymbole
