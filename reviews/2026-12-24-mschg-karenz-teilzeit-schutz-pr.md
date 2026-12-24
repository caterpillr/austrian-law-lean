# Review: MSchG, Schutz bei Karenz und Elternteilzeit (§§ 15, 15a, 15d, 15n)

Stand 24. 12. 2026. Keine Rechtsauskunft. Siehe README.
Geprüft: `AustrianLawLean/MSchG/KarenzSchutz.lean` und `AustrianLawLean/Fragen/KarenzSchutz.lean`, zuerst blind gegen den
Gesetzestext, dann gegen das Modell. Kein Build (nicht Teil dieses Auftrags). Klassen: 1 falsches Ergebnis bis 4 Wortlaut.

## Ergebnis

Die vier Fragen und die Grenztage (Karenzende 31. 3. 2027, Teilzeit ab 15. 9. 2027, Höchstdauer bei Geburt 15. 3. 2024,
Verlangen nach Zugang 1. 6. und 7. 6. 2027, Kenntnis 1. 3. 2027) stimmen mit der blinden Lösung überein. Einzige Abweichung:
Teilzeit ab 30. 9. 2027 (Fund 5). Die Zitate aus §§ 15 Abs 4, 15a Abs 4 und 5, 15d Abs 5 und 15n stimmen mit dem Gesetzestext,
die Rechtssätze RS0124516, RS0130879 und RS0131787 mit den gespeicherten Texten; die Wiedergabe von RS0123841 trägt.
Die Rechtsprechungsabfrage zu § 15n wurde nicht wiederholt: `ris_gate.py` lässt `ris.py judikatur` nicht zu.

## Funde

1. **Klasse 2, `nachVerfahrenSchutz` gegen `teilzeitSchutz`: Ende der Höchstdauer.** `nachVerfahrenSchutz` gibt am Tag
   vierter Geburtstag + 28 `ja`, nach Lesart 3 und `endeFrueh`/`endeSpaet` ist dieser Tag offen. Beispiel: Geburt 1. 1. 2026,
   Verfahrensende 10. 1. 2030, Tag 29. 1. 2030: hier `ja`, `teilzeitSchutz` (ohne Verfahren, lange Teilzeit) `offen`.
   Vorschlag: `ja` nur bis `+ 27`, am Tag `+ 28` `offen`.
2. **Klasse 2, dieselben Funktionen: Tag während des Verfahrens vor dem Vier-Monats-Fenster.** `nachVerfahrenSchutz` gibt jedem
   Tag ab `verfahrensbeginn` bis zur Nachfrist `ja`; `teilzeitSchutz … true` und der Abschnitt „Spannungen“ nennen genau diesen
   Fall offen. Beispiel: Geburt 1. 1. 2026, Bekanntgabe und Verfahrensbeginn 1. 2. 2027, Antritt 1. 9. 2027, Verfahrensende 10. 5. 2027,
   Tag 1. 3. 2027: `ja` gegen `offen`. Vorschlag: `nachVerfahrenSchutz` erst ab `verfahrensende` antworten lassen oder dem Fenster angleichen.
3. **Klasse 3, `nachVerfahrenSchutz`: §§ 15k und 15l.** RS0130879 und RS0131787 ergingen zu § 15l MSchG (und § 8d VKG).
   Docstring und Funktion übertragen sie auf § 15k, ohne das als Analogie zu kennzeichnen. Außerdem ist nicht gesagt, was
   `nein` heißt: nur „nicht aus der Nachfrist“; wird die Teilzeit nach dem Verfahren angetreten, schützt § 15n weiter.
4. **Klasse 3, `karenzSchutz` (Docstring): „so lange dauert diese Karenz nicht“.** Für Adoptiv- und Pflegemütter falsch:
   § 15c Abs 2 Z 3 (über das zweite Lebensjahr hinaus) und Abs 3 (sechs Monate bei einem Kind zwischen zwei und sieben Jahren).
   Dort ist das Ergebnis `none`, auch in `karenzVorAntritt`. „Nicht modelliert“ nennt nur § 15c Abs 4. Vorschlag: Abs 2 Z 3 und
   Abs 3 dort und im Docstring nennen.
5. **Klasse 4, `abBeginn` (Lesart 2): Antritt am Monatsletzten.** Blind: vier Monate vor dem 30. 9. ist der 30. 5. (§ 902 Abs 2
   ABGB, gleiche Tageszahl). Das Modell gibt am 30. 5. `offen`. Die Lesart ist genannt, ihr Grund (Gegenlesart Monatsende zu
   Monatsende) nicht.
6. **Klasse 4, Lesart 1 (`innerhalbNachfrist`).** Die Gegenlesart (Verschiebung des Endes nach § 903 ABGB oder Art 5 EuFrÜb,
   wenn der 28. Tag ein freier Tag ist) wird nicht genannt, nur verneint; AGENTS.md verlangt sie bei bloßem Zeitablauf.
7. **Klasse 4, `frage_vereinbarte_karenz`.** Die Antwort nennt „hier am 28. 4. 2027“, die Frage nennt weder Karenzende noch
   Geburt; das Datum steht nur in der vorigen Frage.
8. **Klasse 4, `karenzSchutz`.** Karenz nach § 15m (statt Teilzeit) fällt nicht unter den Wortlaut „nach Abs. 1 und 3“ und
   steht nicht unter „Nicht modelliert“ (nur § 15q steht dort).
9. **Klasse 4, `verhinderungSchutz` (Docstring).** Die Liste der `none`-Fälle nennt weder die Geburt vor dem 1. 7. 2004 noch
   den Tag vor der Geburt noch die Sperre `meldung.jahr < 2000`.

Keine Funde zu Übergangsrecht (§ 40 Abs 16, 25, 33), `verlangenRechtzeitig`, `nebentaetigkeitKuendigung`, `anfechtbarAbs2` und
zu den geprüften Sätzen (keine leeren Voraussetzungen; die entfaltende Aussage ist ausgewiesen).

## Erledigung

| Fund | Erledigt |
|---|---|
| 1 | `nachVerfahrenSchutz` sagt `ja` nur bis `+ 27`; Beispiele an beiden Seiten. |
| 2 | `nachVerfahrenSchutz` antwortet erst ab `verfahrensende`; während des Verfahrens gilt `teilzeitSchutz`. |
| 3 | Übertragung auf § 15k als Analogie, Bedeutung von `nein` im Docstring. |
| 4, 8 | § 15c Abs 2 Z 3, Abs 3 und § 15m unter „Nicht modelliert“; Docstring auf die leibliche Mutter eingeschränkt. |
| 5, 6 | Gegenlesarten in den Lesarten 1 und 2 genannt. |
| 7 | Daten in die Frage aufgenommen. |
| 9 | Liste der `none`-Fälle ergänzt. |

## Nachtrag: Volltexte der Leitentscheidungen

Vor dem Einreichen wurden 8 ObA 1/16d und 8 ObS 7/17p im Volltext gelesen (die Reviews oben kannten nur die Rechtssätze), dazu die
Stellen zu § 15n in zehn weiteren Entscheidungen. Drei Funde, alle behoben:

1. **Klasse 1, gescheiterte Teilzeit.** `teilzeitSchutz` ohne laufendes Verfahren gab ab der Bekanntgabe `ja`, auch wenn die Teilzeit
   abgelehnt und nicht eingeklagt war. Nach dem OGH setzt der Schutz bis nach dem Ende der Teilzeit voraus, dass sie angetreten
   wurde; sonst endet er vier Wochen nach dem Scheitern der Verhandlungen. Jetzt hat die Funktion den Eingang `Stand` (`steht`,
   `verfahren`, `gescheitert`) und antwortet bei `gescheitert` nicht; `nachVerfahrenSchutz` rechnet die Nachfrist, und
   `gescheitert_anders_als_fenster` rechnet 8 ObS 7/17p nach (Ende am 9. 10. 2014, wie das Berufungsgericht).
2. **Klasse 2, frühester Beginn im Verfahren.** Das Modell ließ offen, ob die vier Monate vor dem Antritt auch während eines Verfahrens
   gelten. 8 ObS 7/17p sagt es: ‚unter Berücksichtigung des frühestmöglichen Beginns‘. Jetzt `nein` vor diesem Tag, auch in der
   Nachfrist. Die frühere Spannung (‚ab Meldung‘ gegen ‚frühestens vier Monate‘) entfällt; an ihre Stelle tritt die zum Ende des
   Schutzes bei gescheiterter Teilzeit.
3. **Klasse 3.** Die Zuordnung der Rechtssätze ist genauer (RS0130879 zu § 8d VKG, RS0131787 zu § 15l MSchG).

**Dritte Durchsicht** (neuer KI-Agent, nur mit Gesetzestext, Volltexten und Modul) nach dieser Änderung; die Nachfrist und die Daten
beider Entscheidungen stimmten mit seiner Handrechnung überein. Funde, alle behoben:

4. **Klasse 1, Randfall.** `nachVerfahrenSchutz` sagte `ja` bei einer Teilzeit, die erst nach dem vierten Geburtstag beginnen soll,
   obwohl das Modell denselben Fall sonst offen lässt (Lesart 4). Jetzt `offen`.
5. **Klasse 2.** Schutz, der beim Scheitern noch nicht begonnen hatte, begann in der Nachfrist mit `ja`. Jetzt `offen`.
6. **Klasse 3.** Wortlaut der Spannung, Lesart 6 mit dem Gegensatz aus 8 ObA 1/16d, Docstring zu Abs 3, Abs 2 Sätze 5 und 6.
