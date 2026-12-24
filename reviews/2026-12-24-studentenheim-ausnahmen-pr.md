# Review: Studentenheimgesetz, Sofortauflösung, Gastvertrag, 24-Monats-Vertrag (§ 12 Abs 5 und 6, § 5b Abs 1, § 5a Abs 2)

Prüfung nach `semantische-pruefung`: zuerst eigene Antworten aus dem Gesetzestext (Gesamtfassung, gespeichert am 24. 12. 2026), dann
Vergleich mit dem Modell. Das RIS war nicht erreichbar, keine neuen Abfragen. Keine Rechtsauskunft.

Ergebnis: **ein Fund der Klasse 2, der vor dem PR behoben werden muss.** Keine verdrehten Ungleichungen.

## Klasse 1

Keine. Die Stichtagsgrenze (31. 8. / 1. 9. 2019, § 21 Abs 4) stimmt.

## Klasse 2

**2.1 § 8 Abs 2 StudHG fehlt: ohne eingerichtete Heimvertretung braucht es keine Anhörung.** § 8 Abs 2 Satz 1: Ist spätestens zwei
Monate nach Beginn des Studentenheimjahres keine Heimvertretung eingerichtet, kann der Betreiber „sämtliche Maßnahmen, bei denen die
Mitwirkung der Heimvertretung vorgesehen ist, ohne diese vornehmen“. Satz 2 erweitert das bei Gefahr in Verzug und in Heimen, in denen
der Betreiber die Heimvertretung nach § 7 Abs 2 untersagt hat (höchstens 30 Plätze). Die Anhörung nach § 12 Abs 5 ist eine solche
Mitwirkung. Gegenbeispiel: Heim mit 25 Plätzen, Heimvertretung untersagt, Grund steht fest, keine Gefahr in Verzug. Der Text erlaubt
die Auflösung ohne Anhörung (Satz 2), `aufloesungZulaessig ⟨.ja, .nein, false, _⟩` gibt `.nein`. Ebenso in einem größeren Heim ohne
Heimvertretung ab zwei Monaten nach Jahresbeginn (Satz 1). Betroffen:
- `StudHG/Ausnahmen.lean`: `Aufloesungslage`, `aufloesungZulaessig`, `aufloesung_ohne_anhoerung_ohne_ausnahme` (Docstring „nicht
  zulässig“), `aufloesungZulaessigAm`, Dateikopf („Nicht modelliert“ nennt § 8 Abs 2 nicht);
- `Fragen/Studentenheim.lean`, `frage_sofortaufloesung` („Nein, …, außer“ Abs 6);
- `site/befunde.md`, „Sofortauflösung nur mit Anhörung“, ebenso der Befundtext in der Übergabe und die PR-Beschreibung.
`StudHG/Heimbetrieb.lean` modelliert Satz 1 schon (`ohneHeimvertretungHandeln`). Vorschlag: ein eigenes Pflichtfeld (Mitwirkung nach
§ 8 Abs 2 entbehrlich: `ja`/`nein`/`offen`) als dritter Zweig neben Anhörung und Abs 6; `offen` zwischen dem ersten und zweiten Monat
(Verhältnis Satz 1 zu Satz 2); Satz 1 an `ohneHeimvertretungHandeln` anbinden; Frage, Befund und Kopf nachziehen. Das Anhörungsrecht
der Ombudsstelle (§ 8 Abs 2 Satz 3) verweist auf § 12 Abs 2, also auf die Kündigung; für Abs 5 gegebenenfalls offen.
Das Prüfblatt führt § 8 als „no effect: Mitwirkungsrechte“; das ist falsch.
Hinweis außerhalb des Diffs: `Vertrag.betreiberkuendigung` hat dieselbe Lücke (dort bleibt aber die Ersatzanhörung nach § 12 Abs 2).

## Klasse 3

**3.1 Entfaltungssätze als Befunde.** `gastvertrag_ausgelastet`, `gastvertrag_studierender`, `zweijahresvertrag_ohne_verlangen`,
`zweijahresvertrag_nur_anfaenger` entfalten nur die Definition, sind nicht als solche ausgewiesen, und zwei davon stehen als
Schlüsselsätze in der Zeile `-- Modultabelle:` (und in `site/module.md`). Kennzeichnen und aus der Tabelle nehmen.

## Klasse 4

- `frage_gastvertrag` („bei vollem Heim nein“): gilt für den Gastvertrag. § 10 Abs 1 erlaubt in der lehrveranstaltungsfreien Zeit,
  das Heim ganz oder teilweise als Beherbergungsbetrieb zu führen, ohne Bedingung der Auslastung. Ein Halbsatz dazu fehlt. Das
  Prüfblatt führt §§ 9 und 10 als „no effect“; § 9 Abs 1 Satz 2 (freigewordene Plätze an andere Personen) ändert die Antwort nicht.
- `gastvertrag_zweijahr_grenze`: Docstring „davor überall offen“; bewiesen ist am 31. 8. 2019 je ein Fall für Gastvertrag und
  24-Monats-Vertrag.
- `gastvertragZulaessig`: Docstring einer Definition beginnt mit „Satz“; „zulässig“ prüft Dauer und „kurzfristig“ nicht (nur im
  Dateikopf gesagt).
- `frage_zweijahresvertrag`: Bei Abschluss während des Studentenheimjahres endet der Vertrag nach § 5a Abs 3 mit Ende des zweiten
  Studentenheimjahres, also früher als nach 24 Monaten; die Antwort erwähnt das nicht.

## Geprüft ohne Befund

Die Wortlautzitate im neuen Dateikopf und in den drei neuen Fragen stimmen mit dem Normtext überein (Unterschied nur in der
Großschreibung am Satzanfang). `aufloesung_monoton` und `aufloesungAm_grenze` sagen, was ihr Docstring sagt. Abs 6 (beide
Voraussetzungen kumulativ) und § 5a Abs 2 (Verlangen; Ausschluss anderer als Lesart ausgewiesen) sind richtig übersetzt.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| 2.1 | Neues Pflichtfeld `entbehrlich` und Funktion `mitwirkungEntbehrlich` (nutzt `Heimbetrieb.ohneHeimvertretungHandeln`); zwischen erstem und zweitem Monat bei Gefahr oder Untersagung `offen`; Sätze an den Grenzen, Kopf, Frage und Befund nachgezogen. |
| 3.1 | Die vier Sätze sind als ausgewiesen gekennzeichnet; die Modultabelle nennt stattdessen `mitwirkung_grenze`. |
| 4 (§ 10 Abs 1, § 5a Abs 3) | In den Antworten ergänzt. |
| 4 (Docstrings) | Berichtigt. |
| Hinweis zu `Vertrag.betreiberkuendigung` | Außerhalb dieses Beitrags, bleibt offen. |
