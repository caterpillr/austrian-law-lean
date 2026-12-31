# Review: Burgenland 2027 – Grundversorgungsgesetz (LGBl 104/2026) und Rechenzentren (§§ 22j, 22k Bgld. RPG 2019)

**K1: 2 · K2: 6 · K3: 4 · K4: 7**

Die Grenztage stimmen mit meiner Rechnung überein. Vor dem Merge sollten K1-1, K1-2 und die K2-Funde behoben werden. Inoffiziell, keine Rechtsauskunft.

Geprüft: `AustrianLawLean/BgldLBetrG/{Grundversorgung2027,Gesetz}.lean`, `AustrianLawLean/BgldRPG/Rechenzentren.lean`, `AustrianLawLean/Fragen/{GrundversorgungBgld2027,RechenzentrenBgld,GrundversorgungLand}.lean`, die Prosa-Änderungen an `BgldHKV/Ueberpruefung.lean` und `LandesAbg/Verwaltungsabgaben.lean`, der Befund-Eintrag und die neuen Stand-Einträge. Klassen: 1 falsches Ergebnis, 2 irreführend, 3 Unvollständigkeit, 4 Prosa und kleine Unschärfen. Gebaut wurde nur eine Testdatei mit `#eval`.

## Antworten aus Schritt 1 (nur Gesetzestext, Signaturen und Fragen)

| Fall | Meine Antwort | Modell |
|---|---|---|
| Antrag offen, ab 2027 | ja, bei Hilfsbedürftigkeit, Wohnsitz und Aufenthalt, abgewarteter Zuweisung, ohne Bundesbetreuung | Frage lässt die Zuweisung weg (K2-4) |
| Norwegen | nein (EWR) | gleich |
| Meldung eine Woche später | nein | gleich |
| Vier Tage weg | Kürzung möglich (mehr als drei Tage, Parteiengehör, verhältnismäßig) | gleich |
| Unterkunft unbefugt betreten | strafbar bis 500 Euro, Verschulden vorausgesetzt | gleich |
| Kleines Rechenzentrum mit Vermietung | Standort nötig | Ergebnis gleich, Begründung falsch (K2-3) |
| Eigener Serverraum | nein bei Neuerrichtung unter den zwei Bedingungen; ein bestehender ist ohne Errichtung oder wesentliche Änderung gar nicht erfasst | unvollständig (K2-2) |
| Aufteilen | zusammenhängende Anlagen werden addiert; Standort braucht es ohnehin | „Nein“ zu knapp (K4-1) |
| Zuerkennung 1. 3. 2027 | 1. 7. ja, 2. 7. nein; 31. 10. 2027 bis 29. 2. 2028 | gleich |
| 16. Geburtstag | ab diesem Tag | gleich |
| Sechs Monate ab 1. 2. 2027 | 1. 8. (So) noch ja, 2. 8. offen | gleich |
| Zwei Jahre ab 1. 3. 2027 | 1. 3. 2029 noch nicht „länger“, 2. 3. schon | gleich |
| Nachweis ab 29. 2. 2028 | 28. 2. 2033 | gleich |

## K1

**K1-1 `Grundversorgung2027.lean` `rueckerstattungPflicht`: „insbesondere“ fehlt.** § 7 Abs 4: „Gleiches gilt, wenn sie insbesondere wegen Verletzung von Mitwirkungs-, Informations- oder Kostenersatzpflichten, unwahrer Angaben oder Verschweigen wesentlicher Tatsachen Leistungen nach diesem Gesetz zu Unrecht bezogen haben oder erkennen mussten […]“. Die genannten Gründe sind Beispiele. Wer aus einem anderen Grund zu Unrecht bezogen hat (etwa Rechenfehler der Behörde) und das nicht erkennen musste, bekommt vom Modell `nein`; `rueckerstattungPflicht nein nein nein = nein` steht auch als Beispiel da.
Vorschlag: eigener Parameter `zuUnrechtBezogen`, der allein trägt (die Pflichtverletzung ist ein Unterfall), oder `nein` in diesem Zweig durch `offen` ersetzen.

**K1-2 `Rechenzentren.lean` `widmungHindertNicht`: `nein` für ausgenommene Anlagen.** `und (ofBool festgelegt) …` liefert für jede nicht festgelegte Fläche `nein`, also „der Flächenwidmungsplan hindert“. Für die nach § 22j Abs 2 ausgenommene Anlage braucht es keinen Standort, und § 22j Abs 1 und 10 lassen den Plan maßgeblich: `widmungHindertNicht ⟨2027,1,1⟩ 200 false ja = nein`, richtig wäre `ja`. Was bei fehlender Festlegung hindert, ist sonst § 22j Abs 1, nicht der Plan.
Vorschlag: Frage des Plans von der Standortpflicht trennen (Eingabe `standortErforderlich`; nicht erforderlich und unter 10 MW ergibt `planErlaubt`) oder die Funktion in `nutzungAufFlaecheZulaessig` mit diesem Zweig umbauen.

## K2

**K2-1 `Grundversorgung2027.lean` `rueckwirkendAusgeschlossen`: KV-Regel auf alles andere angewandt.** § 15 Abs 4 schließt die Rückwirkung für „Leistungen des täglichen Bedarfs (Unterkunft und Verpflegung)“ aus und nennt Voraussetzungen nur für die „Bezahlung von Krankenversicherungsbeiträgen“. Der Parameter `unterkunftOderVerpflegung = false` steht für jede andere Leistung (Bekleidung, Transport, Schulbedarf); ohne Nachweis antwortet das Modell dann `ja`, obwohl der Text schweigt. Beim Taschengeld ist zudem offen, ob es als Leistung des täglichen Bedarfs zählt (§ 3 Abs 1 Z 9).
Vorschlag: Leistungsart mit drei Werten (Unterkunft/Verpflegung, KV-Beitrag, sonstige → `offen`).

**K2-2 `Rechenzentren.lean` `standortErforderlich`, `Fragen/RechenzentrenBgld.lean` `frage_serverraum`: der Auslöser fehlt.** § 22j Abs 1 erfasst „die Errichtung von Rechenzentren sowie deren wesentliche Erweiterung oder wesentliche Änderung der Nutzung“. Die Funktion hat dafür keine Eingabe und antwortet auch für den unveränderten Bestand `ja`. Die Frage nach dem vorhandenen Serverraum („hat einen eigenen kleinen Serverraum“) wird nur mit der Ausnahme beantwortet; das legt nahe, ein Bestand ohne Ausnahme brauche nun einen Standort. Der Kopf sagt, „ob etwas ‚wesentlich‘ ist“, sei eine Eingabe; eine solche gibt es nicht.
Vorschlag: Eingabe `vorhaben` (Errichtung, wesentliche Erweiterung/Änderung, keines) und in der Antwort: „Für den unveränderten Bestand verlangt § 22j Abs 1 keinen Standort.“

**K2-3 `Fragen/RechenzentrenBgld.lean` `frage_standort`: Ausnahme ohne 10-MW-Grenze.** Die Antwort sagt: „Das gilt für jede Leistung, außer die Anlage gehört räumlich und funktionell zu einem Betrieb mit anderem Hauptzweck und dient vor allem ihm.“ § 22j Abs 2 gilt nur „mit einer maßgeblichen elektrischen Bezugsleistung von weniger als 10 MW“.
Vorschlag: „Das gilt für jede Leistung. Ausgenommen sind nur Anlagen unter 10 Megawatt, die …“.

**K2-4 `Fragen/GrundversorgungBgld2027.lean` `frage_asylwerber_2027`: Ausschlüsse fehlen.** Die Antwort „Ja, wenn …“ nennt weder die abgewartete Zuweisung (§ 3 Abs 2 Z 3: „ohne dass die […] vorgesehene Zuweisung vorgenommen oder abgewartet wurde“) noch Z 1 und 2 (Bundesbetreuung, anderes Land). Die 2026er Frage in `GrundversorgungLand.lean` nennt das.
Vorschlag: ergänzen.

**K2-5 `Grundversorgung2027.lean`, Kopf „Geltungsbeginn“: „Alle Funktionen haben einen Stichtag“ stimmt nicht.** Ohne Stichtag und ohne `offen` vor 2027 sind `schutzbeduerftig`, `inSechsMonaten`, `rueckerstattungPflicht`, `einbehaltHoechstens`, `auskunftsfristGenuegt` und `alterBescheidAufrecht`. Bei `rueckerstattungPflicht` und `einbehaltHoechstens` zählt das: Für Leistungen vor 2027 gilt nach § 22 Abs 3 das alte Gesetz (dort nur Verletzung der Anzeigepflicht), die Funktionen fragen weder danach noch weisen sie im Docstring darauf hin.
Vorschlag: Satz im Kopf berichtigen; bei beiden Funktionen „nur für ab 2027 gewährte Leistungen (`anwendbaresRecht`)“ oder eine Eingabe.

**K2-6 `Grundversorgung2027.lean` `strafbar`: Subsidiarität nicht genannt.** `strafbar tag (.erschlichen ja) = ja`. Wer Leistungen vorsätzlich durch unwahre Angaben erlangt, erfüllt häufig den Tatbestand des Betrugs (§ 146 StGB); nach § 22 Abs 1 VStG ist die Tat dann, soweit die Verwaltungsvorschrift nichts anderes bestimmt, keine Verwaltungsübertretung. § 18 bestimmt nichts anderes. „Nicht modelliert“ nennt nur Verjährung und Strafbemessung; auch das Verschulden (§§ 4 und 5 VStG) fehlt.
Vorschlag: bei Z 2 eine Eingabe `gerichtlichStrafbar` (ja → `nein`, offen → `offen`) oder die Annahme im Docstring und unter „Nicht modelliert“.

## K3

**K3-1 `Grundversorgung2027.lean` `anspruch`: § 8 Abs 4 fehlt.** „Wird ein angebotenes Quartier trotz Belehrung über die Folgen und einmaliger Wiederholung dieses Angebotes abgelehnt, ist grundsätzlich von keinem Quartierbedarf […] auszugehen.“ Das ist dieselbe Art Regelvermutung wie § 8 Abs 2 (`wiederaufnahmeNachEinerWoche`), hat aber kein Feld; „Nicht modelliert“ sagt „§ 8 Abs 2 bis 5 außer den Regelvermutungen“.
Vorschlag: Feld `quartierZweimalAbgelehnt` → `offen`, oder Abs 4 ausdrücklich nennen.

**K3-2 Übersichtsseite Meldepflichten fehlt.** § 5 Abs 1 Z 2 ist eine Meldepflicht für Menschen im Alltag; AGENTS.md verlangt dafür im selben Paket eine Zeile (`site/beitraege/meldepflichten/…` mit Modul und Prüfsumme). Sie fehlt.

**K3-3 Wortlautfragen in §§ 8 und 9.** (a) Für den Verweis „gemäß Abs. 6“ in § 8 Abs 1 Z 6 gibt es einen Befund, aber keine Datei unter `site/fehler/` (AGENTS.md 8a; vor der 2027er Umnummerierung war „Abs. 6“ in § 5a richtig). (b) § 9 Abs 1 Z 2 lässt gemeinnützige Hilfstätigkeiten nur „mit ihrem Einverständnis“ zu, § 8 Abs 1 Z 6 und Abs 7 knüpfen an die Verweigerung Kürzung und Einstellung. Diese Spannung im Wortlaut steht nirgends. (Das Issue dazu ist Sache des Maintainers.)

**K3-4 Stand: § 13 fehlt.** `datenZuLoeschen` modelliert § 13 Abs 7; `stand/Bgld-LBetreuG-20000587.json` hat keinen Eintrag für die neue Fassung (`LBG40029980`).

## K4

1. `Fragen/RechenzentrenBgld.lean` `frage_teilen`: „Nein.“ gilt nur für räumlich und funktionell zusammenhängende Anlagen; zwei getrennte Standorte werden nicht addiert (brauchen aber ebenfalls je einen Standort). Das Modell hat keine Eingabe für den Zusammenhang, obwohl der Kopf eine nennt; `gross (bezugsleistung [6000, 6000])` ist bloße Addition.
2. `Rechenzentren.lean`, Kopf: „zu ihnen wurde keine Entscheidung gesucht und keine liegt nahe“; bei neuen Bestimmungen genügt „noch keine möglich“, oder die Suche nennen. „das Modell antwortet `offen` bzw. `none`“: keine Funktion gibt `none` zurück.
3. `Grundversorgung2027.lean` `auskunftsfristGenuegt`, Docstring: „Ist die gesetzte Frist […] kürzer als drei Wochen? Dann genügt sie nicht (`nein`)“ fragt das Gegenteil dessen, was der Name sagt. Besser: „Genügt die gesetzte Frist?“.
4. `mitteilungsEnde`: Die Verschiebung nach § 33 Abs 2 AVG ist für eine materielle Meldepflicht eine Lesart (Befund „Drei Werktage“ setzt sie voraus). Zählt der Samstag und ist er der dritte Werktag, liefert `inDreiWerktagen` noch für den Montag `ja`. Gegenlesart nennen; die Schriftform ist nicht Teil der Funktion.
5. Befund „Vier Monate“: Gegenlesart nennen (letzter Tag ist der Vortag), sowie dass ein Ende am freien Tag nicht rückt.
6. `BgldHKV/Ueberpruefung.lean`: „Die Höchstentgelte der Anlage 10. LGBl. Nr. 102/2026 […] ersetzt sie“ ist verrutscht. Vorschlag: „Die Höchstentgelte der Anlage 10: LGBl. Nr. 102/2026 ersetzt die Anlage ab 1. Jänner 2027.“
7. `Grundversorgung2027.lean`, Kopf: Das RIS führt die neuen Dokumente mit „ab 1. 12. 2026“; der Kopf rechnet richtig mit dem 1. 1. 2027 (Kundmachung 29. 12., § 23 Abs 8), sollte die Abweichung aber nennen. § 10 und § 5a stehen im RIS ab 2027 als leere Dokumente; der Befund zu § 12 Abs 1 bleibt richtig.

## Stichproben

- Drei als „no effect“ geführte Bestimmungen neu gelesen: § 9 (Einverständnis, siehe K3-3 b), § 10a (Beurteilung besonderer Bedürfnisse, keine Wirkung auf die modellierten Ergebnisse), § 12 (Kostentragung; Abs 3 gibt Erwerbstätigen aber einen Freibetrag, dessen Höhe eine Verordnung festlegen kann. Er wirkt auf die nicht modellierte Anrechnung nach § 7 Abs 2, „keine Wirkung“ ist also zu knapp).
- Judikaturabfrage „Bgld LBetreuG“, VwGH, wiederholt: 8 Rechtssätze zum alten Gesetz, wie angegeben.
- Befunde `nur_drittstaat`, Hauptwohnsitz „oder“/„und“, lit c gegen lit e und § 8 Abs 1 Z 6 gegen den Wortlaut (alt und neu) geprüft: tragen.

## Erledigung

| Fund | Erledigung |
|---|---|
| K1-1 `rueckerstattungPflicht` | behoben: der Bezug zu Unrecht trägt allein („insbesondere“) |
| K1-2 `widmungHindertNicht` | behoben: ohne erforderliche Standortverordnung entscheidet der Plan |
| K2-1 `rueckwirkendAusgeschlossen` | behoben: drei Leistungsarten, sonstige `offen` |
| K2-2 `standortErforderlich` | behoben: Eingabe `vorhaben`, Frage angepasst |
| K2-3 `frage_standort` | Grenze unter 10 MW in der Antwort |
| K2-4 `frage_asylwerber_2027` | Zuweisung und andere Träger genannt |
| K2-5 Stichtage | Kopf berichtigt, Hinweis auf § 22 Abs 3 an den Funktionen |
| K2-6 `strafbar` | Eingabe `gerichtlich` (§ 22 Abs 1 VStG), Verschulden als Annahme |
| K3-1 § 8 Abs 4 | Feld `quartierZweimalAbgelehnt`, `offen` |
| K3-2 Übersichtsseite | Zeile zur Meldepflicht wird beim Zusammenstellen des Beitrags nachgetragen; offen |
| K3-3 Fehlerseite und Spannung | Wortlautfrage zum Einverständnis in den Befunden; eine Seite unter `site/fehler/` braucht ein Issue, offen |
| K3-4 § 13 im Stand | Eintrag ergänzt |
| K4-1 bis K4-5, K4-7 | Text und Frist (`inDreiWerktagen` mit unverschobenem frühem Ende) berichtigt |
| K4-6 HK-VO | unverändert: der Satz steht im Abschnitt ‚Nicht modelliert‘, wo er hingehört |
