import AustrianLawLean.NoeGemeindeAbgabentarif.Berechnung

/-!
# NÖ Gemeinde-Verwaltungsabgabentarif: die Totenbeschau (Tarifpost 20)

Keine Rechtsauskunft. Siehe README.

Fassung wie in `Tarif` (`LNO40083566` und LGBl. Nr. 71/2026).

Zitat (Tarif 2027): „Durchführung der Totenbeschau“ mit lit a „von Montag bis Freitag jeweils von 7:00 Uhr bis 19:00 Uhr“, lit b „an
Samstagen, Sonntagen und Feiertagen jeweils von 7:00 Uhr bis 19:00 Uhr sowie von Montag bis Freitag jeweils von 19:00 Uhr bis 7:00
Uhr des folgenden Tages“, lit c „an Samstagen und Sonntagen jeweils von 19:00 Uhr bis 7:00 Uhr des folgenden Tages sowie an
Feiertagen jeweils von 19:00 Uhr bis 7:00 Uhr des nächsten Werktages“ und „Für die Höhe der Verwaltungsabgabe ist jener Zeitraum
maßgebend, in welchem die Totenbeschau endet.“

## Geltungsbeginn

Tarif 2026 seit 1. 1. 2026, Tarif 2027 ab 1. 1. 2027; maßgebend ist der Tag, an dem die Beschau endet (`totenbeschauAm`), der
zugleich der Tag der Amtshandlung ist (§ 4 Abs 1). Außerhalb der Jahre 2026 und 2027 liefert das Modell nichts.

## Lesarten

* Ein Feiertag zählt nicht zu ‚Montag bis Freitag‘: lit b und c nennen Feiertage eigens (`feiertag_statt_wochentag`).
* ‚Werktag‘ ist jeder Tag außer Sonntag und Feiertag, also auch der Samstag.
* Endet die Beschau genau um 7:00 oder 19:00 Uhr, gehört der Zeitpunkt zu beiden angrenzenden Zeiträumen; sind die Sätze
  verschieden, bleibt es offen.
* Die Nacht eines Feiertags reicht bis 7:00 Uhr des nächsten Werktags. Fällt danach ein Sonntag oder Feiertag, nennt für dessen
  Tagesstunden sowohl lit b als auch lit c den Zeitpunkt: offen.

## Befunde

* **Feiertag vor Sonntag:** Am Sonntag nach einem Feiertag am Samstag gibt der Wortlaut für die Tagesstunden zwei Sätze
  (lit b 223 Euro, lit c 285 Euro im Tarif 2027), weil die Feiertagsnacht bis zum Montag reicht (`sonntag_nach_feiertag_offen`). Ebenso bleibt nach den Lesarten ein Feiertag nach einem Feiertag tagsüber offen (etwa
  der 26. Dezember).

## Rechtsprechung

Siehe `Berechnung`; zur Tarifpost 20 ist keine Entscheidung modelliert.

## Nicht modelliert

* Welcher Tag ein Feiertag ist (Eingabe).
* Der Sachverhalt, ob eine Totenbeschau stattfand, und wer die Abgabe schuldet.
-/

-- Modultabelle: NÖ Gemeinde-Verwaltungsabgabe für die Totenbeschau nach Tagesart und Uhrzeit (148, 223 und 285 Euro 2027), Feiertagsnacht bis zum nächsten Werktag | `sonntag_nach_feiertag_offen`, `feiertag_statt_wochentag`

namespace AustrianLawLean.NoeGemeindeAbgabentarif

open Grundlagen (Datum)

/-- Die Art eines Kalendertags. -/
inductive Tagesart where
  /-- Montag bis Freitag, kein Feiertag. -/
  | wochentag
  | samstag
  | sonntag
  | feiertag
  deriving DecidableEq, Repr

/-- Werktag: jeder Tag außer Sonntag und Feiertag. -/
def istWerktag : Tagesart → Bool
  | .wochentag | .samstag => true
  | .sonntag | .feiertag => false

/-- Läuft an diesem Tag noch die Nacht eines früheren Feiertags? `vortage` sind die Tage davor, der nächstliegende zuerst. `none`,
    wenn die Liste endet, bevor ein Werktag oder ein Feiertag erreicht ist. -/
def feiertagsNacht : List Tagesart → Option Bool
  | [] => none
  | .feiertag :: _ => some true
  | t :: rest => if istWerktag t then some false else feiertagsNacht rest

/-- Die Sätze, die den Zeitpunkt nach dem Wortlaut erfassen (mit den Lesarten des Dateikopfs). `tag` ist der Tag, an dem die Beschau
    endet, `vortage` die Tage davor, `minute` die Minute ab 0:00 Uhr. `none`, wenn das Ergebnis von Tagen abhängt, die nicht
    angegeben sind. -/
def deckend (tag : Tagesart) (vortage : List Tagesart) (minute : Nat) : Option (List Post) :=
  let nachtVon : Tagesart → Post
    | .wochentag => .tp20b
    | _ => .tp20c
  let grund : Post := match tag with
    | .wochentag => .tp20a
    | _ => .tp20b
  let tagsueber : Option (List Post) :=
    if 420 ≤ minute && minute ≤ 1140 then
      if istWerktag tag then some [grund]
      else (feiertagsNacht vortage).map fun laeuft => if laeuft then [grund, .tp20c] else [grund]
    else some []
  let abends : List Post := if 1140 ≤ minute then [nachtVon tag] else []
  let frueh : Option (List Post) :=
    if minute ≤ 420 then
      match vortage with
      | [] => none
      | v :: rest =>
        match feiertagsNacht (v :: rest) with
        | some true => some [.tp20c]
        | some false => some [nachtVon v]
        | none => some [.tp20c]
    else some []
  match tagsueber, frueh with
  | some a, some f => some (a ++ abends ++ f)
  | _, _ => none

/-- Die Abgabe für eine Totenbeschau: der Satz, wenn alle erfassenden Zeiträume denselben nennen, sonst offen. Eine Minute ab 1440
    und eine Vortagsliste, die für das Ergebnis zu kurz ist, sind offen.

    Tarifpost 20 lit a bis c. -/
def totenbeschau (j : Jahr) (tag : Tagesart) (vortage : List Tagesart) (minute : Nat) : Gebuehr :=
  if 1440 ≤ minute then .offen
  else
    match deckend tag vortage minute with
    | none => .offen
    | some [] => .offen
    | some (p :: rest) => if rest.all (fun q => ansatz j q == ansatz j p) then gebuehr j p else .offen

/-- Die Totenbeschau, die am Tag `stichtag` endet, nach dem Tarif dieses Jahres. -/
def totenbeschauAm (stichtag : Datum) (tag : Tagesart) (vortage : List Tagesart) (minute : Nat) : Option Gebuehr :=
  (jahrZu stichtag).map fun j => totenbeschau j tag vortage minute

/-- Jahreswechsel: Eine Beschau um 0:30 Uhr am 1. 1. 2027 (Feiertag) nach einem Werktag kostet den Satz 2027 der Werktagsnacht. -/
example : totenbeschauAm ⟨2027, 1, 1⟩ .feiertag [.wochentag] 30 = some (.cent 22300) ∧
    totenbeschauAm ⟨2026, 12, 31⟩ .wochentag [.wochentag] 720 = some (.cent 14400) ∧
    totenbeschauAm ⟨2025, 12, 31⟩ .wochentag [.wochentag] 720 = none := by decide

/-- **Satz:** An einem Werktagsmittag von Montag bis Freitag kostet die Beschau den Satz der lit a, in jedem Jahr. -/
theorem wochentag_mittag (j : Jahr) (v : List Tagesart) : totenbeschau j .wochentag v 720 = gebuehr j .tp20a := by
  simp [totenbeschau, deckend, istWerktag]

/-- **Satz (Feiertag):** Fällt ein Feiertag auf Montag bis Freitag, gilt mittags lit b (223 Euro, 2027) und nicht lit a; in der Nacht
    lit c. -/
theorem feiertag_statt_wochentag :
    totenbeschau .j2027 .feiertag [.wochentag] 720 = .cent 22300 ∧ totenbeschau .j2027 .wochentag [.wochentag] 720 = .cent 14800 ∧
    totenbeschau .j2027 .feiertag [.wochentag] 1200 = .cent 28500 ∧ totenbeschau .j2027 .wochentag [.feiertag] 180 = .cent 28500 := by
  decide

/-- Nächte: Freitagabend lit b, Samstag- und Sonntagabend lit c, Montag früh (Sonntagsnacht) lit c, Dienstag früh lit b. -/
example : totenbeschau .j2027 .wochentag [.wochentag] 1200 = .cent 22300 ∧ totenbeschau .j2027 .samstag [.wochentag] 1200 = .cent 28500 ∧
    totenbeschau .j2027 .wochentag [.sonntag, .samstag] 180 = .cent 28500 ∧ totenbeschau .j2027 .wochentag [.wochentag] 180 = .cent 22300 ∧
    totenbeschau .j2027 .samstag [.wochentag] 720 = .cent 22300 ∧ totenbeschau .j2027 .sonntag [.samstag] 720 = .cent 22300 ∧
    totenbeschau .j2026 .wochentag [.wochentag] 720 = .cent 14400 := by decide

/-- **Satz:** Sonntagmittag nach einem Feiertag am Samstag nennen lit b und lit c verschiedene Beträge: offen. -/
theorem sonntag_nach_feiertag_offen :
    deckend .sonntag [.feiertag] 720 = some [.tp20b, .tp20c] ∧ totenbeschau .j2027 .sonntag [.feiertag] 720 = .offen ∧
    totenbeschau .j2027 .samstag [.feiertag] 720 = .cent 22300 ∧ totenbeschau .j2027 .sonntag [.samstag, .feiertag] 720 = .cent 22300 := by
  decide

/-- **Satz (Randminute):** Genau um 19:00 und um 7:00 Uhr an einem Wochentag stehen zwei Sätze nebeneinander; eine Minute früher
    bzw. später ist es eindeutig. -/
theorem randminute :
    totenbeschau .j2027 .wochentag [.wochentag] 1140 = .offen ∧ totenbeschau .j2027 .wochentag [.wochentag] 1139 = .cent 14800 ∧
    totenbeschau .j2027 .wochentag [.wochentag] 1141 = .cent 22300 ∧ totenbeschau .j2027 .wochentag [.wochentag] 420 = .offen ∧
    totenbeschau .j2027 .wochentag [.wochentag] 419 = .cent 22300 ∧ totenbeschau .j2027 .wochentag [.wochentag] 421 = .cent 14800 ∧
    totenbeschau .j2027 .samstag [.wochentag] 420 = .cent 22300 := by decide

/-- Fehlen die Vortage, bleibt offen, was von ihnen abhängt: die Nachtstunden bis 7:00 Uhr und Tagesstunden am Sonntag. -/
example : totenbeschau .j2027 .wochentag [] 180 = .offen ∧ totenbeschau .j2027 .wochentag [] 420 = .offen ∧
    totenbeschau .j2027 .sonntag [] 420 = .offen ∧ totenbeschau .j2027 .sonntag [] 720 = .offen ∧
    totenbeschau .j2027 .sonntag [.sonntag] 720 = .offen ∧ totenbeschau .j2027 .wochentag [.sonntag] 180 = .cent 28500 ∧
    totenbeschau .j2027 .wochentag [.wochentag] 1440 = .offen := by decide
example : totenbeschau .j2027 .wochentag [] 720 = .cent 14800 := wochentag_mittag .j2027 []

end AustrianLawLean.NoeGemeindeAbgabentarif
