# Review (PR-Stand): Aufzugs- und Hebeanlagengesetze der Länder (23. 12. 2026)

*Hinweis: In Teilen überholt (Oberösterreich und Niederösterreich, freie Tage, Hubtische, Grenztests, Signaturen); maßgeblich ist `reviews/2026-12-23-pr1306-maintainer.md`.*

Zwei Schritte: erst nur Gesetzestexte und Signaturen, dann Vergleich mit Modulen und Fragen. Kein Lean-Build, kein RIS-Abruf.

**Klasse 1: 0 · Klasse 2: 4 · Klasse 3: 3 · Klasse 4: 5.** Alle Intervalle, die Toleranz und die Beispieldaten decken sich mit Schritt 1.

## Klasse 2 (falsche oder über den Text hinausgehende Aussage)

1. `TirAufzHG/Pruefung.lean`, `## Nicht modelliert`, falsche Paragraphen: »§ 8 Abs 4 und 5 (Befund, außerordentliche Überprüfung)« (§ 8 hat vier Absätze; Befund und außerordentliche Überprüfung sind § 10 Abs 4 und 5); »§ 17 (Verordnungen über technische Erfordernisse)« (§ 17 ist die sicherheitstechnische Prüfung; technische Erfordernisse: § 3 Abs 2, § 18 Abs 2); § 10 Abs 2 steht doppelt.
   Fix: »§ 8 Abs 1, 2 und 4; § 10 Abs 1, 2 und 4 bis 7; § 12 (Sperre); § 17 (sicherheitstechnische Prüfung), § 18 (Umbau)«.
2. `KtnAG/Pruefung.lean`, `## Nicht modelliert`: »§ 9 (außerordentliche Überprüfung)« ist falsch (§ 9 = Behebung von Mängeln; die außerordentliche Überprüfung ist § 8 Abs 5); »Aufzugsprüfer (§§ 13 ff)« ist falsch (§ 13 Betreuungsunternehmen, § 14 Aufzugsbuch, § 15 Aufzugsprüfer).
   Fix: »§ 8 Abs 1, 2 und 4 bis 7; § 9 (Mängel); § 13 (Betreuungsunternehmen); § 14 (Aufzugsbuch); § 15 (Aufzugsprüfer)«.
3. `KtnAG` und `TirAufzHG`, Lesart 1: »danach jeweils vom vorigen Stichtag«. `naechsterStichtag` und sein Docstring rechnen vom **ersten** Stichtag; am Monatsende ist das ein anderes Ergebnis (31. 8. 2026 + 2 × 6 Monate: 31. 8. 2027 statt 28. 8. 2027).
   Fix: »alle weiteren Stichtage werden vom ersten aus gerechnet (Lesart, damit eine Klemmung am Monatsende nicht weiterwirkt)«, wie in den Befunden von Wien.
4. `KtnAG`, `rechtzeitig` und `## Befunde` (»für alle Gruppen gleich«): Die Funktion kennt keine Anlage und gibt auch für den Treppenschrägaufzug nach § 1 Abs 4 »nein«, obwohl § 8 dort nicht gilt.
   Fix: Docstring und Befund auf Anlagen beschränken, für die `intervall` einen Abstand kennt (»sonst keine Aussage«); im Docstring von `intervall` auch `none` für diesen Fall nennen.

## Klasse 3 (fehlende Prüfung)

5. `OoeAufzG`: Lesart 3 (»die Anordnung allein trägt ein Ergebnis«) hat kein Beispiel; die Mutation `| none, a => none` in `frist` überlebt.
   Fix: `rechtzeitig none (some 6) ⟨2026,1,15⟩ ⟨2026,7,15⟩ = .ja` und `… ⟨2026,7,16⟩ = .nein`.
6. Alle fünf Module: kein Grenzbeispiel mit Monatsende (Klemmregel, in Wien wörtlich 31. 8. → 30. 11.) und keines mit Feiertag an einem Werktag; `OoeAufzG` und `NOeAufzO` haben auch keines mit Wochenende.
   Fix: Wien `rechtzeitig ⟨2026,8,31⟩ ⟨2026,11,30⟩ = .ja`, `… ⟨2026,12,1⟩ = .nein`; Stichtag 14. 2. 2026 (Ende Christi Himmelfahrt, 14. 5.): 15. 5. `.offen`; OÖ/NÖ mit Beginn 10. 4. 2026 und 12 Monaten (Ende Samstag): 12. 4. 2027 `.offen`.
7. `KtnAG`, `TirAufzHG`: die Grenze `fassungAb` ist nur mit 2007 geprüft. Fix: Vortag (31. 12. 2013 bzw. 6. 7. 2026) ergibt `none`/`.offen`.

## Klasse 4 (Text)

8. In „…“ steht Nicht-Wortlaut (Hausstil): `TirAufzHG` Lesart 1 „richtet sich nach der Abnahmeprüfung“ (Gesetz: „der sich nach der Abnahmeprüfung richtet“) und `naechsterStichtag` „der Stichtag … unberührt“; `KtnAG` „bleibt unberührt“, „der Stichtag … unberührt“; `NOeAufzO`/`OoeAufzG` „keine Rechtsprechung“, „nicht geregelt“. Fix: Wortlaut zitieren oder ‚…‘.
9. Lesart 1 in Wien, Kärnten, Tirol nennt eine Eingabe `faelligkeit`, die es nicht gibt (Parameter: `stichtag`).
10. `KtnAG` Lesart 5 und `WrAufzG` Lesart 4: »Begriff nicht aus § 2 gelesen«. Er steht dort (Kärnten § 2 lit e; Wien § 2 Abs 1 Z 5 mit Maßen, 300 kg, 1,0 m/s). Fix: Definition nennen, Einordnung bleibt Eingabe.
11. `WrAufzG`: »(Z. 823 des RIS-Textes)« ist eine Zeilennummer einer Arbeitsdatei: streichen. Hubtische mit Bedienpersonen (§ 2 Abs 1 Z 6) passen in keine Gruppe des § 11 Abs 2: unter Annahmen nennen.
12. Die Tabelle »Erledigung« im ersten Review ist überholt (Funde 4, 10, 13 sind inzwischen modelliert). Ebenso der PR-Text: Kärnten § 1 Abs 4 ist herausgerechnet; freie Tage ergeben »offen« mit Verschiebung; vom Monatsende wandert der Stichtag im Code nicht; sechs Fragen statt vier; OÖ/NÖ liefern `.offen`, nicht `none`; die Hashes stehen in `stand/`. Auch `Fragen`, OÖ: »diese Verordnung« setzt voraus, dass es eine gibt (»eine solche Verordnung ist nicht gelesen«).

## Schritt 1 (ohne Modell)

- Fragen: Wien ein Tragmittel: ja, 6 Monate. 15. 1. 2026 → 16. 4. 2026: nein. Kärnten 90 kg: ja, alle drei Jahre. Güteraufzug Wien (24) gegen Tirol (12): ja. OÖ und NÖ: das Gesetz nennt keinen Abstand, offen.
- Fristen Wien/Kärnten/Tirol: Stichtag + 3 Monate ist der letzte Tag, danach zu spät; Ende am Samstag, Sonntag, Feiertag: Verschiebung offen; 30. 11. + 3 = 28. 2.; vor der gelesenen Fassung kein Urteil.
- Ausnahmen: Kärnten § 1 Abs 4 und 5, § 2 lit g; Tirol § 1 Abs 2; OÖ § 1 Abs 2; NÖ § 1 Abs 2; Wien Nutzungseinheit (24 Monate neben 6/12/36).

## Gegenproben

Drei »no effect«-Abschnitte nachgelesen (Wien § 15; Tirol §§ 16 und 12; Kärnten §§ 10 und 15): kein eigener Prüfabstand; Verweise nur auf die Fristen des § 10 (Tirol) bzw. § 8 (Kärnten) und die Sperre bei unterbliebener Prüfung. Volltextsuche in den gespeicherten Rechtsprechungsseiten: keine Entscheidung zu den Abständen dieser fünf Gesetze (»Zeitabstände« nur zum Oö. Gesetz 1956). Die Normzitate der Köpfe stehen wörtlich im Gesetzestext (außer Fund 8).

## Erledigung

| Fund | Erledigung |
|---|---|
| 1, 2 | Paragraphen unter `## Nicht modelliert` in Tirol und Kärnten berichtigt |
| 3 | Lesart 1 in Wien, Kärnten, Tirol: Folgestichtage vom ersten Stichtag aus |
| 4 | `KtnAG` `rechtzeitig` nimmt die Anlage und bleibt offen, wo `intervall` keinen Abstand kennt; Docstrings ergänzt |
| 5 bis 7 | Grenzbeispiele ergänzt: Anordnung allein, Monatsende, Feiertag, Wochenende, Vortag von `fassungAb` |
| 8 bis 11 | Anführungen, Eingabenamen, Begriff Kleingüteraufzug, Hubtische mit Bedienpersonen, Zeilennummer berichtigt |
| 12 | Die Tabelle »Erledigung« des ersten Reviews gibt dessen Stand wieder; maßgeblich sind die Module und diese Tabelle. Frage zu Oberösterreich umformuliert |

Ein zweiter, getrennter Durchgang nur über die Lean-Aussagen fand keine falschen oder unerfüllbaren Sätze. Geändert nach
seinen Hinweisen: Frage zu Niederösterreich (Antwort »Offen« passend zum Satz), Gruppe der Kleingüteraufzüge aus der Nutzmasse
(`kleinGueterGruppe`, Grenze 100 kg), beide Grenztage in der Wiener Frage, `anordnung_nur_strenger` als ausgewiesen
gekennzeichnet und nicht mehr in der Modultabelle.

## Nachtrag: Tirol § 10

Nach den Durchgängen wurde die Seite der Bestimmung im RIS gelesen: § 10 (`LTI40034404`) ist seit 22. Dezember 2012 in Kraft, eine
spätere Fassung ist dort nicht ausgewiesen. Die Grenze `fassungAb` in `AustrianLawLean/TirAufzHG/Pruefung.lean` wurde vom 7. Juli 2026
(Datum der Novelle zu § 8) auf den 22. Dezember 2012 vorverlegt, mit Beispielen an beiden Seiten; die Norm steht in `stand/`. Die
Angaben oben zum 6. bzw. 7. Juli 2026 sind damit überholt.

## Nachtrag: Wien § 13 Abs 4 und Fristen im Frühjahr 2020

Bei der Schlussprüfung fiel auf: § 13 Abs 4 des Wiener Aufzugsgesetzes 2006 lässt eine Außerbetriebnahme über den Stichtag hinaus zu
und verlangt die regelmäßige Überprüfung vor der Wiederinbetriebnahme. `rechtzeitig` gab auch dann »nein«. Jetzt ist die
Außerbetriebnahme eine Eingabe, das Ergebnis nach dem Ende der Toleranz ist in diesem Fall offen (`ausser_betrieb_nie_nein`).
In den übrigen vier Modulen steht nun, dass eine Fristenhemmung im Frühjahr 2020 nicht geprüft ist.
