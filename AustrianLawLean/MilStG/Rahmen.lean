import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.JGG.Strafdrohung

/-!
# Militärstrafgesetz 1970: gemeinsame Bausteine der Strafrahmen (§ 2 Z 4 MilStG und die Tätige Reue)

Keine Rechtsauskunft. Siehe README.

Bund, Gesetzesnummer 10005361. Dieses Modul trägt den Ergebnistyp `Rahmen` der Module `MilStG.Entziehung`, `MilStG.Ordnung`,
`MilStG.Dienstpflichten`, `MilStG.Vorgesetzte` und `MilStG.Einsatz`, die gemeinsame Prüfreihenfolge `entscheide`, den ‚erheblichen
Nachteil‘ (§ 2 Z 4) und die Straflosigkeit nach tätiger Reue (§§ 16, 19, 21 Abs 2).

Fassung: RIS, Bundesrecht, Militärstrafgesetz, Gesetzesnummer `10005361`: § 2 (`NOR40023091`, seit 1. Jänner 2002). Abgerufen am
29. Dezember 2026.

## Geltungsbeginn

Jede Bestimmung hat ihren eigenen Beginn: 1. Jänner 1971 (§§ 15, 17), 1. Jänner 1975 (§§ 13, 16, 18 bis 31, 33 bis 37),
1. Jänner 1998 (§§ 10, 11, 38), 1. Jänner 2002 (§§ 2, 32). Eine Tat davor ist `offen`: Entweder gibt es im RIS keine Vorfassung oder
sie ist nicht gelesen. Die Übergangsbestimmungen (Art. 3 Abs 2, Art. 12) sind nicht gerechnet; das Modell fragt nach dem Tag der Tat.

## Zitate

* **§ 2 Z 4 MilStG:** „erheblicher Nachteil: eine Minderung der Einsatzbereitschaft des Bundesheeres, ein den Zweck eines Einsatzes
  gefährdender Mangel an Menschen oder Material oder ein 40 000 Euro übersteigender Vermögensschaden;“

## Täter unter 21

Nach § 1 MilStG gelten die allgemeinen Strafgesetze, soweit das MilStG nichts Besonderes bestimmt; es sagt zum Alter nichts.
Darum gilt das Jugendgerichtsgesetz (Lesart: das JGG ist ein allgemeines Strafgesetz in diesem Sinn). `jugendRahmen` übersetzt den
Rahmen für Erwachsene mit den vorhandenen Regeln (`JGG.Strafdrohung.drohung`): unter 18 halbes Höchstmaß, kein Mindestmaß (§ 5
Z 4 JGG); von 18 bis 20 entfällt das Mindestmaß, das Höchstmaß bleibt (§ 19 Abs 1), außer bei den Taten des § 19 Abs 4 (Eingabe
`abs4Tat`) mit einem Höchstmaß von mindestens fünf Jahren. Die Funktionen der Fachmodule geben mit `unter21` weiter `offen`;
den Rahmen dazu rechnet `jugendRahmen` aus dem Rahmen für Erwachsene (`unter21 := false`).

## Befunde

* Der Vermögensschaden ist erst ein erheblicher Nachteil, wenn er 40 000 Euro **übersteigt**: genau 40 000 Euro genügen nicht
  (`vermoegen_40000_genau_nicht`).
* Die Straflosigkeit nach tätiger Reue verlangt für das Aufgeben und das ernstliche Bemühen Freiwilligkeit. Ob auch eine
  Verhinderung durch Mitteilung freiwillig sein muss, sagt der Satzbau nicht eindeutig: Eine unfreiwillige Verhinderung ist `offen`
  (`Reue.straflos`, Lesart).

## Nicht modelliert

* **Versuch und Beteiligung** (§§ 12, 15 StGB): nicht gerechnet.
* **Art. VI** (sinngemäße Geltung für Teilnehmer an Inspektionen und Instruktionen nach dem Wehrgesetz 1955): nicht gerechnet.
* @nicht-modelliert 10005361/p2/t1: Einleitungssatz der Begriffsbestimmungen
* @nicht-modelliert 10005361/p2/z1: Soldat (Angehöriger des Präsenzstandes). Alle Funktionen setzen voraus, dass der Täter Soldat ist (§ 1); nur `preisgabe`, `preisgabeFahrlaessig` (§ 28) fragen danach, und die §§ 10 Abs 3, 11 Abs 3 erfassen Taten davor
* @nicht-modelliert 10005361/p2/z2: Einsatz samt Bereitstellung und Anmarsch (Eingabe)
* @nicht-modelliert 10005361/p2/z3: Wache (Posten, Streife, Bedeckung, Wachbereitschaft; Eingabe `istWache` in `MilStG.Dienstpflichten`)
* @nicht-modelliert 10005361/p2/z5: Befehl (Eingabe; die Gründe des § 17 führt `MilStG.Strafrahmen.BefehlMangel`)
* @nicht-modelliert 10005361/p2/z7: wichtige Meldung (Eingabe in `MilStG.Dienstpflichten`)
* @nicht-modelliert 10005361/p2/z8: wichtiger Befehl (Eingabe in `MilStG.Dienstpflichten`)
-/

-- Modultabelle: § 2 Z 4 MilStG (erheblicher Nachteil) und die tätige Reue der §§ 16, 19, 21 Abs 2 | `vermoegen_40000_genau_nicht`

namespace AustrianLawLean.MilStG.Rahmen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder ofBool)

/-- Beginn der Fassungen aus 1971 (§§ 15, 17). -/
def geltungsbeginn1971 : Datum := ⟨1971, 1, 1⟩
/-- Beginn der Fassungen aus 1975 (§§ 13, 16, 18 bis 31, 33 bis 37). -/
def geltungsbeginn1975 : Datum := ⟨1975, 1, 1⟩
/-- Beginn der Fassungen aus 1998 (§§ 10, 11, 38). -/
def geltungsbeginn1998 : Datum := ⟨1998, 1, 1⟩
/-- Beginn der Fassungen aus 2002 (§§ 2, 32, Euro-Beträge). -/
def geltungsbeginn2002 : Datum := ⟨2002, 1, 1⟩

/-- Ergebnis einer Strafdrohung. Freiheitsstrafe in ganzen Monaten; die wahlweise Geldstrafe in Tagessätzen ist nicht modelliert. -/
inductive Rahmen where
  /-- Freiheitsstrafe bis zu so vielen Monaten. -/
  | bisZu (monate : Nat)
  /-- Freiheitsstrafe von `von` bis `bis` Monaten. -/
  | vonBis (von bis : Nat)
  /-- Die Bestimmung erfasst die Tat nicht, weil eine Tatsache fehlt. Andere Bestimmungen bleiben offen. -/
  | keinTatbestand
  /-- Die Bestimmung tritt hinter eine andere zurück (strengere Strafdrohung; bei § 23 die Strafdrohung des § 10). -/
  | verdraengt
  /-- Straflos nach tätiger Reue oder nach § 17. -/
  | straflos
  /-- Offen: Tat vor dem Beginn der Fassung, Täter unter 21 oder eine offene Wertung, von der das Ergebnis abhängt. -/
  | offen
  deriving DecidableEq, Repr

/-- Der Rahmen für Täter unter 21 aus dem Rahmen für Erwachsene (§ 1 MilStG, §§ 5 und 19 JGG). `alter` zur Tat, `urteil`
    der Tag des Urteils erster Instanz, `abs4Tat`: die Tat fällt unter § 19 Abs 4 JGG. Ab 21 unverändert; Ergebnisse ohne Frist
    (kein Tatbestand, verdrängt, straflos, offen) bleiben. `offen`, wenn das Alte nicht gerechnet ist (Tat vor 2016) oder die
    Halbierung keine ganzen Monate ergibt. -/
def jugendRahmen (alter : Nat) (tat urteil : Datum) (abs4Tat : Wertung) (r : Rahmen) : Rahmen :=
  let allgemein : Option AustrianLawLean.StGB.Bausteine.Strafrahmen := match r with
    | .bisZu b => some (.bis b)
    | .vonBis v b => some (.vonBis v b)
    | _ => none
  if 21 ≤ alter then r
  else match allgemein with
    | none => r
    | some s => match AustrianLawLean.JGG.Strafdrohung.drohung alter tat urteil abs4Tat s with
      | some (.drohung ⟨u, o⟩) =>
        if u = o then
          match u.freiheitsstrafeBis with
          | some (.monate b) => if u.vonMonaten = 0 then .bisZu b else .vonBis u.vonMonaten b
          | _ => .offen
        else .offen
      | some .nichtStrafbar => .straflos
      | none => .offen

example : jugendRahmen 25 ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ .nein (.vonBis 12 60) = .vonBis 12 60 := by decide
-- 19 Jahre: Mindestmaß entfällt, Höchstmaß bleibt.
example : jugendRahmen 19 ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ .nein (.vonBis 12 60) = .bisZu 60 := by decide
example : jugendRahmen 20 ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ .nein (.bisZu 12) = .bisZu 12 := by decide
-- § 19 Abs 4: bei Leib und Leben ab fünf Jahren bleibt der Erwachsenenrahmen.
example : jugendRahmen 19 ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ .ja (.vonBis 12 120) = .vonBis 12 120 := by decide
example : jugendRahmen 19 ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ .offen (.vonBis 12 120) = .offen := by decide
-- 17 Jahre: halbes Höchstmaß, kein Mindestmaß.
example : jugendRahmen 17 ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ .nein (.vonBis 12 60) = .bisZu 30 := by decide
example : jugendRahmen 17 ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ .nein (.bisZu 3) = .offen := by decide
example : jugendRahmen 17 ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ .nein .keinTatbestand = .keinTatbestand := by decide
example : jugendRahmen 13 ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ .nein (.bisZu 12) = .straflos := by decide
example : jugendRahmen 19 ⟨2015, 12, 31⟩ ⟨2016, 3, 1⟩ .nein (.bisZu 12) = .offen := by decide

example : jugendRahmen 20 ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ .nein (.vonBis 12 60) = .bisZu 60 := by decide
example : jugendRahmen 21 ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ .nein (.vonBis 12 60) = .vonBis 12 60 := by decide

-- Ab 21 bleibt der Rahmen auch für eine Tat vor 2016, für die das Jugendrecht nicht gerechnet ist.
example : jugendRahmen 21 ⟨2015, 12, 31⟩ ⟨2016, 3, 1⟩ .nein (.vonBis 12 60) = .vonBis 12 60 := by decide

/-- Wahl zwischen zwei Strafsätzen nach einer Wertung (etwa: Gefahr herbeigeführt). Ist die Wertung offen und unterscheiden sich die
    Sätze, ist das Ergebnis `offen`. -/
def stufe (w : Wertung) (hoch tief : Rahmen) : Rahmen :=
  match w with
  | .ja => hoch
  | .nein => tief
  | .offen => if hoch = tief then hoch else .offen

/-- Prüfreihenfolge aller Strafdrohungen: Tag vor dem Beginn der Fassung (`offen`); steht fest, dass ein Tatbestandsmerkmal fehlt, dann
    `keinTatbestand`; ist es offen, `offen`; tritt die Bestimmung zurück (`strengerAnderswo`, nur bei Bestimmungen mit
    Subsidiaritätsklausel, sonst `.nein`), `verdraengt`; Täter unter 21 (Jugendgerichtsgesetz) `offen`; sonst der Rahmen. -/
def entscheide (vorBeginn : Bool) (tatbestand : Wertung) (strengerAnderswo : Wertung) (unter21 : Bool) (r : Rahmen) : Rahmen :=
  if vorBeginn then .offen
  else match tatbestand with
    | .nein => .keinTatbestand
    | .offen => .offen
    | .ja => match strengerAnderswo with
      | .ja => .verdraengt
      | .offen => .offen
      | .nein => if unter21 then .offen else r

/-- Steht ein Merkmal fest nicht, erfasst die Bestimmung die Tat nicht, gleich was sonst offen ist. -/
theorem entscheide_fehlt (s : Wertung) (u : Bool) (r : Rahmen) : entscheide false .nein s u r = .keinTatbestand := rfl

example : entscheide false .nein .offen true (.bisZu 12) = .keinTatbestand := by decide
example : entscheide false .ja .ja false (.bisZu 12) = .verdraengt := by decide
example : entscheide false .ja .nein false (.bisZu 12) = .bisZu 12 := by decide
example : entscheide true .ja .nein false (.bisZu 12) = .offen := by decide

/-- Erheblicher Nachteil nach § 2 Z 4: Minderung der Einsatzbereitschaft, ein den Zweck eines Einsatzes gefährdender Mangel an Menschen
    oder Material oder ein Vermögensschaden, der 40 000 Euro übersteigt (`schadenCent` in Cent). Vor dem 1. Jänner 2002 ist der
    Betrag der Vorfassung nicht gelesen.

@key 10005361/p2/z4 -/
def erheblicherNachteil (tat : Datum) (bereitschaftGemindert mangelZweckGefaehrdend : Wertung) (schadenCent : Nat) : Wertung :=
  oder (oder bereitschaftGemindert mangelZweckGefaehrdend)
    (if Datum.lt tat geltungsbeginn2002 then .offen else ofBool (decide (4000000 < schadenCent)))

/-- Genau 40 000 Euro Schaden sind noch kein erheblicher Nachteil, ein Cent darüber schon. -/
theorem vermoegen_40000_genau_nicht :
    erheblicherNachteil ⟨2026, 3, 1⟩ .nein .nein 4000000 = .nein ∧
      erheblicherNachteil ⟨2026, 3, 1⟩ .nein .nein 4000001 = .ja := by decide

/-- Eine Minderung der Einsatzbereitschaft genügt ohne jeden Vermögensschaden. -/
example : erheblicherNachteil ⟨2026, 3, 1⟩ .ja .nein 0 = .ja := by decide
example : erheblicherNachteil ⟨2001, 3, 1⟩ .nein .nein 9000000 = .offen := by decide

/-- Tatsachen der tätigen Reue nach einer Verabredung (§§ 16, 19, 21 Abs 2). `aufgegeben`: freiwillig die Ausführung aufgegeben;
    `verhindert`: durch Mitteilung an einen Vorgesetzten oder auf andere Art verhindert, `verhinderungFreiwillig` dazu;
    `unterbliebenOhneZutun`: die Tat unterbleibt ohne Zutun des Täters; `ernstlichBemueht`: er bemüht sich in Unkenntnis dessen
    freiwillig und ernstlich, sie zu verhindern. -/
structure Reue where
  aufgegeben : Bool
  verhindert : Bool
  verhinderungFreiwillig : Bool
  unterbliebenOhneZutun : Bool
  ernstlichBemueht : Bool
  deriving DecidableEq, Repr

/-- Ist der Täter nach tätiger Reue straflos? `ja` bei freiwilligem Aufgeben, freiwilliger Verhinderung oder ernstlichem Bemühen in
    Unkenntnis, wenn die Tat ohnehin unterbleibt; `offen` bei einer Verhinderung ohne Freiwilligkeit (Lesart); sonst `nein`. -/
def Reue.straflos (r : Reue) : Wertung :=
  if r.aufgegeben || (r.verhindert && r.verhinderungFreiwillig) || (r.unterbliebenOhneZutun && r.ernstlichBemueht) then .ja
  else if r.verhindert then .offen
  else .nein

/-- Musterfall ohne jede Reue. -/
def beispielKeineReue : Reue := ⟨false, false, false, false, false⟩

/-- Bloßes Unterbleiben ohne Zutun des Täters genügt nicht; es braucht das ernstliche Bemühen. -/
theorem reue_ohne_bemuehen (r : Reue) (ha : r.aufgegeben = false) (hv : r.verhindert = false)
    (hb : r.ernstlichBemueht = false) : r.straflos = .nein := by
  simp [Reue.straflos, ha, hv, hb]

example : ({ beispielKeineReue with unterbliebenOhneZutun := true } : Reue).straflos = .nein := by decide
example : ({ beispielKeineReue with unterbliebenOhneZutun := true, ernstlichBemueht := true } : Reue).straflos = .ja := by decide
example : ({ beispielKeineReue with aufgegeben := true } : Reue).straflos = .ja := by decide
example : ({ beispielKeineReue with verhindert := true, verhinderungFreiwillig := true } : Reue).straflos = .ja := by decide
example : ({ beispielKeineReue with verhindert := true } : Reue).straflos = .offen := by decide

end AustrianLawLean.MilStG.Rahmen
