import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.NOeFwG.Pflichten
import AustrianLawLean.NOeFwG.Feuerbeschau

/-!
# NÖ Feuerwehrgesetz 2015: die fünfzehn Verwaltungsübertretungen (§ 85 Abs 1)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, NÖ Feuerwehrgesetz 2015 (Gesetzesnummer 20001094), Gesamtfassung abgerufen am 27. Dezember 2026. Dokumente:
§ 85 `LNO40024684`, frühere Fassung `LNO40015180` (bis 21. August 2017).

## Geltungsbeginn

§ 85 Abs 1 seit 1. Jänner 2016; in der geltenden Fassung seit 22. August 2017. Geändert hat sich nur Z 6: Vorher war nur
strafbar, den Zutritt zu verweigern, zu dessen Duldung ein Bescheid verpflichtet; seither jede Verletzung der Pflichten
nach § 16. `verwirklicht` nimmt den Tag der Tat und wendet die jeweilige Fassung an. Den Strafrahmen gibt
`NOeFwG.Pflichten.hoechststrafe` (ab 22. August 2017; der frühere nennt dieselben Beträge, ist dort aber nicht modelliert).

**§ 85 Abs 1 Z 7 NÖ FG 2015:** „die gemäß § 17 Abs. 1 bis 3 vorgeschriebenen Überprüfungen oder Kehrungen weder zum
Kehrtermin durchführen lässt, noch diese zu einem mit dem Rauchfangkehrer vereinbarten späteren Termin nachholen lässt,“

## Lesarten

* **Z 1:** strafbar ist nach dem Wortlaut die fehlende Überwachung, nicht das Fehlen von Löschmitteln (§ 7 Satz 1).
* **Z 3:** Solange die Frist des Bescheids läuft, ist nichts verwirklicht. Danach setzt das LVwG den Beginn der Tat mit der
  Feststellung des Rauchfangkehrers an; ohne sie gibt das Modell bei Mängeln nach §§ 15 und 21 `none` (§ 15 Abs 4
  Nachbeschau, § 21 Abs 2). Die Entscheidung betraf einen Fall, in dem nur für die Bescheinigung, nicht für die Behebung
  selbst eine Frist gesetzt war; die Übertragung auf den Regelfall ist eine **Analogie**. Bei § 10 gibt es keine
  Nachbeschau, dort zählt der Wortlaut.
* **Z 6, Zutritt:** Ob Zutritt zu gestatten war, rechnet allein `NOeFwG.Feuerbeschau.zutrittZuGestatten` (mit Zustimmung zur
  kürzeren Frist): Bei der regelmäßigen Beschau ohne Ankündigung, Zustimmung und Bescheid besteht keine Pflicht (LVwG); bei
  Anlass- und Nachbeschau (`ausserRegel`) ist sie ohne Bescheid offen (`none`).
* **Z 6, Auskunft und Vorlage (§ 16 Abs 1):** Die Entscheidung betraf nur den Zutritt. Ist die regelmäßige Beschau weder
  angekündigt noch mit Zustimmung angesetzt, oder geht es um Anlass- oder Nachbeschau, lässt das Modell eine verweigerte
  Auskunft offen (`none`).
* **Z 7:** ‚weder … noch‘: Wer zum Kehrtermin oder zum vereinbarten späteren Termin durchführen lässt, handelt nicht
  tatbildlich.

## Nicht modelliert

* Verschulden (§ 5 VStG), Verjährung (§ 31 VStG), Strafbemessung und die subsidiären Regeln (§ 22 VStG).
* Ob die verletzte Vorschrift erfüllt ist, ist in den Eingaben (§§ 7 bis 30 siehe die Nachbarmodule).

@nicht-modelliert 20001094/p85/abs2: Strafrahmen: in `NOeFwG.Pflichten.hoechststrafe`.

## Rechtsprechung

Abfragen im RIS am 27. Dezember 2026 (Entscheidungstexte): ‚feuerpolizeiliche Beschau‘ (LVwG 39 Treffer) und ‚NÖ
Feuerwehrgesetz Rauchfangkehrer‘ (LVwG 29 Treffer).

* LVwG Niederösterreich LVwG-S-1668/001-2017, 18. 10. 2017, zu einem mit Bescheid aufgetragenen Mangel: »Als Tatbeginn wäre somit der Tag heranzuziehen, an dem der Rauchfangkehrer feststellt, dass die mit Bescheid aufgetragene Behebung von Mängeln nicht erfolgt ist.« (ECLI:AT:LVWGNI:2017:LVwG.S.1668.001.2017).
* LVwG Niederösterreich LVwG-S-1553/001-2022, 14. 7. 2023: »war der Beschwerdeführer somit gegenständlich auch nicht verpflichtet, den Zutritt zur Durchführung der feuerpolizeilichen Beschau zu gestatten« (ECLI:AT:LVWGNI:2023:LVwG.S.1553.001.2022).
* LVwG Niederösterreich LVwG-S-1094/001-2026, 4. 8. 2026, zu einem über ein Jahr unbenützten Heizkessel ohne schriftliche Anzeige: »Somit bestand nach dem eindeutigen Wortlaut des § 18 Abs. 2 NÖ FG 2015 keine Überprüfungspflicht.« (ECLI:AT:LVWGNI:2026:LVwG.S.1094.001.2026).
-/

-- Modultabelle: § 85 Abs 1 Z 1 bis 15 NÖ FG 2015 (Verwaltungsübertretungen mit Fassungswechsel in Z 6) | `z6_neu_weiter`, `kehrtermin_eingehalten_straffrei`

namespace AustrianLawLean.NOeFwG.Strafen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- § 88 Abs 1: Inkrafttreten. -/
def giltAb : Datum := ⟨2016, 1, 1⟩

/-- Ab diesem Tag gilt § 85 in der geltenden Fassung. -/
def neuAb : Datum := ⟨2017, 8, 22⟩

/-- Die Sachverhalte der fünfzehn Ziffern mit den Tatsachen, auf die sie abstellen. -/
inductive Tat where
  /-- Z 1: brandgefährliche Tätigkeit, Überwachung nötig (§ 7). -/
  | ueberwachung (noetig ueberwacht : Bool)
  /-- Z 2: Vorschriften der §§ 8, 11 oder 12 nicht eingehalten. -/
  | dekorationLagerungFluchtweg (eingehalten : Bool)
  /-- Z 3: Mangel nach §§ 10, 15 oder 21 trotz Bescheid nicht behoben; `fristAbgelaufen`: die Frist des Bescheids ist
  abgelaufen; `nachbeschau`: ein Mangel nach § 15 oder § 21, den der Rauchfangkehrer nachzuprüfen hat (nicht nach § 10);
  `festgestellt`: er hat die Nichtbehebung am Tag der Tat schon festgestellt. -/
  | mangel (bescheid fristAbgelaufen nachbeschau festgestellt behoben : Bool)
  /-- Z 4: Verbote oder Sicherheitsvorkehrungen des § 9 nicht beachtet. -/
  | verbrennen (beachtet : Bool)
  /-- Z 5: Verpflichtung nach § 13 nicht erfüllt. -/
  | brandschutz (erfuellt : Bool)
  /-- Z 6: Verpflichtung nach § 16 (Zutritt, Auskunft, Vorlage); `angekuendigt`: die Beschau wurde ordnungsgemäß nach § 15
  Abs 1 angekündigt; `zugestimmt`: Zustimmung zur kürzeren Frist; `auskunftErfuellt`: Auskunft und Vorlage wurden erbracht;
  `zutrittBescheid`: ein Bescheid verpflichtet zum Zutritt; `ausserRegel`: Anlassbeschau (§ 14 Abs 2) oder Nachbeschau
  (§ 15 Abs 4). -/
  | mitwirkung (angekuendigt zugestimmt auskunftErfuellt zutrittVerweigert zutrittBescheid ausserRegel : Bool)
  /-- Z 7: Überprüfung und Kehrung (§ 17 Abs 1 bis 3); `unbenuetzt`: der Gegenstand war beim Kehrtermin länger als ein Jahr
  unbenützt (§ 18 Abs 2). Gemeint sind nur Arbeiten, für die der Rauchfangkehrer nötig ist (§ 17 Abs 2 erlaubt, lösbare
  Verbindungsstücke und raumluftabhängige Öfen selbst zu kehren). `zumVereinbartenTermin = false` setzt voraus, dass ein vereinbarter Ersatztermin verstrichen ist
  oder keiner vereinbart wurde; vorher ist die Tat nicht zu beurteilen. -/
  | kehren (unbenuetzt zumKehrtermin zumVereinbartenTermin : Bool)
  /-- Z 8: Brandsicherheitswache trotz Bescheid nicht beistellen lassen (§ 22 Abs 1). -/
  | sicherheitswache (bescheid beigestellt : Bool)
  /-- Z 9: Mittel nach § 24 Abs 1 oder 2 nicht bereitgehalten. -/
  | geraete (vorgeschrieben bereit : Bool)
  /-- Z 10: Alarm- und Meldeanlagen trotz Bescheid nicht errichtet (§ 25 Abs 1). -/
  | alarmanlage (bescheid errichtet : Bool)
  /-- Z 11: Verpflichtungen der §§ 26 oder 27 Abs 1 verletzt. -/
  | brandfall (erfuellt : Bool)
  /-- Z 12: Anordnungen nach § 29 nicht befolgt. -/
  | anordnung (befolgt : Bool)
  /-- Z 13: Sicherungs- und Aufräumungsarbeiten nach § 30 nicht durchgeführt. -/
  | aufraeumen (durchgefuehrt : Bool)
  /-- Z 14: Alarmierung mutwillig veranlasst. -/
  | alarm (mutwillig : Bool)
  /-- Z 15: Dienstkleidung, Dienstgrade oder Korpsabzeichen ohne schriftliche Zustimmung für andere Zwecke. -/
  | abzeichen (andererZweck schriftlicheZustimmung : Bool)
  deriving DecidableEq, Repr

/-- § 85 Abs 1: Ist der Tatbestand am Tag der Tat verwirklicht? Vor dem 1. Jänner 2016 `none`. Bei Z 3 auch `none`, wenn bei
einem Mangel nach § 15 oder § 21 die
Frist abgelaufen, die Nichtbehebung aber noch nicht festgestellt ist, und bei Z 6, wenn offen ist, ob die verweigerte
Mitwirkung geschuldet war. Zu Z 3: Der Wortlaut verlangt keine Feststellung, das LVwG
Niederösterreich setzt den Beginn der Tat erst mit ihr an.
@key 20001094/p85/abs1 -/
def verwirklicht (tag : Datum) : Tat → Option Bool := fun t =>
  if Datum.lt tag giltAb then none else
  match t with
    | .mangel b abgelaufen nachbeschau festgestellt behoben =>
        if !b || behoben || !abgelaufen then some false
        else if !nachbeschau || festgestellt then some true else none
    | .mitwirkung angekuendigt zugestimmt auskunft verweigert bescheid ausserRegel =>
        if Datum.lt tag neuAb then some (verweigert && bescheid)
        else
          (NOeFwG.Feuerbeschau.zutrittZuGestatten tag (if ausserRegel then .anlass else .regelmaessig) angekuendigt
              zugestimmt bescheid).bind fun pflicht =>
            match Wertung.oder (if verweigert then pflicht else .nein)
                (if auskunft then .nein else if !ausserRegel && (angekuendigt || zugestimmt) then .ja else .offen) with
            | .ja => some true
            | .nein => some false
            | .offen => none
    | t => some (match t with
    | .ueberwachung noetig ueberwacht => noetig && !ueberwacht
    | .dekorationLagerungFluchtweg e => !e
    | .mangel .. => false
    | .verbrennen e => !e
    | .brandschutz e => !e
    | .mitwirkung .. => false
    | .kehren u k v => !u && !(k || v)
    | .sicherheitswache b beigestellt => b && !beigestellt
    | .geraete v bereit => v && !bereit
    | .alarmanlage b errichtet => b && !errichtet
    | .brandfall e => !e
    | .anordnung e => !e
    | .aufraeumen e => !e
    | .alarm m => m
    | .abzeichen zweck zustimmung => zweck && !zustimmung)

/-- Die geltende Z 6 ist weiter als die frühere: Was früher strafbar war, ist es (bei denselben Tatsachen) auch jetzt. -/
theorem z6_neu_weiter (a z e v b r : Bool) (h : verwirklicht ⟨2017, 1, 1⟩ (.mitwirkung a z e v b r) = some true) :
    verwirklicht ⟨2026, 1, 1⟩ (.mitwirkung a z e v b r) = some true := by
  revert h
  cases a <;> cases z <;> cases e <;> cases v <;> cases b <;> cases r <;> decide +kernel

/-- Bei erfüllter Auskunft und verweigertem Zutritt ist Z 6 genau dann verwirklicht, wenn `zutrittZuGestatten` die Pflicht
bejaht, und offen, wenn sie offen ist. -/
theorem z6_folgt_zutritt (a z b r : Bool) :
    verwirklicht ⟨2026, 1, 1⟩ (.mitwirkung a z true true b r) =
      (match NOeFwG.Feuerbeschau.zutrittZuGestatten ⟨2026, 1, 1⟩ (if r then .anlass else .regelmaessig) a z b with
        | some .ja => some true
        | some .nein => some false
        | _ => none) := by
  cases a <;> cases z <;> cases b <;> cases r <;> decide +kernel

/-- Wer zum Kehrtermin kehren lässt, verwirklicht Z 7 nie, unabhängig vom Ersatztermin und von der Benützung. -/
theorem kehrtermin_eingehalten_straffrei (u v : Bool) :
    verwirklicht ⟨2026, 1, 1⟩ (.kehren u true v) = some false := by
  cases u <;> cases v <;> decide

/-! ## Beispiele -/

example : verwirklicht ⟨2026, 1, 1⟩ (.ueberwachung true false) = some true := by decide +kernel
example : verwirklicht ⟨2026, 1, 1⟩ (.ueberwachung false false) = some false := by decide +kernel
example : verwirklicht ⟨2026, 1, 1⟩ (.dekorationLagerungFluchtweg false) = some true := by decide +kernel
example : verwirklicht ⟨2026, 1, 1⟩ (.mangel false true true true false) = some false := by decide +kernel
example : verwirklicht ⟨2026, 1, 1⟩ (.mangel true true true true false) = some true := by decide +kernel
example : verwirklicht ⟨2026, 1, 1⟩ (.mangel true false true false false) = some false := by decide +kernel
example : verwirklicht ⟨2026, 1, 1⟩ (.mangel true true true false false) = none := by decide +kernel
example : verwirklicht ⟨2026, 1, 1⟩ (.mangel true true true true true) = some false := by decide +kernel
example : verwirklicht ⟨2026, 1, 1⟩ (.mangel true true false false false) = some true := by decide +kernel
example : verwirklicht ⟨2026, 1, 1⟩ (.verbrennen false) = some true := by decide +kernel
example : verwirklicht ⟨2026, 1, 1⟩ (.brandschutz true) = some false := by decide +kernel
-- (angekündigt, zugestimmt, Auskunft erfüllt, Zutritt verweigert, Bescheid, außer der Reihe)
example : verwirklicht ⟨2026, 1, 1⟩ (.mitwirkung true false false false false false) = some true := by decide +kernel
-- Wer der kürzeren Frist zugestimmt hat und aussperrt, ist strafbar.
example : verwirklicht ⟨2026, 1, 1⟩ (.mitwirkung false true true true false false) = some true := by decide +kernel
-- Ohne Ankündigung, Zustimmung und Bescheid kein Zutritt geschuldet.
example : verwirklicht ⟨2026, 1, 1⟩ (.mitwirkung false false true true false false) = some false := by decide +kernel
-- Die verweigerte Auskunft bleibt dann offen.
example : verwirklicht ⟨2026, 1, 1⟩ (.mitwirkung false false false true false false) = none := by decide +kernel
example : verwirklicht ⟨2026, 1, 1⟩ (.mitwirkung false false false false false false) = none := by decide +kernel
example : verwirklicht ⟨2026, 1, 1⟩ (.mitwirkung false false true true true false) = some true := by decide +kernel
example : verwirklicht ⟨2026, 1, 1⟩ (.mitwirkung false false true true false true) = none := by decide +kernel
example : verwirklicht ⟨2026, 1, 1⟩ (.mitwirkung true false true false false false) = some false := by decide +kernel
example : verwirklicht ⟨2017, 8, 21⟩ (.mitwirkung true false false false false false) = some false := by decide +kernel
example : verwirklicht ⟨2017, 8, 22⟩ (.mitwirkung true false false false false false) = some true := by decide +kernel
example : verwirklicht ⟨2017, 8, 21⟩ (.mitwirkung true false false true true false) = some true := by decide +kernel
example : verwirklicht ⟨2026, 1, 1⟩ (.mitwirkung true false false true true false) = some true :=
  z6_neu_weiter _ _ _ _ _ _ (by decide +kernel)
example : verwirklicht ⟨2026, 1, 1⟩ (.mitwirkung false true true true false false) = some true := by
  rw [z6_folgt_zutritt]; decide +kernel
example : verwirklicht ⟨2026, 1, 1⟩ (.kehren false false true) = some false := by decide +kernel
example : verwirklicht ⟨2026, 1, 1⟩ (.kehren false false false) = some true := by decide +kernel
example : verwirklicht ⟨2026, 1, 1⟩ (.kehren true false false) = some false := by decide +kernel
example : verwirklicht ⟨2026, 1, 1⟩ (.kehren false true false) = some false := kehrtermin_eingehalten_straffrei _ _
example : verwirklicht ⟨2026, 1, 1⟩ (.sicherheitswache true false) = some true := by decide +kernel
example : verwirklicht ⟨2026, 1, 1⟩ (.geraete false false) = some false := by decide +kernel
example : verwirklicht ⟨2026, 1, 1⟩ (.alarmanlage true true) = some false := by decide +kernel
example : verwirklicht ⟨2026, 1, 1⟩ (.brandfall false) = some true := by decide +kernel
example : verwirklicht ⟨2026, 1, 1⟩ (.anordnung false) = some true := by decide +kernel
example : verwirklicht ⟨2026, 1, 1⟩ (.aufraeumen false) = some true := by decide +kernel
example : verwirklicht ⟨2026, 1, 1⟩ (.alarm false) = some false := by decide +kernel
example : verwirklicht ⟨2026, 1, 1⟩ (.alarm true) = some true := by decide +kernel
example : verwirklicht ⟨2026, 1, 1⟩ (.abzeichen true true) = some false := by decide +kernel
example : verwirklicht ⟨2026, 1, 1⟩ (.abzeichen true false) = some true := by decide +kernel
example : verwirklicht ⟨2015, 1, 1⟩ (.alarm true) = none := by decide +kernel
example : verwirklicht ⟨2016, 1, 1⟩ (.alarm true) = some true := by decide +kernel
example : verwirklicht ⟨2026, 1, 1⟩ (.sicherheitswache false false) = some false := by decide +kernel
example : verwirklicht ⟨2026, 1, 1⟩ (.geraete true false) = some true := by decide +kernel
example : AustrianLawLean.NOeFwG.Pflichten.hoechststrafe ⟨2026, 1, 1⟩ = some (1000000, 14) := by decide +kernel

end AustrianLawLean.NOeFwG.Strafen
