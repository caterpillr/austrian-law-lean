# Review vor dem PR: Salzburger Bestattungsgesetz 1986, Totenbeschau, Überführung, Friedhöfe

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten.

Geprüft: `SbgLBG/{Totenbeschau,Ueberfuehrung,Anlagen}.lean`, `Fragen/BestattungSalzburgRest.lean` und die geänderten Abschnitte
„Nicht modelliert“, gegen die gespeicherten Normtexte (§§ 1 bis 49 samt früheren Fassungen) und § 32 (`LSB12005893`). Keine
RIS-Abfragen, keine eigenen Lean-Läufe: Die Ergebnisse unten folgen unmittelbar aus den Definitionen.

**Ergebnis:** 1 Fund Klasse 1, 2 Funde Klasse 2, 5 Funde Klasse 3, 2 Funde Klasse 4.

## Klasse 1: falsches Ergebnis

**1.1 Befristetes altes Grabrecht überlebt die Schließung.** `Anlagen.lean`, `altesRechtEnde`.
§ 34: Die bestehenden Rechte sind „als Benutzungsrechte im Sinne dieses Gesetzes anzusehen“. Damit gilt auch § 32 Abs 1:
„Das Benutzungsrecht endet a) durch Zeitablauf; … c) durch Schließung oder Auflassung des Friedhofes nach Maßgabe des § 28 Abs. 2
und des § 33; d) durch schriftlichen Verzicht.“
`altesRechtEnde (some d) (some c)` gibt stets `d`, auch wenn `c` früher liegt; `gebuehrAbgegolten` rechnet damit weiter.
Vorschlag: bei beiden Angaben das frühere Datum (oder, wenn man § 34 „auf diese Dauer“ als Sonderregel liest, offen ausweisen),
Beispiel mit Schließung vor Fristablauf ergänzen. Im Docstring sagen, dass Entzug und Verzicht (§ 32 Abs 1 lit b, d) nicht
berücksichtigt sind.

## Klasse 2: Bedingung fehlt oder zu bestimmt

**2.1 Verbot nach § 45 lit d nur zur Hälfte.** `Anlagen.lean`, `Handlung`, `verboten`.
§ 45 lit d: „das Feilbieten von Waren sowie das Anbieten gewerblicher Dienste“.
Es gibt nur `warenFeilbieten`; das Anbieten gewerblicher Dienste ist nicht ausdrückbar und steht nicht unter „Nicht modelliert“,
obwohl der Docstring „§ 45 lit a bis g“ beansprucht. Vorschlag: Konstruktor `gewerblicheDiensteAnbieten` samt Beispiel.

**2.2 „Ja“ aus bloß notwendigen Bedingungen.** `Totenbeschau.lean`, `privatObduktion` (ebenso `transportVorBeschau`).
§ 13 Abs 1: „darf nur von einem zur Berufsausübung berechtigten Arzt und nur dann vorgenommen werden, wenn eine diesbezügliche
Willenserklärung des Verstorbenen vorliegt“. § 5 Abs 1: „nur zulässig, wenn …“, „darf nur zur nächstgelegenen … Leichenhalle“.
Beide Funktionen geben `ja`, sobald die genannten Bedingungen erfüllt sind. Alle übrigen Funktionen des Pakets geben in dieser
Lage `offen` (`bewilligungErteilbar`, `darfUeberfuehren`, `entkleidenEntbehrlich`). Vorschlag: entweder `offen` (dann die Antwort
in `frage_transport_vor_beschau` „Mit vollständiger Bestätigung geht es“ abschwächen), oder im Dateikopf als Lesart mit
Gegenlesart führen: Sind die Bedingungen erfüllt, hebt sich das Verbot auf, weil das Gesetz keine weitere nennt.

## Klasse 3

**3.1 Todesfallanzeige fehlt in der Übersicht.** `site/meldepflichten.md`, Abschnitt „Todesfall“, führt Niederösterreich,
Oberösterreich und Vorarlberg, nicht Salzburg. Vorschlag: Zeile „Jemand ist gestorben (Salzburg)“, Totenbeschauer, unverzüglich,
nicht bei Tod in einer öffentlichen Krankenanstalt, Reihenfolge nach § 3 Abs 1; bei Auffinden auch Gemeindeamt oder Polizei
(Abs 2).

**3.2 § 1 weder modelliert noch genannt.** `Totenbeschau.lean` beansprucht §§ 1 bis 13. § 1 Abs 1 (Totenbeschau vor der
Bestattung) und Abs 4 („auch auf Totgeburten und totgeborene Früchte (Fehlgeburten)“) stehen nicht unter „Nicht modelliert“; das
Prüfblatt führt § 1 als ohne Wirkung. Vorschlag: aufnehmen oder Abs 4 modellieren.

**3.3 Satznamen nicht projektweit eindeutig** (AGENTS.md). `fiktion_nach_frist` (auch `KtnVAG`), `schliessung_faelle`
(`StmkTanzG`), `obduktion_faelle` (`OoeKAG`), `ordnung_faelle` und `anzeige_faelle` (`VfGG`), `frage_anzeige` und `frage_fiktion`
(andere Fragen-Dateien). Sie liegen in eigenen Namensräumen und stören den Bau nicht. Vorschlag: mit Zusatz umbenennen.

**3.4 `stadtAbgeltungZulaessig` sagt `false`, wo § 49 Abs 9 nur nichts erlaubt.** Die Ermächtigung („mit einem Betrag bis zu
120 €“) ist eine Befugnis; `false` bei höherem Betrag oder nach der neuen Vorschrift heißt nicht „unzulässig“ (die reguläre
Vergütung kann höher sein). Der Docstring sagt das, der Name nicht. Vorschlag: `stadtErmaechtigungDeckt`.

**3.5 `darfErrichten` sagt „darf“ ohne Bewilligung.** § 24 Abs 1 nennt nur, wer errichten kann; § 25 Abs 1 verlangt eine
Bewilligung. `darfErrichten … .gemeinde = some true` liest sich als Erlaubnis. Vorschlag: `kommtAlsTraegerInBetracht` oder ein
Hinweis im Docstring.

## Klasse 4

**4.1 Fragen ohne Land.** `frage_anzeige` und `frage_aufbahrung` nennen weder in Frage noch Antwort Salzburg. Vorschlag: „in
Salzburg“ in die Frage.

**4.2 Verkürzte Wiedergaben.** `frage_transport_vor_beschau`: Die Antwort nennt „plötzlichen oder gewaltsamen Tod“, nicht den
Verdacht fremden Verschuldens (§ 5 Abs 2). `Ueberfuehrung.lean`, „Geltungsbeginn“: Die alte Fassung des § 22 verlangte die
Bewilligung nicht nur außerhalb des Landes, sondern auch bei vermerkten sanitätspolizeilichen Bedenken (§ 22 Abs 1 Satz 2 alt).

## Ohne Befund

Fristende und Grenztage zu § 25 Abs 3a, die Faktoren des § 11, der Deckel des § 36 Abs 2, die Reihenfolge des § 3, die
Monatsfrist des § 4 Abs 1 und die Voraussetzungen des § 27 lit e halten am Wortlaut. Prüfblatt, „no effect“ erneut gelesen:
§ 12 und § 14 und § 45a nachvollziehbar, § 1 siehe 3.2.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| 1.1 | `altesRechtEnde` nimmt bei Gemeindefriedhöfen das frühere Datum (§§ 34, 32 Abs 1 lit a und c, § 33 Abs 3); auf anderen Friedhöfen mit Schließung vor Fristablauf bleibt es offen, weil die §§ 28 bis 33 nur Gemeindeanlagen betreffen. Entzug und Verzicht sind im Docstring genannt. |
| 2.1 | Konstruktor `gewerblicheDiensteAnbieten` samt Beispiel. |
| 2.2 | `privatObduktion` und `transportVorBeschau` geben bei erfüllten Bedingungen `offen` statt `ja`; Frage und Sätze angepasst. |
| 3.1 | Zeile für Salzburg in `site/meldepflichten.md`. |
| 3.2 | § 1 unter „Nicht modelliert“. |
| 3.3 | Umbenannt: `friedhofsfiktion_nach_frist`, `friedhofsschliessung_faelle`, `friedhofsordnung_faelle`, `friedhofsanlagen_faelle`, `todesfallanzeige_faelle`, `totenbeschau_obduktion_faelle`, `totenbeschau_verguetung_grenzen`, `frage_todesanzeige_salzburg`, `frage_friedhofsfiktion`. |
| 3.4 | `stadtErmaechtigungDeckt`. |
| 3.5 | `kommtAlsTraegerInBetracht`, Hinweis auf § 25 Abs 1. |
| 4.1, 4.2 | Land in den Fragen; Verdacht fremden Verschuldens und die alte Fassung des § 22 ergänzt. |
