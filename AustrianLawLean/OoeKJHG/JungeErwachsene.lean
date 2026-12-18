import AustrianLawLean.Grundlagen.Wertung

/-!
# Oö. Kinder- und Jugendhilfegesetz 2014: Hilfen für junge Erwachsene (§ 48)

Fassung: RIS, geltende Fassung am 14. Dezember 2026. § 48 Abs 1 bis 3 in der Fassung LGBl. Nr. 127/2024, befristet bis
31. Dezember 2028: LOO40025738 (ab 24. 12. 2024 bis 31. 12. 2028). Gesetzesnummer 20000777.
Die Fassung ab 1. Jänner 2029 (laut RIS die ursprüngliche Fassung nach LGBl. Nr. 116/2020) ist LOO40025739; sie wird hier
nur am Rand verglichen (siehe unten).
Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

§ 48 Oö. KJHG 2014 (geltende Fassung), Abs 1: „§ 48 Hilfen für junge Erwachsene (1) Jungen Erwachsenen können von der
Bezirksverwaltungsbehörde oder der Landesregierung“ mobile und ambulante Hilfen oder Hilfen durch Betreuung bei nahen Angehörigen,
bei Pflegepersonen oder in sozialpädagogischen Einrichtungen gewährt werden, wenn zum Zeitpunkt der Vollendung des 18. Lebensjahres
bereits Erziehungshilfen gewährt wurden und die Hilfen zur Erreichung oder Sicherung der im Hilfeplan definierten Ziele zur
Verselbständigung notwendig sind. Abs 2: Die Hilfen können nur mit Zustimmung der jungen Erwachsenen und nur so lange gewährt
werden, als dies auf Grund der individuellen Lebenssituation notwendig ist, längstens jedoch bis zur Vollendung des 21. Lebensjahres.
Darüber ist eine schriftliche Vereinbarung zwischen den jungen Erwachsenen und der zuständigen Bezirksverwaltungsbehörde oder
Landesregierung abzuschließen. Die Vereinbarung kann von beiden Seiten durch einseitige schriftliche Erklärung aufgelöst werden.

Die Fassung ab 1. Jänner 2029 (LOO40025739, Abruf mit Stichtag 2. 1. 2029) unterscheidet sich in drei Punkten: (a) Abs 1 verlangt
Erziehungshilfen, die zum Zeitpunkt der Vollendung des 18. Lebensjahres „gewährt werden“ (Präsens, statt „gewährt wurden“),
(b) Abs 1 nennt den Verselbständigungszweck nicht („… im Hilfeplan definierten Ziele notwendig sind“), und (c) Abs 2 bezieht die
Vereinbarung auf die Behörde, die im Zeitpunkt der Vollendung des 18. Lebensjahres für die Erziehungshilfe zuständig war. Die
Altersgrenze 21 bleibt in beiden Fassungen. Punkt (a) berührt gerade die Lesart ‚Zeitpunkt der Erziehungshilfe‘ unten.

## Lesarten

* **Junger Erwachsener.** § 48 definiert den Begriff nicht (andere Paragraphen sind nicht gelesen); das Modell liest 18 bis vor Vollendung des 21. Lebensjahres
  (wie in den anderen Dateien dieser Familie). **Lesart.**
* **Vereinbarung.** Abs 2 ordnet an, die Vereinbarung „abzuschließen“, und sagt nicht ausdrücklich, dass die Hilfe ohne sie nicht
  gewährt werden darf. Das Modell entscheidet das nicht: Ohne Vereinbarung ist das Ergebnis höchstens `offen` (nie `ja`), außer ein feststehender
  Ausschluss (Alter, Erziehungshilfe, Zustimmung) oder ein verneinendes Ergebnis der Wertungen liegt vor (`ohne_vereinbarung_nie_ja`,
  `ohne_vereinbarung_offen`).
* **Zeitpunkt der Erziehungshilfe.** „gewährt wurden“ wird als: die Erziehungshilfe lief am 18. Geburtstag. **Lesart.**
* **Feststehend vor offen.** Alter, fehlende Erziehungshilfe bei 18 und fehlende Zustimmung sind Tatsachen; stehen sie fest, ist die Antwort
  „nein“, auch bei offenen Wertungen. Die fehlende Vereinbarung gehört nicht dazu (siehe oben).
* **„wenn“.** Abs 1 sagt „können … gewährt werden, wenn …“. Das Modell liest die Erziehungshilfe bei 18 als notwendige Bedingung, weil § 48 die
  einzige gelesene Grundlage ist. **Lesart.**
* **Wertungen.** „Zur Verselbständigung notwendig“ (Abs 1) und „solange … notwendig“ (Abs 2) sind Wertungen des Trägers.

## Rechtsprechung

Abgefragt: `ris.py judikatur "Hilfen für junge Erwachsene Kinder- und Jugendhilfe" --gericht Vwgh --text` (0 Treffer). Keine
Rechtsprechung zu § 48 im Modell.

## Befunde

* **Gleiche Altersgrenze wie in Wien und Kärnten**: Ab Vollendung des 21. Lebensjahres ist die Hilfe „nein“ (`keine_hilfe_ab_21`).
* **Oberösterreich nennt die schriftliche Vereinbarung ausdrücklich, Wien (§ 33) und Kärnten (§ 48) nennen sie in ihrem Paragraphen nicht**: Ohne sie
  ist die Antwort nie „ja“ (`ohne_vereinbarung_nie_ja`) und bei sonst erfüllten Voraussetzungen „offen“ (`ohne_vereinbarung_offen`), weil der
  Wortlaut nicht sagt, ob sie Bedingung ist. Ob Wien oder Kärnten sie über andere Paragraphen verlangen, ist nicht modelliert; die
  Vergleichsfrage steht in `Fragen/JungeErwachsene.lean`.
* **Befristung**: Die Änderungen des Jahres 2024 gelten nur bis 31. Dezember 2028 (Anm im RIS). Das Modell rechnet mit der
  geltenden Fassung; ab 2029 gilt der Wortlaut von LOO40025739 (siehe oben), in dem der Verselbständigungszweck im Wortlaut entfällt.

## Nicht modelliert

* Die Zuständigkeit (Bezirksverwaltungsbehörde oder Landesregierung) und die Wahl der Hilfeart (mobil, ambulant, Betreuung).
* Abs 3: Für Durchführung, Änderung, Ende, Kostentragung, Kostenersatz und Übergang von Rechtsansprüchen gelten §§ 49 bis 55
  sinngemäß. Diese Paragraphen sind nicht gelesen.
* Die Fassung ab 1. 1. 2029 hat „gewährt werden“; die Fragen und Sätze gelten für die befristete Fassung bis 31. Dezember 2028.
* Die Fassung ab 1. 1. 2029 ist nicht als eigener Ausdruck modelliert; die Änderung gegenüber der geltenden Fassung ist nur
  im Dateikopf beschrieben.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 48 Oö. KJHG 2014 | `hilfeMoeglich`, `ohne_vereinbarung_nie_ja`, `grenze_21`

namespace AustrianLawLean.OoeKJHG.JungeErwachsene

open AustrianLawLean.Grundlagen

/-- Tatsachen (Pflichtfelder, ohne Voreinstellung) und Wertungen für eine Hilfe nach § 48 Oö. KJHG 2014. -/
structure Lage where
  /-- Vollendete Lebensjahre (ganze Jahre). -/
  alter : Nat
  /-- § 48 Abs 1: Erziehungshilfen waren bei Vollendung des 18. Lebensjahres bereits gewährt (Tatsache). -/
  erziehungshilfeBei18 : Bool
  /-- § 48 Abs 2 Satz 1: Zustimmung der jungen Erwachsenen (Tatsache). -/
  zustimmung : Bool
  /-- § 48 Abs 2 Satz 2: schriftliche Vereinbarung abgeschlossen (Tatsache; ob sie Voraussetzung ist, bleibt offen). -/
  schriftlicheVereinbarung : Bool
  /-- § 48 Abs 1: „zur Verselbständigung notwendig“ (Wertung). -/
  verselbstaendigungNotwendig : Wertung.Wertung
  /-- § 48 Abs 2: „solange … notwendig“ nach der individuellen Lebenssituation (Wertung). -/
  weiterNotwendig : Wertung.Wertung

/-- Lesart (siehe Dateikopf): junger Erwachsener ist, wer das 18. Lebensjahr vollendet und das 21. noch nicht vollendet hat. -/
def jungerErwachsener (alter : Nat) : Bool := 18 ≤ alter && alter < 21

/-- § 48 Abs 1 und 2 (geltende Fassung): Hilfe für junge Erwachsene. Feststehende Ausschlüsse (Alter, fehlende Erziehungshilfe
bei 18, fehlende Zustimmung) gehen vor den Wertungen: dann „nein“, sonst die Verknüpfung beider Wertungen nach Kleene.
Fehlt die schriftliche Vereinbarung, ist sie als offene Bedingung (Abs 2 Satz 2 sagt „abzuschließen“, nicht „nur wenn“) mit
verknüpft: das Ergebnis ist dann `nein` oder `offen`, nie `ja`. -/
def hilfeMoeglich (l : Lage) : Wertung.Wertung :=
  if !jungerErwachsener l.alter || !l.erziehungshilfeBei18 || !l.zustimmung then
    Wertung.Wertung.nein
  else
    let w := Wertung.Wertung.und l.verselbstaendigungNotwendig l.weiterNotwendig
    if l.schriftlicheVereinbarung then w else Wertung.Wertung.und Wertung.Wertung.offen w

/-- Feststehend schlägt offen: Ab Vollendung des 21. Lebensjahres ist die Hilfe „nein“, egal wie die Wertungen ausfallen
(§ 48 Abs 2 Satz 1: „längstens jedoch bis zur Vollendung des 21. Lebensjahres“). -/
theorem keine_hilfe_ab_21 (l : Lage) (h : 21 ≤ l.alter) :
    hilfeMoeglich l = Wertung.Wertung.nein := by
  have h' : ¬ (l.alter < 21) := by omega
  simp [hilfeMoeglich, jungerErwachsener, h']

/-- Vor Vollendung des 18. Lebensjahres gibt es keine Hilfe für junge Erwachsene nach § 48 Abs 1. -/
theorem keine_hilfe_unter_18 (l : Lage) (h : l.alter < 18) :
    hilfeMoeglich l = Wertung.Wertung.nein := by
  have h' : ¬ (18 ≤ l.alter) := by omega
  simp [hilfeMoeglich, jungerErwachsener, h']

/-- Ohne schriftliche Vereinbarung (§ 48 Abs 2 Satz 2) ist die Antwort nie „ja“: der Wortlaut sagt nicht, ob sie Bedingung ist. -/
theorem ohne_vereinbarung_nie_ja (l : Lage) (h : l.schriftlicheVereinbarung = false) :
    hilfeMoeglich l ≠ Wertung.Wertung.ja := by
  unfold hilfeMoeglich
  cases l.verselbstaendigungNotwendig <;> cases l.weiterNotwendig <;>
    simp [h, Wertung.Wertung.und] <;> split <;> simp

/-- Ohne Vereinbarung, bei sonst erfüllten Tatsachen und zwei „ja“-Wertungen: `offen` (nicht `nein`, nicht `ja`). -/
theorem ohne_vereinbarung_offen :
    hilfeMoeglich { alter := 19, erziehungshilfeBei18 := true, zustimmung := true,
                    schriftlicheVereinbarung := false,
                    verselbstaendigungNotwendig := Wertung.Wertung.ja, weiterNotwendig := Wertung.Wertung.ja }
      = Wertung.Wertung.offen := by
  decide

/-- Feststehend schlägt offen: ohne Zustimmung der jungen Erwachsenen (§ 48 Abs 2 Satz 1) ist die Antwort „nein“. -/
theorem ohne_zustimmung_nein (l : Lage) (h : l.zustimmung = false) :
    hilfeMoeglich l = Wertung.Wertung.nein := by
  simp [hilfeMoeglich, h]

/-- Grenze oben: Der letzte Wert mit Hilfe sind 20 vollendete Lebensjahre (vor dem 21. Geburtstag); mit 21 ist die Hilfe „nein“ (bei sonst gleichen Tatsachen). -/
theorem grenze_21 :
    hilfeMoeglich { alter := 20, erziehungshilfeBei18 := true, zustimmung := true,
                    schriftlicheVereinbarung := true,
                    verselbstaendigungNotwendig := Wertung.Wertung.ja, weiterNotwendig := Wertung.Wertung.ja }
      = Wertung.Wertung.ja ∧
    hilfeMoeglich { alter := 21, erziehungshilfeBei18 := true, zustimmung := true,
                    schriftlicheVereinbarung := true,
                    verselbstaendigungNotwendig := Wertung.Wertung.ja, weiterNotwendig := Wertung.Wertung.ja }
      = Wertung.Wertung.nein := by
  decide

/-- Grenze unten: Mit 17 keine Hilfe, mit 18 schon (bei sonst gleichen Tatsachen und „ja“-Wertungen). -/
theorem grenze_18 :
    hilfeMoeglich { alter := 17, erziehungshilfeBei18 := true, zustimmung := true,
                    schriftlicheVereinbarung := true,
                    verselbstaendigungNotwendig := Wertung.Wertung.ja, weiterNotwendig := Wertung.Wertung.ja }
      = Wertung.Wertung.nein ∧
    hilfeMoeglich { alter := 18, erziehungshilfeBei18 := true, zustimmung := true,
                    schriftlicheVereinbarung := true,
                    verselbstaendigungNotwendig := Wertung.Wertung.ja, weiterNotwendig := Wertung.Wertung.ja }
      = Wertung.Wertung.ja := by
  decide

/-- Alle Ausgänge werden erreicht: „offen“ (Verselbständigung offen), „nein“ (ohne Zustimmung), „ja“. -/
theorem ausgaenge_erreicht :
    hilfeMoeglich { alter := 19, erziehungshilfeBei18 := true, zustimmung := true,
                    schriftlicheVereinbarung := true,
                    verselbstaendigungNotwendig := Wertung.Wertung.offen, weiterNotwendig := Wertung.Wertung.ja }
      = Wertung.Wertung.offen ∧
    hilfeMoeglich { alter := 19, erziehungshilfeBei18 := true, zustimmung := false,
                    schriftlicheVereinbarung := true,
                    verselbstaendigungNotwendig := Wertung.Wertung.ja, weiterNotwendig := Wertung.Wertung.ja }
      = Wertung.Wertung.nein ∧
    hilfeMoeglich { alter := 19, erziehungshilfeBei18 := true, zustimmung := true,
                    schriftlicheVereinbarung := true,
                    verselbstaendigungNotwendig := Wertung.Wertung.ja, weiterNotwendig := Wertung.Wertung.ja }
      = Wertung.Wertung.ja := by
  decide

end AustrianLawLean.OoeKJHG.JungeErwachsene
