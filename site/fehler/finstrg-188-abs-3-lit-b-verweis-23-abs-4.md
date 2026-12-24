---
titel: FinStrG § 188 Abs 3 lit b verweist für die Anrechnung der Vorhaft auf den falschen Absatz
bestimmung: § 188 Abs 3 lit b Finanzstrafgesetz (FinStrG)
art: Verweis auf das falsche Ziel (Gliederung des Ziels später geändert, Verweis nicht nachgezogen)
issue: keines
modul: AustrianLawLean/FinStrG/Entschaedigung.lean
kurz: Wer nach einem Finanzstrafverfahren für Haft entschädigt werden will, bekommt nichts für Tage, die schon auf eine Strafe angerechnet sind. Der dafür genannte Absatz regelt aber die Höhe der Geldstrafe.
---

## Wortlaut

* **§ 188 Abs 3 lit b FinStrG** (`NOR40123260`): Der Anspruch auf Entschädigung ist ausgeschlossen, „soweit eine Anrechnung der Vorhaft (§ 23 Abs. 4) auf eine Strafe erfolgt ist“.
* **§ 23 Abs 4 FinStrG** (`NOR40216012`): „Bei Finanzvergehen, deren Strafdrohung sich nach einem Wertbetrag richtet, hat die Bemessung der Geldstrafe mit mindestens einem Zehntel des Höchstmaßes der angedrohten Geldstrafe zu erfolgen.“
* **§ 23 Abs 5 FinStrG:** Verwahrung und Untersuchungshaft „sind auf die Strafe anzurechnen“.

## Was ungereimt ist

§ 23 Abs 4 rechnet keine Haft an, er regelt die Mindesthöhe der Geldstrafe. Gemeint ist Abs 5. Das zeigen die Worte „Anrechnung der Vorhaft“ vor der Klammer und die frühere Fassung. Am Ergebnis ändert der Verweis nichts.

## Fassungsgeschichte

* **1. Jänner 1976:** § 188 Abs 3 lit b (`NOR12043218`) nennt § 23 Abs 4. Bis 4. Juni 2004 stand die Anrechnung der Vorhaft dort (`NOR12054010`); der Verweis war richtig.
* **5. Juni 2004:** Ein neuer Abs 4 über die Untergrenze der Geldstrafe wurde eingeschoben, die Anrechnung wurde Abs 5 (`NOR40051964`). § 188 blieb, wie er war.
* **1. Jänner 2011:** § 188 wurde neu gefasst (BGBl. I Nr. 104/2010). Der falsche Verweis steht auch in der neuen Fassung.

## Aussage der Materialien

Die Erläuterungen zur Regierungsvorlage 874 BlgNR XXIV. GP (zu Z 51 und 52) erklären die Neufassung des § 188, sprechen den Verweis aber nicht an. Die Materialien zur Novelle 2004 sind nicht gelesen.

Rechtsprechung: keine gefunden (RIS am 24. Dezember 2026, Norm § 188 FinStrG: VwGH, Justiz und VfGH ohne Treffer). Das Bundesfinanzgericht ist nicht durchsucht.

## Was das Modell tut

`zuEntschaedigendeTage` in `FinStrG.Entschaedigung` liest den Verweis als § 23 Abs 5 und zieht angerechnete Hafttage ab. Die Anrechnung selbst steht in `FinStrG.Bemessung` (`haftAnrechenbar`).
