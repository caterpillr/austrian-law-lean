import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Oö. Stellenbesetzungsgesetz 2000: Landes- und Gemeindeunternehmungen, Vertragsschablonen (§§ 1 bis 5)

Quelle: RIS, Landesrecht Oberösterreich, Oö. Stellenbesetzungsgesetz 2000, Gesetzesnummer `20000068`, Stand 1. Jänner 2027
(Abruf 31. Dezember 2026). Dokumentnummern: § 1 `LOO40000553`, § 2 `LOO40000554`, § 3 `LOO40000555`,
§ 4 `LOO40000556`, § 5 `LOO40000557` (alle seit 1. 7. 2000). Keine frühere Fassung ist im Bestand vorhanden.

Fassung: § 1 (`LOO40000553`), § 2 (`LOO40000554`), § 3 (`LOO40000555`), § 4 (`LOO40000556`), § 5 (`LOO40000557`). Gesetzesnummer `20000068`.

Die Beteiligungen (Bund, Land, Gemeinden, andere Bundesländer, andere Gebietskörperschaften) sind Eingaben in einer gemeinsamen
Einheit (etwa Cent Nennkapital); die Summen bildet der Aufrufer. „Öffentliche Unternehmung“ (§ 2 Z 1) ist die Tatsache der
Rechnungshofkontrolle (Eingabe).

@nicht-modelliert 20000068/p1@LOO40000553/abs3: Aufgaben der Gemeinde im eigenen Wirkungsbereich; Zuständigkeit, keine Rechenregel.
@nicht-modelliert 20000068/p3@LOO40000555/abs1: Inhalt der Vertragsschablonen für Landesunternehmungen (alle Elemente, Gesamtjahresbezug, Wertung).
@nicht-modelliert 20000068/p3@LOO40000555/abs2: Beschluss der Vertragsschablonen durch die Landesregierung; Organisation.
@nicht-modelliert 20000068/p3@LOO40000555/abs3: Beschluss durch den Stadtsenat oder den Gemeinderat; Organisation.
@nicht-modelliert 20000068/p4@LOO40000556/abs1: Verträge haben den Vertragsschablonen zu entsprechen; ein Vertragsvergleich ist nicht gerechnet.
@nicht-modelliert 20000068/p5@LOO40000557/abs2: Verlängerung bereits bestellter Leitungsorgane (Geltung für bestehende Verträge).
@nicht-modelliert 20000068/p2@LOO40000554/t1: Einleitung der Begriffsbestimmungen; keine Rechenregel.
@nicht-modelliert 20000068/p2@LOO40000554/z1: Begriff „öffentliche Unternehmung“; Eingabe (Rechnungshofkontrolle).
@nicht-modelliert 20000068/p2@LOO40000554/z4: Begriff „Vertragsschablonen“; Definition ohne Rechenregel.
@nicht-modelliert 20000068/p1@LOO40000553: Gegenstand des Gesetzes, Stufenbetrachtung und eigener Wirkungsbereich; keine Rechenregel.
@nicht-modelliert 20000068/p3@LOO40000555/t1: Einleitung ohne eigene Rechenregel.
@nicht-modelliert 20000068/p4@LOO40000556/t1: Einleitung ohne eigene Rechenregel.
@nicht-modelliert 20000068/p5@LOO40000557/t1: Einleitung ohne eigene Rechenregel.
@nicht-modelliert 20000068/p5@LOO40000557/abs1: Inkrafttreten; als Tag in `massgeblicheSchablone` und `andereRahmenZulaessig`.
@nicht-modelliert 20000068/p5@LOO40000557/abs3: Erlassung von Verordnungen vor Inkrafttreten.

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Das Gesetz gilt seit 1. 7. 2000 (§ 5 Abs 1), auch für Verlängerungen mit damals schon bestellten Leitungsorganen (§ 5 Abs 2). Die
Funktionen zu § 4 nehmen den Tag des Abschlusses oder der Verlängerung und antworten davor `offen`. Die Begriffe des § 2 sind ohne
Tag formuliert.

## Rechtsprechung

Die Suche nach dem Titel des Oö. Stellenbesetzungsgesetzes (Vwgh, Lvwg, Vfgh; RIS, Stand 31. 12. 2026) ergab keinen Rechtssatz. Eine Suche in den Entscheidungstexten der Justiz
am 1. 1. 2027 ergab keinen Treffer.

## Befunde

* Eine Gemeindeunternehmung ist nach § 2 Z 3 keine Landesunternehmung (`ooeGemeindeunternehmung` verlangt „nicht Landesunternehmung“);
  die beiden Begriffe schließen einander aus, soweit der Aufrufer die Eingabe zur Landesunternehmung richtig setzt.
* Halten mehrere Gemeinden den größten Anteil, entscheidet ihre Einigung, sonst der Sitz, sonst die Einwohnerzahl
  (`massgeblicheSchablone`). Haben zwei Gemeinden gleich viele Einwohner, ist es `offen`.
* Der Text knüpft bei Gleichstand an den Sitz im Gebiet ‚der Gemeinde‘ und an die ‚beteiligten‘ Gemeinden an. Liegt der Sitz in
  einer beteiligten Gemeinde mit kleinerem Anteil, oder ist eine solche die einwohnerstärkste, sind zwei Lesarten möglich: `offen`.
* Die andere Rahmenbedingung nach § 4 Abs 2 ist eine Befugnis („kann“), nur unter den genannten Voraussetzungen zulässig
  (`andereRahmenZulaessig`).

## Modell

Die Ordnung ‚größer als die Beteiligung des Landes, eines anderen Bundeslandes oder des Bundes‘ (§ 2 Z 3) wird als Vergleich mit jeder
einzelnen dieser Beteiligungen gelesen. Das ist dasselbe wie der Vergleich mit dem größten von ihnen.
-/

-- Modultabelle: §§ 2, 4, 5 Oö. Stellenbesetzungsgesetz 2000 | `beispiel_schablone_sitz_minderheit`

namespace AustrianLawLean.OoeStBesG.Vertraege

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Landesunternehmung (§ 2 Z 2): öffentliche Unternehmung, deren Bundesanteil kleiner ist als die Summe der Beteiligungen anderer
Gebietskörperschaften, und deren Landesanteil mindestens so groß ist wie die größte Einzelbeteiligung einer Gemeinde oder eines anderen
Bundeslandes (`groessteAndere`). Gleichstand mit dem Bund genügt nicht.
@key 20000068/p2@LOO40000554/z2 -/
def ooeLandesunternehmung (oeffentlich : Bool) (bund sumAndere land groessteAndere : Nat) : Bool :=
  oeffentlich && decide (bund < sumAndere) && decide (groessteAndere ≤ land)

/-- Gemeindeunternehmung (§ 2 Z 3): öffentliche Unternehmung, an der oberösterreichische Gemeinden zusammen einen größeren Anteil
halten als das Land, jedes andere Bundesland und der Bund, und die keine Landesunternehmung ist. `gemeinden` ist die Summe der
Gemeindeanteile. Der Vergleich gilt mit jeder einzelnen Beteiligung (siehe Modell).
@key 20000068/p2@LOO40000554/z3 -/
def ooeGemeindeunternehmung (oeffentlich landesunternehmung : Bool) (gemeinden land anderesLand bund : Nat) : Bool :=
  oeffentlich && !landesunternehmung && decide (land < gemeinden) && decide (anderesLand < gemeinden) && decide (bund < gemeinden)

/-- **Beispiel:** Bund 10, andere Gebietskörperschaften 40 (davon Land 30 und eine Gemeinde 10), Landesanteil 30:
Landesunternehmung. Ist der Landesanteil kleiner als eine andere Einzelbeteiligung, nicht. -/
theorem beispiel_landesunternehmung :
    ooeLandesunternehmung true 10 40 30 10 = true ∧ ooeLandesunternehmung true 10 40 30 35 = false := by
  decide

/-- **Beispiel:** Gemeinden halten 50, das Land 30, ein anderes Bundesland 20, der Bund 0: Gemeindeunternehmung, sofern keine
Landesunternehmung. Bei Gleichstand der Gemeinden mit dem Land ist sie es nicht. -/
theorem beispiel_gemeindeunternehmung :
    ooeGemeindeunternehmung true false 50 30 20 0 = true ∧ ooeGemeindeunternehmung true false 30 30 20 0 = false := by
  decide

/-- Eine Landesunternehmung ist keine Gemeindeunternehmung, auch wenn die Gemeinden mehr halten. -/
theorem beispiel_nicht_beides :
    ooeGemeindeunternehmung true true 50 30 20 0 = false := by
  decide

/-- Gemeinde-Anteil mit den Angaben, die die Auswahl nach § 4 Abs 3 braucht: Anteil, Sitz der Unternehmung im Gebiet dieser Gemeinde
und Einwohnerzahl (Tatsachen, Pflichtfelder). -/
structure Gemeinde where
  anteil : Nat
  sitz : Bool
  einwohner : Nat
  deriving DecidableEq, Repr

/-- Größter Anteil unter den beteiligten Gemeinden. -/
def hoechsterAnteil (alle : List Gemeinde) : Nat := alle.foldr (fun x m => Nat.max x.anteil m) 0

/-- Größte Einwohnerzahl in der Liste. -/
def hoechsteEinwohnerzahl (alle : List Gemeinde) : Nat := alle.foldr (fun x m => Nat.max x.einwohner m) 0

/-- Ist die Vertragsschablone der Gemeinde `g` anzuwenden (§ 4 Abs 3)? `alle` sind die beteiligten Gemeinden einschließlich `g`.
Maßgeblich ist die Gemeinde mit der größten Beteiligung. Halten mehrere dieses Ausmaß, entscheidet ihre Einigung (`vereinbart`:
`some true` für die Schablone von `g`, `some false` für eine andere, `none` ohne Einigung), sonst der Sitz, und liegt der Sitz außerhalb
aller beteiligten Gemeinden, die Einwohnerzahl. Wo nicht feststeht, ob nur die gleich hoch beteiligten Gemeinden gemeint sind, ist
das Ergebnis `offen`.
@key 20000068/p4@LOO40000556/abs3 -/
def massgeblicheSchablone (abschluss : Datum) (g : Gemeinde) (alle : List Gemeinde) (vereinbart : Option Bool) : Wertung :=
  let gleich := alle.filter (fun x => x.anteil == hoechsterAnteil alle)
  if !Datum.le ⟨2000, 7, 1⟩ abschluss then offen
  else if gleich.length ≤ 1 then (if g.anteil < hoechsterAnteil alle then nein else ja)
  else match vereinbart with
    | some true => if g.anteil < hoechsterAnteil alle then nein else ja
    | some false => nein
    | none =>
      if alle.any (fun x => x.sitz) then
        if gleich.any (fun x => x.sitz) then (if g.sitz && g.anteil == hoechsterAnteil alle then ja else nein)
        else if g.sitz || g.anteil == hoechsterAnteil alle then offen else nein
      else if g.einwohner < hoechsteEinwohnerzahl gleich then nein
      else if g.anteil == hoechsterAnteil alle && g.einwohner == hoechsteEinwohnerzahl alle &&
          (alle.filter (fun x => x.einwohner == g.einwohner)).length == 1 then ja
      else offen

/-- **Beispiel:** Eine Gemeinde hält 60, die andere 40: Schablone der größeren, auch wenn der Sitz bei der kleineren liegt. -/
theorem beispiel_schablone_hoechst :
    massgeblicheSchablone ⟨2026, 3, 2⟩ ⟨60, false, 1000⟩ [⟨60, false, 1000⟩, ⟨40, true, 9000⟩] none = ja ∧
      massgeblicheSchablone ⟨2026, 3, 2⟩ ⟨40, true, 9000⟩ [⟨60, false, 1000⟩, ⟨40, true, 9000⟩] none = nein := by
  decide

/-- **Beispiel:** Gleichstand von 50 und 50: ohne Einigung die Gemeinde mit dem Sitz, liegt er außerhalb, die einwohnerstärkere. Eine
Einigung geht beidem vor. Vor dem 1. 7. 2000 offen. -/
theorem beispiel_schablone_gleichstand :
    massgeblicheSchablone ⟨2026, 3, 2⟩ ⟨50, true, 1000⟩ [⟨50, true, 1000⟩, ⟨50, false, 9000⟩] none = ja ∧
      massgeblicheSchablone ⟨2026, 3, 2⟩ ⟨50, false, 9000⟩ [⟨50, true, 1000⟩, ⟨50, false, 9000⟩] none = nein ∧
      massgeblicheSchablone ⟨2026, 3, 2⟩ ⟨50, false, 9000⟩ [⟨50, false, 1000⟩, ⟨50, false, 9000⟩] none = ja ∧
      massgeblicheSchablone ⟨2026, 3, 2⟩ ⟨50, false, 9000⟩ [⟨50, true, 1000⟩, ⟨50, false, 9000⟩] (some true) = ja ∧
      massgeblicheSchablone ⟨2026, 3, 2⟩ ⟨50, true, 1000⟩ [⟨50, true, 1000⟩, ⟨50, false, 9000⟩] (some false) = nein ∧
      massgeblicheSchablone ⟨2000, 6, 30⟩ ⟨50, true, 1000⟩ [⟨50, true, 1000⟩, ⟨50, false, 9000⟩] none = offen := by
  decide

/-- **Beispiel:** Der Sitz liegt in einer Gemeinde mit 20 % neben zwei mit je 40 %: ob ihre Schablone gilt, ist offen. -/
theorem beispiel_schablone_sitz_minderheit :
    massgeblicheSchablone ⟨2026, 3, 2⟩ ⟨20, true, 500⟩ [⟨40, false, 1000⟩, ⟨40, false, 9000⟩, ⟨20, true, 500⟩] none = offen ∧
      massgeblicheSchablone ⟨2026, 3, 2⟩ ⟨40, false, 9000⟩ [⟨40, false, 1000⟩, ⟨40, false, 9000⟩, ⟨20, true, 500⟩] none = offen := by
  decide

/-- Andere Rahmenbedingungen (§ 4 Abs 2): Die Landesregierung kann anstelle der Vertragsschablonen andere Rahmenbedingungen festlegen,
wenn eine Landesunternehmung gleich hoch von einem anderen Bundesland beteiligt ist und ihren Sitz außerhalb Oberösterreichs hat.
Diese Rahmenbedingungen müssen den Grundsätzen des § 3 Abs 1 entsprechen (`grundsaetze`, Wertung). Fehlt eine der drei Voraussetzungen,
gibt es diese Befugnis nicht (`nein`).
@key 20000068/p4@LOO40000556/abs2 -/
def andereRahmenZulaessig (abschluss : Datum) (landesunternehmung gleichesAusmassAnderesLand sitzAusserhalb : Bool)
    (grundsaetze : Wertung) : Wertung :=
  if !Datum.le ⟨2000, 7, 1⟩ abschluss then offen
  else if landesunternehmung && gleichesAusmassAnderesLand && sitzAusserhalb then grundsaetze else nein

/-- **Beispiel:** Alle drei Voraussetzungen und die Grundsätze erfüllt: zulässig. Sitz in Oberösterreich: nicht zulässig. -/
theorem beispiel_andere_rahmen :
    andereRahmenZulaessig ⟨2026, 3, 2⟩ true true true ja = ja ∧
      andereRahmenZulaessig ⟨2026, 3, 2⟩ true true false ja = nein ∧
      andereRahmenZulaessig ⟨2000, 6, 30⟩ true true true ja = offen := by
  decide

end AustrianLawLean.OoeStBesG.Vertraege
