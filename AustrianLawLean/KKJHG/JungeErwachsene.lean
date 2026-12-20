import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärntner Kinder- und Jugendhilfegesetz (K-KJHG): Hilfen für junge Erwachsene (§ 48)

Fassung: RIS, geltende Fassung am 14. Dezember 2026. § 48: LKT40008934 (ab 31. 12. 2013, im Abruf unverändert).
Gesetzesnummer 20000255.
Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

§ 48 K-KJHG (Wortlaut): „§ 48 Hilfen für junge Erwachsene (1) Jungen Erwachsenen können ambulante Hilfen und Hilfen durch
Betreuung bei nahen Angehörigen, bei Pflegepersonen oder in sozialpädagogischen Einrichtungen gewährt werden, wenn zum
Zeitpunkt der Vollendung des 18. Lebensjahres bereits Erziehungshilfen gewährt werden und dies zur Erreichung der im
Hilfeplan definierten Ziele dringend notwendig ist. (2) Die Hilfen können nur mit Zustimmung der jungen Erwachsenen und nur
so lange gewährt werden, als dies aufgrund der individuellen Lebenssituation notwendig ist. Die Hilfen enden jedenfalls mit
der Vollendung des 21. Lebensjahres. (3) Während der Erbringung von Hilfen für junge Erwachsene gelten die Bestimmungen
dieses Gesetzes mit der Maßgabe, dass anstelle der Worte „Kinder oder Jugendliche“ das Wort „junger Erwachsener“ in der
jeweiligen grammatikalischen Form tritt.“

## Lesarten

* **Junger Erwachsener.** § 48 definiert den Begriff nicht (andere Paragraphen sind nicht gelesen, ausgenommen Abs 3 des § 48); das Modell liest 18 bis vor Vollendung des 21. Lebensjahres
  (wie in den anderen Dateien dieser Familie). Abs 3 ersetzt nur die Worte „Kinder oder Jugendliche“ und definiert den
  Begriff nicht. **Lesart.**
* **Präsens „gewährt werden“.** Abs 1 verlangt, dass zum Zeitpunkt der Vollendung des 18. Lebensjahres Erziehungshilfen
  „gewährt werden“. Das Modell liest Präsens und Präteritum (Wien: „gewährt wurden“) gleich: Die Erziehungshilfe lief am
  18. Geburtstag. **Lesart.** Ob eine davor schon beendete Hilfe zählt, ist damit offen.
* **„wenn“.** Abs 1 sagt „können … gewährt werden, wenn …“, nicht „nur wenn“. Das Modell liest die Erziehungshilfe bei 18 als notwendige
  Bedingung, weil § 48 die einzige gelesene Grundlage ist. **Lesart.**
* **Feststehend vor offen.** Alter, fehlende Erziehungshilfe bei 18 und fehlende Zustimmung sind Tatsachen; stehen sie fest,
  ist die Antwort „nein“, auch wenn die beiden Wertungen offen sind.
* **Wertungen.** „Dringend notwendig“ (Abs 1) und „solange … notwendig“ (Abs 2) sind Wertungen des Trägers.

## Rechtsprechung

Abgefragt: `ris.py judikatur "Hilfen für junge Erwachsene Kinder- und Jugendhilfe" --gericht Vwgh --text` (0 Treffer) und
`ris.py judikatur "Kinder- und Jugendhilfegesetz § 33" --gericht Lvwg --text` (0 Treffer; die Suche galt dem Wiener Gesetz
und liefert für Kärnten nichts Gesondertes). Nachgeprüft am 20. 12. 2026: `ris.py judikatur "K-KJHG §48"` (Lvwg und Vwgh
je 0 Treffer). Keine Rechtsprechung zu § 48 im Modell.

## Befunde

* **Gleiche Altersgrenze wie in Wien**: Ab Vollendung des 21. Lebensjahres ist die Hilfe „nein“, egal wie
  die Wertungen ausfallen (`keine_hilfe_ab_21`).
* **§ 48 nennt keine schriftliche Vereinbarung**: Das Modell kennt in Kärnten kein Vereinbarungsfeld.
  Abs 3 erklärt aber „die Bestimmungen dieses Gesetzes“ für anwendbar (anstelle der Worte „Kinder oder Jugendliche“ tritt „junger Erwachsener“);
  ob eine andere Bestimmung eine Vereinbarung oder einen Hilfeplan verlangt, ist nicht gelesen und nicht modelliert. Das Beispiel `beispiel_alle_ja`
  zeigt nur, was § 48 allein ergibt.
* **Befugnis, keine Pflicht.** „können … gewährt werden“: `ja` heißt, die Hilfe darf gewährt werden.
* **Betreuung bei Angehörigen ist anders gefasst als in Wien**: Kärnten nennt nahe Angehörige, Wien Verwandte und Verschwägerte bis zum dritten Grad. § 48 bestimmt den Kreis in Kärnten nicht näher. Das ist ein Befund über den Wortlaut,
  nicht über die Praxis; das Modell bildet den Kreis nicht ab.

## Nicht modelliert

* Die Wahl der Hilfeart und die Frage, wer „nahe Angehörige“ sind: nicht geführt.
* Abs 3 (gelesen, Wortlaut oben): Die übrigen Bestimmungen des Gesetzes gelten für junge Erwachsene mit dem Austausch der Worte. Diese
  Bestimmungen (etwa Kostenersatz, Hilfeplan, Vereinbarung) sind hier nicht gelesen und nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 48 K-KJHG | `hilfeMoeglich`, `beispiel_alle_ja`, `grenze_21`

namespace AustrianLawLean.KKJHG.JungeErwachsene

open AustrianLawLean.Grundlagen

/-- Tatsachen (Pflichtfelder, ohne Voreinstellung) und Wertungen für eine Hilfe nach § 48 K-KJHG. -/
structure Lage where
  /-- Vollendete Lebensjahre (ganze Jahre). -/
  alter : Nat
  /-- § 48 Abs 1: Erziehungshilfen werden bei Vollendung des 18. Lebensjahres gewährt (Tatsache, Lesart: am Stichtag). -/
  erziehungshilfeBei18 : Bool
  /-- § 48 Abs 2 Satz 1: Zustimmung der jungen Erwachsenen (Tatsache). -/
  zustimmung : Bool
  /-- § 48 Abs 1: „zur Erreichung der im Hilfeplan definierten Ziele dringend notwendig“ (Wertung). -/
  dringendNotwendig : Wertung.Wertung
  /-- § 48 Abs 2 Satz 1: „solange … notwendig … aufgrund der individuellen Lebenssituation“ (Wertung). -/
  weiterNotwendig : Wertung.Wertung

/-- Lesart (siehe Dateikopf): junger Erwachsener ist, wer das 18. Lebensjahr vollendet und das 21. noch nicht vollendet hat. -/
def jungerErwachsener (alter : Nat) : Bool := 18 ≤ alter && alter < 21

/-- § 48 Abs 1 und 2: Hilfe für junge Erwachsene. Feststehende Ausschlüsse (Alter, fehlende Erziehungshilfe bei 18,
fehlende Zustimmung) gehen vor den Wertungen: dann „nein“, sonst die Verknüpfung beider Wertungen nach Kleene. -/
def hilfeMoeglich (l : Lage) : Wertung.Wertung :=
  if !jungerErwachsener l.alter || !l.erziehungshilfeBei18 || !l.zustimmung then
    Wertung.Wertung.nein
  else
    Wertung.Wertung.und l.dringendNotwendig l.weiterNotwendig

/-- Feststehend schlägt offen: Ab Vollendung des 21. Lebensjahres ist die Hilfe „nein“, egal wie die Wertungen ausfallen
(§ 48 Abs 2 Satz 2: „enden jedenfalls mit der Vollendung des 21. Lebensjahres“). -/
theorem keine_hilfe_ab_21 (l : Lage) (h : 21 ≤ l.alter) :
    hilfeMoeglich l = Wertung.Wertung.nein := by
  have h' : ¬ (l.alter < 21) := by omega
  simp [hilfeMoeglich, jungerErwachsener, h']

/-- Vor Vollendung des 18. Lebensjahres gibt es keine Hilfe für junge Erwachsene nach § 48 Abs 1. -/
theorem keine_hilfe_unter_18 (l : Lage) (h : l.alter < 18) :
    hilfeMoeglich l = Wertung.Wertung.nein := by
  have h' : ¬ (18 ≤ l.alter) := by omega
  simp [hilfeMoeglich, jungerErwachsener, h']

/-- Feststehend schlägt offen: ohne Zustimmung der jungen Erwachsenen (§ 48 Abs 2 Satz 1) ist die Antwort „nein“. -/
theorem ohne_zustimmung_nein (l : Lage) (h : l.zustimmung = false) :
    hilfeMoeglich l = Wertung.Wertung.nein := by
  simp [hilfeMoeglich, h]

/-- Beispiel (19 Jahre, alle Voraussetzungen und Wertungen „ja“): nach § 48 allein ist die Antwort „ja“. Das Modell hat kein
Vereinbarungsfeld; was Abs 3 über andere Bestimmungen bringt, ist nicht modelliert (Beispiel, keine Allaussage über Vereinbarungen). -/
theorem beispiel_alle_ja :
    hilfeMoeglich { alter := 19, erziehungshilfeBei18 := true, zustimmung := true,
                    dringendNotwendig := Wertung.Wertung.ja, weiterNotwendig := Wertung.Wertung.ja }
      = Wertung.Wertung.ja := by
  decide

/-- Grenze oben: Der letzte Wert mit Hilfe sind 20 vollendete Lebensjahre (vor dem 21. Geburtstag); mit 21 ist die Hilfe „nein“ (bei sonst gleichen Tatsachen). -/
theorem grenze_21 :
    hilfeMoeglich { alter := 20, erziehungshilfeBei18 := true, zustimmung := true,
                    dringendNotwendig := Wertung.Wertung.ja, weiterNotwendig := Wertung.Wertung.ja }
      = Wertung.Wertung.ja ∧
    hilfeMoeglich { alter := 21, erziehungshilfeBei18 := true, zustimmung := true,
                    dringendNotwendig := Wertung.Wertung.ja, weiterNotwendig := Wertung.Wertung.ja }
      = Wertung.Wertung.nein := by
  decide

/-- Grenze unten: Mit 17 keine Hilfe, mit 18 schon (bei sonst gleichen Tatsachen und „ja“-Wertungen). -/
theorem grenze_18 :
    hilfeMoeglich { alter := 17, erziehungshilfeBei18 := true, zustimmung := true,
                    dringendNotwendig := Wertung.Wertung.ja, weiterNotwendig := Wertung.Wertung.ja }
      = Wertung.Wertung.nein ∧
    hilfeMoeglich { alter := 18, erziehungshilfeBei18 := true, zustimmung := true,
                    dringendNotwendig := Wertung.Wertung.ja, weiterNotwendig := Wertung.Wertung.ja }
      = Wertung.Wertung.ja := by
  decide

/-- Alle Ausgänge werden erreicht: „offen“ (dringend notwendig offen), „nein“ (ohne Zustimmung), „ja“. -/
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

end AustrianLawLean.KKJHG.JungeErwachsene
