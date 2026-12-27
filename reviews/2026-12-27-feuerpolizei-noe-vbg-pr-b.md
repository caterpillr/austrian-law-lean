# Review feuerpolizei-noe-vbg, Teil B (NÖ Feuerbeschau, Brandfall, Fragen)

**Inoffiziell, keine Rechtsauskunft.**

Gelesen: §§ 12, 14 bis 18, 20, 22, 24, 26, 27, 29 bis 31, 87 NÖ FG 2015 und §§ 2 bis 6, 29, 58, 59 der Vorarlberger Feuerpolizeiordnung
(Zwischenspeicher). Die LVwG-Zitate sind nicht geprüft (kein Entscheidungstext im Zwischenspeicher, keine Abfrage).

## Funde

1. **K1** `NOeFwG/Feuerbeschau.lean`, `naechsteBis`/`fristGewahrt`: `letzte = none` endet immer am 31.12.2020, auch für ein 2022 errichtetes
   Haus; `fristGewahrt none ⟨2026,1,1⟩ = some .nein`, obwohl es das Bauwerk im Zeitraum nicht gab. § 14 Abs 1: „Die Brandsicherheit von
   Bauwerken ist mindestens einmal innerhalb von 10 Jahren zu überprüfen.“ § 87 Abs 1 sagt nichts über neue Bauwerke. Vorschlag:
   Errichtung als Eingabe; bei Errichtung nach dem 1.1.2011 ohne Beschau `offen` (Zählung ab 2011 oder ab Errichtung), jedenfalls nie
   `nein` vor Ablauf von zehn Jahren ab 2011 bzw. Errichtung, ohne die Lesart zu nennen.
2. **K1** ebd., `zutrittZuGestatten`: Eine Nachbeschau (§ 15 Abs 4) ist nicht ausdrückbar. Mit `anlassbeschau = false` und kurzer
   Ankündigung kommt `nein`, obwohl die Zwei-Monats-Verständigung in § 15 Abs 1 nur für die Beschau genannt ist und der Kopf selbst
   sagt, dass Mitwirkungspflichten bei einer ordnungsgemäß angeordneten Nachbeschau gelten (LVwG-S-533/001-2025). Vorschlag: Art der
   Beschau als Eingabe; Nachbeschau ohne zwei Monate höchstens `offen`.
3. **K2** `NOeFwG/Brandfall.lean`, `brandfallPflichtVerletzt`: festes `nein`, wenn lit a bis d erfüllt sind. § 26 Z 1: „die erforderlichen
   Sofortmaßnahmen ... zu treffen, insbesondere a) ... d)“. Die Liste ist nicht abschließend. Vorschlag: Eingabe
   `sonstigeErforderlicheMassnahmen` (Wertung).
4. **K2** ebd., `geraetePflicht`: Ob „bis zu vier oberirdischen Geschoßen“ auch Wohngebäude begrenzt, ist offen; grammatisch kann die
   Grenze nur zur Büronutzung gehören („Gebäude für Wohnzwecke oder Gebäude mit Büronutzung bzw. büroähnlicher Nutzung bis zu vier
   oberirdischen Geschoßen“). Das Beispiel mit 5 Geschoßen gibt `ja`. Vorschlag: Wohnen und Büro trennen; Wohnen über vier: `offen`.
5. **K3** `Feuerbeschau.lean`, `behebungsbescheid` (`@key p15/abs2`): § 15 Abs 2: „Ist für die Behebung eines Mangels oder Missstandes eine
   andere Behörde zuständig, hat der Rauchfangkehrer dieser das Ergebnis der Überprüfung bekannt zu geben.“ Der Bescheid betrifft nur
   „feuerpolizeiliche Mängel“. Die Funktion gibt auch bei Zuständigkeit etwa der Baubehörde `true`; Sätze 3 und 4 gelten durch den
   Schlüssel als erfasst, sind es aber nicht. Vorschlag: Eingabe „feuerpolizeilicher Mangel“, Schlüssel auf Sätze eingrenzen.
6. **K3** `Brandfall.lean`, `einsatzleiterDarf` (`@key p31/t1`): „Er hat davon die Gemeinde zu verständigen.“ fehlt. Ebenso
   `geraetePflicht`: „nach Anhörung des Feuerwehrkommandanten“ fehlt als Eingabe oder Annahme.
7. **K3** ebd., `gemeindeDarfRaeumen`: § 29 Z 2 verlangt die Erforderlichkeit „auf Grund ihrer örtlichen Lage oder ihres baulichen
   Zustandes“; Parameter und Docstring von `zumSchutzNoetig` nennen das nicht. Vorschlag: in Name oder Docstring aufnehmen.
8. **K3** Prüfblatt, „ohne Wirkung“/nicht modelliert: § 20 Abs 2 ist eine Pflicht des Eigentümers („hat die erfolgte Überprüfung und
   Kehrung mit Datum und Uhrzeit durch seine Unterschrift zu bestätigen“) und ein Anspruch auf die Ergebnisse. § 12 ist eine klare
   Pflicht („sind ständig freizuhalten“). Vorschlag: modellieren oder mit tragendem Grund als `@nicht-modelliert` führen. § 6 und
   Vbg § 1 lagen nicht vor.
9. **K2** `Fragen/Feuerpolizei.lean`, `auto_im_weg`: Das feste „Ja“ setzt voraus, dass schon das Stehenlassen eines vorher geparkten
   Autos ‚Behindern‘ ist, auch ohne Kenntnis oder Möglichkeit, es wegzufahren. § 26 Z 2 sagt „alles zu unterlassen“. Vorschlag: die
   Annahme nennen („ich könnte es wegfahren und lasse es stehen“).
10. **K4** ebd.: `installateur_gas` beginnt nicht mit Ja/Nein/Offen („Die Gasfeuerstätte selbst ja“). Vorschlag: „Ja, aber nur die
    Gasfeuerstätte selbst ...“.
11. **K4** ebd.: `selbst_kehren`, `stillgelegter_kessel`, `auto_im_weg`, `feuerloescher_wohnhaus` nennen in Frage und Antwortbeginn kein
    Land (nur „NÖ FG 2015“ oder das Gericht). Vorschlag: „in Niederösterreich“ in die Frage.
12. **K4** ebd., `rauch_ohne_einsatz`: „Nein“ und „der Versuch ist strafbar“ ohne Erklärung. Vorschlag: „Versuch nur, wenn Sie
    Feuerwehrmaßnahmen zumindest in Kauf genommen haben“; dazu, dass § 1 (über § 58 Abs 1 lit a) nicht geprüft ist.
13. **K4** `Brandfall.lean`, Lesart zu § 26 Z 1 lit a: „dann ist `verstaendigt` als erfüllt anzugeben oder nicht“ sagt nichts, und der
    erste Halbsatz entscheidet, was der zweite offenlässt. Vorschlag: „Ob eine schon erfolgte Alarmierung befreit, ist offen; die
    Eingabe `verstaendigt` entscheidet der Anwender.“

## Ohne Fund
Grenztage zu `wechselZulaessig`, `verstaendigungRechtzeitig`, `kostenpflicht` (48 Stunden), `entschaedigungBegehrbar`;
`nachbeschauNoetig`, `anzeigePflicht`, `gemeindeAuftrag`; Fragen zu Heizöl, schliefbarem Rauchfang und stillgelegtem Kessel.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Behoben: `fristGewahrt` hat die Eingabe `errichtet`; bei Errichtung nach dem 1. Jänner 2011 ohne Beschau bis 31. 12. 2020 `ja`, nach zehn Jahren ab Errichtung `nein`, dazwischen `offen`. |
| 2 | Behoben: Eingabe `Beschauart`; Nachbeschau ohne Bescheid `offen`. |
| 3 | Behoben: Eingabe `sonstigeGetroffen`. |
| 4 | Behoben: Nutzung getrennt; Wohngebäude über vier Geschoße höchstens `offen`, Lesart im Kopf. |
| 5 | Behoben: Eingabe `feuerpolizeilich`; Schlüssel auf Satz 5, Sätze 3 und 4 als nicht modelliert. |
| 6 | Behoben: `einsatzleiterVerstaendigungErfuellt`; die Anhörung des Feuerwehrkommandanten ist im Kopf als Annahme genannt. |
| 7 | Behoben: Parameter `lageOderZustandErfordert` und Docstring. |
| 8 | Behoben: `bestaetigungErfuellt` (§ 20 Abs 2 Satz 1) und `fluchtwegeErfuellt` (§ 12). |
| 9 | Behoben: Die Antwort nennt die Annahme und den ungeprüften Fall. |
| 10, 11, 12 | Behoben in den Fragen. |
| 13 | Behoben: Lesart neu gefasst. |

## Nachprüfung

Funde 1 bis 13 sind in der Sache gelöst; `Fragen.Feuerpolizei` mit den Importen baut mit `--wfail`. Offen sind zwei Textfehler:

* **K4** `NOeFwG/Feuerbeschau.lean`, Lesart ‚Zehn Jahre‘: Der neue Satz zur Errichtung steht vor „Fällt dieser Tag auf einen Samstag ...“,
  „dieser Tag“ hat damit keinen Bezug mehr. Vorschlag: den Errichtungssatz ans Ende des Punkts stellen.
* **K4** `Fragen/Feuerpolizei.lean`, `rauch_ohne_einsatz`: „Nein, wenn Sie keinen Feuerwehreinsatz auslösen wollten“ passt nicht zum
  Folgesatz (auch Inkaufnehmen genügt). Vorschlag: „Nein, wenn Sie einen Einsatz weder wollten noch in Kauf genommen haben“.
