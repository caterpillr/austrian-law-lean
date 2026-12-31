# Review Paket N5 (Zweig `novellen-n5`): Buchführungsgrenzen ab 2027 und weitere Änderungen

Stand 30. 12. 2026. Nur gelesen, nichts gebaut oder geändert. Inoffiziell, keine Rechtsauskunft.

**Funde: K1: 1, K2: 3, K3: 1, K4: 6.**
**Vor dem Merge beheben:** K1-1, K2-1, K2-2, K3-1; dazu K4-1 (widersprüchliche Doppelzeile aus dem Zusammenführen). K2-3 wird empfohlen.

Die Zahlen, Stichtage und Richtungen der neuen Funktionen stimmen mit dem Text. Die Fehler liegen in den Laientexten und im Umgang mit der offenen Übergangsfrage.

## K1

**K1-1** `site/betraege.md:124`: „Kapitalgesellschaften wie die GmbH bilanzieren immer, freie Berufe nach dem Unternehmensgesetzbuch nie.“
§ 189 Abs 4 UGB: „Das Dritte Buch ist nicht anzuwenden auf Angehörige der freien Berufe, Land- und Forstwirte sowie Unternehmer, deren Einkünfte … im Überschuss … liegen, auch wenn ihre Tätigkeit im Rahmen einer eingetragenen Personengesellschaft ausgeübt wird, **es sei denn, dass es sich um eine Personengesellschaft im Sinn des Abs. 1 Z 2 handelt.**“
Freiberufler in einer GmbH & Co KG (Z 2) sind pflichtig. Auch die Kapitalgesellschaft eines freien Berufs ist als Kapitalgesellschaft pflichtig (Abs 1 Z 1). „nie“ ist falsch.
Vorschlag: „GmbH, AG und eingetragene Personengesellschaften ohne einen Menschen als Vollhafter (etwa GmbH & Co KG) bilanzieren immer. Freie Berufe als Einzelunternehmer, OG oder KG mit Menschen als Vollhafter sind ausgenommen.“

## K2

**K2-1** `AustrianLawLean/Fragen/Gewerbe.lean:133`, ebenso `site/beitraege/befunde/UGB.md:2`: „Liegt nur eines der beiden Jahre darunter, ist die Antwort offen.“ / „War nur eines dieser Jahre über einer Million, ist offen, ob eine alte Pflicht weiterläuft.“
§ 189 Abs 2 Z 2: „schon ab dem folgenden Geschäftsjahr, wenn der Schwellenwert um mindestens 500 000 Euro überschritten wird“; § 906 Abs 58 Satz 2.
Gegenbeispiel: 2025 800 000, 2026 1 600 000 Euro. Die Pflicht 2027 ist nach beiden Lesarten sicher (`pflicht` = true). Dasselbe gilt für 2025 1 600 000 und 2026 800 000 Euro (Eintritt 2026 nach neuen Werten, kein Entfall). Offen ist der Fall nur, wenn das höhere Jahr über 1 000 000 und unter 1 500 000 Euro liegt. Wer mit 1,6 Millionen „offen“ liest, kann die Pflicht versäumen.
Vorschlag: „Lag eines der Jahre bei mindestens 1 500 000 Euro, müssen Sie weiter bilanzieren; liegt genau eines zwischen 1 und 1,5 Millionen, ist es offen.“ Auch den Fall „beide über 1 Million: ja“ nennen und die Annahme im Kopf von `UGB.Rechnungslegung` sowie den Bericht des Pakets angleichen.

**K2-2** `AustrianLawLean/UGB/Rechnungslegung.lean:192` (`pflicht : … → Bool`): Das Modul sagt selbst, für 2027 sei bei gemischten Jahren offen, ob die alte Pflicht fortgeschrieben wird. `pflicht ⟨2027,1,1⟩ beispielGemischt 4` liefert trotzdem ein bestimmtes `false`, ebenso alles, was die Funktion weiterreicht (`rechnungslegungspflichtig`, `zulaessigFuer`). Das ist eine Entwarnung in einer Lage, die das Modul offen nennt. `BAO.Pflichten120.pflicht` macht es richtig (`Option Bool`, `none`, wenn die Lesart trägt).
Vorschlag: Ergebnis `Option Bool` oder `Wertung`: `none`/`offen`, wenn `pflichtFortgeschrieben` und die Neuberechnung auseinandergehen. Zu beachten: `pflichtFortgeschrieben` rechnet nur den ersten Schritt 2027; bei wechselnden Umsätzen kann der Unterschied auch 2028 und später fortbestehen.

**K2-3** `site/betraege.md:124`: „Waren Sie in beiden Jahren nicht über einer Million Euro, endet eine bestehende Pflicht mit 2027.“
Das gilt nur für § 189 Abs 1 Z 3. Eine GmbH & Co KG (Z 2) ist unabhängig vom Umsatz pflichtig und wird in der folgenden Ausnahme („Kapitalgesellschaften wie die GmbH“) nicht erfasst.
Vorschlag: zusammen mit K1-1 beheben („Für Einzelunternehmer, OG und KG mit Menschen als Vollhafter …“).

## K3

**K3-1** `AustrianLawLean/Fragen/Gewerbe.lean:134` (Antwort zu `frage_bilanzieren_ab_2027`), auch Befund und Beträge-Seite: Der befristete Antrag nach § 5 Abs 2 EStG fehlt. Genau die Gruppe, deren Pflicht 2027 endet, muss ihn für 2027 stellen, wenn sie die Gewinnermittlung nach § 5 behalten will.
§ 5 Abs 2 EStG: „Als rechnungslegungspflichtiger Gewerbetreibender im Sinne des Abs. 1 gilt auf Antrag ein Steuerpflichtiger, der Einkünfte aus Gewerbebetrieb (§ 23) bezieht und nicht mehr der Pflicht zur Gewinnermittlung nach Abs. 1 unterliegt. Der Antrag ist für das Jahr zu stellen, in dem das Wirtschaftsjahr endet, für das erstmalig keine Pflicht zur Gewinnermittlung nach Abs. 1 besteht.“
Die Antwort sagt nur „Freiwillig dürfen Sie weiter Bücher führen“. Freiwillige Bücher ohne Antrag führen nicht zur Gewinnermittlung nach § 5. `EStG.GewinnRueckstellungen.antragWirkt` modelliert den Antrag bereits.
Vorschlag: ein Satz: „Haben Sie einen Gewerbebetrieb und wollen steuerlich bei § 5 bleiben, beantragen Sie das mit der Erklärung für das erste Jahr ohne Pflicht (§ 5 Abs 2 EStG).“

## K4

1. `CORRECTIONS.md`, zwei Zeilen zu `Fragen.Gewerbe.frage_bilanzieren` mit gleichem „Vorher/Nachher“: eine sagt „rechnet noch die alten Werte (eigenes Paket)“, die neue „rechnet die neuen Werte seit dem nächsten Eintrag“. Zu einer Zeile zusammenziehen.
2. Abweichendes Wirtschaftsjahr: `site/betraege.md:124`, `Gewerbe.lean:131`–133 und der Befund sagen „2025 und 2026“. Nach § 189 Abs 2 und § 906 Abs 58 zählen Geschäftsjahre; beginnt das erste neue Geschäftsjahr am 1. Juli 2027, sind es 2025/26 und 2026/27, und das am 1. Juli 2026 begonnene Jahr ist noch nach 700 000 Euro zu beurteilen. Vorschlag: „die zwei Geschäftsjahre davor (bei Kalenderjahr: 2025 und 2026)“.
3. `Gewerbe.lean:131`: Die Frage nennt keine Rechtsform; „Nein“ gilt nicht für GmbH oder GmbH & Co KG. Vorschlag: „Ich bin Einzelunternehmer …“.
4. `Fragen/SteuerbescheidUndBuecher.lean:81`: „aus 2024 und 2025 folgt die Pflicht erst ein Jahr später“ ist unverständlich (gemeint: frühestens 2027). „Bleibt der Umsatz 2025 und 2026 unter einer Million“ sollte „höchstens eine Million“ heißen (§ 125 Abs 3: „nicht überschritten“).
5. `Aenderungen.lean:775`: „gibt es kein aktiviertes Disagio mehr“ ist zu weit; § 908 Abs 11 Satz 3 erlaubt die Fortführung für früher ausgewiesene Verbindlichkeiten. Vorschlag: „wird nach § 198 Abs 7 kein Disagio mehr neu abgegrenzt (Fortführung alter Posten: § 908 Abs 11 Satz 3)“.
6. Veraltete Angaben: Der Paketbericht nennt „`tools/stellen.py`: 13 Fehler im ZDG“; nach dem Einmischen von main sind es 0. `GewO/Feilbieten53.lean:36` nennt für die Schwelle in Z 3 nur `NOR40275554` ohne die Fassung ab 2027.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `neueWerte`, `schwelleCent`, `ueberschreitungCent` | UGB § 189 Abs 1 Z 3, Abs 2 Z 2, § 906 Abs 58 Satz 1 | stimmt („mehr als“ 1 Mio: `<`; „um mindestens“ 500 000: `≤`; „am oder nach dem 1. 1. 2027“) |
| `schritt`, `pflichtMit` | § 189 Abs 2 | stimmt (zweitfolgendes, folgendes, Entfall; Rechtsnachfolge als nicht modelliert ausgewiesen) |
| `pflicht`, `pflichtFortgeschrieben` | § 906 Abs 58 Satz 2 | Rechnung stimmt; Typ siehe K2-2 |
| `gesbrEintragung` | § 8 Abs 3 UGB | stimmt, beide Lesarten |
| `BAO.grenzeCent`, `eintritt`, `erloschen`, `verlauf`, `pflicht` | § 125 Abs 1, 3; § 323 Abs 93 Z 1 (BGBl. I Nr. 129/2026, Art 13 Z 7a, nachgelesen) | stimmt; 2024 offen als `none` vertretbar |
| `disagio` | § 908 Abs 11 Satz 1 | stimmt (Beginn nach 31. 12. 2026) |
| `aufwandUeberLaufzeit` | § 211 Abs 1 Satz 2 neu, § 908 Abs 11 Satz 2 | stimmt |
| `gepaeckGrenzeCent`, `gepaeckVoraussetzungen` | UStG § 7 Abs 1 Z 3 lit c, § 28 Abs 72 | stimmt („übersteigt“, nach Tag der Lieferung) |
| `schnittstelleZ2Greift` | § 3 Abs 3a Z 2, § 28 Abs 72 | stimmt |
| Modulkopf KStG § 7 Abs 3 | § 26c Z 104 | stimmt |
| `Betraege.UGB` | § 189, § 125 BAO | Zahlen stimmen |

Die 700 000 Euro der §§ 221 ff. UGB sind nicht geändert. In den übrigen Fragen, Fällen und Seiten fand die Suche nach 700 000, 700.000 und 75 Euro keine weitere durch die neuen Werte falsch gewordene Aussage. `@key` und `stand/` („bekannt“): keine Funde, nichts verloren.

Werkzeuge: `stellen.py --streng` (geänderte Module) 0 Fehler, 0 Warnungen; `stellen.py` 0 Fehler; `hinweise.py` 0; `zitate.py --offline` ein altes Zitat zu § 221 nicht gefunden (im Paketbericht genannt); `kernlogik.py` 0 harte Verstöße; `vorpruefung.py` nur Hinweise ohne Bezug zum Paket.

## Nicht geprüft

- Kein Bau, keine Mutation, kein Gate, kein Bau der Webseite.
- BGBl. I Nr. 130/2026 und 6/2026 nicht selbst gelesen; verwendet wurde der Text der RIS-Fassung zum 2. 1. 2027 (§ 189, § 906, § 8). §§ 198, 211, § 908 Abs 11 nur nach den Zitaten im Diff.
- Keine Judikaturabfrage; keine neuen Entscheidungszitate im Diff.
- Art 3 UStG nicht im neuen Wortlaut gelesen.
- Eine Stichprobe „behobener“ Funde entfällt: Zum Paket liegt noch kein früheres Review vor.
