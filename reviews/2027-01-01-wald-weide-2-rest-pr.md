# Zweite Prüfung: NÖ WWSG 1980 und K-LFG 1979

Zuerst Fragen und Gesetzestext beantwortet, dann Modell und frühere Prüfung gelesen. Nichts gebaut, kein Code geändert. Pfade unter `AustrianLawLean/`.
Klasse 1: 0. Klasse 2: 5. Klasse 3: 6.

## Klasse 2

1. `NOeWWSG/Elementarholz.lean:67` (und die Zeile in `site/module.md`): Die Modultabelle nennt `meldung_nie_nein`. Diesen Satz gibt es nicht mehr (bei der letzten Korrektur entfallen).
   Kleinste Korrektur: durch `meldung_andere_bauten` ersetzen und `site/module.md` neu erzeugen.
2. `NOeWWSG/Elementarholz.lean:47` und `:99`: Lesart 2 sagt, ein Rücken des Fristendes sei offen, das Ergebnis liege „zwischen dem rechnerischen und dem verschobenen Tag“ auf `offen`.
   `rechtzeitigAvgOderArt5` gibt aber bei Ende am Samstag oder Sonntag am Montag `ja` (beide Regeln rücken); `offen` nur, wo AVG und Art 5 EuFrÜb auseinandergehen.
   Beispiel: Heimgut, Ereignis 2. 1. 2027, Ende Samstag 30. 1., Meldung 1. 2.: Modell `ja`. Zudem sagt Lesart 2 selbst, die Meldung gehe an eine Privatperson, rechnet aber mit AVG/EuFrÜb.
   Kleinste Korrektur: Lesart 2 und Docstring an die Funktion anpassen (am nächsten Werktag `ja`, als Lesart; § 903 ABGB nennen), oder dort wirklich `offen` geben; Beispiel ergänzen.
3. `Fragen/WaldWeideNoeKrnt.lean:26`: „**Antwort:** Nein.“ Die Frage nennt die Gesamtfläche nicht. Der Text befreit nur, wenn die Fläche auch nicht „ein Fünftel der Gesamtfläche der berechtigten Liegenschaft übersteigt“;
   bei unter 7 500 m² ist die Genehmigung nötig. Der Satz setzt 9 000 m² ein. Kleinste Korrektur: „Die Liegenschaft hat 9 000 m²“ in die Frage.
4. `Fragen/WaldWeideNoeKrnt.lean:60` und `:66`: (a) „Eine Ausnahme nach § 2 K-LFG gibt es nur in besonders begründeten Fällen“. § 2 Abs 4: „Vom Teilungsverbot nach Abs. 1 sind Teilungen ausgenommen, auf die die Voraussetzungen des § 15 des Liegenschaftsteilungsgesetzes zutreffen“, ohne besonderen Fall.
   Korrektur: „Eine Bewilligung … nur in besonders begründeten Fällen; bestimmte Teilungen nach § 15 LiegTeilG sind vom Verbot ausgenommen (§ 2 Abs 4)“.
   (b) Zeile 66: „Das Mindestausmaß … gilt nur bei einer Breite von mindestens 40 m“ steht als Gesetzesinhalt da, ist aber eine Lesart. Nach der anderen erreicht ein 39 m breites Stück mit 5 000 m² das Mindestausmaß nicht (verboten).
   `offen` kann bleiben; Antwort und Lesart 3 (`KrntLFG/Teilung.lean:72`) sollen die Gegenlesart nennen.
5. `Fragen/WaldWeideNoeKrnt.lean:72` („Holz aus einer Bringung ist ausgenommen“), ebenso `KrntLFG/Wildbach.lean:41`: Der Text nimmt nur „Holzlagerungen im Zuge von Bringungen“ aus.
   Holz, das aus einer Bringung stammt und danach am Ufer liegen bleibt, ist nicht schon deshalb ausgenommen. Korrektur: „Holzlagerungen im Zuge einer Bringung sind ausgenommen“.

## Klasse 3

6. `Fragen/WaldWeideNoeKrnt.lean:39, 46, 53`: „Ja, …“ auf „Bis wann …?“ und „Wie hoch …?“. `:72`: „Ja, wenn …“ auf „Ist das verboten?“, obwohl die Frage die Bedingung offen lässt (besser „Das ist offen: Ja, wenn …“; die Fragen 39 bis 53 auf „Ob“ umstellen).
7. `NOeWWSG/Holzpreis.lean:36, 38`: Lesart 1 und 2 sagen, nach dem Jahrestag bzw. bei außerordentlichen Verhältnissen sei die Zulässigkeit „nicht gesagt“; `preisantragZulaessig` gibt dort `ja` (bei geänderten Verhältnissen). Prosa anpassen.
8. `NOeWWSG/Holzpreis.lean:70`: „auf Antrag der Berechtigten oder Verpflichteten“ ist weder Eingabe noch Annahme (in K-LFG § 2 wurde `antrag` ergänzt). Als Annahme nennen.
9. `NOeWWSG/Strafe.lean:98`: „beidseitig geprüft mit dem Tag davor“, der Satz `strafe_bis_2150` prüft nur den 2. 1. 2027 (der Vortag steht in `strafrahmen_vor_2018`). Klammer streichen.
10. `NOeWWSG/Elementarholz.lean`: § 37 Abs 1 Satz 4 („Gleichzeitig ist die beanspruchte Holzmenge … anzugeben“) ist weder gerechnet noch unter ‚Nicht modelliert‘; Frage und Antwort zur Meldung nennen ihn nicht.
11. `Fragen/WaldWeideNoeKrnt.lean:32`: Bei einer Differenz zwischen einem Viertel und der Hälfte heißt es am Ende „das ist offen“; dort verlangt § 19 Abs 3 für die höhere Ausgleichung die Zustimmung. „§ 22 sagt dazu nichts“ genügt.

## Ohne Befund

Grenzen 2 000 m², ein Fünftel, 1 ha, 40 m; Viertel, Hälfte, Zweifaches (Richtungen); § 26 Z 1 bis 3; vier Wochen samt Schaltjahr; § 38 Abs 1 Z 1 und 2; § 50 Tatbestände, Subsidiarität, 2 150 Euro; § 4 Abs 2 (beide Ausschlüsse); § 15 Abs 2; Geltungstage.
Die Korrekturen der früheren Prüfung sind im Code vorhanden (bis auf die Folge in Fund 1); Nr. 3 dort blieb bewusst `offen` (siehe Fund 4 b).

## Erledigung

1. Behoben: Modultabelle nennt `meldung_andere_bauten`.
2. Behoben: Lesart 2 folgt der Funktion; Beispiel mit Fristende am Samstag.
3. Behoben: Gesamtfläche in der Frage.
4. Behoben: § 2 Abs 4 genannt; Gegenlesart zur Breite unter 40 m in Antwort und Lesart.
5. Behoben: „Holzlagerungen im Zuge einer Bringung“.
6. Behoben (Fragen so gestellt, dass Ja oder Offen antwortet).
7., 8., 9., 10., 11. Behoben.
