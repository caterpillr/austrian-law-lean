# Review vor dem PR: Oö. Landes-Reisegebührenvorschrift (`OoeRGV/Reisegebuehr.lean`, `Fragen/OoeRGV.lean`)

Gegen den Gesetzestext der Fassung 31. 12. 2026 geprüft, ohne Lean-Build und ohne RIS-Abruf; die Zahlenbeispiele sind aus den
Definitionen von Hand gerechnet. Zitate im Modulkopf, § 10-Beträge, die Grenzen 180/181, 720/721, 60/61, 120/121, Tag 30/31 und
das Fristende 31. 1. 2028 (ein Montag) stimmen.

## Klasse 1: falsches Ergebnis

1. `tagesgebuehr`, `tagesgebuehrNachVerpflegung`: Die Mahlzeitenkürzung wird bei mehrtägigen Reisen nur einmal abgezogen.
   `mittagFrei` und `abendFrei` sind ein Bool für die ganze Reise. `tagesgebuehr 3000 4320 false true false` (drei Tage, Mittagessen
   frei) gibt `some 7500`. Ist das Mittagessen an allen drei Tagen frei, sind es nach § 1 Abs 4 Z 4 Satz 2 4 500 (je Mittagessen die
   Hälfte der vollen Tagesgebühr). Die Funktion nimmt jede Dauer an, und weder Docstring noch Kopf beschränken sie auf einen Tag.
   Abhilfe: Zahl der freien Mittag- und Abendessen als `Nat`.
2. `fristergebnis` mit `letzterTagWerktag = false`: Jede Einreichung im ganzen Folgemonat ist `offen`. Offen kann nur die
   Verschiebung auf den nächsten Werktag sein. Wer Wochen später einreicht, ist nach beiden Lesarten verspätet (Feststehend schlägt
   offen). Beispiel: Beendigung im Oktober 2027, Fristende Sonntag, 30. 4. 2028; eine Einreichung am 31. 5. 2028 gibt `offen`,
   richtig ist `verspaetet`. Betroffen sind auch der Befund zu § 37, `frage_frist_reiserechnung` und `fristergebnis_beispiel`
   (10. 2. 2028 mit `false`). Abhilfe: den nächsten Werktag als Eingabe und nur bis dorthin `offen`.

## Klasse 2: falsche oder zu starke Aussage

3. `fristergebnis`, `beruehrtFruehjahr2020`: `nichtGeregelt` gilt ohne Obergrenze. Endet die Reise am 10. 1. 2020 und wird die
   Rechnung 2023 gelegt, ist das Ergebnis `nichtGeregelt`, obwohl keine Hemmung von wenigen Wochen daran etwas ändert. Abhilfe: nur
   bis zu einem großzügig verlängerten Ende `nichtGeregelt`, danach `verspaetet`.
4. Kopf, Lesart „§ 14 Abs 1 (Kalendertage)“: „kann die Zahl um ein Zwölftel … abweichen“ ist zu eng. Nach der Rechenart des eigenen
   Beispiels (je Kalendertag, höchstens zwölf) ergeben 26 Stunden ab 10 Uhr 12 + 12 = 24 Zwölftel, das Modell 12. Die Abweichung
   kann also eine ganze Tagesgebühr sein. `frage_26_stunden` sagt nur „mehr“ und ist richtig.

## Klasse 3 und 4: kleinere Punkte

5. `zuteilungsBetragCent`, Kopf: Er rechnet immer die volle Tagesgebühr. § 19 Abs 1 Satz 2 („Für die Bemessung der Tagesgebühr gilt
   § 14 sinngemäß“), also Teiltage etwa bei An- und Abreise, steht weder im Docstring noch unter „Nicht modelliert“.
6. `frage_frist_reiserechnung`: Die Bedingung des § 37 Abs 5 fehlt (unvorhergesehenes oder unabwendbares Ereignis, ohne
   Verschulden, glaubhaft gemacht). So klingt jede verspätete Rechnung offen.
7. Befund zur Frist: allgemein formuliert, belegt nur an einem Beispiel und ohne die Ausnahme Frühjahr 2020.
8. `fristergebnis`: Form und Ort der Geltendmachung (§ 37 Abs 1 und 1a: unterschriebene Reiserechnung bei der Dienststelle) werden
   nicht geprüft und stehen nicht unter „Nicht modelliert“.
9. `naechtigungsgebuehrGebuehrt`, Parameter `tagesgebuehrGebuehrt`: Offen bleibt, was er bei ganz freier Verpflegung (Tagesgebühr 0)
   und nicht freier Unterkunft bedeutet. Mit `false` entfiele die Nächtigungsgebühr; der Kopf sollte die Lesart nennen.
10. `tagesgebuehrNachVerpflegung`: Der Docstring sagt „vom Land getragen“; der Text nennt auch die einladende Stelle.
11. „Nicht modelliert“, § 44 Abs 5: „Reisen vor 2 Uhr oder nach 2 Uhr endend“ soll heißen: Reisen, die vor 2 Uhr beginnen oder
    nach 2 Uhr enden.
12. Prüfblatt, „no effect“ (§ 6, § 38, § 40 nachgelesen): § 6 und § 38 tragen. § 40 erlaubt bei unbilligem Ergebnis eine
    Sonderverfügung mit Zustimmung des Bediensteten, kann also das Ergebnis ändern; er sollte unter „Nicht modelliert“ mit dieser
    Wirkung stehen.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Behoben: `tagesgebuehr` und `tagesgebuehrNachVerpflegung` zählen Mittag- und Abendessen (`Nat`). Mehr Essen als angefangene Tage und mehrtägige Reisen mit Teiltag und freiem Essen geben `none`. |
| 2 | Behoben: `fristergebnis` nimmt den ersten Werktag ab dem Fristende als Eingabe; `offen` nur bis dorthin. Beispiele, Fragen und Übersichtssatz nachgezogen. |
| 3 | Behoben: `nichtGeregelt` nur bis drei Monate nach dem Fristende (Lesart, im Kopf), danach `verspaetet`. |
| 4 | Behoben: Die Abweichung kann bis zu einer ganzen Tagesgebühr gehen. |
| 5 | Ausgewiesen im Docstring und unter „Nicht modelliert“. |
| 6 | Behoben: Die Antwort nennt die Voraussetzungen des § 37 Abs 5. |
| 7 | Behoben: Der Befund nennt die Ausnahme Frühjahr 2020 und die Beispiele als Beleg. |
| 8 | Unter „Nicht modelliert“ (§ 37 Abs 1 und 1a). |
| 9 | Lesart im Kopf genannt. |
| 10 | Docstring ergänzt (einladende Stelle). |
| 11 | Satz berichtigt. |
| 12 | § 40 unter „Nicht modelliert“ mit seiner Wirkung. |
