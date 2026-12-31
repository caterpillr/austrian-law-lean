# Semantisches Review vom 29. Dezember 2026: Strafbestimmungen der Landes-Tierzuchtgesetze (Nacharbeit)

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`, unabhängig: Die 14 Fragen wurden zuerst nur am Gesetzestext beantwortet,
dann mit dem Modell verglichen. Ohne Build und ohne RIS-Abruf (lokale Texte).

Gegenstand: `Tierzucht/Strafrahmen.lean`, `Tierzucht/Vergleich.lean`, die sieben `<Land>/Strafen.lean`, `Fragen/Tierzucht.lean`.
Gelesen: die sieben Strafparagraphen, § 19 Sbg. TZG, §§ 8, 16, 17, 22, 58 VStG, `VStG.Zustaendigkeit25` (§ 26 VStG), `VStG.Jugendliche58`,
in den Gesamttexten die Stellen zu Verfall, Beschlagnahme, Versuch, Kosten, Behörden und anhängigen Verfahren.

## Ergebnis

Kein Fund der Klasse 1. 13 von 14 Antworten stimmen mit der eigenen Prüfung überein, eine weicht ab (Fund 1).

## Funde

1. **Klasse 2, `Fragen.Tierzucht.frage_vlbg_verfall`:** Die Frage lautet, ob der *Strafparagraph* den Verfall von vorschriftswidrig
   verwendetem Samen vorsieht. Antwort im Docstring ist „Offen“, richtig ist „Nein“: § 26 Vlbg. TZG nennt keinen. Auch im Gesamttext
   (Fassung 29. 12. 2026) kommt kein Verfall vor, und ohne Anordnung in der Verwaltungsvorschrift gibt es ihn nicht (§ 17 Abs 1 VStG
   regelt nur, was bei angeordnetem Verfall erfasst ist). Der Vorbehalt „andere Vorschrift nicht modelliert“ beantwortet eine
   andere Frage.
2. **Klasse 3, `Tierzucht.Verfall.nichtGeregelt`:** Ein Ausgang für zwei verschiedene Dinge: „Paragraph sieht keinen Verfall vor“ und
   „Tat vor Beginn der Fassung“. Die Antwort zu Fund 1 ist daraus nicht ablesbar.
3. **Klasse 3, `frage_sbg_behoerde`:** Der Satz vergleicht nur den Begründungstext in `SlbgTZG.strafparagraph.behoerde`; er bricht bei
   jeder Umformulierung und beweist über die Zuständigkeit nichts. „Offen“ selbst ist vertretbar (§ 19 Abs 1 Sbg. TZG: „Behörde im
   Sinn dieses Gesetzes“, „soweit nicht anderes bestimmt“; § 26 Abs 1 VStG: nur bei fehlender Bestimmung).

## Punkte des früheren Reviews

Umgesetzt: Versuch nur bei ausdrücklicher Anordnung (Salzburg, Vorarlberg, Wien; `versuchErfasst`), Ersatzfreiheitsstrafe sonst höchstens
14 Tage (`ersatzHoechstTage`), Subsidiarität in allen Ländern (`entfaelltWegenGericht`), Verfall nur für vorschriftswidrig verwendetes
Material, in Tirol auch Samen mit Erbfehlern (`pruefeVerfall`), Salzburger Strafbehörde offen.

## Nicht modellierte Bestimmungen (Stichproben)

* Tirol, Befugnisse der Behörde (vorläufige Beschlagnahme verfallsbedrohten Materials, unschädliche Beseitigung bei Erbfehlern): eigene
  Sicherungsmaßnahmen, ändern weder Strafrahmen noch Verfall.
* Kärnten § 17 Abs 6 (Kosten nach Art. 47 sind im Straferkenntnis vorzuschreiben) und Vorarlberg § 20 Abs 5 (können geltend gemacht
  werden): neben der Strafe, ändern den Rahmen nicht; im Modulkopf als nicht modelliert genannt.
* Übergangsbestimmungen (Kärnten § 21 Abs 10, NÖ § 23 Abs 6, Tirol § 21 Abs 8, Vorarlberg § 27 Abs 8): betreffen Taten vor Beginn der
  Fassung, für die das Modell nicht antwortet.

Keine Rechtsauskunft.

## Erledigung

| Fund | Erledigt |
| --- | --- |
| 1 | `frage_vlbg_verfall` antwortet „Nein“; eigener Ausgang `Verfall.nichtVorgesehen`. |
| 2 | `Verfall.nichtVorgesehen` und `Verfall.nichtGeregelt` (Tat vor der Fassung) getrennt. |
| 3 | `frage_sbg_behoerde` sagt nur noch, dass § 25 keine Behörde nennt (`nenntWert … = false`); die Antwort bleibt „Offen“, gestützt auf den Modulkopf von `SlbgTZG/Strafen.lean`. |

## Frühere Durchsichten desselben Pakets

Zwei Durchsichten vom 29. Dezember 2026 hatten verlangt, die §§ 8, 16 und 22 VStG anzuwenden (statt bei Schweigen
offen zu bleiben), den Verfall auf vorschriftswidrig verwendetes Material zu beschränken (Tirol: auch Samen mit
Erbfehlern) und in Salzburg § 19 Abs 1 Sbg. TZG 2021 zu nennen. Das ist umgesetzt (`Tierzucht/Strafrahmen.lean`).
