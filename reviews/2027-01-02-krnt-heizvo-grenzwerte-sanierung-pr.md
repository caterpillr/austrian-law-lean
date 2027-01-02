# Gegenprüfung K-HeizVO (§§ 6a, 9–13, 19, 21, 22) samt Fristenzeilen, 2. Jänner 2027

Ohne Build, ohne RIS-Abfrage; Dateien im Repository unverändert. Klassen: 1 falsches Rechtsergebnis, 2 nicht gedeckte Aussage, 3 klein.

## Klasse 1
Keine gefunden. Eigene Antworten, Grenzwerte und Daten zu allen acht Fragen decken sich mit dem Modell (Ausnahmen unten).

## Klasse 2
1. `site/beitraege/fristen/K-HeizVO.md`, Zeile 1: „muss erneuert werden, ist die Frist länger“. Länger ist sie nur unter 1 MW (§ 21 Abs 2)
   oder bei rechtmäßigen Altanlagen vor 1.4.2015 (Abs 3). Blockheizkraftwerk ab 1 MW, neuer, Erneuerung nötig: 8 Wochen
   (so auch `Sanierung.bhkw_acht_wochen` bzw. `hoechstfrist`). Beide Bedingungen in die Zeile. Das frühere Review (Nr. 11) führt das als
   behoben („nennt beide Bedingungen“), die Zeile nennt keine.
2. `Entgelt.hoechstUeberpruefung` / `entgeltZulaessig`: § 22 Abs 1 deckelt nur die „Überprüfung einer Feuerungsanlage gemäß § 15“.
   § 15 erfasst auch Blockheizkraftwerke; Motor-BHKW sind keine Feuerungsanlage (§ 3 Z 22 K-HeizG, so auch `Sanierung.Fall.bhkw`).
   Die Funktion hat keine Anlagenart und sagt für ein BHKW bei 70 Euro `some false`. Eingabe ergänzen (BHKW: `none`) oder als
   Annahme in Docstring und „Nicht modelliert“ nennen.

## Klasse 3
3. `Entgelt.abmeldungRechtzeitig`, Docstring: „nach der Zusammenrechnung des § 20a Abs 1 K-HeizG“ ohne Ausnahme. Nach Art II Abs 2
   LGBl 21/2018 (in Anl. 4 K-HeizG) gilt § 20a Abs 1 nicht für vor dem 20.12.2018 in Betrieb genommene (bzw. genehmigte) Anlagen;
   auch nicht, wenn nicht gleichzeitig betrieben (Schlussteil). Zwei alte Kessel je 600 kW: keine Frist. In den Docstring.
4. `Befunde` in `site/beitraege/befunde/APneu.md` („zwei Sanierungsfristen zugleich“): „vor April 2015 errichteter Kessel“ ohne „rechtmäßig“.
   „den Abgasverlust aber nur mäßig“ trifft nur für über 20 bis 100 % zu; bis 20 % gilt allein die Zwei-Jahres-Stufe.
5. `Fragen.frage_altanlage_acht_jahre`: „die genaue Frist steht im Prüfbericht (§ 21 Abs 3 Z 3)“. Z 3 sagt nichts vom Prüfbericht;
   Beleg ist Abs 7 Z 5 („Sanierungsfrist laut Prüfbericht“).
6. `frage_…_heizoel_leicht`: „Ölkessel, der schon seit Jahren läuft“ kann nach 2015 neu errichtet sein und über 400 kW haben; dann `some true`.
   Besser „bestehender Kessel (vor April 2015 errichtet)“ oder Leistung in der Frage. Was „neu errichtet“ abgrenzt, steht in keinem Kopf.
7. `site/betraege.md`: Die Zeilen 1 und 2 aus `UEBERSICHT.md` (61 Euro § 15; 100/61 Euro Inspektion) fehlen, weder in der Seite noch
   unter `site/beitraege/betraege/` gefunden. Einsetzen oder begründen.
8. `Sanierung.nachpruefungEnde` kennt die COVID-Öffnung nicht, die `rechtzeitig` und `abmeldungRechtzeitig` für Frühjahr 2020 haben
   (Abschluss März/April 2020 liefert ein festes Ende).
9. `Sanierung.Fall.bundesrecht`, Docstring: nennt nur Gewerbe-, Abfall-, Elektrizitätsrecht; Kesselrecht (§ 2 Abs 3 K-HeizG) fehlt,
   anders als im Modulkopf und in `Grenzwerte.Anlage`. Ähnlich die „(§ 5a)“-Docstrings in `Brennstoffe` und `Entgelt`.
10. `Brennstoffe.lager_beispiele`, Docstring „Pellets im Silo mit Vorkehrung oder im trockenen Raum“: Der Satz zeigt, dass der trockene
    Raum ohne Vorkehrung `false` ist. „beides mit Vorkehrung“.

## Korrekturen nach dem früheren Review (erstmals geprüft)
BHKW-Feld und Abs 1a, Liefer-/Einlagerungstag (§ 23 Abs 4), `kandidaten`/`beurteile`, Leistung bei der Abmeldung, vier Wochen/Monat,
`herstellerBrennstoff`, Tage in `verbrennenErlaubt`/`belegNoetig`, `gebaeudeheizung`: richtig. Offen: Nr. 11 (Fund 1), Nr. 6 teilweise (Fund 9).

## Pflichten
* die Suche nach Nachbarnormen: K-GFPO-Durchführungsverordnung und Rauchfangkehrer-Höchsttarife (das frühere Review: kein Tarif für § 15; hier nicht
  nachgelesen). die Suche in den Kundmachungen: nur LGBl 72/2026 (K-HeizG), in den Köpfen genannt.
* Tabellen §§ 9, 11, 12 Zelle für Zelle gegen den Textauszug: ohne Abweichung (Spaltenüberschriften, die dem Auszug bei § 9 fehlen,
  nicht am RIS-HTML nachgeprüft). Übersichtszeile 2 (vier Wochen, § 21 Abs 6): gedeckt.
* Funktionen gegeneinander (`grenzwerte`/`Verordnung.ueberpruefung`, `zulaessig`/`verbrennenErlaubt`, `hoechstfrist`/`rechtzeitig`): kein Widerspruch.
* Arbeitsblatt der Autoren „keine Wirkung“ §§ 8, 20, 24 nachgelesen: zutreffend.

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| 1 | Behoben: Die Übersichtszeile nennt beide Bedingungen. |
| 2 | Behoben durch Ausweisung: `entgeltZulaessig` gilt nur für Feuerungsanlagen. |
| 3 | Behoben: Docstring von `abmeldungRechtzeitig` nennt die Ausnahme. |
| 4, 5 | Behoben. |
| 6, 8, 9, 10 | Nicht geändert. |
| 7 | Nicht ergänzt: Die Seite „Beträge“ hat keinen Abschnitt für Wohnen und Heizen; die zwei Fristenzeilen stehen auf der Fristen-Seite. |
