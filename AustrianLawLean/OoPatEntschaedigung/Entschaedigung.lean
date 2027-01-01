import AustrianLawLean.Grundlagen.Datum

/-!
# OÖ: Entschädigung der Mitglieder der Patientenvertretung (VO Gesetzesnummer 20000350)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 1. Jänner 2027 (Gesetzesnummer `20000350`): § 1 (`LOO40005665`), § 2, beide seit
2004-10-30 laut RIS-Index; keine ältere Fassung im Index. § 2 setzt die Verordnung LGBl. Nr. 14/2000 außer Kraft; sie ist nicht gelesen.
Vor dem 30. Oktober 2004 antworten die Funktionen `offen`.

**Was modelliert ist.** Die vier Entschädigungen des § 1 Z 1 bis 4 als Prozentsatz eines Bezugs (Gehalt einer Landesbeamtin oder eines
Landesbeamten der Gehaltsstufe 2 der Dienstklasse V): Sitzungsentschädigung (4 vH), Aufwandsentschädigung für die Berichterstattung
durch das ärztliche Mitglied (8 vH) oder das rechtskundige Mitglied (2 vH) je Fall, und Sitzungsentschädigung in der Ethikkommission
nach § 18 Oö. Krankenanstaltengesetz 1997 (4 vH).

**Einheiten.** Der Bezug ist eine Eingabe in Cent. Das Ergebnis ist in Hundertstel-Cent (1 Cent = 100 Hundertstel-Cent), damit jede
Prozentrechnung exakt ganzzahlig bleibt. Der Text ordnet keine Rundung an.

**Lesarten.**
* Der Text sagt nur „Gehaltes“; ob Zulagen oder Sonderzahlungen dazugehören, sagt er nicht. Das Modell übernimmt die Eingabe als
  das Gehalt, das die Verordnung meint (Lesart; die Gehaltstabelle der Landesbediensteten ist nicht Teil dieses Textes und wird nicht
  nachgeschlagen).
* „Mitgliedern und Ersatzmitgliedern“ gelten gleich. Das Modell unterscheidet sie nicht.

**Was nicht modelliert ist.** Die Gehaltstabelle selbst (eine Eingabe, keine Rechnung mit Gehaltsstufen); die Zuordnung zu den
Mitgliedern nach § 13 Abs 1 Z 2 und 3 und die Ethikkommission nach § 18 Oö. KAG 1997 (Tatsachen, als Eingabe `teilgenommen`
zusammengefasst); die Frage, ob eine Person für eine Sitzung zwei Posten zugleich erhält (der Text sagt es nicht, das Modell rechnet
jeden Posten einzeln); die Stimmberechtigung ist eine Tatsache (`teilgenommen` = stimmberechtigt teilgenommen bzw. betraut).


## Rechtsprechung

Im RIS ist zu diesem Titel kein Rechtssatz eingetragen (Stand 31. Dezember 2026).

## Geltungsbeginn

Die Funktionen antworten ab dem 30. Oktober 2004 (`fassungStichtag`).

## Befunde

* Keine Befunde über den Wortlaut hinaus.

## Nicht modelliert

* § 1 Z 1 bis 4: die Tatbestände „stimmberechtigt teilgenommen“ und ‚mit der Berichterstattung betraut‘ sind Eingaben.
* § 2: Inkrafttreten mit Ablauf des Tages der Kundmachung und Außerkrafttreten der Verordnung LGBl. Nr. 14/2000.
-/

-- Modultabelle: VO OÖ Entschädigung Patientenvertretung § 1 (vier Posten, Prozentsätze des Bezugs) | `beispiel_sitzung`, `beispiel_bericht_arzt`

namespace AustrianLawLean.OoPatEntschaedigung.Entschaedigung

open AustrianLawLean.Grundlagen

/-- Die vier Posten des § 1 Z 1 bis 4. -/
inductive Posten where
  | sitzung
  | berichtArzt
  | berichtJurist
  | ethik
  deriving DecidableEq, Repr

/-- Prozentsatz des Bezugs je Posten (§ 1 Z 1 bis 4): 4, 8, 2 und 4 vH. -/
def prozent : Posten → Nat
  | .sitzung => 4
  | .berichtArzt => 8
  | .berichtJurist => 2
  | .ethik => 4

/-- Die Fassung gilt ab dem 30. Oktober 2004 (laut RIS-Index). -/
def fassungStichtag : Datum := ⟨2004, 10, 30⟩

/-- Ergebnis: `betrag` in Hundertstel-Cent, `keinAnspruch` (nicht stimmberechtigt teilgenommen bzw. nicht betraut), `offen` (Fassung vor
dem Stichtag oder der Bezug fehlt). -/
inductive Ergebnis where
  | betrag (hundertstelCent : Nat)
  | keinAnspruch
  | offen
  deriving DecidableEq, Repr

/-- Die Entschädigung für einen Posten. `teilgenommen`: stimmberechtigt teilgenommen (Sitzung, Ethikkommission) bzw. mit der
Berichterstattung betraut (Berichterstattung); Tatsache. `bezug`: Bezug der Gehaltsstufe 2 der Dienstklasse V in Cent, `none` =
nicht bekannt. Stelle: § 1 Z 1 bis 4.
@key 20000350/p1/t1
@key 20000350/p1/z1
@key 20000350/p1/z2
@key 20000350/p1/z3
@key 20000350/p1/z4 -/
def entschaedigung (stichtag : Datum) (posten : Posten) (teilgenommen : Bool) (bezug : Option Nat) : Ergebnis :=
  if Datum.lt stichtag fassungStichtag then .offen
  else if !teilgenommen then .keinAnspruch
  else match bezug with
    | some b => .betrag (b * prozent posten)
    | none => .offen

/-- Ohne Teilnahme (oder Betrauung) gibt es für keinen Posten etwas, sobald die Fassung gilt. -/
theorem ohne_teilnahme_kein_anspruch (stichtag : Datum) (posten : Posten) (bezug : Option Nat)
    (h : Datum.lt stichtag fassungStichtag = false) : entschaedigung stichtag posten false bezug = .keinAnspruch := by
  simp [entschaedigung, h]

/-- Vor dem Stichtag gibt die Funktion nie einen Betrag aus (die Vorfassung ist nicht gelesen). -/
theorem vor_stichtag_offen_entschaedigung (stichtag : Datum) (posten : Posten) (teilgenommen : Bool) (bezug : Option Nat)
    (h : Datum.lt stichtag fassungStichtag = true) : entschaedigung stichtag posten teilgenommen bezug = .offen := by
  simp [entschaedigung, h]

/-- Beispiel (Beispielbezug 3 000 Euro, kein Wert der Landesbeamtengehälter): Sitzungsentschädigung 4 vH = 120 Euro =
1 200 000 Hundertstel-Cent. -/
theorem beispiel_sitzung :
    entschaedigung ⟨2027, 1, 1⟩ .sitzung true (some 300000) = .betrag 1200000 := by decide

/-- Beispiel (derselbe Bezug): ärztliche Berichterstattung 8 vH = 240 Euro, je Fall. -/
theorem beispiel_bericht_arzt :
    entschaedigung ⟨2027, 1, 1⟩ .berichtArzt true (some 300000) = .betrag 2400000 := by decide

/-- Beispiel: Berichterstattung durch das rechtskundige Mitglied, aber nicht betraut: kein Anspruch. -/
theorem beispiel_nicht_betraut :
    entschaedigung ⟨2027, 1, 1⟩ .berichtJurist false (some 300000) = .keinAnspruch := by decide

/-- Beispiel: Der Bezug ist nicht bekannt: `offen`, nicht „null“. -/
theorem beispiel_bezug_fehlt :
    entschaedigung ⟨2027, 1, 1⟩ .ethik true none = .offen := by decide

/-- Beispiel (derselbe Bezug): rechtskundige Berichterstattung 2 vH, Ethikkommission 4 vH. -/
theorem beispiel_bericht_jurist_und_ethik :
    entschaedigung ⟨2027, 1, 1⟩ .berichtJurist true (some 300000) = .betrag 600000 ∧
    entschaedigung ⟨2027, 1, 1⟩ .ethik true (some 300000) = .betrag 1200000 := by decide

end AustrianLawLean.OoPatEntschaedigung.Entschaedigung
