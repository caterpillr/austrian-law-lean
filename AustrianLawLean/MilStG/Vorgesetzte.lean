import AustrianLawLean.MilStG.Rahmen

/-!
# Militärstrafgesetz 1970: Straftaten von Vorgesetzten und Ranghöheren (§§ 33 bis 37 MilStG)

Keine Rechtsauskunft. Siehe README.

Bund, Gesetzesnummer 10005361. Alle fünf Bestimmungen treten hinter strengere Strafdrohungen anderer Bestimmungen zurück
(`strengerAnderswo`). Wo das Gesetz keine Fahrlässigkeit genügen lässt (anders als § 33), ist Vorsatz nötig (§ 7 Abs 1 StGB): Bei §§ 34, 35 und 37 müssen die Eingaben die vorsätzliche Handlung
meinen; § 36 fragt ihn eigens ab.

Fassung: RIS, Bundesrecht, Militärstrafgesetz, Gesetzesnummer `10005361`: § 33 (`NOR12059547`), § 34 (`NOR12059548`), § 35
(`NOR12059549`), § 36 (`NOR12059550`), § 37 (`NOR12059551`). Abgerufen am 29. Dezember 2026.

## Geltungsbeginn

1. Jänner 1975. Eine Tat davor ist `offen`.

## Zitate

* **§ 33 Abs 1 MilStG (Ausschnitt):** „… die ihm obliegende Sorge für die Erhaltung und Schonung der ihm unterstellten Soldaten gröblich
  vernachlässigt und dadurch fahrlässig eine schwere Körperverletzung oder eine Körperverletzung mit Dauerfolgen eines Soldaten
  herbeiführt, ist mit Freiheitsstrafe bis zu einem Jahr, wer aber dadurch fahrlässig den Tod eines Soldaten herbeiführt, mit
  Freiheitsstrafe bis zu drei Jahren zu bestrafen.“
* **§ 35 MilStG:** „Wer 1. einen Untergebenen oder Rangniedereren in einer die Menschenwürde verletzenden Weise behandelt oder 2. aus
  Bosheit einem Untergebenen den Dienst erschwert und ihn dadurch in einen qualvollen Zustand versetzt, ist, wenn die Tat nicht nach
  anderen Bestimmungen mit strengerer Strafe bedroht ist, mit Freiheitsstrafe bis zu zwei Jahren zu bestrafen.“
* **§ 37 Abs 2 MilStG:** „Ebenso ist zu bestrafen, wer eine solche Eingabe eines Untergebenen oder Rangniedereren, die er weiterzuleiten
  oder selbst zu erledigen hätte, unterdrückt.“

## Rechtsprechung

* OGH RS0087274 (11Os121/75, 17. 3. 1976), ECLI:AT:OGH0002:1976:RS0087274: »Von einer gröblichen Pflichtvernachlässigung kann nur dann
  gesprochen werden, wenn die erforderliche Sorgfalt in ungewöhnlich großem Masse verletzt worden ist.« Die Eingabe `groeblich` folgt
  diesem Maßstab.
* OGH RS0087248 (12Os56/79, 20. 9. 1979), ECLI:AT:OGH0002:1979:RS0087248: »Verletzung der Menschenwürde ist unmenschliche und erniedrigende
  Behandlung im Sinne Art 3 MRK.« Physische Gewaltakte nur, wenn eine die Menschenwürde beeinträchtigende gröbliche Missachtung hinzutritt.
  Die Eingabe `menschenwuerdeVerletzt` folgt diesem Maßstab.

Abfragen (31. 12. 2026, nur Rechtssätze, „MilStG § n“, Justiz): § 33: 3; § 35: 1; §§ 34, 36, 37: 0.

## Befunde

* § 35 Z 2 (aus Bosheit den Dienst erschweren) schützt nur **Untergebene**, die Z 1 (Menschenwürde) auch Rangniederere
  (`bosheit_rangniederer`).
* § 36 erfasst nur Taten im Dienst oder mit Beziehung auf den Dienst, § 22 (gegen Vorgesetzte) auch Taten wegen der dienstlichen
  Stellung. Ein Angriff auf einen Untergebenen nur wegen dessen Stellung, ohne Dienstbezug, ist nicht nach § 36 strafbar.

## Nicht modelliert

* **Geldstrafe in Tagessätzen** (§ 37): nicht gerechnet.
* **StGB** (Körperverletzung, Nötigung) als strengere Bestimmung ist die Eingabe `strengerAnderswo`.
-/

-- Modultabelle: §§ 33 bis 37 MilStG (Obsorgepflicht, Missbrauch der Dienststellung, entwürdigende Behandlung, Angriff auf Untergebene, Eingaben) | `bosheit_rangniederer`, `obsorge_leichte_verletzung`

namespace AustrianLawLean.MilStG.Vorgesetzte

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder ofBool)
open AustrianLawLean.MilStG.Rahmen

/-- Schwerste fahrlässig herbeigeführte Folge für einen Soldaten im Sinne des § 33 Abs 1. -/
inductive Folge where
  | keine
  /-- Eine Körperverletzung, die weder schwer ist noch Dauerfolgen hat. -/
  | leichteVerletzung
  /-- Schwere Körperverletzung oder Körperverletzung mit Dauerfolgen. -/
  | schwereOderDauerfolgen
  | tod
  deriving DecidableEq, Repr

/-- § 33. `vorgesetzter`: als militärischer Vorgesetzter; `groeblich`: die Sorge für die unterstellten Soldaten wenigstens fahrlässig
    gröblich vernachlässigt (RS0087274); `folge`: dadurch fahrlässig herbeigeführt. Bis zu einem Jahr (schwere Verletzung oder
    Dauerfolgen), bis zu drei Jahren (Tod); Abs 2 subsidiär.

@key 10005361/p33/abs1
@key 10005361/p33/abs2 -/
def obsorge (tat : Datum) (vorgesetzter : Bool) (groeblich : Wertung) (folge : Folge) (strengerAnderswo : Wertung) (unter21 : Bool) :
    Rahmen :=
  entscheide (Datum.lt tat geltungsbeginn1975)
    (und (ofBool (vorgesetzter && (folge = .schwereOderDauerfolgen || folge = .tod))) groeblich) strengerAnderswo unter21
    (if folge = .tod then .bisZu 36 else .bisZu 12)

/-- Eine leichte Verletzung genügt nie. -/
theorem obsorge_leichte_verletzung (tat : Datum) (h : Datum.lt tat geltungsbeginn1975 = false) (v u : Bool) (g s : Wertung) :
    obsorge tat v g .leichteVerletzung s u = .keinTatbestand := by
  cases v <;> cases g <;> simp [obsorge, entscheide, und, ofBool, h]

example : obsorge ⟨2026, 3, 1⟩ true .ja .tod .nein false = .bisZu 36 := by decide
example : obsorge ⟨2026, 3, 1⟩ true .ja .schwereOderDauerfolgen .nein false = .bisZu 12 := by decide
example : obsorge ⟨2026, 3, 1⟩ true .nein .tod .nein false = .keinTatbestand := by decide
example : obsorge ⟨2026, 3, 1⟩ false .ja .tod .nein false = .keinTatbestand := by decide
example : obsorge ⟨2026, 3, 1⟩ true .ja .tod .ja false = .verdraengt := by decide
example : obsorge ⟨2026, 3, 1⟩ true .offen .tod .nein false = .offen := by decide

/-- Gegenüber wem gehandelt wird. -/
inductive Betroffen where
  | untergebener
  /-- Rangniederer, der nicht Untergebener ist. -/
  | rangniederer
  /-- Angehöriger (§ 72 StGB) eines Untergebenen oder Rangniedereren. -/
  | angehoeriger
  | anderer
  deriving DecidableEq, Repr

/-- § 34. `ohneDienstbezug`: Befehle, Forderungen oder Zumutungen, die in keiner Beziehung zum militärischen Dienst stehen;
    `groeblichMissbraucht` (Wertung). Gegenüber Untergebenen, Rangniedereren oder deren Angehörigen. Bis zu zwei Jahren, subsidiär.

@key 10005361/p34/t1 -/
def missbrauchStellung (tat : Datum) (wem : Betroffen) (ohneDienstbezug : Bool) (groeblichMissbraucht strengerAnderswo : Wertung)
    (unter21 : Bool) : Rahmen :=
  entscheide (Datum.lt tat geltungsbeginn1975)
    (und (ofBool (decide (wem ≠ .anderer) && ohneDienstbezug)) groeblichMissbraucht) strengerAnderswo unter21 (.bisZu 24)

example : missbrauchStellung ⟨2026, 3, 1⟩ .angehoeriger true .ja .nein false = .bisZu 24 := by decide
example : missbrauchStellung ⟨2026, 3, 1⟩ .untergebener false .ja .nein false = .keinTatbestand := by decide
example : missbrauchStellung ⟨2026, 3, 1⟩ .anderer true .ja .nein false = .keinTatbestand := by decide

/-- § 35. `menschenwuerdeVerletzt`: Behandlung in einer die Menschenwürde verletzenden Weise (Z 1, RS0087248); `bosheitQualvoll`: aus
    Bosheit den Dienst erschwert und dadurch in einen qualvollen Zustand versetzt (Z 2, nur Untergebene). Bis zu zwei Jahren,
    subsidiär.

@key 10005361/p35/t1
@key 10005361/p35/z1
@key 10005361/p35/z2 -/
def entwuerdigung (tat : Datum) (wem : Betroffen) (menschenwuerdeVerletzt bosheitQualvoll strengerAnderswo : Wertung) (unter21 : Bool) :
    Rahmen :=
  entscheide (Datum.lt tat geltungsbeginn1975)
    (oder (und (ofBool (decide (wem = .untergebener ∨ wem = .rangniederer))) menschenwuerdeVerletzt)
      (und (ofBool (decide (wem = .untergebener))) bosheitQualvoll)) strengerAnderswo unter21 (.bisZu 24)

/-- Bosheit mit qualvollem Zustand gegenüber einem bloß Rangniedereren ist nicht § 35 Z 2. -/
theorem bosheit_rangniederer (tat : Datum) (h : Datum.lt tat geltungsbeginn1975 = false) (s : Wertung) (u : Bool) :
    entwuerdigung tat .rangniederer .nein .ja s u = .keinTatbestand := by
  cases s <;> simp [entwuerdigung, entscheide, und, oder, ofBool, h]

example : entwuerdigung ⟨2026, 3, 1⟩ .untergebener .nein .ja .nein false = .bisZu 24 := by decide
example : entwuerdigung ⟨2026, 3, 1⟩ .rangniederer .ja .nein .nein false = .bisZu 24 := by decide
example : entwuerdigung ⟨2026, 3, 1⟩ .angehoeriger .ja .ja .nein false = .keinTatbestand := by decide
example : entwuerdigung ⟨2026, 3, 1⟩ .untergebener .offen .nein .nein false = .offen := by decide

/-- § 36. `vorsaetzlich` (§ 1 MilStG, § 7 Abs 1 StGB); `dienstbezug`: im Dienst oder mit Beziehung auf den Dienst. Handlungen wie bei § 22, gegen Untergebene oder Rangniederere.
    Bis zu einem Jahr, subsidiär.

@key 10005361/p36/t1
@key 10005361/p36/z1
@key 10005361/p36/z2
@key 10005361/p36/z3
@key 10005361/p36/s1 -/
def angriffUntergebener (tat : Datum) (wem : Betroffen) (vorsaetzlich dienstbezug verletzt misshandeltUndVerletzt taetlich : Bool)
    (strengerAnderswo : Wertung) (unter21 : Bool) : Rahmen :=
  entscheide (Datum.lt tat geltungsbeginn1975)
    (ofBool (decide (wem = .untergebener ∨ wem = .rangniederer) && vorsaetzlich && dienstbezug && (verletzt || misshandeltUndVerletzt || taetlich)))
    strengerAnderswo unter21 (.bisZu 12)

example : angriffUntergebener ⟨2026, 3, 1⟩ .untergebener true true false false true .nein false = .bisZu 12 := by decide
example : angriffUntergebener ⟨2026, 3, 1⟩ .untergebener true false true false false .nein false = .keinTatbestand := by decide
example : angriffUntergebener ⟨2026, 3, 1⟩ .anderer true true true false false .nein false = .keinTatbestand := by decide
example : angriffUntergebener ⟨2026, 3, 1⟩ .rangniederer true true true false false .ja false = .verdraengt := by decide
/-- Eine bloß fahrlässige Verletzung ist nicht § 36. -/
example : angriffUntergebener ⟨2026, 3, 1⟩ .untergebener false true true false false .nein false = .keinTatbestand := by decide

/-- § 37 Abs 1: durch Befehle, Zuwendung oder Versprechen von Vorteilen oder Drohungen eine Eingabe (Anzeige, Meldung, Beschwerde) zu
    unterlassen oder zurückzuziehen zu bewegen suchen; Abs 2: eine Eingabe, die er weiterzuleiten oder selbst zu erledigen hätte,
    unterdrücken. Gegenüber Untergebenen oder Rangniedereren. Bis zu sechs Monate, subsidiär.

@key 10005361/p37/abs1
@key 10005361/p37/abs2 -/
def eingabenUnterdrueckung (tat : Datum) (wem : Betroffen) (zuBewegenSuchtMitMitteln unterdruecktZustaendigeEingabe : Bool)
    (strengerAnderswo : Wertung) (unter21 : Bool) : Rahmen :=
  entscheide (Datum.lt tat geltungsbeginn1975)
    (ofBool (decide (wem = .untergebener ∨ wem = .rangniederer) && (zuBewegenSuchtMitMitteln || unterdruecktZustaendigeEingabe)))
    strengerAnderswo unter21 (.bisZu 6)

/-- Schon der Versuch, zum Unterlassen zu bewegen, genügt (Abs 1), auch gegenüber Rangniedereren. -/
theorem eingabe_versuch_genuegt (tat : Datum) (h : Datum.lt tat geltungsbeginn1975 = false) (b : Bool) :
    eingabenUnterdrueckung tat .rangniederer true b .nein false = .bisZu 6 := by
  cases b <;> simp [eingabenUnterdrueckung, entscheide, ofBool, h]

example : eingabenUnterdrueckung ⟨2026, 3, 1⟩ .untergebener false true .nein false = .bisZu 6 := by decide
example : eingabenUnterdrueckung ⟨2026, 3, 1⟩ .untergebener false false .nein false = .keinTatbestand := by decide
example : eingabenUnterdrueckung ⟨1974, 3, 1⟩ .untergebener true false .nein false = .offen := by decide

end AustrianLawLean.MilStG.Vorgesetzte
