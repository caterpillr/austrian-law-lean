import AustrianLawLean.Grundlagen.Fristende

/-!
# Tirol: sicherheitstechnische Prüfung bestehender Aufzüge (§ 17 TAHG 2012, §§ 6 und 8 TAHV 2015)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Tiroler Landesrecht, Fassung vom 25. Dezember 2026, CC BY 4.0. § 17 des Gesetzes (`LTI40055118`, ab 7. Juli 2026;
Gesetzesnummer 20000528), frühere Fassung `LTI40034411`; § 6 (`LTI40037483`) und § 8 (`LTI40037485`) der Tiroler Aufzugs- und
Hebeanlagenverordnung 2015 (Gesetzesnummer 20000606), ab 1. August 2015.

Zitate (wörtlich):
* **§ 17 Abs 1 TAHG:** „Aufzüge zur Personenbeförderung mit einer Nenngeschwindigkeit von mehr als 0,15m/s, die nicht mit einer
  CE-Kennzeichnung versehen sind, sind vom Betreiber einer sicherheitstechnischen Prüfung durch eine Prüfstelle für Aufzüge zu
  unterziehen. Eine sicherheitstechnische Prüfung von solchen Aufzügen ist nicht erforderlich, wenn sie mit dem Hinweis als
  krisenrelevante Ware versehen sind.“
* **§ 6 Abs 2 TAHV:** „bis 1966 innerhalb eines Jahres ab Inkrafttreten dieser Verordnung“, „1967 bis 1983 innerhalb von zwei
  Jahren ab Inkrafttreten dieser Verordnung“, „1984 bis 1999 innerhalb von drei Jahren ab Inkrafttreten dieser Verordnung“.
* **§ 8 Z 3 TAHV:** „jedenfalls aber innerhalb von sechs Monaten nach Aushändigung des Prüfberichts, zu planen“.

## Annahmen und Lesarten

1. **Fristbeginn.** Die TAHV trat mit 1. August 2015 in Kraft; die Jahresfristen enden an dem Tag, der nach seiner Zahl dem
   Inkrafttretenstag entspricht (1. August 2016, 2017, 2018; Lesart nach § 902 Abs 2 ABGB). Ob das Ende an einem freien Tag
   weiterläuft, ist `offen`.
2. **Umbauzeile.** Ob die Zeile für umgebaute Aufzüge (drei Jahre) der Baujahrzeile vorgeht, sagt der Text nicht: zwischen
   beiden Terminen `offen`.
3. **Baujahr ab 2000** ohne CE-Kennzeichnung nennt die Tabelle nicht (`offen`).
4. **Krisenrelevante Ware.** Die Ausnahme steht erst im § 17 Abs 1 in der Fassung ab 7. Juli 2026; die Verordnung nennt sie
   nicht. Sie ist als Tatsache geführt und wirkt nur für Tage ab dem 7. Juli 2026.

**Anwendungsbereich** ist vorausgesetzt: Hebeanlage nach § 1 Abs 1 TAHG, keine Ausnahme des § 1 Abs 2 TAHG (unter anderem
keine Anlage in einer gewerblichen Betriebsanlage, lit a).

## Geltungsbeginn

§ 6 und § 8 TAHV gelten seit dem 1. August 2015. Die Pflicht stand bis 6. Juli 2026 nur in der Verordnung (§ 17 TAHG enthielt
nur die Verordnungsermächtigung); seit 7. Juli 2026 steht sie auch im Gesetz. Nach § 11 Abs 1 TAHV (`LTI40055237`) gelten vorgezogene Überprüfungen, die dem II. Abschnitt
entsprechen, mit Inkrafttreten der Verordnung als durchgeführt (`pruefungRechtzeitig`, Eingabe `entsprichtAbschnittII`).

Jede Entscheidungsfunktion kennt den Tag des beurteilten Vorgangs (`stichtag`, sonst ihre eigene Tagesangabe) und gibt vor dem
ersten Tag der gelesenen Fassung `offen` oder `none`.

## Rechtsprechung

LVwG Tirol 31. Jänner 2018, LVwG-2018/22/0068-4 (ECLI:AT:LVWGTI:2018:LVwG.2018.22.0068.4), Untersagung wegen Mängeln der
Risikostufe »hoch« aus einer sicherheitstechnischen Überprüfung (siehe `TirAufzHG/Betrieb.lean`).

## Nicht modelliert

* §§ 4, 5, 7, 9, 10 TAHV (Ziele, Prüfstellen, Prüfbereich, Abhilfemaßnahmen, Umbau), § 8 Z 1, 2, 4 und 5 (Schritte ohne eigene
  Frist), § 11 Abs 2 (weiteres Verfahren nach einer vorgezogenen Prüfung), § 18 TAHG.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 17 Tiroler Aufzugsgesetz, §§ 6, 8 Tiroler Aufzugsverordnung 2015 (Fristen nach Baujahr) | `baujahrTermin`, `planungRechtzeitig`

namespace AustrianLawLean.TirAufzHG.Sicherheitspruefung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-- Inkrafttreten der TAHV 2015. -/
def fassungAb : Datum := ⟨2015, 8, 1⟩

/-- Beginn der Fassung des § 17 TAHG mit der Ausnahme für krisenrelevante Waren. -/
def krisenwarenAb : Datum := ⟨2026, 7, 7⟩

/-- Die Merkmale des § 6 TAHV und des § 17 TAHG. -/
structure Aufzug where
  personenbefoerderung : Bool
  /-- Nenngeschwindigkeit in Zentimetern je Sekunde. -/
  geschwindigkeitCmS : Nat
  ceKennzeichen : Bool
  /-- Nach der ASV 1996 oder 2008 in Verkehr gebracht. -/
  nachAsv : Bool
  krisenrelevanteWare : Bool
  baujahr : Nat
  umgebautNachOenorm : Bool
  deriving DecidableEq, Repr

/-- § 6 Abs 1 TAHV und § 17 Abs 1 TAHG am Tag `stichtag`: Personenaufzug über 0,15 m/s ohne CE-Kennzeichnung; ab 7. Juli 2026 nicht
    bei Hinweis als krisenrelevante Ware. Die Verordnung nimmt auch nach der ASV in Verkehr gebrachte Aufzüge aus, das Gesetz
    (seit 7. Juli 2026) nennt nur die CE-Kennzeichnung: ein ASV-Aufzug ohne CE ist davor nicht erfasst, seither `offen`. Ein
    Aufzug mit CE-Kennzeichen, der nicht nach der ASV in Verkehr gebracht wurde, ist vor dem 7. Juli 2026 `offen`, weil § 6 Abs 1
    an das Inverkehrbringen anknüpft. -/
def pruefpflichtig (stichtag : Datum) (a : Aufzug) : Wertung :=
  if stichtag.lt fassungAb then .offen
  else (if !a.personenbefoerderung || decide (a.geschwindigkeitCmS ≤ 15)
      || (a.krisenrelevanteWare && !stichtag.lt krisenwarenAb) then .nein
  else if a.ceKennzeichen then (if !a.nachAsv && stichtag.lt krisenwarenAb then .offen else .nein)
  else if a.nachAsv then (if stichtag.lt krisenwarenAb then .nein else .offen)
  else .ja)

/-- § 6 Abs 2 TAHV, Baujahrzeile: letzter Tag der Frist ab 1. August 2015. -/
def baujahrTermin (baujahr : Nat) : Option Datum :=
  if baujahr ≤ 1966 then some ⟨2016, 8, 1⟩
  else if baujahr ≤ 1983 then some ⟨2017, 8, 1⟩
  else if baujahr ≤ 1999 then some ⟨2018, 8, 1⟩
  else none

/-- Umbauzeile: drei Jahre. -/
def umbauTermin : Datum := ⟨2018, 8, 1⟩

/-- War die Prüfung am Tag `tag` rechtzeitig? Ob der Aufzug erfasst ist, wird nach der Rechtslage beim Inkrafttreten der
    Verordnung beurteilt: alle Fristen der Tabelle endeten vor der Ausnahme für krisenrelevante Waren (Lesart). Vor dem
    1. August 2015 gilt eine Prüfung als durchgeführt, wenn sie dem II. Abschnitt entspricht (§ 11 Abs 1 TAHV), sonst `offen`.
    `offen` auch bei nicht erfassten Aufzügen und ohne Tabellenzeile. -/
def pruefungRechtzeitig (a : Aufzug) (tag : Datum) (entsprichtAbschnittII : Wertung) : Wertung :=
  if pruefpflichtig fassungAb a != .ja then .offen
  else if tag.lt fassungAb then (if entsprichtAbschnittII = .ja then .ja else .offen)
  else match baujahrTermin a.baujahr with
    | none =>
      if a.umgebautNachOenorm then rechtzeitigMitOderOhneVerschiebung umbauTermin tag else .offen
    | some t =>
      let w := rechtzeitigMitOderOhneVerschiebung t tag
      if a.umgebautNachOenorm then
        let u := rechtzeitigMitOderOhneVerschiebung umbauTermin tag
        if w = u then w else .offen
      else w

example : baujahrTermin 1966 = some ⟨2016, 8, 1⟩ := by decide
example : baujahrTermin 1967 = some ⟨2017, 8, 1⟩ := by decide
example : baujahrTermin 1983 = some ⟨2017, 8, 1⟩ := by decide
example : baujahrTermin 1984 = some ⟨2018, 8, 1⟩ := by decide
example : baujahrTermin 1999 = some ⟨2018, 8, 1⟩ := by decide
example : baujahrTermin 2000 = none := by decide

/-- Aufzug von 1960: am 1. August 2016 rechtzeitig, am 2. August nicht. -/
example : pruefungRechtzeitig ⟨true, 100, false, false, false, 1960, false⟩ ⟨2016, 8, 1⟩ .offen = .ja := by decide +kernel
example : pruefungRechtzeitig ⟨true, 100, false, false, false, 1960, false⟩ ⟨2016, 8, 2⟩ .offen = .nein := by decide +kernel
example : pruefungRechtzeitig ⟨true, 100, false, false, false, 1960, true⟩ ⟨2016, 8, 2⟩ .offen = .offen := by decide +kernel
example : pruefungRechtzeitig ⟨true, 100, false, false, false, 1960, true⟩ ⟨2018, 8, 2⟩ .offen = .nein := by decide +kernel
/-- Vorgezogene Prüfung vor dem Inkrafttreten (§ 11 Abs 1 TAHV). -/
example : pruefungRechtzeitig ⟨true, 100, false, false, false, 1960, false⟩ ⟨2014, 5, 1⟩ .ja = .ja := by decide +kernel
example : pruefungRechtzeitig ⟨true, 100, false, false, false, 1960, false⟩ ⟨2014, 5, 1⟩ .offen = .offen := by decide +kernel
/-- Die spätere Ausnahme für krisenrelevante Waren ändert an der 2016 abgelaufenen Frist nichts. -/
example : pruefungRechtzeitig ⟨true, 100, false, false, true, 1960, false⟩ ⟨2026, 8, 1⟩ .offen = .nein := by decide +kernel
/-- CE-Kennzeichen ohne Inverkehrbringen nach der ASV: vor dem 7. Juli 2026 offen. -/
example : pruefpflichtig ⟨2026, 7, 6⟩ ⟨true, 100, true, false, false, 1990, false⟩ = .offen := by decide
example : pruefpflichtig ⟨2026, 7, 7⟩ ⟨true, 100, true, false, false, 1990, false⟩ = .nein := by decide
/-- Die Grenze der Geschwindigkeit: genau 0,15 m/s ist nicht „mehr als“. -/
example : pruefpflichtig ⟨2027, 1, 1⟩ ⟨true, 15, false, false, false, 1990, false⟩ = .nein := by decide
example : pruefpflichtig ⟨2027, 1, 1⟩ ⟨true, 16, false, false, false, 1990, false⟩ = .ja := by decide
/-- Die Ausnahme für krisenrelevante Waren wirkt erst ab dem 7. Juli 2026. -/
example : pruefpflichtig ⟨2026, 7, 6⟩ ⟨true, 100, false, false, true, 1990, false⟩ = .ja := by decide
example : pruefpflichtig ⟨2026, 7, 7⟩ ⟨true, 100, false, false, true, 1990, false⟩ = .nein := by decide
example : pruefpflichtig ⟨2026, 7, 6⟩ ⟨true, 100, false, true, false, 1990, false⟩ = .nein := by decide
example : pruefpflichtig ⟨2026, 7, 7⟩ ⟨true, 100, false, true, false, 1990, false⟩ = .offen := by decide
example : pruefungRechtzeitig ⟨true, 100, false, false, false, 2005, false⟩ ⟨2020, 1, 1⟩ .offen = .offen := by decide +kernel

/-- § 8 Z 3 TAHV: die Abhilfemaßnahmen sind jedenfalls innerhalb von sechs Monaten nach Aushändigung des Prüfberichts zu
    planen (die kürzere Frist im Bericht ist eine weitere Eingabe `berichtsFrist`). -/
def planungRechtzeitig (aushaendigung geplant : Datum) (berichtsFrist : Option Datum) : Wertung :=
  if aushaendigung.lt fassungAb then .offen
  else
    let sechs := rechtzeitigMitOderOhneVerschiebung (aushaendigung.plusMonate 6) geplant
    match berichtsFrist with
    | none => sechs
    | some f => sechs.und (rechtzeitigMitOderOhneVerschiebung f geplant)

example : planungRechtzeitig ⟨2027, 1, 15⟩ ⟨2027, 7, 15⟩ none = .ja := by decide +kernel
example : planungRechtzeitig ⟨2027, 1, 15⟩ ⟨2027, 7, 16⟩ none = .nein := by decide +kernel
/-- Nennt der Bericht als Frist den 1. März 2027, ist eine Planung am 2. März zu spät, obwohl die sechs Monate noch laufen. -/
example : planungRechtzeitig ⟨2027, 1, 15⟩ ⟨2027, 3, 2⟩ (some ⟨2027, 3, 1⟩) = .nein := by decide +kernel
/-- Aber eine Frist im Bericht kann die sechs Monate nicht verlängern. -/
example : planungRechtzeitig ⟨2027, 1, 15⟩ ⟨2027, 7, 16⟩ (some ⟨2027, 12, 1⟩) = .nein := by decide +kernel
/-- Ende an einem Sonntag (14. März 2027): am Montag offen. -/
example : planungRechtzeitig ⟨2026, 9, 14⟩ ⟨2027, 3, 15⟩ none = .offen := by decide +kernel

/-- Sechs Monate sind „jedenfalls“ die Obergrenze: Was danach liegt, wird durch keine Berichtsfrist rechtzeitig. -/
theorem berichtsfrist_verlaengert_nicht (a g f : Datum) (h : planungRechtzeitig a g none = .nein) :
    planungRechtzeitig a g (some f) = .nein := by
  unfold planungRechtzeitig at h ⊢
  split at h
  · cases h
  · rename_i hn
    simp only [hn] at h ⊢
    simp only [Bool.false_eq_true, ↓reduceIte, h]
    cases rechtzeitigMitOderOhneVerschiebung f g <;> rfl

example : planungRechtzeitig ⟨2027, 1, 15⟩ ⟨2027, 8, 1⟩ (some ⟨2027, 12, 1⟩) = .nein :=
  berichtsfrist_verlaengert_nicht ⟨2027, 1, 15⟩ ⟨2027, 8, 1⟩ ⟨2027, 12, 1⟩ (by decide +kernel)

/-! ## Vor der gelesenen Fassung: kein Ergebnis -/

example : pruefpflichtig ⟨2015, 7, 31⟩ ⟨true, 100, false, false, false, 1990, false⟩ = .offen := by decide

end AustrianLawLean.TirAufzHG.Sicherheitspruefung
