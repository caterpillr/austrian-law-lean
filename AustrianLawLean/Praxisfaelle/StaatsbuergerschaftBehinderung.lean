import AustrianLawLean.StbG.Verleihung
import AustrianLawLean.BVG.Gleichheit

/-!
# Praxisfall 17: Abweisung der Staatsbürgerschaft mangels Nachweisen, obwohl die Behinderung die Nachweise unmöglich macht; verlangter Beweis, dass auch unter „optimalen“ Therapiebedingungen keine Besserung eintritt

Der VfGH hebt das Erkenntnis des Landesverwaltungsgerichts Salzburg auf, das die Beschwerde gegen die Abweisung eines Antrags auf Verleihung der Staatsbürgerschaft abgewiesen hatte. Der Antrag war abgewiesen worden, weil die Nachweise nach § 10a Abs 1 StbG (Deutsch, Grundkenntnisse) fehlten; dem Beschwerdeführer war die Erbringung wegen einer psychisch bedingten Behinderung derzeit unbestritten nicht möglich (Randzahl 15). Das Landesverwaltungsgericht verneinte die Ausnahme des § 10a Abs 2 Z 3 StbG, weil eine Therapie „unter optimalen Bedingungen“ erfolgversprechend sei und deshalb die Prognosesicherheit für einen dauerhaften Zustand fehle. Der VfGH sieht darin eine Benachteiligung auf Grund der Behinderung (Art 7 Abs 1 Satz 3 B-VG): Es dürfe nicht verlangt werden, nachzuweisen, dass auch bei einer Therapie, die in Österreich nicht ausreichend verfügbar ist, eine Besserung ausgeschlossen ist (Randzahl 17). Das Modell kommt für den Teil „Verbot“ zum selben Ergebnis (`verboten .satz3`); den Teil „liegt die Ausnahme vor?“ entscheidet der VfGH nicht, und das Modell lässt ihn ebenfalls offen (`Wertung.offen`).

## Entscheidung

* **Gericht, Geschäftszahl, Datum:** VfGH E151/2026, 2. 10. 2026 (Erkenntnis; Aufhebung wegen Verletzung im Recht nach Art 7 Abs 1 Satz 3 B-VG)
* **ECLI:** ECLI:AT:VFGH:2026:E151.2026
* **RIS-Dokumentnummer:** JFT_20261002_26E00151_00
* **Angewandter Rechtssatz:** E151/2026, 2. 10. 2026 (`JFR_20261002_26E00151_01`). Wortlaut des Kerns: „Daher stellte es eine Benachteiligung des Beschwerdeführers auf Grund seiner Behinderung dar, wenn er, um von einer Verleihungsvoraussetzung des §10a Abs1 StbG ausgenommen zu sein, nachweisen müsste, dass auch unter „optimalen Bedingungen“ und bei einer Therapie, die derzeit in Österreich nach den unbestrittenen Ausführungen des Amtsarztes nicht ausreichend verfügbar, aber theoretisch möglich ist, eine entsprechende Verbesserung seines Zustandes mit Sicherheit ausgeschlossen werden kann.“
* **Tragende Stelle (RIS-Volltext, Randzahlen 12, 14, 15, 17 und 19):** „Art7 Abs1 Satz 3 B-VG enthält ein Diskriminierungsverbot nicht nur gegenüber Staatsbürgern, sondern gegenüber jedermann“ (Rz 12); die Ausnahme des § 10a Abs 2 Z 3 StbG setzt voraus, dass dem Fremden „auf Grund ihres physisch oder psychisch dauerhaft schlechten Gesundheitszustandes … die Erbringung der Nachweise nicht möglich ist und dies durch ein amtsärztliches Gutachten nachgewiesen wird“ (Rz 14); im fortgesetzten Verfahren sei „gegebenenfalls zu ermitteln …, ob dem Beschwerdeführer die Inanspruchnahme einer entsprechenden Therapie in zumutbarer Weise tatsächlich möglich ist, um mit hinreichender Wahrscheinlichkeit eine Verbesserung seines Zustandes in angemessener Zeit erreichen zu können, der ihn in die Lage versetzt, die Voraussetzungen des §10a Abs1 StbG zu erfüllen“ (Rz 19).

## Sachverhalt

Person A ist Drittstaatsangehörige mit dem Aufenthaltstitel „Daueraufenthalt – EU“ und einem Grad der Behinderung von 80 %, die im Wesentlichen auf eine psychische Erkrankung zurückgeht (Randzahl 1). Der Antrag auf Verleihung der Staatsbürgerschaft vom 29. 1. 2025 wurde mit Bescheid der Salzburger Landesregierung vom 19. 2. 2025 abgewiesen, weil die Nachweise nach § 10a Abs 1 StbG fehlten (Randzahl 2); das Landesverwaltungsgericht Salzburg wies die Beschwerde nach mündlicher Verhandlung mit Erkenntnis vom 10. 12. 2025 ab (Randzahl 3). Das amtsärztliche Gutachten hält fest, dass eine multimodale Therapie „medizinisch möglich und unter optimalen Bedingungen auch erfolgversprechend“ ist, die erforderlichen fremdsprachigen Therapieangebote in Österreich aber „nur rudimentär vorhanden“ sind (Randzahl 8); die individuelle Entwicklung sei „prognostisch unsicher“ (Randzahl 9).

## Wertungen des Gerichts

* Ob die Inanspruchnahme einer Therapie dem Beschwerdeführer „in zumutbarer Weise tatsächlich möglich“ ist und mit hinreichender Wahrscheinlichkeit in angemessener Zeit zur Besserung führen kann, **entscheidet der VfGH nicht** (Randzahl 19: im fortgesetzten Verfahren „gegebenenfalls zu ermitteln“). Das Modell führt das als Wertung (letzter Parameter von `ausnahmeVfGH`) mit dem Wert `offen`.
* Ob der Antrag auch aus anderen Gründen abzuweisen wäre (Aufenthalt, Lebensunterhalt, allgemeine Voraussetzungen), steht in der Entscheidung nicht; das Modell nimmt das nicht an.

## Ergebnis

Spruch: Der Beschwerdeführer ist im Recht gemäß Art 7 Abs 1 Satz 3 B-VG, nicht auf Grund seiner Behinderung benachteiligt zu werden, verletzt; das Erkenntnis wird aufgehoben (Randzahl 20). Modell: Die Auslegung des Landesverwaltungsgerichts (`ausnahmeLVwG`: zusätzlich Beweis, dass unter optimalen Bedingungen keine Besserung möglich ist) ergibt `false`, also keine Ausnahme und fehlende Nachweise (`nachweiseErfuellt`, für jeden Weg); das ist die Abweisung des Gerichts. Die Prüfung nach Art 7 Abs 1 Satz 3 B-VG mit der Anknüpfung an die Behinderung, der Unterscheidung (verlangter Zusatzbeweis) und der verneinten Rechtfertigung ist `verboten .satz3`, auch für den Nicht-Staatsbürger (Jedermann). Die Auslegung des VfGH (`ausnahmeVfGH`) ist `offen`, solange die zumutbare, wirksame Therapie nicht festgestellt ist: Ist sie `nein`, ist die Ausnahme `ja`; ist sie `ja`, ist sie `nein`. Die verneinte Rechtfertigung ist keine ausdrückliche Prüfung im Rechtssatz, sondern das Ergebnis der Verletzung; der VfGH erörtert keine Rechtfertigungsgründe.

## Verwendete Module

* `AustrianLawLean.StbG.Verleihung`: `Nachweise`, `nachweiseErfuellt`, `keineNachweise`
* `AustrianLawLean.BVG.Gleichheit`: `Sachverhalt`, `pruefe`, `Merkmal.behinderung`, `Ergebnis.verboten`

## Nicht nachgerechnet

* Ob der Aufenthalt, der Lebensunterhalt und die allgemeinen Voraussetzungen erfüllt sind und welcher Weg gilt (die Entscheidung nennt sie nicht; deshalb nur die Nachweise).
* Der Beweismaßstab und die Beweiswürdigung des Landesverwaltungsgerichts, das Verhältnis zum Gleichheitsvorbringen „Gleichbehandlung von Fremden untereinander“ (Randzahl 4), der Spruch über die Kosten.
* Dass die Ausnahme nur „dauerhaft“ schlechten Gesundheitszustand erfasst: Das Modell übernimmt die Wertung des Rechtssatzes (zumutbare, wirksame Therapie) und hat kein eigenes Feld für „dauerhaft“.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Praxisfaelle.StaatsbuergerschaftBehinderung

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.StbG.Verleihung

/-- Die Auslegung des Landesverwaltungsgerichts (Randzahl 15): Die Ausnahme verlangt zusätzlich den Beweis, dass auch unter optimalen Bedingungen keine Besserung eintritt. -/
def ausnahmeLVwG (derzeitUnmoeglich gutachten optimalBesserungAusgeschlossen : Bool) : Bool :=
  derzeitUnmoeglich && gutachten && optimalBesserungAusgeschlossen

/-- Die Maßgabe des VfGH (Randzahlen 17 und 19): Es zählt, ob eine Therapie dem Beschwerdeführer in zumutbarer Weise tatsächlich möglich ist und mit hinreichender Wahrscheinlichkeit in
    angemessener Zeit wirkt (die Wertung im letzten Parameter). Ist sie es (`ja`), liegt die Ausnahme nicht vor; ist sie es nicht (`nein`), liegt sie vor; sonst offen. Voraussetzung: Die
    Erbringung ist derzeit nicht möglich und ein amtsärztliches Gutachten liegt vor. -/
def ausnahmeVfGH (derzeitUnmoeglich gutachten : Bool) (therapieZumutbarWirksam : Wertung) : Wertung :=
  if derzeitUnmoeglich && gutachten then Wertung.nicht therapieZumutbarWirksam else .nein

/-- **Frage:** Person A kann die Nachweise derzeit nicht erbringen, das Gutachten liegt vor; die Therapie ist „unter optimalen Bedingungen“ erfolgversprechend, aber in Österreich kaum verfügbar. Fehlen mit der Auslegung des Landesverwaltungsgerichts die Nachweise?
    **Antwort:** Ja: Mit dem verlangten Zusatzbeweis (keine Besserung auch unter optimalen Bedingungen) liegt die Ausnahme nicht vor (`ausnahmeLVwG` ist `false`), und für jeden Weg zur Staatsbürgerschaft fehlen die Nachweise (§ 10a Abs 1 StbG); das ist die Abweisung des Landesverwaltungsgerichts. -/
theorem lvwg_weist_ab :
    ausnahmeLVwG true true false = false ∧
    ∀ w, nachweiseErfuellt w { keineNachweise with ausnahme := ausnahmeLVwG true true false } = false := by
  refine ⟨by decide, fun w => ?_⟩
  cases w <;> decide

/-- **Frage:** Ist die Anforderung, auch unter optimalen Bedingungen den Ausschluss einer Besserung zu beweisen, mit Art 7 Abs 1 Satz 3 B-VG vereinbar, auch wenn Person A kein Staatsbürger ist? **Antwort:** Nein: Der VfGH sieht darin eine Benachteiligung auf Grund der Behinderung (Randzahl 17), und das Verbot gilt gegenüber „jedermann“ (Randzahl 12). Im Modell: Anknüpfung an die Behinderung, Unterscheidung (der Zusatzbeweis), vergleichbare Lagen und verneinte Rechtfertigung ergeben `verboten .satz3`; bei offener Rechtfertigung bliebe es `offen`. -/
theorem verbot_art7_satz3 :
    BVG.Gleichheit.pruefe { staatsbuerger := false, anknuepfung := some .behinderung, differenziert := true, vergleichbar := .ja, rechtfertigung := .nein } =
      .verboten .satz3 ∧
    BVG.Gleichheit.pruefe { staatsbuerger := false, anknuepfung := some .behinderung, differenziert := true, vergleichbar := .ja } =
      .offen .rechtfertigung := by
  decide

/-- **Frage:** Liegt nach der Maßgabe des VfGH die Ausnahme des § 10a Abs 2 Z 3 StbG vor? **Antwort:** Offen: Der VfGH entscheidet das nicht, sondern trägt dem Landesverwaltungsgericht auf, zu ermitteln, ob eine Therapie in zumutbarer Weise tatsächlich möglich ist und mit hinreichender Wahrscheinlichkeit in
    angemessener Zeit wirkt (Randzahl 19). Das Modell ist ebenso `offen`; ist die Therapie zumutbar wirksam (`ja`), liegt keine Ausnahme vor, ist sie es nicht (`nein`), liegt sie vor. -/
theorem ausnahme_offen_nach_vfgh :
    ausnahmeVfGH true true .offen = .offen ∧ ausnahmeVfGH true true .nein = .ja ∧ ausnahmeVfGH true true .ja = .nein ∧
    ausnahmeVfGH false true .nein = .nein := by
  decide

end AustrianLawLean.Praxisfaelle.StaatsbuergerschaftBehinderung
