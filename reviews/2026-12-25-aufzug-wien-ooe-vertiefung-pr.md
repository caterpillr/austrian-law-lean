# Zweites Review: Aufzugsrecht Wien und Oberösterreich (Betrieb, Sperre, Strafe, Sicherheitsprüfung)

Keine Rechtsauskunft. Vorgehen: zuerst Gesetzestexte, Fragen und Signaturen (eigene Antworten und Grenztage), danach die
Modelle, zuletzt das erste Review (`reviews/2026-12-25-aufzug-wien-ooe-vertiefung.md`) nur zur Kontrolle seiner Funde der
Klasse 1. Zum Vergleich wurden die Fassungen vom 1. Jänner 2020 der §§ 13 (`LWI40000545`) und 15 (`LWI40000547`) des Wiener
Aufzugsgesetzes 2006 gelesen. Kein Build. `tools/zitate.py` über die sechs Module ohne Fehler. Die Grenztage (Tabelle des
§ 22 Abs 4, Nachfrist nach § 22 Abs 9, fünf Jahre nach § 15 Abs 3 Z 2, acht Wochen nach § 7 Abs 1, § 11 Abs 3 und § 6a Abs 4
der Oö. Verordnung) stimmen mit den eigenen Rechnungen überein.

## Klasse 1 (falsche Aussage zum Recht)

1. **`WrAufzG/Betrieb`, Docstring von `betreuungZulaessig`: der Fund Nr. 2 des ersten Reviews ist nicht behoben.** Dort steht
   weiter: ‚Z 1 nennt Personenaufzüge und Hebeeinrichtungen für Personen (die Hebeeinrichtungen erst seit der Fassung ab
   14. November 2023; davor `none`)‘. Die frühere Z 1 lautet „der Aufzug an ein Fernnotrufsystem angeschlossen sein“ und erfasste
   damit jeden Aufzug, auch Hebeeinrichtungen und Güteraufzüge. Neu ist eine Einschränkung, keine Erweiterung. Die Tabelle
   ‚Erledigung‘ nennt den Punkt als erledigt. Vorschlag: ‚Z 1 nennt Personenaufzüge und Hebeeinrichtungen für Personen; die
   frühere Fassung nannte jeden Aufzug. Vor dem 14. November 2023: `none`.‘
2. **`Fragen/Aufzuege`, `frage_ooe_provisorische_benuetzung`:** ‚Das gilt für einen eigens angezeigten Aufzug, nicht für
   einen, der mit dem Gebäude nach der Bauordnung bewilligt wurde (Abs 2).‘ Das Nein trägt der Text nicht. § 7 Abs 4 ist nicht auf
   Abs 1 beschränkt und erlaubt die provisorische Benützung „bis zur allfälligen Versagung der Benützungsbewilligung oder Erlassung
   eines Untersagungsbescheides“. Abs 1 kennt nur die Untersagung; die Versagung einer Benützungsbewilligung weist auf den Weg
   nach der Bauordnung (Abs 2). Auch das Modell sagt für `mitGebaeude` nur `.offen`. Vorschlag: ‚Bei einem Aufzug, der mit dem
   Gebäude errichtet wurde, richtet sich die Benützung nach der Bauordnung (Abs 2); das ist hier nicht beantwortet.‘

Die Behebungen der Funde Nr. 1 (§ 13 Abs 4: Kopf, Tag in `meldepflichtig` und `pruefungVorWiederinbetriebnahme`; die Fassung
2020 hat keinen Abs 4) und Nr. 3 (Befund zu § 6a: ‚ungeänderte‘, 4. August 2026, 3. August offen) sind richtig.

## Klasse 2 (Modellierung)

3. **`WrAufzG.Betrieb.wiederbenuetzbarNachAusserBetrieb`** gibt für `behoben` und `neueKontrolle` `some true`. § 13 Abs 1 nennt
   nur notwendige Bedingungen („erst nach“), und § 13 Abs 4 letzter Satz verlangt vor der Wiederinbetriebnahme eine regelmäßige
   Überprüfung, jedenfalls nach einem Stillstand über den Stichtag (`pruefungVorWiederinbetriebnahme d true = .ja`).
   Gegenbeispiel: Stillstand über den Stichtag, Mangel behoben, Wärter hat kontrolliert, keine Überprüfung: die Funktion sagt
   dennoch ja. Vorschlag: Eingaben `ueberStichtag` und `ueberpruefung`; `false` bei fehlender Bedingung, `false` auch bei
   `ueberStichtag` ohne Überprüfung; wo offen bleibt, ob Abs 4 sonst gilt, Ergebnistyp `Wertung` mit `.offen`. Kürzer: Name und
   Docstring auf ‚Voraussetzungen des Abs 1 erfüllt‘ beschränken und Abs 4 dort nennen. `OoeAufzG.Betrieb.wiederbetreibbar`
   ebenso als ‚Voraussetzungen des § 10 Abs 1‘ bezeichnen (eine Sperre nach Abs 4 braucht daneben die Bewilligung).

## Klasse 3 (Absicherung, zu weite Prosa)

4. **`OoeAufzG/Sicherheitspruefung`, Befunde:** ‚Für ungeänderte Aufzüge mit Baujahr bis 1976 ist eine Prüfung … ab dem
   4. August 2026 verspätet‘. `nach_der_spaeteren_frist_zu_spaet` zeigt nur Baujahr 1976 am 4. August 2026. Vorschlag: Satz mit
   Allquantor über `baujahr ≤ 1976` und alle Tage ab dem 4. August 2026, oder im Befund ‚zum Beispiel‘.
5. **`OoeAufzG/Betrieb`, Befunde:** ‚Oberösterreich ist beim Wiederbetrieb strenger als Wien‘ vergleicht nur § 10 Abs 1 mit
   § 13 Abs 1. Wien verlangt nach § 13 Abs 4 (nach einem Stillstand über den Stichtag, sonst offen) eine regelmäßige
   Überprüfung durch den Aufzugsprüfer. Kein Satz belegt den Vergleich. Vorschlag: ‚Nach einer Betriebseinstellung verlangt
   Oberösterreich immer eine Abnahmeprüfung; Wien nennt in § 13 Abs 1 nur die Betriebskontrolle (daneben § 13 Abs 4).‘
6. **`WrAufzG/Betrieb`, erster Befund** (Höchstabstände nie unter einem Betriebstag, nie über vier Monate) folgt allein aus den
   drei Werten von `Abstand`. Vorschlag: streichen und nur ‚vier Monate nur mit allen fünf Voraussetzungen‘ mit
   `vier_monate_nur_mit_allen` nennen.

## Klasse 4 (Prosa, Belege)

7. `frage_wien_ohne_waerter_keine_sofortsperre`: § 13 Abs 3 Z 4 setzt voraus, dass weder Wärter noch Betreuungsunternehmen
   beauftragt ist. Die Frage nennt nur den Wärter. Vorschlag: ‚… ist der Aufzugswärter abhandengekommen, ein
   Betreuungsunternehmen gibt es nicht‘.
8. `WrAufzG.Betrieb.meldepflichtig` bejaht jede Wiederinbetriebnahme; `pruefungVorWiederinbetriebnahme` lässt dieselbe
   Reichweite offen. Der Wortlaut trägt die Meldung eher; den Unterschied im Docstring nennen.
9. `OoeAufzG.Betrieb.strafadressat`: `beendigungMitgeteilt` ohne Zeitbezug. Gemeint sein kann nur eine Mitteilung vor der Tat
   (§ 14 letzter Satz); im Docstring sagen.
10. `WrAufzG/Betrieb`, Beispiel `systempruefungRechtzeitig ⟨2016, 1, 2⟩ ⟨2021, 1, 4⟩ false = .offen`: offen ist es schon, weil der
    Tag vor der Fassung liegt; es prüft das Wochenende nicht. Als Beispiel zur Fassung kennzeichnen oder streichen.
11. `OoeAufzG/Betrieb`, Geltungsbeginn: § 16 Abs 1 bindet vor 1999 bewilligte Aufzüge an ihre Bewilligung. Das betrifft den
    Inhalt der Eingabe `nichtVorschriftsgemaess` (§ 10 Abs 4) bei alten Aufzügen; dort nennen.

## Prüfblatt

Als wirkungslos markiert und nachgelesen: Wien §§ 7 und 8 (Anzeige, Zulässigkeit; § 13 Abs 3 Z 5 ist nur Sperrgrund als
Eingabe): bestätigt. Wien § 21 Abs 1 bis 5: bestätigt (Abs 3 lässt früher eingetragene Betreuungsunternehmen als befähigt
gelten; `bestellt` bleibt Eingabe). Oö. § 16: ändert keine Rechnung, siehe Nr. 11.

Die Entscheidungen VGW-111/067/24347/2014 und VGW-111/075/24345/2014 sind mit dem Kopf vereinbar (Abfrage
`AufzugsG Wr 2006 §13`, Lvwg: 2 Treffer). VGW-011/030/33336/2014 wurde nicht erneut gelesen.

## Erledigung

| Fund | Was geändert wurde |
|---|---|
| 1 | Doc-Kommentar `WrAufzG.Betrieb.betreuungZulaessig`: die frühere Fassung nannte jeden Aufzug. |
| 2 | `frage_ooe_provisorische_benuetzung`: Aufzug mit dem Gebäude als nicht beantwortet ausgewiesen. |
| 3 | Doc-Kommentare von `wiederbenuetzbarNachAusserBetrieb` und `wiederbetreibbar`: `true` heißt nur, dass diese Voraussetzungen erfüllt sind; § 13 Abs 4 genannt. |
| 4 | Befund in `OoeAufzG/Sicherheitspruefung.lean` als Beispiel formuliert. |
| 5 | Befund in `OoeAufzG/Betrieb.lean` und in `site/befunde.md` ohne Vergleichswertung, § 13 Abs 4 genannt. |
| 6 | Erster Befund in `WrAufzG/Betrieb.lean` auf `vier_monate_nur_mit_allen` beschränkt. |
| 7 | Frage ergänzt: kein Betreuungsunternehmen. |
| 8, 9 | Doc-Kommentare von `meldepflichtig` und `strafadressat` ergänzt. |
| 10 | Beispiel mit Kommentar versehen (vor der gelesenen Fassung). |
| 11 | § 16 Abs 1 im Abschnitt „Geltungsbeginn“ genannt. |

## Nachtrag der Schlussprüfung

* Die Kundmachung Oö. LGBl. Nr. 62/2025 ist jetzt gelesen: Art. I Z 1 fügt § 6a ein, Art. II Abs 1 setzt das Inkrafttreten mit
  1. August 2025 fest, eine eigene Regel zum Beginn der Fristen des § 6a Abs 4 fehlt. Das spricht für die Lesart 2025; das Ergebnis
  bleibt `offen`, Kopf, Frage und Befund nennen den Beleg.
* Doc-Kommentar von `WrAufzG.Betrieb.musterFern` berichtigt (alle fünf Voraussetzungen erfüllt, nicht vier).
