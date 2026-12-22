# Review HOG: Antrag, Beginn, Mitwirkung, Anzeige und Ersatz (§§ 5, 7 Abs 3, 8, 9, 19a, 19b)

Geprüft: `AustrianLawLean/HOG/Verfahren.lean`, `AustrianLawLean/Fragen/HeimopferVerfahren.lean`, die Kopfänderungen in
`HOG/Anspruch.lean` und `HOG/Rente.lean`. Maßstab: Gesamtfassung des HOG und die gespeicherten Entscheidungstexte
(kein eigener RIS-Abruf). Nichts gebaut, keine Mutation, kein Gate; die Lean-Ergebnisse sind aus dem Code gelesen.

## Befunde

### Klasse 1 (falsches Recht durch verdrehte Ungleichung oder Rundung)

Keine. Jahresfristen (30. 6. bis 2. 7. 2018, 30. 6. bis 2. 7. 2019, 23. bis 27. 2. 2024), die vier Wochen
(29./30. 12. 2026, Weihnachten), Sterbemonat und Folgemonat stimmen beidseitig. Die wörtlichen Zitate stehen im Text.

### Klasse 2 (sachlicher Widerspruch, feste Antwort bei offener Frage)

1. **`beginnAbs3a`** (Z. 246): Nach dem Jahr ab Kundmachung wird immer der Folgemonat geliefert. § 5 Abs 1 Satz 4
   („gilt sinngemäß auch, wenn die in § 1 normierten Anfallszeitpunkte erst nach dem Inkrafttreten eintreten“) bleibt
   unbeachtet, und § 19b Abs 2 verdrängt ihn nicht. Gegenbeispiel: Anfall 1. 5. 2025, Antrag 15. 6. 2025 ergibt fest
   `.am ⟨2025, 7, 1⟩`. Läuft das Jahr ab dem Anfall (die Lesart, die das Modul bei `beginn` und
   `fristbeginn_entscheidet` selbst offenhält), gebührt die Rente ab 1. 5. 2025. Richtig: bei Anfall nach dem
   Fristbeginn den Fristbeginn als Eingabe führen oder beide Ergebnisse als `.offen` liefern.
2. **`antragstag`, `gemeindeamt_wahrt_frist`** (Z. 156, 234): „Beim zuständigen Träger selbst zählt das Einlangen“
   steht weder in Abs 1 noch in Abs 2. Ob der Postlauf nicht eingerechnet wird (§ 33 Abs 3 AVG, für die Träger über das
   jeweilige Verfahrensrecht), ist nicht geprüft und nicht als Lesart genannt. Der zweite Konjunkt sagt für „am
   29. 6. 2018 auf den Weg gebracht, am 9. 7. eingelangt“ fest „ab August 2018“, während derselbe Antrag beim
   Gemeindeamt ab Juli 2017 zählt. Richtig: Postlauf als Lesart mit Gegenlesart führen (bei Abweichung offen) oder die
   Parameter so benennen und beschreiben, dass nur persönliches Einbringen gemeint ist.

### Klasse 3 (fehlende Stelle, fehlende Voraussetzung oder Rechtsfolge)

3. **§ 15 Abs 4** („Anträge nach diesem Bundesgesetz können auch direkt bei der Kommission eingebracht werden.“):
   `Stelle` kennt die Rentenkommission nicht; sie fällt unter `sonstige` und erhält `none`. Die Aussage „für eine nicht
   genannte Stelle“ ist nur für Abs 2 richtig. Richtig: eigener Konstruktor (mit welchem Tag er zählt, ist zu
   entscheiden oder offen), mindestens ein Eintrag unter `## Nicht modelliert`.
4. **`beginn`** (Z. 192): „`anfall` … frühestens der 1. Juli 2017“ wird nicht abgefangen. Der gewöhnliche Fall
   Eigenpension seit 2010 mit `anfall := ⟨2010, 1, 1⟩` und rechtzeitigem Antrag ergibt `.am ⟨2010, 1, 1⟩`, also eine
   Rente vor dem Inkrafttreten. Richtig: `spaeterer inkrafttreten anfall` wie in `beginnAbs3a`, mit Satz.
5. **`amtswegigNachUrteil`** (Z. 264): Der Docstring sagt „Zuerkennung ab 1. Jänner 2023“, das Ergebnis trägt kein
   Datum, und kein Satz belegt es. Richtig: den Beginn mitliefern oder den Docstring darauf beschränken.
6. **`herstellen`** (Z. 366): Die Rechtsfolge „mit Wirkung vom Tage der Auswirkung des Irrtums oder Versehens“ fehlt
   und steht nicht unter `## Nicht modelliert`.

### Klasse 4 (Prosa, schwache Sätze)

7. `## Befunde` und Docstrings sagen mehr als die Punktwerte: „Ein Antrag bis 30. Juni 2018 … ab 3. Juli 2018 sicher
   nicht mehr“ (`antrag_im_ersten_jahr` prüft einzelne Tage), „Bis 23. Februar 2024 sicher“ (`abs3a_grenzen`), „bis
   dahin `ja`“ (`anzeige_grenze`). „Wirkt auf den 1. Juli 2017 zurück“ gilt zudem nur bei Anfall an diesem Tag.
   Richtig: Allsätze beweisen oder „zum Beispiel am“ schreiben.
8. `## Befunde`, „der Rechtsirrtum nicht (`herstellung_nie_verneint`)“: Der Satz kennt keinen Rechtsirrtum; er sagt
   nur, dass `herstellen` nie `.nein` liefert. Richtig: so formulieren.
9. `beginn_nach_frist`, `angehoeriger_ja_gdw`, `ersatz_bewusst`, `ersatz_nur_erkennen`, `abgelehnt_bleibt`,
   `herstellung_nie_verneint`, `anpassung_2018` entfalten nur Definitionen und sind nicht so ausgewiesen.
   `neuZuEntscheiden`, `amtswegigNachUrteil` und `bundesamtZustaendig` sind Identität bzw. Negation.
10. `frage_gutglaeubig`: „ohne bewusst falsche Angaben“ schließt die bewusste Verschweigung und den Vertreter nicht
    aus; dann wäre die Antwort „Ja“. Richtig: „weder unwahre Angaben noch Verschweigung, auch nicht durch den
    Vertreter, und weder Opfer noch Vertreter mussten es erkennen“.
11. **§ 8, Fristbeginn:** 28 Tage ab der Änderung stehen als Lesart im Kopf, ohne Gegenlesart (etwa ab Kenntnis, bei
    einer Zuerkennung nach dem VOG naheliegend). Ein Satz oder ein Hinweis auf die Gegenlesart fehlt.
12. `## Nicht modelliert` nennt die §§ 19c bis 19f (Anpassungsfaktoren 2019 bis 2022) nicht.

## Rechtsprechung

Die Aussage im Kopf passt zu den gespeicherten Texten: Zu den modellierten Stellen fand die Gegensuche keine Aussage;
10 Rs 6/26i betrifft § 5 Abs 6. Die nicht gespeicherten Volltexte sind nicht geprüft. Außerhalb dieses Beitrags: Der
Text zu 10 Rs 6/26i nennt VfGH G 189/2018 zu § 5 Abs 6, während `HOG/Anspruch.lean` „Vfgh: keine Treffer zum HOG“
schreibt.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 (`beginnAbs3a`) | behoben: nach dem Kundmachungsjahr gilt § 5 Abs 1 mit dem `fristbeginn` des Falls; Beispiel mit Anfall 2025 in `abs3a_grenzen`. |
| 2 (`antragstag`) | als Lesart ausgewiesen (Eingabetag beim Träger; Postlauf nach § 33 Abs 3 AVG nicht geprüft), Docstring und `## Lesarten` berichtigt. |
| 3 (§ 15 Abs 4) | behoben: `Stelle.rentenkommission`. |
| 4 (Anfall vor dem 1. 7. 2017) | behoben: `beginn` nimmt nie einen früheren Tag. |
| 5, 9 (bloße Eingangsbedingungen) | `neuZuEntscheiden`, `amtswegigNachUrteil` und `bundesamtZustaendig` gestrichen und unter `## Nicht modelliert` genannt; entfaltende Sätze als ausgewiesen gekennzeichnet. |
| 6 (§ 7 Abs 3 Rechtsfolge) | behoben: `herstellen` liefert `Herstellung.abTag`. |
| 7 (Befunde „bis“/„ab“) | behoben: `erstes_jahr_2018` gilt für jeden Tag. |
| 8 (Rechtsirrtum) | Befund zurückgenommen; der Satz heißt `herstellung_ohne_ursache` und ist ausgewiesen. |
| 10 (`frage_gutglaeubig`) | Frage schließt Verschweigung und Vertreter aus. |
| 11 (§ 8 Fristbeginn) | Gegenlesart ab Kenntnis mit `anzeige_ab_kenntnis`. |
| 12 (§§ 19c bis 19f) | modelliert (`betragCent`, `betraege_2018_bis_2022`; Dokumente `NOR40209788`, `NOR40218034`, `NOR40227592`, `NOR40239089`). |

Zum Hinweis außerhalb des Beitrags: Der Satz „Vfgh: keine Treffer“ im Kopf von `HOG/Anspruch.lean` ist nicht Teil dieser Änderung; er bleibt.

## Berichtigung (Maintainer-Review, 22. 12. 2026)

Die Aussagen dieses Berichts zur Rechtsprechung stützen sich auf zehn Entscheidungstexte. Die Suche liefert 14 (zehn war die
Voreinstellung der Trefferzahl). Darunter ist OGH 10 ObS 148/20t mit einer beiläufigen Aussage zu § 5 Abs 4 und 5. Stand der
Abfragen und weitere Änderungen (Jahresfrist, § 5 Abs 7, Bezugsmonate): `2026-12-22-hog-verfahren-maintainer.md`.
