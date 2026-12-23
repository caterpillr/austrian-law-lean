# Review: SchBG § 18 Abs 3, Antragsmonat und Materialien (23. 12. 2026)

Methode: `.agents/skills/semantische-pruefung`. Geprüft: Normtext `NOR40136209`, die Änderung in `SchBG/Hoehe.lean` und `Fragen/Schuelerbeihilfe.lean`, die Scans ErläutRV 350 BlgNR XIII. GP (S. 1, 2, 5, 7) und RV 831 BlgNR XV. GP (S. 1, 5, 29, Zu Z 15) als Bild bzw. mit OCR zum Auffinden. Kein RIS-Abruf, kein Build.

## Eigene Lösung vor Lektüre der Änderung

* Antrag vor Beginn oder bis 31. 12.: 10/10. Jänner: 6/10 (1 137 von 1 895 Euro). Juni: 1/10. Nach dem Juni: 0.
* Der Antragsmonat zählt nach dem Wortlaut mit: Er liegt nicht ganz „vor der Einbringung“. Zwingend ist das allein aus dem Text nicht.
* Anders geht es aus, wenn das Unterrichtsjahr nicht September bis Juni läuft, bei Semesterformen (Fünftel, Dezember oder Mai), bei Ableben oder Abbruch (§ 18 Abs 2) und bei der besonderen Schulbeihilfe (§ 10, von Abs 3 nicht genannt).

Ergebnis stimmt mit Modell und Frage überein. Keine verdrehte Ungleichung, keine Änderung an der Rechnung.

## Materialien: bestätigt

* Das Zitat ‚Der zweite Satz soll eine Härte beseitigen … kein Anspruch auf Beihilfen besteht.‘ stimmt Wort für Wort (S. 5, Zu Z 7).
* ‚ab dem auf die Einbringung des vollständigen Antrages folgenden Monat‘ stimmt (S. 7, linke Spalte, damals § 15 Abs 2).
* Satz 2 der Vorlage (S. 2) ist wortgleich mit dem geltenden. Die Gegenüberstellung S. 7 druckt rechts „von der“ statt „vor der“; das Modul zitiert richtig den Gesetzestext.
* RV 831: Satz 2 steht als geltende Fassung wortgleich da (S. 29); Z 15 und Zu Z 15 verlängern die Frist bis Dezember.
* Der Schluss ‚der Antragsmonat zählt‘ trägt: Die Erläuterungen nennen genau diesen Monat. Ihr Beispiel (im Regelfall 10/10, Antrag November nach altem Recht 7/10) passt auch zur Annahme September bis Juni.

## Funde

1. **Klasse 2, Widerspruch: `site/befunde.md`, Befund ‚Schülerbeihilfe‘.** Dort steht weiter ‚Lesart‘ und ‚für das Unterrichtsjahr ist es eine Analogie‘. Kopf, Docstring und Frage begründen jetzt mit den Materialien. Nachziehen.
2. **Klasse 4: Fassung der Vorlage.** Satz 1 lautet in RV 350 ‚… folgenden Monates‘, in der 1981 geltenden Fassung laut RV 831 S. 29 ‚… des zweiten Monates‘. Die Vorlage wurde also so nicht Gesetz oder Satz 1 später geändert. Dass BGBl. Nr. 285/1972 die Vorlage 350 umsetzt, belegen die beiden Scans nicht: RV 831 S. 1 nennt 285/1972 nur als eine Änderung des Gesetzes von 1971. Belegt ist die Übernahme von Satz 2 durch den Wortlaut 1981. Vorschlag: den Unterschied bei Satz 1 nennen und ‚Novelle BGBl. Nr. 285/1972‘ als Zuordnung kennzeichnen (BGBl. und Ausschussbericht nicht gelesen) oder am BGBl. prüfen.
3. **Klasse 4: ‚Vorgängerbestimmung des § 18 Abs 3‘.** Die Umnummerierung § 15 → § 18 (Wiederverlautbarung BGBl. Nr. 455/1983) zeigen die Scans nicht. Der Schluss aus dem gleichen Aufbau und dem wortgleichen Satz 2 ist sehr naheliegend. Vorschlag: ‚nach Aufbau und Wortlaut‘ ergänzen.
4. **Klasse 4: ältere Fassung in den Kurzstellen.** AGENTS.md Abschnitt 3 verlangt die Kennzeichnung von Materialien zu älteren Fassungen. Der Abschnitt im Kopf leistet das. Frage, Docstring von `gebuehrendeZehntel` und der Befund im Kopf sagen nur ‚Erläuterungen‘ bzw. ‚ErläutRV 350‘. Vorschlag: ‚zum wortgleichen Satz der Vorgängerbestimmung, 1972‘.

## Zitatformen

Materialien stehen in ‚…‘, der Normwortlaut von Satz 2 in „…“. In Ordnung. Der Hinweis, dass Materialien Auslegungsbehelf sind und kein Ausschussbericht gelesen wurde, ist vorhanden.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 (`site/befunde.md`) | Befund nachgezogen: Materialien statt Analogie. |
| 2 (Frist des Satzes 1, BGBl. Nr. 285/1972) | Kopf von `AustrianLawLean/SchBG/Hoehe.lean` nennt ‚zweiten Monates‘ und kennzeichnet die Zuordnung der Novelle als Schluss, nicht am BGBl. geprüft. |
| 3 (Vorgängerbestimmung) | „nach Aufbau und Wortlaut“ ergänzt. |
| 4 (ältere Fassung) | Modulkopf, Docstring `gebuehrendeZehntel` und Frage `frage_antrag_jaenner` nennen die Materialien zur Fassung 1972. |
