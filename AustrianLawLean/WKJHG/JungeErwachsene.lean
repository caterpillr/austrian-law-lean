import AustrianLawLean.Grundlagen.Wertung

/-!
# Wiener Kinder- und Jugendhilfegesetz 2013: Hilfen für junge Erwachsene (§ 33) und Rückwirkung des Kostenersatzes (§ 36 Abs 1)

Fassung: RIS, geltende Fassung am 14. Dezember 2026 (LGBl. Nr. 51/2013, zuletzt geändert durch LGBl. Nr. 32/2026).
§ 33: LWI40004875 (ab 1. 1. 2014, im Abruf unverändert), § 36: LWI40004878 (ab 1. 1. 2014). Gesetzesnummer 20000259.
Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

§ 33 WKJHG 2013 (Wortlaut): „Hilfen für junge Erwachsene § 33. (1) Jungen Erwachsenen können ambulante Hilfen und
Hilfen durch Betreuung bei bis zum dritten Grad Verwandten oder Verschwägerten, bei Pflegepersonen oder in
sozialpädagogischen Einrichtungen gewährt werden, wenn zum Zeitpunkt der Vollendung des 18. Lebensjahres bereits
Erziehungshilfen gewährt wurden und dies zur Erreichung der im Hilfeplan definierten Ziele dringend notwendig ist.
(2) Die Hilfe kann nur mit Zustimmung der jungen Erwachsenen und nur solange gewährt werden, als dies auf Grund der
individuellen Lebenssituation notwendig ist. Die Hilfen enden jedenfalls mit der Vollendung des 21. Lebensjahres.“

§ 36 Abs 1 Satz 1 und 2 WKJHG 2013 (Auszug): „Die Kosten der Vollen Erziehung und die Betreuung von jungen Erwachsenen
gemäß § 33 sind, soweit dadurch der Unterhalt tatsächlich geleistet wurde, von den Eltern des Kindes im Rahmen der
gesetzlichen Unterhaltspflicht zu ersetzen, soweit sie nach ihren Lebensverhältnissen dazu im Stande sind. Die
Geltendmachung von Kostenersatz kann für drei Jahre rückwirkend erfolgen. […]“

## Lesarten

* **Junger Erwachsener.** Das Gesetz definiert den Begriff nicht; im Inhaltsverzeichnis gibt es keinen allgemeinen Begriffsparagraphen (§ 38 betrifft nur Pflegekinder).
  Das Modell liest ihn als Spanne vom 18. Geburtstag bis vor dem 21. Geburtstag: die Untergrenze folgt aus dem
  Stichtag des § 33 Abs 1, die Obergrenze aus § 33 Abs 2 Satz 2. **Lesart.**
* **Rückwirkung des Kostenersatzes.** Der Wortlaut „für drei Jahre rückwirkend“ wird als höchstens drei Jahre zurück gelesen.
  **Lesart**, weil der Wortlaut auch genau drei Jahre zuließe.
* **Feststehend vor offen.** Alter außerhalb der Spanne, fehlende Erziehungshilfe bei Vollendung des 18. Lebensjahres und
  fehlende Zustimmung sind Tatsachen. Stehen sie fest, ist die Antwort „nein“, auch wenn die beiden Wertungen („dringend
  notwendig“, „solange notwendig“) offen sind.
* **Wertungen.** „Dringend notwendig“ (Abs 1) und „solange … notwendig“ (Abs 2) sind Wertungen des Trägers. Das Modell
  entscheidet sie nicht, sondern nimmt sie als Parameter (`Grundlagen.Wertung.Wertung`).

## Rechtsprechung

Abgefragt: `ris.py judikatur "Hilfen für junge Erwachsene Kinder- und Jugendhilfe" --gericht Vwgh --text` (0 Treffer) und
`ris.py judikatur "Kinder- und Jugendhilfegesetz § 33" --gericht Lvwg --text` (0 Treffer). Keine Rechtsprechung zu § 33
im Modell.

## Befunde

* **Feststehend schlägt offen** (`keine_hilfe_ab_21`): Wer 21 ist oder war, kann nach § 33 keine Hilfe mehr erhalten,
  egal wie die beiden Wertungen ausfallen (`keine_hilfe_ab_21`). Das ist keine Auslegungsfrage, sondern der Satz „Die Hilfen
  enden jedenfalls mit der Vollendung des 21. Lebensjahres“.
* **Grenzen beidseitig**: Die letzte Hilfe ist bei 20 vollendeten Lebensjahren möglich, bei 21 nicht mehr (`grenze_21`); 17 ist ausgeschlossen,
  18 nicht (`grenze_18`).
* **Keine Hilfe ohne Zustimmung und ohne frühere Erziehungshilfe** (`ohne_zustimmung_nein`, `ohne_erziehungshilfe_nein`).
* **Kostenersatz nur bis drei Jahre zurück** (`rueckwirkend_grenze`), unter der Lesart oben.

## Nicht modelliert

* Die Wahl der Hilfeart (ambulant, Betreuung bei Verwandten oder Verschwägerten, Pflegepersonen, Einrichtungen) und die
  Frage, ob der Verwandtschaftsgrad erfüllt ist: als Tatsache nicht geführt.
* Die Lebensverhältnisse der Eltern (§ 36 Abs 1 „im Stande sind“, eine Wertung): nicht modelliert, Höhe des Kostenersatzes
  nicht berechnet.
* § 34 (Durchführung) ist nicht gelesen. § 35 regelt nur die vorläufige Kostentragung durch das Land Wien.
* Die Hilfen für Kinder und Jugendliche (§§ 29 bis 32) und die Zuständigkeit (§ 4) sind nicht Gegenstand dieses Moduls.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.WKJHG.JungeErwachsene

open AustrianLawLean.Grundlagen

/-- Tatsachen (Pflichtfelder, ohne Voreinstellung) und Wertungen für eine Hilfe nach § 33 WKJHG 2013. -/
structure Lage where
  /-- Vollendete Lebensjahre (ganze Jahre). -/
  alter : Nat
  /-- § 33 Abs 1: Erziehungshilfen waren bei Vollendung des 18. Lebensjahres bereits gewährt (Tatsache). -/
  erziehungshilfeBei18 : Bool
  /-- § 33 Abs 2: Zustimmung der jungen Erwachsenen (Tatsache). -/
  zustimmung : Bool
  /-- § 33 Abs 1: „zur Erreichung der im Hilfeplan definierten Ziele dringend notwendig“ (Wertung). -/
  dringendNotwendig : Wertung.Wertung
  /-- § 33 Abs 2: „auf Grund der individuellen Lebenssituation notwendig ist“ (Wertung). -/
  weiterNotwendig : Wertung.Wertung

/-- Lesart (siehe Dateikopf): junger Erwachsener ist, wer das 18. Lebensjahr vollendet und das 21. noch nicht vollendet hat. -/
def jungerErwachsener (alter : Nat) : Bool := 18 ≤ alter && alter < 21

/-- § 33 Abs 1 und 2: Hilfe für junge Erwachsene. Feststehende Ausschlüsse (Alter, fehlende Erziehungshilfe bei 18,
fehlende Zustimmung) gehen vor den Wertungen: dann „nein“, sonst die Verknüpfung beider Wertungen nach Kleene. -/
def hilfeMoeglich (l : Lage) : Wertung.Wertung :=
  if !jungerErwachsener l.alter || !l.erziehungshilfeBei18 || !l.zustimmung then
    Wertung.Wertung.nein
  else
    Wertung.Wertung.und l.dringendNotwendig l.weiterNotwendig

/-- § 36 Abs 1 Satz 2 (Lesart: höchstens drei Jahre rückwirkend): Kostenersatz für Zeiträume bis drei Jahre zurück. -/
def rueckwirkendMoeglich (jahre : Nat) : Bool := decide (jahre ≤ 3)

/-- Feststehend schlägt offen: Ab Vollendung des 21. Lebensjahres ist die Hilfe „nein“, egal wie die Wertungen ausfallen
(§ 33 Abs 2 Satz 2: „enden jedenfalls mit der Vollendung des 21. Lebensjahres“). -/
theorem keine_hilfe_ab_21 (l : Lage) (h : 21 ≤ l.alter) :
    hilfeMoeglich l = Wertung.Wertung.nein := by
  have h' : ¬ (l.alter < 21) := by omega
  simp [hilfeMoeglich, jungerErwachsener, h']

/-- Vor Vollendung des 18. Lebensjahres gibt es nach § 33 Abs 1 keine Hilfe für junge Erwachsene. -/
theorem keine_hilfe_unter_18 (l : Lage) (h : l.alter < 18) :
    hilfeMoeglich l = Wertung.Wertung.nein := by
  have h' : ¬ (18 ≤ l.alter) := by omega
  simp [hilfeMoeglich, jungerErwachsener, h']

/-- Feststehend schlägt offen: ohne Zustimmung der jungen Erwachsenen (§ 33 Abs 2 Satz 1) ist die Antwort „nein“. -/
theorem ohne_zustimmung_nein (l : Lage) (h : l.zustimmung = false) :
    hilfeMoeglich l = Wertung.Wertung.nein := by
  simp [hilfeMoeglich, h]

/-- Feststehend schlägt offen: ohne Erziehungshilfe bei Vollendung des 18. Lebensjahres (§ 33 Abs 1) ist die Antwort „nein“. -/
theorem ohne_erziehungshilfe_nein (l : Lage) (h : l.erziehungshilfeBei18 = false) :
    hilfeMoeglich l = Wertung.Wertung.nein := by
  simp [hilfeMoeglich, h]

/-- Grenze oben: Der letzte Wert mit Hilfe sind 20 vollendete Lebensjahre (vor dem 21. Geburtstag); bei 20 und zwei „ja“-Wertungen ist die Hilfe „ja“. -/
theorem grenze_21 :
    hilfeMoeglich { alter := 20, erziehungshilfeBei18 := true, zustimmung := true,
                    dringendNotwendig := Wertung.Wertung.ja, weiterNotwendig := Wertung.Wertung.ja }
      = Wertung.Wertung.ja ∧
    hilfeMoeglich { alter := 21, erziehungshilfeBei18 := true, zustimmung := true,
                    dringendNotwendig := Wertung.Wertung.ja, weiterNotwendig := Wertung.Wertung.ja }
      = Wertung.Wertung.nein := by
  decide

/-- Grenze unten: Mit 17 ist keine Hilfe nach § 33 möglich, mit 18 schon (bei sonst gleichen Tatsachen und „ja“-Wertungen). -/
theorem grenze_18 :
    hilfeMoeglich { alter := 17, erziehungshilfeBei18 := true, zustimmung := true,
                    dringendNotwendig := Wertung.Wertung.ja, weiterNotwendig := Wertung.Wertung.ja }
      = Wertung.Wertung.nein ∧
    hilfeMoeglich { alter := 18, erziehungshilfeBei18 := true, zustimmung := true,
                    dringendNotwendig := Wertung.Wertung.ja, weiterNotwendig := Wertung.Wertung.ja }
      = Wertung.Wertung.ja := by
  decide

/-- Alle Ausgänge werden erreicht: „ja“, „nein“ (durch Zustimmung) und „offen“ (dringend notwendig ist offen). -/
theorem ausgaenge_erreicht :
    hilfeMoeglich { alter := 19, erziehungshilfeBei18 := true, zustimmung := true,
                    dringendNotwendig := Wertung.Wertung.offen, weiterNotwendig := Wertung.Wertung.ja }
      = Wertung.Wertung.offen ∧
    hilfeMoeglich { alter := 19, erziehungshilfeBei18 := true, zustimmung := false,
                    dringendNotwendig := Wertung.Wertung.ja, weiterNotwendig := Wertung.Wertung.ja }
      = Wertung.Wertung.nein ∧
    hilfeMoeglich { alter := 19, erziehungshilfeBei18 := true, zustimmung := true,
                    dringendNotwendig := Wertung.Wertung.ja, weiterNotwendig := Wertung.Wertung.ja }
      = Wertung.Wertung.ja := by
  decide

/-- Kostenersatz nach § 36 Abs 1 (Lesart): drei Jahre rückwirkend ja, vier Jahre nein. -/
theorem rueckwirkend_grenze : rueckwirkendMoeglich 3 = true ∧ rueckwirkendMoeglich 4 = false := by
  decide

end AustrianLawLean.WKJHG.JungeErwachsene
