import AustrianLawLean.Grundlagen.Fristende

/-!
# Oberösterreich: sicherheitstechnische Prüfung bestehender Personenaufzüge (§ 6a Oö. Aufzugsverordnung 2010)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Oberösterreichisches Landesrecht, Fassung vom 25. Dezember 2026, „Oö. Aufzugsverordnung 2010“ (Gesetzesnummer
20000603), § 6a (`LOO40026206`, ab 1. August 2025, LGBl. Nr. 62/2025), CC BY 4.0. Die Fassungen vom 1. Jänner 2011, 2018 und 2024
führen keinen § 6a.

Zitate (wörtlich):
* **§ 6a Abs 1:** „Personenaufzüge, die nicht nach den Bestimmungen der Aufzüge-Sicherheitsverordnung 1996, der
  Aufzüge-Sicherheitsverordnung 2008 oder der Aufzüge-Sicherheitsverordnung 2015 in Verkehr gebracht wurden“, sind einer
  sicherheitstechnischen Prüfung zu unterziehen.
* **§ 6a Abs 4:** „bis 1976 innerhalb eines Jahres ab Inkrafttreten dieser Verordnung 1977 bis 1995 innerhalb von zwei Jahren ab
  Inkrafttreten dieser Verordnung 1996 bis 1999 innerhalb von drei Jahren ab Inkrafttreten dieser Verordnung“; für nach bestimmten
  Positionen der ÖNORMEN B 2454 geänderte Aufzüge „innerhalb von drei Jahren ab Inkrafttreten dieser Verordnung“.

## Annahmen und Lesarten

1. **‚Ab Inkrafttreten dieser Verordnung‘.** Nach dem Wortlaut wäre das die Verordnung 2010 (in Kraft seit 27. März 2010), deren
   Fristen dann 2011 bis 2013 abgelaufen wären, bevor § 6a im Text stand; näher liegt der 1. August 2025, an dem § 6a in Kraft
   trat. Das Modell entscheidet nicht: Es antwortet nur, wo beide Lesarten dasselbe ergeben, und sonst `offen`
   (`sicherheitspruefung_lesarten_weichen_ab`). Für die spätere Lesart spricht die Kundmachung Oö. LGBl. Nr. 62/2025 (gelesen am 25. Dezember 2026):
   Nach ihrem Art. I Z 1 wird § 6a erst eingefügt, und Art. II Abs 1 lautet ‚Diese Verordnung tritt mit 1. August 2025 in Kraft.‘
   Eine eigene Regel zum Beginn der Fristen enthält sie nicht.
2. **Umbauzeile.** Ob die Zeile für geänderte Aufzüge (drei Jahre) der Baujahrzeile vorgeht oder neben ihr gilt (dann bindet bei
   ‚spätestens‘ die frühere), sagt der Text nicht: `rechtzeitig` antwortet nur, wo beide Zeilen übereinstimmen. `fristJahre` gibt
   für geänderte Aufzüge die Umbauzeile.
3. **Baujahr ab 2000** ohne Änderung: Die Tabelle nennt keine Frist (`offen`).
4. **Ende an einem freien Tag:** offen (`Grundlagen.Fristende`).

5. **Anwendungsbereich.** Die Anlage fällt unter § 1 des Oö. Aufzugsgesetzes 1998 (nicht in Betriebsstätten nach Gewerbe-,
   Verkehrs-Arbeitsinspektions- oder Bergrecht, kein langsamer Treppenschrägaufzug im Kleinhaus); das ist vorausgesetzt.

## Geltungsbeginn

§ 6a gilt ab 1. August 2025; für Prüfungstage davor ist das Ergebnis `offen`.

## Rechtsprechung

Abfrage im RIS (Vwgh und Lvwg, Entscheidungstexte, Suchworte zu Aufzug, Sicherheitsprüfung und Frist): keine Entscheidung zu § 6a.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 6a Abs 4 knüpft an das ‚Inkrafttreten dieser Verordnung‘, obwohl der Paragraph 2025 eingefügt wurde (Lesart 1).

## Befunde

* Zum Beispiel ist für einen ungeänderten Aufzug mit Baujahr 1976 eine Prüfung am 4. August 2026 nach jeder Lesart verspätet
  (`nach_der_spaeteren_frist_zu_spaet`).

## Nicht modelliert

* § 6a Abs 2 (Durchführung nach der Hebeanlagen-Betriebsverordnung 2009, ÖNORM B 2454-1:2025), Abs 3 (Sicherheitsbauteile),
  Abs 5 (Fristen der Nachrüstung nach Anhang A der ÖNORM, nicht im RIS).
* Die Verwaltungsstrafe bei Unterlassen (§ 15 Abs 1 Z 2 bzw. 6 des Gesetzes, wenn eine Anordnung oder Auflage vorliegt).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 6a Oö. Aufzugsverordnung 2010 (Fristen der sicherheitstechnischen Prüfung) | `fristJahre_monoton`, `nach_der_spaeteren_frist_zu_spaet`, `sicherheitspruefung_lesarten_weichen_ab`

namespace AustrianLawLean.OoeAufzG.Sicherheitspruefung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-- § 6a Abs 1: betroffen sind Personenaufzüge, die nicht nach der ASV 1996, 2008 oder 2015 in Verkehr gebracht wurden.
    Personenaufzug ist nach § 1 Z 1 der Verordnung ein Aufzug zur Personenbeförderung (Gesetz § 2 Z 1 lit a bis c oder Z 1b) mit einer
    Fahrgeschwindigkeit von **mehr als** 0,15 m/s (`geschwindigkeitCmS` in Zentimetern je Sekunde). -/
def erfasst (personenbefoerderung : Bool) (geschwindigkeitCmS : Nat) (nachAsv1996 nachAsv2008 nachAsv2015 : Bool) : Bool :=
  personenbefoerderung && decide (15 < geschwindigkeitCmS) && !(nachAsv1996 || nachAsv2008 || nachAsv2015)

/-- § 6a Abs 4: Frist in Jahren nach Baujahr und Änderung. `none`: die Tabelle nennt keine (Baujahr ab 2000, nicht geändert). -/
def fristJahre (baujahr : Nat) (geaendert : Bool) : Option Nat :=
  if geaendert then some 3
  else if baujahr ≤ 1976 then some 1
  else if baujahr ≤ 1995 then some 2
  else if baujahr ≤ 1999 then some 3
  else none

/-- Die beiden Lesarten des Beginns (Lesart 1). -/
def beginnAlt : Datum := ⟨2010, 3, 27⟩
def beginnNeu : Datum := ⟨2025, 8, 1⟩

/-- Ist eine Prüfung am Tag `tag` nach dem Beginn `beginn` rechtzeitig? -/
def rechtzeitigAb (beginn : Datum) (jahre : Nat) (tag : Datum) : Wertung :=
  rechtzeitigMitOderOhneVerschiebung (beginn.plusMonate (12 * jahre)) tag

/-- Ergebnis einer Zeile (Jahre) über beide Lesarten des Beginns. -/
def rechtzeitigZeile (jahre : Nat) (tag : Datum) : Wertung :=
  if rechtzeitigAb beginnAlt jahre tag = rechtzeitigAb beginnNeu jahre tag then rechtzeitigAb beginnNeu jahre tag else .offen

/-- Ergebnis über alle Lesarten (Beginn und Umbauzeile): `ja` oder `nein` nur, wo sie übereinstimmen. `stichtag`: Tag der Prüfung; `offen` vor dem 1. August 2025 (kein § 6a) und
    ohne Frist der Tabelle. -/
def rechtzeitig (baujahr : Nat) (geaendert : Bool) (stichtag : Datum) : Wertung :=
  if stichtag.lt beginnNeu then .offen
  else match fristJahre baujahr geaendert with
    | none => .offen
    | some j =>
      let w := rechtzeitigZeile j stichtag
      match fristJahre baujahr false with
      | some b => if rechtzeitigZeile b stichtag = w then w else .offen
      | none => w

/-! ## Sätze -/

/-- Unter den ungeänderten Aufzügen mit Frist hat ein späteres Baujahr nie eine kürzere. -/
theorem fristJahre_monoton (a b m n : Nat) (h : a ≤ b) (ha : fristJahre a false = some m) (hb : fristJahre b false = some n) :
    m ≤ n := by
  unfold fristJahre at ha hb
  simp only [Bool.false_eq_true, ite_false] at ha hb
  repeat' split at ha
  all_goals repeat' split at hb
  all_goals first | (cases ha; done) | (cases hb; done) | (injection ha; injection hb; omega)

/-- Beide Lesarten führen zu zwei verschiedenen Antworten: am 1. Juni 2026 ist ein Aufzug mit Baujahr 1970 nach der neuen
    Lesart noch rechtzeitig, nach der alten nicht. -/
theorem sicherheitspruefung_lesarten_weichen_ab :
    rechtzeitigAb beginnNeu 1 ⟨2026, 6, 1⟩ = .ja ∧ rechtzeitigAb beginnAlt 1 ⟨2026, 6, 1⟩ = .nein ∧
      rechtzeitig 1970 false ⟨2026, 6, 1⟩ = .offen := by decide +kernel

/-- Liefert die neue Lesart „nein“ und die alte auch, so sagt das Modell „nein“: an Beispielen nach den Fristen 2026, 2027 und 2028. -/
theorem nach_der_spaeteren_frist_zu_spaet :
    rechtzeitig 1976 false ⟨2026, 8, 4⟩ = .nein ∧ rechtzeitig 1995 false ⟨2027, 8, 3⟩ = .nein ∧
      rechtzeitig 1999 false ⟨2028, 8, 2⟩ = .nein := by decide +kernel

/-! ## Beispiele: Nicht-Leerheit und Grenzen -/

example : erfasst true 100 false false false = true := by decide
example : erfasst true 16 false false false = true := by decide
example : erfasst true 15 false false false = false := by decide
example : erfasst true 100 true false false = false := by decide
example : erfasst true 100 false true false = false := by decide
example : erfasst true 100 false false true = false := by decide
example : erfasst false 100 false false false = false := by decide

example : fristJahre 1976 false = some 1 := by decide
example : fristJahre 1977 false = some 2 := by decide
example : fristJahre 1995 false = some 2 := by decide
example : fristJahre 1996 false = some 3 := by decide
example : fristJahre 1999 false = some 3 := by decide
example : fristJahre 2000 false = none := by decide
example : fristJahre 1950 true = some 3 := by decide
example := fristJahre_monoton 1976 1977 1 2 (by decide) (by decide) (by decide)

/- 1. August 2026 ist ein Samstag: nach der neuen Lesart ist der Montag, 3. August, offen. -/
example : rechtzeitigAb beginnNeu 1 ⟨2026, 8, 1⟩ = .ja := by decide +kernel
example : rechtzeitigAb beginnNeu 1 ⟨2026, 8, 3⟩ = .offen := by decide +kernel
example : rechtzeitig 1970 false ⟨2026, 8, 3⟩ = .offen := by decide +kernel
example : rechtzeitig 1970 false ⟨2026, 8, 4⟩ = .nein := by decide +kernel
example : rechtzeitig 1970 false ⟨2025, 7, 31⟩ = .offen := by decide +kernel
/- Vor dem Ende der neuen Frist widersprechen sich die Lesarten. -/
example : rechtzeitig 1980 false ⟨2026, 12, 25⟩ = .offen := by decide +kernel
example : rechtzeitig 1980 false ⟨2027, 8, 2⟩ = .offen := by decide +kernel
example : rechtzeitig 1980 false ⟨2027, 8, 3⟩ = .nein := by decide +kernel
example : rechtzeitig 2001 false ⟨2027, 8, 3⟩ = .offen := by decide +kernel
example : rechtzeitig 1970 true ⟨2027, 8, 3⟩ = .offen := by decide +kernel
example : rechtzeitig 1998 true ⟨2028, 8, 2⟩ = .nein := by decide +kernel
example : rechtzeitig 2001 true ⟨2028, 8, 2⟩ = .nein := by decide +kernel
example : rechtzeitig 1970 true ⟨2028, 8, 2⟩ = .nein := by decide +kernel

end AustrianLawLean.OoeAufzG.Sicherheitspruefung
