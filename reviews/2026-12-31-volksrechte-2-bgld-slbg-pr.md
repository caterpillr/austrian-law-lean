# Review volksrechte-2 (Bgld VBegehr, Bgld VBefr, Slbg VBefr), frische Prüfung, 31. 12. 2026

**Urteil: so nicht fertig.** Kürzel: BG = `BgldVolksbegehrensG`, BB = `BgldVolksbefragungsG`, SV = `SlbgVolksbefragungsG` (je
`Verfahren.lean`), F = `Fragen/VolksrechteLaender2.lean`. Grundlage sind die Gesetzestexte; kein RIS-Zugriff, kein Build.

## Klasse 1 (falsches Ergebnis)

1. BB `einspruchRechtzeitig`, `anordnungRechtzeitig`, `stimmlisteRechtzeitig`; BG `anfechtungRechtzeitig`,
   `gemeindeBeschluesseRechtzeitig`: Fristenden an freien Tagen werden nicht verschoben. § 22 VolksbefragungsG und § 24
   VolksbegehrensG erklären § 88 LTWO 1995 für sinngemäß anwendbar. Dessen Abs 1 (`LBG40024405`, lokal vorhanden, in
   `BgldVolksabstG/Abstimmung.lean` schon so modelliert): Fällt das Ende auf Samstag, Sonntag, Feiertag oder Karfreitag, ist der
   nächste Werktag der letzte Tag. `beispiel_einspruch_eine_woche_bgld_vbef` beweist für den 22. 2. 2027 `false`; das Ende am
   21. 2. ist ein Sonntag, der 22. ist rechtzeitig. Ebenso: Verlautbarung Samstag 6. 3. 2027, Eingang Montag 15. 3. Richtig:
   Fristende über `Grundlagen.Fristende` wie in `BgldVolksabstG`, § 88 in „Fassung“ und Stand aufnehmen, Kopfsätze
   („wie § 32 Abs 2 AVG“, „nicht gelesen“) ersetzen, Beispiele mit Wochenendende. Ob auch die Eintragungswoche und die
   Sechs-Monats-Grenze des § 7 Abs 1 BG verlängert werden, ist als Lesart auszuweisen.

## Klasse 2 (Widerspruch zu Text oder Prosa)

2. Alle drei Köpfe, „Quelle“: falsche LGBl-Nummern. Laut den Normtexten: VolksbegehrensG LGBl. Nr. 43/1981,
   VolksbefragungsG LGBl. Nr. 45/1981, Salzburger VolksbefragungsG LGBl. Nr. 62/1985 (im Modul: 44/1981, 44/1981, 1/1985).
3. SV „Zählweise“, letzter Punkt: „Fällt ein solches Ende auf einen Sonn- oder Feiertag, beurteilt das Modell diesen Fall
   nicht.“ `verlautbarungZwoelfTage` liefert immer `true` oder `false`. Satz streichen.

## Klasse 3 (überzogen oder unvollständig)

4. F `frage_bgld_volksbegehren_gemeinden`: Die Antwort nennt als weitere Bedingung nur § 1 Abs 4 Satz 2 (Finanzen). Es fehlen
   das Einlangen innerhalb von sechs Monaten (Satz 1) und die Form als Gesetzesentwurf (Abs 3 letzter Satz). Die Frage „ein
   Volksbegehren über Gemeinderatsbeschlüsse“ ist verdreht.
5. BG `gemeindeBeschluesseRechtzeitig`: Der Parametername `fruehesterBeschluss` legt den Anfang fest, den der Docstring offen
   nennt; kein Satz prüft die Funktion. Richtig: offen zwischen den Lesarten oder neutraler Name (`fristbeginn`) mit beiden
   Grenzbeispielen.
6. Zeile `-- Modultabelle:` aller drei Module nennt Paragraphen, die nicht modelliert sind: BB §§ 6, 12, 21, 22; SV §§ 1, 4,
   8, 12, 14, 15, 22, 23; BG §§ 5, 6, 9, 19. Nur Modelliertes nennen.
7. SV `antragsWegErfuellt`: Docstring „Der Antrag genügt“, obwohl nur das Quorum geprüft wird (§ 8 Abs 2). Dass die
   Unterstützer nach § 7 Abs 2 lit b Antragsberechtigte sein müssen (bei Gemeinden: § 4 Abs 3), steht weder im Docstring noch als
   Annahme.
8. BB `alterAmAbstimmungstag`: Die Gegenlesart (Geburtstag am Tag nach der Abstimmung, „mit Ablauf“) ist nicht benannt. Der
   Kopfsatz „ob ein Geburtstag, der auf den Tag der Abstimmung fällt, schon zählt, ist hier gezählt“ ist unverständlich.

## Klasse 4

9. BB `beispiel_alter_sechzehn`: Docstring „mit Schaltjahr“, es kommt keines vor. `beispiel_abstimmungstag_wahltag`: Docstring
   spricht vom Montag, der Satz prüft den Wahltag am Sonntag.
10. Ohne beidseitige Beispiele: Sechs-Monats-Ende in `eintragungsfristZulaessig` (Kundmachung 4. 1. 2027: Beginn 28. 6. ja,
    29. 6. nein), `eintragungsorteRechtzeitig`, `antragZahlReicht` (BB 6 000/5 999 ohne Satz; BG ohne 1 999), BB § 10 und SV § 9
    Abs 4 ohne den zu frühen Tag, SV 10 000/9 999 in der Frage.
11. Reine Entfaltungen (`beispiel_stimmberechtigt_zwei_zeitpunkte`, `beispiel_mehrfachfrage`, `beispiel_eintragung_doppelt`) sind
    nicht als ausgewiesen gekennzeichnet; der erste steht in der Modultabelle.
12. BB „Geltungsbeginn“: „§ 9 Abs 3 und § 21 … seit 1. Jänner 2014 beziehungsweise (§ 21) seit 23. Dezember 2021“ ist
    widersprüchlich. SV „Zählweise“ nennt Bgld-Paragraphen (§§ 22, 24). BG „Nicht modelliert“ § 9 Abs 1: „Befragung“ statt
    Begehren. § 13 BG wird in `eintragungGueltig` verwendet, fehlt aber in „Fassung“ und steht unter „Nicht modelliert“.
13. SV `unterstuetzungZaehlt`: `none` auch bei klar innerhalb liegenden Tagen (31. 8. zu 1. 9.).
14. F: Die neuen Fristen haben keine Beiträge zu den Übersichtsseiten und der Bericht dazu nennt keinen Grund.

## Frühere Befunde der Klassen 1 und 2

Behoben im Code: 1 (Quoren mit null Unterschriften; die Gemeindebefragung als eigene Eingabe wurde nicht ergänzt), 2 (Wahltag),
3 (gleicher Tag), 4 (Monatsende `none`), 8 (Untergrenzen), 9 (Eintragungsliste), 10 und 11 (als nicht modelliert ausgewiesen).
Nur teilweise: 5 (siehe Nr. 4), 6 (siehe Nr. 5). Nicht behoben: 7 (siehe Nr. 1; in BB wird § 22 bzw. die LTWO unter „Nicht
modelliert“ und „Zählweise“ gar nicht erwähnt). Von Klasse 3 steht der Satz zu Nr. 16 in SV noch da (siehe Nr. 3).

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | behoben: § 88 Abs 1 LTWO 1995 über `BgldVolksabstG.fristende`; die Sechs-Monats-Grenze der Eintragungsfrist ist zwischen beiden Tagen `offen`; Wochenend-Beispiele |
| 2 | behoben: LGBl. Nr. 45/1981, 43/1981, 62/1985 |
| 3 | behoben: Satz gestrichen |
| 4 | behoben: Frage und Antwort neu |
| 5 | behoben: Eingabe heißt `fristbeginn`, Grenzbeispiele |
| 6 | behoben: Modultabellen nennen die modellierten Bestimmungen |
| 7 | behoben: Docstring |
| 8 | behoben: Geburtstag am Tag nach der Abstimmung ist `offen` |
| 9 | behoben: Docstrings |
| 10 | behoben: Grenzbeispiele auf beiden Seiten ergänzt |
| 11 | behoben: als ‚ausgewiesen‘ gekennzeichnet |
| 12 | behoben |
| 13 | behoben: innerhalb von fünf Monaten steht `ja` fest |
| 14 | keine Zeile für die Übersichtsseiten: Die Fristen treffen die Einleiter eines Begehrens und die Behörden, nicht den Alltag der meisten Menschen |
