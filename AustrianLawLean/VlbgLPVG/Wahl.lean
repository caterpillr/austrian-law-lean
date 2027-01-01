import AustrianLawLean.VlbgPV.Gemeinsam

/-!
# Landes-Personalvertretungsgesetz Vorarlberg: Wahlkörper und Zahl der zu wählenden Personalvertreter

Das Modul rechnet die Stufen des § 22 Abs 2 und 3 LPVG (Gesetzesnummer 20000107) nach. Die übrigen Regeln der Wahl (Mandate, Wahlvorschläge,
Nachwahl, Schulung) stehen gleich im GPVG und sind in `VlbgPV.Gemeinsam` einmal formalisiert.

Fassung: § 22 (`LVB40001543`, seit 31. März 1988, im Index ohne frühere Fassung), RIS, am 1. Jänner 2027.

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

§ 22 steht im Index seit dem 31. März 1988, ohne frühere Fassung. § 17, § 33 und § 37 stehen seit demselben Tag. § 28 Abs 2 ist nicht
geändert (Fassung 2022 nur Abs 4, in Kraft 1. Juli 2022, § 42 Abs 2). § 41 (Novelle 2013, LVwG-Anpassung) und § 42 betreffen die
modellierten Absätze nicht. Vor dem 31. März 1988 sagt dieses Modul nichts.

## Zitate

* **§ 22 Abs 2:** „Landesbedienstete, die einer Dienststelle mit weniger als fünf Dienstnehmern angehören, … sind durch Verordnung des
  Wahlvorstandes einer anderen Dienststelle … zuzuweisen.“
* **§ 22 Abs 3 lit a bis c:** „Wahlkörper mit 5 bis 30 Dienstnehmern einen Personalvertreter und ein Ersatzmitglied;“ „Wahlkörper mit 31 bis 100
  Dienstnehmern zwei Personalvertreter und zwei Ersatzmitglieder;“ „Wahlkörper mit 101 bis 200 Dienstnehmern drei Personalvertreter und drei
  Ersatzmitglieder; für jedes weitere angefangene Hundert sind ein Personalvertreter und ein Ersatzmitglied mehr zu wählen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Die Lesarten

* **„Für jedes weitere angefangene Hundert“ (§ 22 Abs 3 lit c):** Ab 201 Dienstnehmern kommt je begonnene Hundert (über 200) ein Paar dazu:
  201 bis 300 ergibt vier, 301 bis 400 fünf. Die Gegenlesart (erst ab 300) widerspräche dem Wort „angefangen“.
* **Dienstnehmer im Wahlkörper:** Die Zahl ist die des Wahlkörpers nach § 22 Abs 1 einschließlich der zugewiesenen Bediensteten (Abs 2).

## Rechtsprechung

Im RIS abgefragt (31. Dezember 2026 und 1. Jänner 2027): bei Lvwg, Vfgh und Vwgh nach ‚Personalvertretung‘, kein Treffer für das Vorarlberger
Gesetz. Das Modul stützt sich nur auf den Wortlaut.

## Befunde

* Jeder Wahlkörper ab fünf Dienstnehmern wählt ebenso viele Ersatzmitglieder wie Personalvertreter (§ 22 Abs 3 lit a bis c). Die Stufen
  sind an den Grenzen 5, 30, 31, 100, 101, 200, 201 und 301 beidseitig geprüft.
* Unter fünf Dienstnehmern gibt es keine eigene Wahl: `Wahlkoerper.zuweisung` (keine Zahl 0, Abs 2).

## Nicht modelliert

* § 1 Abs 3 (nicht erfasst: Landesbedienstete in Betrieben, Lehrer an öffentlichen Pflichtschulen und an land- und forstwirtschaftlichen
  Berufs- und Fachschulen): Voraussetzung, die das Modell nicht prüft.
* § 22 Abs 2 (Zuweisung durch Verordnung und die Auswahl der Dienststelle): eine Verordnung, nicht gerechnet.
* § 21 (Wahlgrundsätze, Briefwahl), § 23 (Wahlvorstand mit fünf Mitgliedern), § 24 (Wahlkommission mit drei Mitgliedern), §§ 25 bis 27
  (Wahlrecht, Wählerliste, Ausschreibung), § 34 (Kundmachung), § 34a (Anfechtung), § 35 und § 36 (Ruhen, Erlöschen, Ersatzmitglieder; § 36 hat
  eine frühere Fassung, 2014): nicht modelliert.
* § 4 (Funktionsdauer vier Jahre, Ende bei Auflösung oder Unterschreitung): nicht modelliert.

@nicht-modelliert 20000107/p22@LVB40001543/abs1: Bildung der Wahlkörper; die Zahl der Dienstnehmer ist die Eingabe
@nicht-modelliert 20000107/p22@LVB40001543/abs2/satz2: Auswahl der Dienststelle für die Zuweisung durch Verordnung
@nicht-modelliert 20000107/p22@LVB40001543/abs4: Begriff der Dienststelle
-/

-- Modultabelle: § 22 Abs 2 und 3 Landes-Personalvertretungsgesetz Vorarlberg (Wahlkörper, Zahl der Personalvertreter) | `zuWaehlen`, `lpvg_stufen`

namespace AustrianLawLean.VlbgLPVG.Wahl

/-- Das Ergebnis von § 22 für einen Wahlkörper mit `n` Dienstnehmern. -/
inductive Wahlkoerper where
  /-- Weniger als fünf Dienstnehmer: kein eigener Wahlkörper (§ 22 Abs 2). -/
  | zuweisung
  /-- Ein eigener Wahlkörper; `zuWaehlen` Personalvertreter und ebenso viele Ersatzmitglieder (§ 22 Abs 3). -/
  | eigener (zuWaehlen : Nat)
  deriving DecidableEq, Repr

/-- § 22 Abs 2 und 3 LPVG: die Stufen je Wahlkörper. Vorausgesetzt ist, dass das Gesetz gilt (§ 1 Abs 3 nimmt Betriebe und bestimmte Lehrer
    aus).
    @key 20000107/p22@LVB40001543/abs2/satz1 @key 20000107/p22@LVB40001543/abs3 -/
def zuWaehlen (n : Nat) : Wahlkoerper :=
  if n < 5 then .zuweisung
  else if n ≤ 30 then .eigener 1
  else if n ≤ 100 then .eigener 2
  else if n ≤ 200 then .eigener 3
  else .eigener (3 + (n - 200 + 99) / 100)

/-- Die Stufen an den Grenzen, beidseitig. -/
theorem lpvg_stufen :
    zuWaehlen 4 = .zuweisung ∧ zuWaehlen 5 = .eigener 1 ∧ zuWaehlen 30 = .eigener 1 ∧ zuWaehlen 31 = .eigener 2 ∧
    zuWaehlen 100 = .eigener 2 ∧ zuWaehlen 101 = .eigener 3 ∧ zuWaehlen 200 = .eigener 3 ∧ zuWaehlen 201 = .eigener 4 ∧
    zuWaehlen 300 = .eigener 4 ∧ zuWaehlen 301 = .eigener 5 := by
  decide

/-- Beispiel: 120 Dienstnehmer wählen drei Personalvertreter und drei Ersatzmitglieder, die Mandate dann nach dem Höchstzahlverfahren
    (`VlbgPV.Gemeinsam.mandate`): bei den Stimmen 50, 40 und 30 bekommt jede der drei Gruppen ein Mandat. -/
theorem lpvg_beispiel_120 :
    zuWaehlen 120 = .eigener 3 ∧ AustrianLawLean.VlbgPV.Gemeinsam.mandate 3 [50, 40, 30] = some [1, 1, 1] := by
  decide

end AustrianLawLean.VlbgLPVG.Wahl
