# Review: Mandate und Gemeindeorgane Steiermark und Burgenland, 27. 12. 2026

Geprüft: `StmkGO/Mandate.lean`, `StmkGO/Kontrolle.lean`, `BgldGO/Mandate.lean`, `BgldGO/Kontrolle.lean`, `Fragen/Gemeindeorgane.lean`.
Vorgehen: zuerst nur Normtext und Fragen beantwortet, dann mit dem Code verglichen. Nur gelesen, nichts gebaut.
Die wörtlichen Zitate der vier Modulköpfe stehen so im Normtext. Keine Rechtsauskunft.

## Klasse 1: falsches Ergebnis

**1. `BgldGO.Kontrolle.aufloesungPflicht`, Frage `frage_bgld_aufloesung_pflicht`.** § 93 Abs 1 Satz 2 verlangt die Auflösung nur,
„wenn durch den Verzicht auf Mandate, allenfalls in Verbindung mit dem Enden von Mandaten aus anderen Gründen, die nicht mit
Ersatzmitgliedern gemäß § 91 Gemeindewahlordnung 1992 besetzt werden“, die Zahl unter die Hälfte sinkt. Die Funktion kennt nur
die Zahl der verbleibenden Mitglieder. Gegenbeispiel: 9 von 19 besetzt, kein einziger Verzicht (nur Todesfälle oder
Wählbarkeitsverlust), oder die Sitze werden noch mit Ersatzmitgliedern besetzt: `some true`, richtig ist keine Pflicht nach
Satz 2 (Satz 1 „kann“ bleibt möglich). Die Frage sagt nichts von einem Verzicht und antwortet „Ja“. Das Zitat im Kopf nennt die
Bedingung, das Modell lässt sie fallen. Vorschlag: Eingaben „mindestens ein Verzicht“ und „nicht nachbesetzbar“, Frage ergänzen;
§ 93 Abs 1 Satz 1 unter „Nicht modelliert“ nennen (er fehlt dort).

## Klasse 2: fehlende Bedingung oder irreführend

**2. `StmkGO.Kontrolle.misstrauenObmann`.** § 86a Abs 4 erlaubt das Misstrauen nur gegen den Obmann, „der durch sein Verhalten
Gesetze oder Verordnungen verletzt hat“. Die Bedingung fehlt als Eingabe, im Docstring und im Zitat. `misstrauenObmann … 4 5 5`
ergibt `ja` auch ohne jede Rechtsverletzung.

**3. `StmkGO.Mandate.pflichtvorschlag`.** § 23 Abs 2 gilt „In der konstituierenden Sitzung“. Die Funktion und der Docstring
kennen das nicht. Bei einer späteren Bürgermeisterwahl (§ 31 Abs 3, § 32 Abs 3) antwortet sie bei absoluter Mehrheit `ja`,
obwohl der Absatz dort keine Vorschlagspflicht anordnet.

**4. Weigerung ohne „trotz Aufforderung“ (`StmkGO.Mandate.weigerungFingiert`, `BgldGO.Mandate.weigerungFingiert` und
`mandatVerloren`, Frage `frage_stmk_drei_sitzungen`).** § 29 Abs 1 lit g und § 19 Abs 1 Z 5 verlangen, dass sich das Mitglied
„ohne triftigen Entschuldigungsgrund trotz Aufforderung weigert“. Die Fiktion ersetzt die Weigerung, nicht die Aufforderung.
Weder Kopf noch Docstrings noch die Antwort („Das Mandat verliert man aber erst durch einen Bescheid“) nennen sie. Wer
`weigerungFingiert = ja` als `grund` in `mandatVerloren` einsetzt, erhält mit Bescheid „verloren“ ohne Aufforderung.

**5. `BgldGO.Kontrolle.Beteiligter` und `befangen`.** Es fehlen aus § 49 Abs 1 Z 2 „ihres Mündels oder Pflegebefohlenen“ und aus
Z 1 lit e „Kinder und Enkel einer dieser Personen im Verhältnis zur anderen Person“ (Lebensgemeinschaft). Der Docstring von
`nahe` zählt ohne sie auf und nennt Z 1 und 2 als abgedeckt. Wer das Kind der Lebensgefährtin oder ein Mündel als `andere`
eingibt, bekommt `nein`.

**6. `…Zulaessig`/`…Bestellbar`/`…Gueltig` sagt mehr, als geprüft ist.** `befristetZulaessig` und `karenzZulaessig` prüfen nur die
Dauer; der Zweck (Kind bis zum vollendeten dritten Lebensjahr oder Pflege nach § 20 Abs 7) ist Voraussetzung und fehlt. Für
§ 29 Abs 2a steht das unter „Nicht modelliert“, für § 32a nicht. Die Frage `frage_stmk_verzicht_dauer` nennt „wegen Ihres Kindes“,
die Antwort nennt die Altersgrenze nicht. `wahlvorschlagGueltig` prüft nur die Unterschriftenzahl (Schriftform und § 20 Abs 7,
Verwandtschaft, fehlen; § 20 Abs 7 steht auch nicht unter „Nicht modelliert“). Vorschlag: Eingabe für den Zweck oder Namen wie
`…DauerZulaessig`, `unterschriftenReichen`.

## Klasse 3

**7. `StmkGO.Mandate.pflichtvorschlag`, Listenerste ohne österreichische Staatsbürgerschaft.** Ergebnis `offen`, Docstring „sagt
der Text nichts“. Die Frage der Funktion ist aber, ob die Listenerste vorgeschlagen werden muss, und „sofern diese die
österreichische Staatsbürgerschaft besitzt“ ist eine notwendige Bedingung: `nein`. Offen ist nur, wen die Partei sonst
vorschlagen muss.

**8. `BgldGO.Kontrolle.befangen`, `nurGruppe`.** `nurGruppe = true` schlägt auch `sonstigerGrund = ja` (Z 3 Bevollmächtigte,
Z 4 Mitwirkung in unterer Instanz, Z 5). § 49 Abs 3 betrifft das Beteiligtsein an der Sache, nicht diese Gründe; das Beispiel
`befangen … .nahe true .ja = some .nein` legt die Lesart fest, ohne sie zu nennen. Vorschlag: nur die Z 1 und 2 ausschalten
oder die Lesart ausweisen.

**9. Docstring zum Beispiel § 103 Abs 4 (`StmkGO/Kontrolle.lean`).** „sechs Monate nach der Auflösung am 4. Jänner 2027 sind der
5. Juli 2027“. Im Modell ist der 5. Juli `offen` (Ende zwischen Sonntag, 4. Juli, und 5. Juli); das Beispiel prüft 4. Juli (`ja`)
und 6. Juli (`nein`), den 5. gar nicht. Satz berichtigen und `offen` am 5. Juli als Beispiel ergänzen.

## Klasse 4

10. `StmkGO/Kontrolle.lean`, „Nicht modelliert“: „§ 101c Abs 6“ gibt es nicht (§ 101c hat fünf Absätze).
11. Ebenda fehlen unter „Nicht modelliert“ aus § 86a Abs 4: keine Wiederwahl des abgesetzten Obmanns, Übergang des
    Vorschlagsrechts bei schriftlichem Verzicht oder Ausscheiden der Partei.
12. `anwendbarerAbsatz`: `some 4` auch dort, wo Abs 4 nichts bestraft (Z 2 erster Fall, Z 3 und 4 verlangen Vorsatz; Personen
    ohne Mandat bei `false`). Der Docstring setzt einen Tatbestand des Abs 4 voraus; das gehört auch zur Antwort.
13. `BgldGO.Kontrolle.vorschlaege` nennt bei nur einer Gemeinderatspartei eine „zweitstärkste“; `pruefungsausschussFaehig`
    prüft nicht „aus seiner Mitte“. Beides als Annahme nennen.
14. `StmkGO.Mandate.vertretungsbuergermeisterWaehlen`: § 31 Abs 4 spricht vom Verzicht „auf sein Mandat“ nach § 32a, § 32a Abs 1
    vom Funktionsverzicht. Die Gleichsetzung (auch für Bürgermeister ohne Mandat) ist eine nicht genannte Lesart.

## Ohne Befund

Staffeln und Grenzen (§ 15 beider Gesetze), § 20 Abs 1 und 3, § 22 Abs 2 bis 4 und 6, § 23 Abs 4, § 29 Abs 2, die Fristgrenzen
des befristeten Verzichts, § 101c Beträge, § 103 Abs 1 und 6, § 15a samt § 99 Abs 15 (nach dem RIS-Enddatum `none`), § 16 Abs 2,
§ 32 Abs 3, § 92a, § 93 Abs 2 und 6 (mit ausgewiesener Lesart).

## Prüfblatt und Rechtsprechung

* Nachgelesen: § 28 (für § 86a Abs 3 ohne Wirkung), § 55 (Bewilligungen betreffen die Eingabe „unentschuldigt“), § 56 Stmk GdO
  (Beschlussfähigkeit, andernorts modelliert): Einstufung bestätigt.
* Ungenau ist der Satz im Prüfblatt zu COVID („alle Stichtage … nach 2020 oder betreffen keine Frist“): `neuwahlAusschreibungRechtzeitig`
  (ab 2019 bzw. 2017) und die Fristen nach § 20 (ab 2010) reichen über 2020. Die Modulköpfe weisen die Sonderregeln als nicht
  modelliert aus.
* Abfrage wiederholt (`judikatur "Stmk GdO 1967 §103" --gericht Vwgh`): 11 Treffer wie angegeben; X05 und X06 aus 93/01/0670 sind
  wörtlich richtig zitiert.

## Erledigung

| Fund | Erledigt |
|---|---|
| 1 | `BgldGO.Kontrolle.aufloesungPflicht` hat die Eingabe durchVerzicht; Frage nennt Verzichte und fehlende Ersatzmitglieder; § 93 Abs 1 Satz 1 unter Nicht modelliert. |
| 2 | `misstrauenObmann` nimmt die Gesetzesverletzung als Wertung. |
| 3 | `pflichtvorschlag` nimmt die konstituierende Sitzung; sonst offen. |
| 4 | `weigerungFingiert` (beide Länder) verlangt die Aufforderung; Frage angepasst. `mandatVerloren` nimmt den Grund als Wertung des Aufrufers. |
| 5 | `Beteiligter` um Kinder und Enkel des Lebensgefährten sowie Mündel und Pflegebefohlene ergänzt. |
| 6 | Umbenannt in `verzichtDauerErfuellt`, `karenzDauerErfuellt`, `unterschriftenGenuegen`; Zweck und § 20 Abs 7 unter Nicht modelliert. |
| 7 | Ohne österreichische Staatsbürgerschaft `nein`. |
| 8 | `befangen`: nur Gruppe mit sonstigem Grund ist offen; als Lesart im Kopf. |
| 9 | Docstring berichtigt, 5. Juli 2027 im Beispiel geprüft. |
| 10, 11 | Abschnitt Nicht modelliert berichtigt. |
| 12 | Umbenannt in `zuPruefenderAbsatz`, Grenze im Docstring. |
| 13 | `vorschlaege` nimmt die Parteienzahl; `pruefungsausschussFaehig` die Mitgliedschaft im Gemeinderat. |
| 14 | Lesart im Kopf von `StmkGO.Mandate`. |
