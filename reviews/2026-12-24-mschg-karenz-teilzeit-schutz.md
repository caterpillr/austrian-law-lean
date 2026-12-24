# Semantische Prüfung: MSchG, Kündigungs- und Entlassungsschutz bei Karenz und Elternteilzeit (24. 12. 2026)

Gegenstand: `AustrianLawLean/MSchG/KarenzSchutz.lean` und `AustrianLawLean/Fragen/KarenzSchutz.lean`. Zuerst wurden die
Fragen und Randfälle nur aus den Gesetzestexten beantwortet, danach wurde das Modell verglichen. Keine Rechtsauskunft.

## Randfälle: Vergleich

| Fall | aus dem Text | Modell |
|---|---|---|
| letzter Karenztag 31. 3. 2027 | zuletzt geschützt am 28. 4. 2027 | gleich |
| Teilzeit-Antritt 15. 9. / 30. 9. 2027 | ab 15. 5. / ab 30. 5. 2027 | gleich / 30. 5. offen (als Lesart 2 ausgewiesen) |
| Geburt 15. 3. 2024, Teilzeit bis 14. 3. 2031 | zuletzt 11. 4. 2028 nach Abs 1 | 11. 4. ja, 12. 4. offen (Lesart 3, vertretbar) |
| Begründung verlangen, Zugang 1. 6. 2027 | bis 7. 6. 2027 (6. 6. ist Sonntag) | gleich |
| Kenntnis 1. 3. 2027 | Kündigung bis 26. 4. 2027 | gleich |

Die wörtlichen Gesetzeszitate im Dateikopf stimmen. Die Übergangsdaten (§ 40 Abs 16, 25, 33) stimmen.

## Funde

1. **Klasse 1. Verfahren nach §§ 15k, 15l: `teilzeitSchutz` antwortet „nein“, obwohl Abs 1 schützen kann.**
   `teilzeitSchutz` und `frage_teilzeit_frueh_gemeldet`. § 15n Abs 1 Satz 3 gehört zu Abs 1: Die Schutzbestimmungen gelten auch
   während eines Verfahrens. RS0130879 sagt außerdem, der Schutz sei für den gesamten Zeitraum ab Meldung gegeben und während
   des Verfahrens aufrecht. Die Funktion kennt kein Verfahren und gibt vor dem Vier-Monats-Fenster `some .nein` aus. Ihr
   Docstring sagt ‚nicht aus § 15n Abs 1‘. Beispiel der Frage: Meldung am 1. 2. 2027, Antritt 1. 9. 2027, keine Einigung, am
   1. 3. 2027 läuft das Verfahren nach § 15k. Dann ist die Antwort ‚Nein‘ falsch. Die Frage schließt das nicht aus. Die
   Spannung zwischen ‚frühestens vier Monate‘ und ‚ab Meldung‘ ist nirgends genannt, und das Zitat von RS0130879 im Kopf gibt
   nur den letzten Satz wieder. Vorschlag: das Verfahren als Eingabe führen oder Docstring, Frage und Antwort auf die Sätze 1
   und 2 ohne laufendes Verfahren einschränken, und die Spannung festhalten.

2. **Klasse 2. `nachVerfahrenSchutz` übergeht die Grenze beim vierten Lebensjahr.** Die Funktion sagt `ja` auch für ein
   Verfahren lange nach dem vierten Geburtstag (etwa Geburt 2020, Verfahren 2027; der Anspruch nach § 15h reicht bis zum
   achten). Ob Satz 3 dort einen Schutz trägt, ist offen: Satz 2 begrenzt die Dauer, und Abs 2 gibt für eine Teilzeit nach dem
   vierten Lebensjahr nur die Anfechtung. Lesart 4 führt genau diese Frage bei `teilzeitSchutz` als offen. Hier fehlt die
   Kennzeichnung.

3. **Klasse 2. `karenzVorAntritt` hat kein Ende und prüft den Antritt nicht.** Die Funktion gibt für jeden späteren Tag
   `some .ja` (Antritt 1. 9. 2027, Tag im Jahr 2040), auch lange nach Ende der Karenz. Sie nimmt auch einen Antritt nach dem
   zweiten Geburtstag an, den `karenzSchutz` für den letzten Tag ablehnt. Vorschlag: ab dem Antritt `none`. Die
   Voraussetzungen (anderer Elternteil ohne Anspruch bei § 15 Abs 4 Satz 2; Anschluss an die Karenz des Vaters bei § 15a
   Abs 3 und 4) sind keine Eingaben und stehen nur im Docstring.

4. **Klasse 2. `verlangenRechtzeitig` ohne die Voraussetzungen des Abs 2.** Das Recht auf Begründung steht in Abs 2, also bei
   einer Teilzeit über das vierte Lebensjahr hinaus oder danach. Die Funktion liest weder Dauer noch Antritt und antwortet
   auch für eine Teilzeit, die nur Abs 1 erfasst, mit `ja`. Auch die Schriftlichkeit des Verlangens ist weder Eingabe noch
   genannte Annahme.

5. **Klasse 2. Befunde sagen mehr als die Sätze.**
   * ‚Der Zuverdienst hebt den Schutz auf‘: Abs 3 erlaubt nur eine Kündigung wegen dieser Erwerbstätigkeit, binnen acht Wochen,
     entgegen Abs 1 und 2. Der Schutz im Übrigen (auch nach § 10) bleibt.
   * ‚gibt § 15n Abs 1 keinen Schutz, wie lange die Teilzeit auch dauert … die Kündigung ist nicht schon unwirksam‘: Das gilt
     nur für die Sätze 1 und 2, ohne Verfahren (Satz 3) und ohne anderen Schutzgrund.

6. **Klasse 2. Abs 3: Zugang statt Ausspruch ist eine nicht genannte Lesart.** Der Text sagt ‚eine Kündigung … aussprechen‘.
   `nebentaetigkeitKuendigung` rechnet mit dem Zugang. Die Liste der Lesarten nennt das nicht. Das gilt auch dafür, dass das
   Ende der acht Wochen wie bei einer Erklärungsfrist verschoben wird (steht nur im Docstring).

7. **Klasse 2. `verhinderungSchutz` prüft weniger als die anderen Funktionen.** Die Höchstdauer nach § 15d Abs 1 (zweites
   Lebensjahr, mit der Ausnahme in Satz 2) wird bei einer Karenz nicht beachtet. Ein letzter Tag vor der Meldung wird nicht
   abgefangen (Meldung 1. 3., letzter Tag 10. 2., Tag 5. 3. ergibt `ja`).

8. **Klasse 3. Der Kopf verspricht mehr Eingabeprüfung als vorhanden.** ‚antwortet nicht bei unmöglicher Reihenfolge‘:
   `anfechtbarAbs2` prüft keinen Antritt vor der Geburt, `nachVerfahrenSchutz` kein Verfahrensende vor dem Verfahrensbeginn.

9. **Klasse 3. `frage_vereinbarte_karenz`.** Die Antwort nennt das Ende am 28. 4. 2027. Der Satz zeigt nur, dass am 3. 5. 2027
   kein Schutz mehr besteht (der Randtag steht in `karenzSchutz_grenzen`).

10. **Klasse 4. Zitatform und Wiedergabe.** ‚nicht aus § 15d Abs 5‘ und ‚nicht aus § 15n Abs 1‘ sind eigene Wörter und stehen
    in den Docstrings in „…“. Die Wiedergabe von RS0123841 lässt die Voraussetzung weg, dass am objektiven Erklärungswillen kein
    ernster Zweifel bestehen darf.

## Erledigung

| Fund | Erledigt |
|---|---|
| 1 | `teilzeitSchutz` führt das Verfahren als Pflichteingabe; außerhalb des Fensters bei laufendem Verfahren `offen`. Abschnitt „Spannungen“ mit RS0130879; Sätze und Fragen nennen „ohne Verfahren“. |
| 2 | `nachVerfahrenSchutz` nach vierten Geburtstag und vier Wochen `offen`, mit Beispiel. |
| 3 | `karenzVorAntritt` hat die Voraussetzung als Wertung, endet vor dem Antritt und prüft den Antritt (Geburt, zweiter Geburtstag). |
| 4 | `verlangenRechtzeitig` liest die Teilzeit (nur Abs 2) und die Schriftlichkeit. |
| 5 | Befunde auf die bewiesene Aussage eingeschränkt. |
| 6 | Zugang und Verschiebung als Lesart 5. |
| 7 | `verhinderungSchutz`: `none` für Ende vor der Meldung oder nach dem zweiten Geburtstag. |
| 8 | Reihenfolgeprüfung in `anfechtbarAbs2` und `nachVerfahrenSchutz` ergänzt. |
| 9 | Frage prüft 28. 4. und 29. 4. |
| 10 | Eigene Wörter in ‚…‘; RS0123841 mit der Bedingung zum Erklärungswillen. |
