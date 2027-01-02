# Review: NÖ Flurverfassungs-Landesgesetz 1975, §§ 11 Abs 4, 12 Abs 2, 17 Abs 5 bis 9

Keine Rechtsauskunft. Semantische Gegenprüfung: zuerst Gesetzestext, Fragen und Signaturen, dann das Modell.
Klasse 1: falsches Rechtsergebnis. Klasse 2: Prosa behauptet mehr als bewiesen oder gibt eine Quelle falsch wieder. Klassen 3 und 4: kleiner.

## Funde

### 1 (Klasse 1): Waldfrage antwortet „Ja“, obwohl § 17 Abs 6 Satz 4 verletzt sein kann

`Fragen.NOeFLG.frage_wald_dreissig_prozent`: 1 000 m² ein, 1 300 m² zurück, gleicher Wert. Abs 7 (30 %) ist eingehalten.
Abs 6 verlangt aber, dass das Verhältnis Fläche zu Wert der gesamten Abfindung dem der eingebrachten Grundstücke möglichst
entspricht; Abweichungen sind höchstens bis 10 % zulässig. Ist das Waldstück alles, was eingebracht wird, weicht das Verhältnis
um 30 % ab. Die eigene Funktion `verhaeltnis10ProzentEingehalten 1000 10000 1300 10000` ergibt `false`;
`verhaeltnisZulaessig false false …` hängt dann allein an der Zustimmung.
Abs 6 wird an der Gesamtabfindung gemessen (VwGH 99/07/0156, 12. 12. 2002). Bringt die Partei mehr ein, hängt die Antwort
vom Rest ab. Außerdem lässt „der Wert ist gleich“ offen, ob Bodenwert oder Bestandeswert gemeint ist.

Vorschlag: Antwort „Nicht allein deshalb: Die 30-%-Grenze des Abs 7 steht nicht entgegen. Ist das Ihr einziges Grundstück und der
Vergleichswert gleich, weicht aber das Verhältnis Fläche zu Wert um 30 % ab; dann braucht es Ihre Zustimmung (Abs 6 und 9).“
Den Satz um `verhaeltnis10ProzentEingehalten … = false` ergänzen.

### 2 (Klasse 2): Befundzeile in `site/beitraege/befunde/APneu.md`

* „Nach dem Wortlaut sind Abweichungen innerhalb der Grenzen zulässig“: Innerhalb der 30 % (Wald) kann die 10-%-Grenze verletzt
  sein (Fund 1), und innerhalb von 5 % bleiben Abs 6 Satz 1 bis 3 und 5.
* „bei der 10-%-Grenze nur mit Vorteil“: Abs 6 Satz 4 verlangt eine **unvermeidliche** Abweichung **und** einen Vorteil. „Unvermeidlich“ fehlt.
* „ist die Verschiebung offen, soweit die Lesarten auseinandergehen“: siehe Fund 6.
* Form: Die Zeile beginnt ohne „- “ und ist damit kein Listenpunkt wie die übrigen. Gesetz und Paragraphen werden nicht genannt.

### 3 (Klasse 2): Rechtsprechung falsch wiedergegeben, alte Absatznummern nicht berücksichtigt

Kopf von `NOeFLG.Abfindung` und `NOeFLG.Bewertung`, Abschnitt `## Rechtsprechung`. Eine Suche unter der RIS-Schreibweise
`FlVfLG NÖ 1975 §17` ergibt 140 VwGH-Treffer (100 davon gelesen bzw. überflogen), unter `… §12` 23. Die Module nennen für
§ 17 nur Abs 5, 7, 9 und für § 12 „zwei Vwgh-Rechtssätze“.

* **Heutiger Abs 6 = früher Abs 8.** Die Rechtssätze zum Flächen-Wert-Verhältnis stehen unter „§ 17 Abs 8“ und wurden nicht
  gesucht, obwohl Abs 6 Satz 4 modelliert ist. Entscheidend sind:
  * VwGH 85/07/0020 (16. 3. 1989): Ohne Erreichen der Zusammenlegungsziele darf auch innerhalb der Toleranz nicht abgewichen werden.
  * VwGH 85/07/0256 (28. 10. 1986): Vorteile und Abweichung im Rahmen, dann nicht rechtswidrig.
  * VwGH 99/07/0156 (12. 12. 2002): Maßstab ist die Gesamtabfindung gegen den gesamten Altbestand, kein Einzelvergleich.
* **Heutiger § 12 Abs 2 = früher Abs 3.** „Die Frist des Abs 2 Satz 2 sagen sie nicht“ führt in die Irre:
  * VwGH 99/07/0132 (3. 7. 2003): „Übernahme“ ist die vorläufige Übernahme nach § 22; danach keine Neubewertung.
  * VwGH 84/07/0243 (18. 4. 1985): Befristung des Antrags; Schäden nach der vorläufigen Übernahme führen nicht zur Neubewertung.

Vorschlag: Beide Abschnitte neu schreiben, diese Rechtssätze aufnehmen (mindestens ein Rechtsprechungssatz „Gesamtvergleich“
bzw. „vorläufige Übernahme“) und die Suche samt alter Nummerierung nennen. Auch die Beschreibung des Beitrags angleichen.

### 4 (Klasse 2): Antwort zur 5-%-Frage

`frage_abfindung_fuenf_prozent`:

* „Bis zu 5 % Unterschied ist die Abfindung zulässig“ sagt mehr als der Satz (nur die 5-%-Grenze, übrige Abs 6 nicht geprüft).
* „der Rest wird in Geld ausgeglichen“: Nach Abs 5 ist **der Unterschied** in Geld auszugleichen, es gibt keinen „Rest“.
* „nur mit Ihrer schriftlichen Zustimmung“: Abs 9 lässt schriftlich **oder niederschriftlich** zu und verlangt, dass sich die
  Zustimmung auf Art und Ausmaß der Abweichung bezieht.
* „ohne sie ist sie `nein`“ ist Code in der Antwort; besser „nicht zulässig“.

### 5 (Klasse 2): Antwort zur Neubewertung

`frage_neubewertung_frist`: Frage und Antwort sprechen von „Übernahme“. § 12 Abs 2 meint die **vorläufige** Übernahme
(§ 22; VwGH 99/07/0132). Die Übernahme in die Nutzung nach den Überleitungsbestimmungen (§ 113 Abs 7) ist etwas anderes.
„Vorläufig“ in Frage und Antwort ergänzen. „Ja, bis zum 18. Mai 2027“ beantwortet ein „Bis wann“ mit „Ja“.

### 6 (Klasse 2 Prosa, Klasse 3 Ergebnis): Das AVG gilt, die Verschiebung ist nicht offen

Kopf von `NOeFLG.Bewertung` („welches Verfahrensrecht des Landes gilt, ist nicht geprüft“). § 1 Agrarverfahrensgesetz
(`NOR40151826`): Im Verfahren der Bodenreform vor der Agrarbehörde gilt das AVG, ausgenommen § 78. Damit gilt § 33 Abs 2 AVG.
Über `antragsfristAnhaengig` gibt `neubewertungAntrag` dennoch `offen`, wo AVG und Art 5 EuFrÜb auseinandergehen, etwa bei
Übernahme am 24. Oktober 2027 und Antrag am 27. Dezember 2027 (aus dem Code gelesen, nicht ausgeführt). Nach dem AVG ist der
Antrag rechtzeitig. Vorschlag: Ende nach § 33 Abs 2 AVG rechnen, AgrVG § 1 zitieren, Befundzeile und Beschreibung angleichen.
§ 33 Abs 3 AVG (Postlauf) als Annahme zum „Antragstag“ nennen.

### 7 (Klasse 3): Nutzungsbeschränkung

* `frage_nutzung_zehn_jahre`: „höchstens zwei Jahre“ gilt für die Beschränkung nach § 11 Abs 4 (Waldbewertung). § 113 Abs 1
  erlaubt daneben Eigentumsbeschränkungen während des Verfahrens „bis zu einem bestimmten Zeitpunkt“ ohne Höchstdauer in
  Jahren. Auf § 11 Abs 4 eingrenzen und § 113 Abs 1 nennen.
* `nutzungsbeschraenkung` gibt für ein Ende vor dem Beginn `ja`.

### 8 (Klasse 3): Funktionen und Kopf von `NOeFLG.Abfindung`

* `## Befunde` widerspricht sich: Erst „Grenzen der Abs 5, 6 Satz 4 und 7“ und „Abs 1 und 6 nicht modelliert“, dann nur
  „Abs 5 und 7“. „Eine Grundabfindung innerhalb der Grenze des Abs 5 verlangt keine Zustimmung“ gilt so nicht (Abs 6, 7).
* Keine Funktion verbindet Abs 5, 6 Satz 4 und 7. `toleranzstatus (…5 %…)` kann `ja` sagen, wo `verhaeltnisZulaessig` `nein` sagt.
* `verhaeltnisZulaessig true false …` (keine Abweichung, aber Grenze verletzt) ist eine unmögliche Eingabe und ergibt `ja`.

### 9 (Klasse 4): Lücken

* § 26a fehlt unter „Nicht modelliert“: Abs 2 nennt eine übernommene Grundabfindung gesetzwidrig, wenn sie § 17 Abs 5 und 6
  widerspricht (Abs 7 nicht), Abs 3 hat eine Frist von vier Wochen.
* § 24 Abs 4 (Waldbestände sind in Geld abzulösen) ist für die Waldfrage von Bedeutung und nicht genannt.
* Die Zweimonatsfrist des § 12 Abs 2 fehlt in der Fristenübersicht, ohne Begründung. Die Module haben keine Zeile `Modultabelle`.

## Geprüft ohne Beanstandung

Zitate im Kopf zu § 11 Abs 4, § 12 Abs 2, § 17 Abs 5, 6 Satz 4, 7 und 9 stimmen mit dem Text. Grenzen 5 %, 10 %, 30 %
(jeweils einschließlich) und die zwei Jahre sind richtig gerichtet. 18. Mai 2027 ist richtig (15. Mai Samstag, 17. Mai
Pfingstmontag). § 119 enthält keine Übergangsregel zu den modellierten Stellen. §§ 18 und 70 ändern die Ergebnisse nicht.
Unter den Verordnungen des Landes mit gemeinsamen Wörtern ist nach den Titeln keine einschlägig. Das Prüfblatt markiert keine
Bestimmung als wirkungslos; nachgelesen wurden §§ 18, 26a und 113. Kein Lean-Build.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1, Waldfrage | Antwort jetzt „offen“ mit der 10-%-Grenze des Abs 6; Satz um diese Aussage ergänzt. |
| 2, Befund | Neu gefasst. |
| 3, Rechtsprechung | Beide Abschnitte neu, mit VwGH 99/07/0156, 85/07/0020, 85/07/0256 und 99/07/0132. |
| 4 und 5, Fragen | Neu gefasst. |
| 6, AVG | Fristende nach § 33 Abs 2 AVG (§ 1 Agrarverfahrensgesetz), Beispiel zum 24. Dezember; § 33 Abs 3 als Annahme. |
| 7 bis 9 | Frage eingegrenzt; Ende vor Beginn und unmögliche Eingabe geben `offen`; „Nicht modelliert“, Modultabelle und Übersichtszeile ergänzt. |
