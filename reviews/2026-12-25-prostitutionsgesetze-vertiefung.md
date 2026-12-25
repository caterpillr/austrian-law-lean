# Review Prostitutionsgesetze der Länder: Verfahren, Schließung, Übergang

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Unabhängiger zweiter Leser. Stand 25. Dezember 2026. Nichts gebaut, nichts mutiert, im Zweig nichts geändert. Von den Gates lief nur
`python3 tools/module_erzeugen.py --pruefen`.

**Vorgehen:** Zuerst nur die Gesetzestexte, die Fragen und die Funktionssignaturen gelesen und die Antworten sowie die Grenztage selbst
bestimmt, dann den Diff. Die zehn Fragen und die Grenztage (Erlöschen 2. März 2027, § 19 Abs 4 und 6 Oö. SDLG, § 11 Abs 3 Oö. SDLG,
§§ 16 und 16b Stmk. ProstG, § 17 K-PRG, §§ 14 und 17 Abs 8 WPG) stimmen im Ergebnis mit dem Modell überein. Eine Einschränkung: Bei der
Jugendlichen in Wien fehlt in der Antwort der Vorbehalt des § 17 Abs 8 Satz 4 (Befund 12).

**Urteil: noch nicht reif.** Befunde 1 und 2 rechnen falsches Recht, Befund 3 macht das Gate rot. Die Korrekturen sind klein.

## Befunde

1. **Klasse 1, § 11 Satz 3 K-PRG mit Art II Abs 2 der Novelle LGBl. Nr. 105/2012, `KtnProstG/Verfahren.lean`,
   `pruefungParagraph7litBundH`.** Die Funktion kennt die Altbewilligung nicht. Für eine beim Inkrafttreten der Novelle rechtskräftige
   Bewilligung, bei der lit h nicht vorlag, ohne Anhebung der Höchstzahl, antwortet `pruefungParagraph7litBundH stichtag false false`
   mit `some true`. Nach Art II Abs 2 lit b „findet § 7 lit. h … keine Anwendung“, und lit b ist in der früheren Fassung zu lesen.
   `KtnProstG.Querschnitt` (Feld Altbewilligung, `ktn_altbewilligung_grenze`) rechnet das richtig, beide Module widersprechen sich also.
   Richtig: lit b und lit h getrennt ausgeben und die Altbewilligung als Eingabe führen (lit h dann nur bei Anhebung, lit b nach alter
   Fassung). Dabei auch den verunglückten Satz unter `## Nicht modelliert` neu schreiben („die Art II der Novellen … (letzterer für die
   Frage, welche Fassung …: nicht gelesen)“).
2. **Klasse 1 (nur Altfälle 1990 und 1998), § 17 Abs 4 K-PRG und § 16 Abs 4 Stmk. ProstG, `KtnProstG.Verfahren.altbordellDarf` und
   `StmkProstG.Verfahren.altbetriebDarf`.** Innerhalb der Monatsfrist darf weiterbetrieben werden; das Verbot greift erst „nach Ablauf
   dieser Frist“. Ohne Ansuchen rechnen beide Funktionen so. Mit verspätetem Ansuchen antworten sie aber auch für einen Stichtag in der
   Frist `nein`: `altbetriebDarf ⟨1998, 3, 15⟩ (some ⟨1998, 4, 15⟩) false true = some .nein`, mit `none` statt des Ansuchens `.ja`.
   Dasselbe gilt für Kärnten, dort auch bei `voraussetzungen = false` vor dem Tag des Ansuchens. Richtig: Liegt der Stichtag vor dem
   Ansuchen (oder ist dieses verspätet) und noch in der Monatsfrist, wie bei `none` rechnen.
3. **Klasse 3, `AustrianLawLean.lean` und `site/module.md` nicht neu erzeugt.** `module_erzeugen.py --pruefen` endet mit Fehler: Die fünf
   Verfahrensmodule und `Fragen/ProstitutionVerfahren` fehlen in den Importen (und die Tabellenzeilen in `site/module.md`).
   `lake build AustrianLawLean` baut die neuen Sätze damit nicht. Richtig: `python3 tools/module_erzeugen.py`, danach das ganze Gate.
4. **Klasse 2, § 17 Abs 2 Oö. SDLG, `OoeProstG/Verfahren.lean` und `OoeProstG/Querschnitt.lean`.** Der Satz „Der Versuch ist strafbar“ ist
   im Kopf von `Verfahren` zitiert, aber nirgends modelliert, und der Hinweis „Abs 2 (Versuch)“ ist aus `## Nicht modelliert` des
   Querschnitts gestrichen worden. Richtig: modellieren (wie `versuchStrafbar` in der Steiermark) oder Zitat streichen und wieder als
   nicht modelliert führen.
5. **Klasse 2, § 11 Abs 4 Oö. SDLG.** Rechtsfolge der Schließung und Aufhebung bei Wegfall des Grundes (mit der Ausnahme des Abs 3
   dritter Satz) sind weder modelliert noch unter `## Nicht modelliert` genannt. Für Wien gibt es `aufhebung`, Kärnten und Steiermark
   nennen die Lücke. Richtig: nennen oder modellieren.
6. **Klasse 2, NÖ, `NOeProstG/Verfahren.lean`, `## Rechtsprechung`.** Gesucht wurde nur unter ‚§6‘. Die Abfrage ‚ProstG NÖ 1984 §4‘ ergibt
   vier Rechtssätze, darunter VwGH 29. 4. 2015, Ro 2014/03/0071 (ECLI:AT:VWGH:2015:RO2014030071.J03) zur modellierten Anzeigepflicht:
   Die Anzeige ist ein Anbringen nach § 13 AVG; ist die Prostitution dort durch (auch spätere) Verordnung unzulässig, hat die Behörde sie
   mit Bescheid zu untersagen. Richtig: anführen; die Untersagung als nicht modelliert nennen.
7. **Klasse 4, falsche Angabe zur Rechtsprechung, `OoeProstG/Verfahren.lean`.** „Die Volltextsuche … ergab je zwei Entscheidungen; ihre
   Normzeilen nennen §§ 1 bis 4 … (VwGH Ro 2014/04/0060, Ra 2016/03/0048)“ stimmt nicht. Die VwGH-Suche ergab Ro 2014/04/0060 und
   Ra 2016/08/0048 (ASVG). Die zwei Treffer der LVwG (Wien, zum Wiener Gesetz; Salzburg, ASVG) nennen das Oö. SDLG in den Normzeilen
   nicht. Ra 2016/03/0048 stammt aus der Suche zum Kärntner Gesetz. Richtig: entsprechend berichtigen. In `KtnProstG/Verfahren.lean`
   nennen die Normzeilen außer §§ 2, 4, 5 und 16 auch § 12 (VwGH 96/10/0148).
8. **Klasse 4 (mit Klasse 3), Korrektur vor 2000, `LandesProstitution.Gemeinsam.bisFristende`.** Der Fehler ist behoben: Vor 2000 wird nur
   noch mit dem Kalender verglichen, ab 2000 rechnet die Funktion wie bisher. Aber das `offen`-Fenster von einem Monat ist viel weiter als
   jede Verschiebung: Rechtskraft 2. März 1998, Aufnahme 25. März 1999 ergibt `offen`, obwohl die Frist sicher abgelaufen ist. Richtig:
   das Fenster auf wenige Tage verengen oder die Grobheit im Kopf nennen. Außerdem fehlt für die Korrektur einer veröffentlichten
   Rechnung die Zeile in `CORRECTIONS.md`.
9. **Klasse 4, „nur … wenn“, § 9 Abs 5 NÖ, `verdecktZulaessig`.** Beide Voraussetzungen erfüllt ergibt `ja`. Nach AGENTS.md 3.2 ist eine
   mit „nur … wenn“ genannte Bedingung notwendig, ihre Erfüllung nicht schon `ja`. Richtig: `offen`, oder die Lesart benennen, dass der
   Absatz die Voraussetzungen abschließend nennt.
10. **Klasse 4, § 17 Abs 8 WPG, `WrProstG.Verfahren.Tatgruppe` und `keineStrafe`.** Der Konstruktor `anbahnungOderAusuebung` umfasst auch
    Abs 4a (Werbung nach § 10 Abs 2), was der Name nicht sagt; wer eine Werbung als `sonstige` eingibt, bekommt `some false`. Bei
    `sonstige` antwortet die Funktion auch unter 14 Jahren und bei unmöglicher Zeitfolge mit `some false`, der Doc-Kommentar verspricht
    dort `none`. Richtig: Namen erweitern, Prüfungen vor die Tatgruppe ziehen.
11. **Klasse 4, veraltete Kopftexte.** `StmkProstG/Querschnitt.lean` führt „§ 10 Abs 3 bis 6 (… Hausverbot)“ weiter als nicht modelliert,
    obwohl `zutrittZuUntersagen` Abs 6 rechnet. In `WrProstG/Querschnitt.lean` steht „ohne diesen Strafverzicht“ jetzt ohne Bezug, und die
    Aufzählung darüber nennt §§ 14 und 17 Abs 7 bis 9a weiter als nicht modelliert.
12. **Klasse 4, `frage_wr_jugendliche`.** Die Antwort „Nein“ verschweigt, dass bei selbst verschuldetem Fernbleiben vom Beratungsgespräch
    bis zu 200 Euro drohen. Den Auftrag zum Gespräch nennt die Antwort, der Satz beweist ihn nicht (`aufgetragen` ist Eingabe).
    Richtig: Vorbehalt ergänzen und `strafeOhneGespraech` in den Satz nehmen.
13. **Klasse 4, § 10 Abs 2 Z 3 lit a Stmk, `bekanntgabeRechtzeitig`.** Eine Bekanntgabe vor der Aufnahme ergibt `none`. „längstens binnen
    drei Tagen nach Aufnahme“ setzt eine äußerste Grenze; ob eine frühere Meldung genügt, sollte wenigstens als Lesart benannt sein.

## Prüfblatt

Stichprobe der mit „no“ bezeichneten Stellen am Text: § 7 Oö. SDLG, §§ 12 bis 14 Stmk. ProstG, § 13 WPG. Sie enthalten Zahlen und
Rechtsfolgen (50 Meter, ein Monat, drei Jahre, § 13 Abs 6 Erlöschen der Kenntnisnahme), sind aber als nicht modelliert ausgewiesen;
kein Befund. Wiederholte Rechtsprechungsabfrage: ‚ProstG NÖ 1984 §4‘ (VwGH), siehe Befund 6. Die Rechtssatz-Zitate zu 2006/09/0050 und
Ra 2024/03/0002 stehen so im Rechtssatz.

## Erledigung

| Nr | Was getan wurde |
|----|-----------------|
| 1 | `pruefungParagraph7litBundH` durch `pruefungLitB` und `pruefungLitH` ersetzt (Altbewilligung als Eingabe), Kopf und Frage angepasst. |
| 2 | `altbordellDarf` und `altbetriebDarf`: während der Monatsfrist `ja`, gleich wann angesucht wird; je ein Beispiel. |
| 3 | Integration mit `tools/integrieren.py` (Importe und Modultabelle erzeugt). |
| 4 | § 17 Abs 2 Oö. SDLG unter „Nicht modelliert“ genannt, Zitat gestrichen. |
| 5 | § 11 Abs 4 Oö. SDLG unter „Nicht modelliert“ genannt. |
| 6 | VwGH Ro 2014/03/0071 angeführt, Untersagung unter „Nicht modelliert“. |
| 7 | Rechtsprechungsabsätze der Module für Oberösterreich und Kärnten berichtigt. |
| 8 | `offen`-Fenster vor 2000 auf fünf Tage verengt, Beispiele, Zeile in `CORRECTIONS.md`. |
| 9 | `verdecktZulaessig` gibt bei erfüllten Voraussetzungen `offen`. |
| 10 | Konstruktor in `anbahnungWerbungOderAusuebung` umbenannt; Doc-Kommentar sagt, dass bei `sonstige` keine Altersprüfung erfolgt. |
| 11 | „Nicht modelliert“ der Querschnitt-Module für Steiermark und Wien berichtigt. |
| 12 | Antwort und Satz zu `frage_wr_jugendliche` um die Geldstrafe bis 200 Euro ergänzt. |
| 13 | Lesart im Doc-Kommentar von `bekanntgabeRechtzeitig` genannt. |
