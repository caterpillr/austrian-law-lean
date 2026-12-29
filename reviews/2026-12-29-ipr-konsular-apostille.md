# Review: Apostille, Konsularbeglaubigung (29. 12. 2026)

Geprüft gegen die lokalen Gesetzestexte, nichts gebaut. Kurz: A = `ApostilleG/Ausstellung.lean`, K = `KBeglG/Vermerke.lean`, V = `KBeglVO/Beglaubigung.lean`, F = `Fragen/KonsularBeglaubigung.lean`.

## Funde

1. **Klasse 1** · A `zustaendig`, `.sonstige`: `vollziehungBund = false` ergibt `.landesregierung`. „Nicht Bund“ ist nicht „Land“: Z 4 lit b verlangt Vollziehung des Landes; eine Urkunde außerhalb beider Vollziehungen bekäme so eine Zuständigkeit. Dreiwertige Ebene (Bund, Land, keine → `offen`). Damit auch `.kammer` mit Landesvollziehung entscheidbar (jetzt `offen`, obwohl Z 4 lit b naheliegt).
2. **Klasse 1** · K `vermerkErgebnis`, `ohne_hinweis_nein`: § 4 Abs 3 Satz 2 regelt den Inhalt des Vermerks und nennt keine Rechtsfolge. „Ohne Hinweis → Vermerk `nein`“ ist erfunden (AGENTS: Ordnungsvorschrift ist kein Ausschlussgrund). Hinweis getrennt als Inhaltsmangel führen.
3. **Klasse 1** · K `zweifel`, Befunde: § 3 Abs 4 verweigert auch bei „Verdacht der Verletzung oder Umgehung von Rechtsvorschriften oder einer sonstigen missbräuchlichen Verwendung“. Docstrings nennen nur „Zweifel“; wer ohne Zweifel, aber mit Verdacht `.nein` eingibt, erhält `ja`. Eigene Wertung `verdacht`. Auch nennen: Zweifel an der inhaltlichen Richtigkeit zählen nur bei ausländischen öffentlichen und bei privaten Urkunden.
4. **Klasse 1** · V Nicht modelliert behauptet „§ 6 (Vidimierung): siehe `KBeglG/Vermerke.lean`“. Dort fehlt § 6 KBeglVO ganz: Voraussetzung, dass Abschrift und Original eindeutig lesbar sind (unlesbare Kopie → Modell `ja`). Zudem „hat … zu bestätigen“; K sagt, die Behörde entscheide (§ 4 KBeglG „können“). Lesbarkeit als Eingabe, Pflicht nennen.
5. **Klasse 1** · V `privatBeglaubigungZulaessig`: liefert `ja` ohne die Bedingung des § 3 Abs 1 Z 2 lit b KBeglG (Verwendung in Österreich oder für österreichische Staatsbürger/Österreich zuzurechnende juristische Personen; sublit bb: „soweit eine Beglaubigung in Österreich nicht möglich oder nicht zumutbar ist“). Die Unterschrift ist dann gar nicht zu beglaubigen. Als Eingaben aufnehmen oder Funktion umbenennen (nur Verfahrensvoraussetzungen § 5 Abs 1).
6. **Klasse 1** · V `ueberbeglaubigungZulaessig`, `privatBeglaubigungZulaessig`, `ausgesetzt`: § 9 ist nicht verbunden. Eine Urkunde aus dem Sudan, die alles erfüllt, ergibt `ja`. Aussetzung in das Ergebnis einbauen oder die Annahme „Staat nicht in § 9“ am Ergebnis nennen. Ob § 9 auch Überbeglaubigungen erfasst, als Lesart benennen.
7. **Klasse 1** · F `frage_apostille_keine_weitere_beglaubigung`: „in Österreich oder im Ausland … Nein“. § 5 und § 1 gelten nur im Rahmen des Übereinkommens; in einem Nichtvertragsstaat ersetzt die Apostille die Beglaubigung nicht. Frage auf § 5 bzw. Vertragsstaaten eingrenzen.
8. **Klasse 2** · A `zustaendig`: § 4 Abs 2 gibt bei elektronischer Apostille dem Bundesminister zusätzlich Registerauszüge (Z 2) und Verordnungsurkunden. Das Ergebnis `.berufsvertretungsbehoerde` setzt eine Papier-Apostille voraus; die Annahme steht nicht am Ergebnis.
9. **Klasse 2** · K `elektronischNichtAusgeschlossen` (§ 5) steht neben `vermerkErgebnis`: ein Vermerk auf einer elektronisch errichteten Urkunde kann `ja` sein, ohne Ausstattung und Verordnungsfall. Die gelesene KBeglVO bestimmt selbst keinen solchen Fall.
10. **Klasse 2** · V `privatBeglaubigungZulaessig`: § 5 Abs 3 (Geburtsdatum feststellen und bestätigen) fehlt und steht nicht unter Nicht modelliert.
11. **Klasse 2** · V `Identitaetsfall`: `lichtbildausweis` ohne Gültigkeit; § 5 Abs 4 Z 3 spricht vom „gültigen“ Ausweis mit Lichtbild und Unterschrift. `andereUrkunde` enthält die Wertung „deren Besitz für die Annahme der Identität … spricht“ als `Bool`.
12. **Klasse 2** · V `ueberbeglaubigungAbStichtag`: „`ausgestellt` ist das Datum des Vermerks“ ist mehrdeutig. Maßgeblich ist wohl der Tag der Überbeglaubigung; mit dem Datum eines Vermerks von 2012 käme heute fälschlich `none`.
13. **Klasse 2** · V `ueberbeglaubigungZulaessig`: der Text sagt „ist … überzubeglaubigen, wenn“ (nicht „nur wenn“). `nein` bei fehlender Voraussetzung und „nur zulässig, wenn“ als Lesart ausweisen.
14. **Klasse 3** · V `Zeugenfall.amGeschaeftBeteiligt`: Z 2 schließt auch die darin **Begünstigten** aus; Docstring und Befund nennen nur die Beteiligung. Feld entsprechend beschreiben.
15. **Klasse 3** · V `identitaet_ein_weg_genuegt`: beweist nur lit a, Name und Befund sagen „ein Weg“. Ebenso „Fehlt eine sicher“: bewiesen nur für die Lesbarkeit.
16. **Klasse 3** · A `gericht_im_sprengel`: Docstring „nur … im eigenen Sprengel“, bewiesen ist die hinreichende Richtung. K Befunde: „ein `nein` lässt die Befugnis unberührt (`zweifel_verweigert`)“, der Satz behandelt nur `ja`.
17. **Klasse 2** · A HG Wien: ausgenommen ist sein Präsident als Aussteller; die Urkunden bleiben Urkunden „von einem anderen Gericht … im Sprengel“ (naheliegend: Präsident des anderen Wiener Gerichtshofs, im Text nicht benannt). `offen` ist vertretbar, die Begründung „kein Zuständiger genannt“ sollte diese Lesart nennen.
18. **Klasse 4** · A: „siehe Befunde“ zum Stichtag, dort steht nichts; Rechtsprechungsabschnitt („offen“, „Ergebnisse stehen im Prüfblatt“) widersprüchlich. V Nicht modelliert: „§ 1 und § 2 (… Begriffe …)“ falsch und doppelt; der Satz zu „§ 5 Abs 1 Satz 1 und die Subsidiarität“ ist verunglückt. V `ausgesetzt`: andere Schreibweise („Demokratische Republik Kongo“) ergibt `false`.

## Prüfung der Fragen

- Apostille: beginnt mit „Nein“; für „im Ausland“ zu weit (Fund 7).
- Präsidentschaftskanzlei: „Ja“, stimmt (§ 3 Z 1 lit a); für Papier- und elektronische Apostille.
- Handelsgericht Wien: „Nein“ stimmt nach dem Wortlaut, der Satz beweist es aber nicht: `.offen` betrifft die Zuständigkeit für Urkunden des Gerichts, nicht die Befugnis seines Präsidenten (Klasse 3).
- 17-jähriger Zeuge: „Nein“, stimmt.
- Vidimierung zur Verwendung in Österreich: „Nein“, stimmt.

## Grenzfälle

- Apostille am 30. 6. 2017 → `none`, am 1. 7. 2017 → Ergebnis: stimmt; Anknüpfung an die Apostille ist eine zulässige, ausgewiesene Lesart. Ohne Apostille `none`: stimmt.
- Vermerk am 31. 12. 2012 → `none`, am 1. 1. 2013 → Ergebnis: stimmt.
- Elektronischer Registerauszug der Botschaft: auch Minister zuständig (Fund 8). Urkunde einer Körperschaft außerhalb behördlicher Aufgaben: `offen` erwartet (Fund 1).
- Alle vier Voraussetzungen erfüllt, Urkunde aus § 9-Staat: `nein` erwartet (Fund 6). Unterschrift, in Österreich zumutbar beglaubigbar: `nein` erwartet (Fund 5).
- Genau 18 Jahre: nicht nach Z 1 ausgeschlossen, stimmt. Unbeteiligter, aber begünstigter Zeuge: ausgeschlossen (Fund 14).
- Zweifel an der inhaltlichen Richtigkeit einer österreichischen öffentlichen Urkunde: kein Verweigerungsgrund (außer Verdacht) (Fund 3).
- Liste § 9 (13 Staaten) stimmt mit dem Text überein. Stichprobe der Zitate (§ 3 Z 3 ApostilleG, §§ 3 Abs 4 und 4 Abs 1 KBeglG, §§ 3 Abs 1, 5 Abs 1 lit d und 5 Abs 2 KBeglVO): wörtlich.

Gesamturteil: Nicht freigabereif; Funde 1 bis 7 vor dem Merge beheben, der Rest ist Schärfung von Annahmen und Docstrings.

## Erledigung

| Fund | Was geschehen ist |
| --- | --- |
| 1 | `ApostilleG.Ausstellung.Vollziehung` mit Bund, Land, keine; `keine` ergibt `offen`. |
| 2 | `ohne_hinweis_nein` entfernt. Fehlender Hinweis ist `hinweisMangel` (Inhaltsmangel), das Ergebnis ändert er nicht. |
| 3 | Eigene Eingabe `verdacht`; Verweigerung bei `oder zweifel verdacht`. Docstring nennt die Gegenstände des Vermerks. |
| 4, 5, 6, 10–13 | KBeglVO nicht im Paket (Entwurf nach `state/work/ipr-konsular-apostille/drafts/KBeglVO/`). |
| 7 | Frage auf die Vertragsstaaten des Übereinkommens von 1968 eingegrenzt. |
| 8 | Befund: das Ergebnis gilt für die Papier-Apostille nach § 3; § 4 nicht modelliert. |
| 9 | Nicht übernommen: `elektronischNichtAusgeschlossen` ist ein Wert nach § 5, ohne Verordnung kein Ergebnis; Lesart im Docstring. |
| 14 | Entfällt mit KBeglVO. |
| 15 | `identitaet_ein_weg_genuegt` entfällt mit KBeglVO. |
| 16 | Docstring von `gericht_im_sprengel` nennt nur die hinreichende Richtung. |
| 17 | Befund nennt die Lesart Präsident eines anderen Gerichtshofs als naheliegend. |
| 18 | Befund zum Stichtag ergänzt; Rechtsprechungsabschnitt präzisiert. |
