# Review: Pflichtschulgesetze Salzburg (10000901) und Steiermark (20000173), §-Auswahl

Unabhängige semantische Prüfung, 30. 12. 2026. Nur gelesen, kein Build, keine RIS-Abfrage. Klassen: 1 falsches Ergebnis oder falsche Lesart, 2 nicht markierte Lesart oder fehlende Bedingung, 3 Prosa, 4 Kleinigkeit. S = `SbgSchOAG/Sprengel`, A = `SbgSchOAG/Schulsachaufwand`, B = `StmkPflSchErhG/Beitraege`, G = `…/Gastschulbeitraege`, F = `Fragen/PflichtschulenLaender`.

## Klasse 1
1. **S `bewilligungFiktiv`, `fiktion_gesperrt_bei_untersagungsgrund`, `bewilligungFiktiv_beispiel_untersagt`, Befund 4; F `frage_salzburg_schweigen_bewilligt`.** § 35a Abs 4: „Liegt eine Zustimmung gemäß Abs 1 Z 1 vor, gilt die Bewilligung als erteilt, wenn die Bildungsdirektion nicht innerhalb der Frist des Abs 5 den sprengelfremden Schulbesuch untersagt.“ Modell: Steht ein Untersagungsgrund fest, gilt sie nicht; ist er offen, `offen`. Eigene Antwort: Die Fiktion hängt nur an Zustimmung und Ausbleiben der Untersagung. Ein Grund verpflichtet die Behörde zur Untersagung („hat … zu untersagen, wenn“); schweigt sie trotzdem, gilt die Bewilligung. Beispiel Überfüllung, drei Monate Schweigen: Modell `nein`, Text ja. Die Gründe gehören in eine eigene Funktion „hat zu untersagen“.
2. **B `vorschreibungRechtzeitig`, `vorschreibung_grenze`.** § 37 Abs 1: „… haben bis 30. November jeden Jahres … vorzuschreiben“. Modell: jeder spätere Tag, auch Jahre später, ist `offen`; „Ein `nein` gibt es hier nicht“. Eigene Antwort: Offen ist höchstens eine Verschiebung bis zum nächsten Werktag, und das nur, wenn der 30. 11. kein Werktag ist. Der 30. 11. 2027 ist ein Dienstag, also ist der 1. 12. 2027 verspätet.
3. **B, derselbe Docstring.** „für die voraussichtlichen Schulerhaltungskosten des folgenden Kalenderjahres“. Modell: „rechtzeitig … für das Jahr `jahr`“ mit Ende 30. 11. `jahr`. Eigene Antwort: Für das Beitragsjahr 2027 endet die Frist am 30. 11. 2026; `jahr` ist das Jahr der Vorschreibung und so zu benennen.
4. **G Befund 1.** § 35 Abs 2: „Die Vorschreibung und Entrichtung von Gastschulbeiträgen entfällt, sofern mit der Hauptwohnsitzgemeinde eine Vereinbarung gemäß § 30 Abs. 5 abgeschlossen ist.“ Befund: entfällt „nur die Vorschreibung“. Eigene Antwort: falsch, auch die Entrichtung entfällt.
5. **F `frage_steiermark_gastschulbeitrag`.** § 35 Abs 1 Z 2: „Schulpflichtige lediglich zum Schulbesuch innerhalb des Schulsprengels wohnen“. Die Frage sagt nur „Hauptwohnsitz außerhalb … und besucht dort nur die Schule“, nicht, dass das Kind im Sprengel wohnt; Antwort „Ja“. Eigene Antwort: Wer von außerhalb pendelt, erfüllt Z 2 nicht. „wohnt dort nur zum Schulbesuch“ gehört in die Frage. Beiträge gehen an den Erhalter, nicht „an die Schule“.

## Klasse 2
6. **A `anspruch40a`, Z 1.** „für die ein sonderpädagogischer Förderbedarf festgestellt wurde und die eine außerhalb des eigenen Schulsprengels liegende allgemeine Schule deshalb besuchen, weil …“. Modell: nur die Wertung `foerderungNichtGleich`; `.ja` ohne festgestellten Förderbedarf gibt Anspruch. Eigene Antwort: Förderbedarf und Besuch einer allgemeinen Schule außerhalb des Sprengels sind eigene Eingaben.
7. **A `anspruch40a`, Z 2; F `frage_salzburg_ausschluss_anspruch`.** „… ausgeschlossen wurden und deshalb eine außerhalb des eigenen Schulsprengels liegende allgemeine Schule besuchen.“ Modell: der Ausschluss allein genügt. Der Besuch (allgemeine Schule, außerhalb, deshalb) fehlt; die Frage nennt nur „andere Gemeinde“.
8. **S `aufnahme`, `aufnahme_pflicht_beispiel`.** § 35a Abs 1: „Die Aufnahme … dessen Aufnahme in die Schule auch nicht abgelehnt werden darf (§ 23 Abs 2 Z 2), bedarf 1. der Zustimmung … und 2. der Bewilligung“; § 23 Abs 2 Z 3 erlaubt die Ablehnung ohne Zulassung. Modell: `pflicht` ohne Zustimmung und Bewilligung. Eigene Antwort: Auch bei lit a/b braucht es beides; Z 3 steht in Spannung zum „sind … aufzunehmen“. Das ist als Lesart zu nennen. Der Kopf verweist für Z 3 auf „Befunde“, dort steht nichts.
9. **S Kopf „Modelliert: § 35a Abs 1 bis 5“.** Zu Abs 1 (beides nötig), Abs 2 (Antrag) und Abs 3 Satz 2 und 3 (Einstellung, Bescheidantrag binnen zwei Wochen) gibt es keine Definition. Die Fiktion setzt auch keinen Antrag voraus. Modellieren oder unter „Nicht modelliert“ nennen.
10. **A `beitragNeueGemeinde`.** § 40b Abs 1 nennt nur, wann Beiträge zu leisten sind. Modell: `some false` ohne Wechsel oder für andere Kinder, aber `none` vor der Aufnahme. Der Umkehrschluss `some false` für andere Kinder ist nicht markiert.
11. **B `gewichteterZaehler`.** § 30 Abs 3: „Ist eine Gemeinde zu mehreren Schulen eingeschult, so ist nur der dem jeweils eingeschulten Bevölkerungsteil entsprechende Teil der Finanzkraft zugrunde zu legen.“ Weder Eingabehinweis noch „Nicht modelliert“.
12. **G `kopfquote`.** § 30 Abs 5: „Die Abs. 1 bis 4 dieser Bestimmung und § 35 Abs. 2 und 3 gelangen in diesen Fällen nicht zur Anwendung.“ Die Kopfquote hat keine Eingabe zur Vereinbarung und keinen Hinweis darauf.
13. **G Rechtsprechung.** LVwG 70.6-464/2025-13 (27. 5. 2025) entscheidet gerade § 35 Abs 1 Z 1 (Zustimmung nach Wohnsitzwechsel; § 23 Abs 4) und liegt im Auszug vor. Der Kopf nennt nur LVwG 70.35-992/2023. Lesen oder als ungelesenen Treffer nennen (B nennt ihn).

## Klasse 3
14. **S Befund 1** belegt „Ohne Bewilligung kein Besuch, auch mit Zustimmung nicht“ mit `fiktion_braucht_zustimmung`; der Satz beweist nur: ohne Zustimmung keine Fiktion.
15. **B Kopf:** Frühere Fassung von § 30 ab „4. November 2004“; laut Index ab 12. November 2004. **G Kopf:** § 35 „ab 6. September 2006“; laut Index ab 1. September 2006.
16. **G Befund 3** „Die Kopfquote gilt nur, wenn sie aufgeht“: Das Gesetz gilt immer, nur das Modell gibt dann nichts aus.
17. **F `frage_salzburg_schweigen_bewilligt`** „Ob die Frist rechtzeitig läuft“ ist unverständlich; der Satz enthält keine Frist (zu Fund 1).

## Klasse 4
18. **F `frage_steiermark_teilbetraege`:** „Ja“ auf eine Wann-Frage; das Jahr (Beitragsjahr) fehlt. **F `…sprengelfremd_ablehnbar`:** setzt auch „nicht ausgeschlossen“ (lit b) und schulrechtliche Zulässigkeit voraus.
19. **S:** `fristOhneUntersagungMit2020` ist in `bewilligungFiktiv…` nicht eingebunden; „frühestens vier Monate“ prüft keine Funktion. **B:** Befund „vor dem 30. November“ statt „bis“; „Sonderregel Graz … im Text nur als Hinweis“ ist unklar (Abs 4 ist eine volle Regel).

## Richtig befunden
- § 23 Abs 2 Z 1 und Z 2 lit a/b mit Personalressourcen; § 35 Abs 2; § 35a Abs 3 Satz 1 (Lesart ehrlich markiert); „soll“ als Sollfrist.
- § 35a Abs 5: drei Monate, Klemme 30. 11. 2027 → 29. 2. 2028; Werktagsfrage offen markiert. § 37 Abs 2: 30. April, Graz 31. 12. des Folgejahres.
- § 37 Abs 4: Beschwerde, 31. 3./30. 9., keine erfundene Rundung. § 30 Abs 2 (100/50, 100/100) und Abs 3 (20:20:60, Kreuzmultiplikation).
- § 35 Abs 1 (Hauptwohnsitz und Z 1 bis 3), Abs 3, Abs 4; § 40b Abs 1 im positiven Fall; Fassungsbeginne aller modellierten Paragraphen stimmen mit dem Index.

## Zweite Durchsicht

Erneute Prüfung gegen die ganzen Gesetzestexte und die vorliegenden Entscheidungstexte, 30. 12. 2026. Die Module wurden danach gebaut.

| Nr. | Befund in Kürze | Erledigung |
| --- | --- | --- |
| 1 | `fristOhneUntersagungMit2020` macht auch aus einer Untersagung `offen`. | Behoben: nur `ja` und `offen` werden `offen`; Satz `frist_2020_nein_bleibt`. |
| 2 | `aufnahme` gibt `pflicht` ohne Zulassung nach § 35a (§ 23 Abs 2 Z 3). | Behoben: Eingabe `zugelassen`; gehen Z 2 und Z 3 auseinander, `offen` (auch bei Zulassung ohne Pflicht nach Z 2). Sätze und Frage angepasst. |
| 3 | Befund zu § 40a ohne Vorbehalt des § 40b. | Behoben: Vorbehalt im Befund und als Wortlautfrage. |
| 4 | Die Eingabe ‚Werktag‘ trifft den Samstag nicht. | Behoben: Eingabe `endtagNichtSaSoFeiertag`; beim Sonntag bleibt der 2. Dezember `offen`, im Kopf genannt. Keine Rechnung mit Kalender. |
| 5 | Übrige Termine ohne Hinweis auf freie Tage. | Im Kopf der Steiermark-Datei genannt; nicht verschoben, offen. |
| 6, 7 | Verweis auf einen § 23 Abs 4 in Salzburg; unbenutzte Stichtagsfunktionen zu § 23. | Gestrichen, Kopf berichtigt. |
| 8, 9, 10 | LVwG 70.6-464 verkürzt, VwGH Ra 2024/10/0040 fehlt, 70.35-992 ist ein Beschluss. | Kopf ergänzt; der VwGH-Satz ist als Zitat nach dem LVwG gekennzeichnet, nicht selbst gelesen. |
| 11, 12 | Docstring zur Beschwerde falsch; verunglückte Sätze; Herkunft des LVwG-Treffers Salzburg. | Berichtigt. |
| 13 | Sätze, die nur Definitionen entfalten, ohne Kennzeichnung. | Als ausgewiesen gekennzeichnet. |
| 14 | ‚Nicht in gleicher Weise‘ steckt in einem `Bool`. | Als Annahme im Docstring von `aufnahme` genannt; nicht umgebaut. |
| 15 | Kleinigkeiten (§ 30 Abs 5, § 35 Abs 4, Umzug in derselben Gemeinde, Fassungsabsatz). | § 35 Abs 4, Umzug und Fassungsabsatz ergänzt; zu § 30 Abs 5 bleibt es bei der genannten Wortlautfrage ohne eigenen Satz. |
| 16 | Frage zum Gastschulbeitrag ohne Beleg für den Nebenwohnsitz. | LVwG 70.35-992/2023 in der Frage genannt. |
