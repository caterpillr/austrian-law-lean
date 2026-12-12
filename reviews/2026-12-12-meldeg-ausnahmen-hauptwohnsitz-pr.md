# Review: MeldeG, Ausnahmen (§ 2), Beherbergung (§ 5), Hauptwohnsitz für jede Liste (PR-Fassung)

Datum: 12. 12. 2026. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md` (Achse 1 Rechtstext und Judikatur gegen Modell,
Achse 2 Prosa gegen Sätze). Gegenstand: `AustrianLawLean/MeldeG/Meldepflicht.lean` und `AustrianLawLean/Fragen/Meldepflicht.lean`
(Unterschied zum Stand von `main`). Das frühere Review der Autorenseite (`reviews/2026-12-10-meldeg-ausnahmen-hauptwohnsitz.md`) wurde
nicht herangezogen. Das Modul wurde einzeln übersetzt (fehlerfrei) und mit einigen Zusatzauswertungen geprüft; die Testdatei ist
wieder gelöscht.

## Ergebnis in Kürze

* Klasse 1 (verdrehte Ungleichungen, Rundung): **0 Funde.**
* Klasse 2 (direkte sachliche Widersprüche): **0 Funde.**
* Klasse 3 (überzogene Behauptungen, nicht mitbewiesene Teile): **4 Funde.**
* Klasse 4 (kleinere Unschärfen): **6 Funde.**

## Was gegen das RIS geprüft wurde und stimmt

* **Zitate:** § 2 Abs 1 bis 3 (`NOR40231598`), § 5 Abs 1 Satz 1, Abs 2 und 3 (`NOR40247580`; die Auslassung „[…]“ im Zitat
  von Abs 3 Satz 2 ist gekennzeichnet und betrifft nur die Aufzählung der Sammellisten-Angaben), § 1 Abs 4, 7 und 8
  (`NOR40247577`) stehen im RIS wortgleich (Fassung 12. 12. 2026). Der Hinweis auf § 2 Abs 4 unter „Nicht modelliert“ stimmt mit dem
  Gesetz überein.
* **Rechtsprechung:** VwGH 98/02/0449 (29. 9. 2000, ECLI:AT:VWGH:2000:1998020449.X01), VwGH 2002/05/0929 (23. 9. 2002, `.X02`),
  VwGH 2001/10/0209 (20. 12. 2004, `.X02`), VwGH Ro 2016/01/0011 (17. 10. 2017, `.J08`) und VwGH 94/08/0188 (5. 9. 1995, `.X01`)
  sind mit Gericht, Zahl, Datum, ECLI und Normenkette richtig angegeben; alle wörtlichen Zitate stehen so im Rechtssatz. 94/08/0188
  und Ro 2016/01/0011 sind zu Recht als Quelle und nicht als Rechtsprechungssatz geführt.
* **Grenzen beidseitig abgesichert:** „nicht länger als drei Tage“ (`drei_tage_grenze`, auch für Zelt), „nicht länger als zwei
  Monate“ (`zwei_monate_grenze` mit Klemmregel am Monatsende), „24 Stunden“ (`gast_24_stunden_grenze`), § 5 Abs 2
  (`langzeitgast_grenze`), acht Gäste und zwei Wochen (`reisegruppe_grenzen`). Die Richtungen stimmen (`≤` für „nicht länger als“,
  `<` für „länger als“), die Voraussetzungen der Sätze sind erfüllbar (alle Hauptsätze haben Beispiele in der Datei).
* **Ehrliche Ergebnistypen und Wertungen:** `Aufnahme`, `Reisegruppe`, `Wohnsitz` haben keine Voreinstellungen. „unentgeltlich“,
  „unverzüglich“, „familiärer Verbund“ und „aufgegeben“ sind `Wertung` ohne Voreinstellung. Feststehendes schlägt offen: bei
  fehlender anderer Meldung oder bei mehr als zwei Monaten kommt nie `offen` heraus (`abs3_nur_mit_anderer_meldung`; `zwei_monate_grenze`);
  `familieAusgenommen .offen false` ergibt `.nein` (ausgewertet). Keine Projektion einer `Wertung` auf `Bool`.
* **Sätze:** `laenger_bleibt_pflicht`, `frueher_bleibt_pflicht`, `unterbrechung_hilft_nicht`, `keiner_iff`, `eindeutig_ueberwiegt`,
  `ohne_mittelpunkt_egal` sagen in Worten übersetzt, was Docstring und `## Befunde` behaupten. Die Annahmen von
  `unterbrechung_hilft_nicht` (Reihenfolge der Abschnitte) stehen im Docstring. `ohne_andere_meldung_drei_tage` ist eine echte
  Äquivalenz in beide Richtungen.

## Funde

### Klasse 3: Überzogene Behauptungen

**3.1 `## Befunde` „Langzeitgast im Hotel hat eine Nachfrist, der Gast in einer Wohnung nach dem Wortlaut nicht“ gegen `wohnung_ohne_nachfrist`**
(`MeldeG/Meldepflicht.lean`, Befund Zeilen 157 bis 160; Satz Zeile 1008).
Die Überschrift behauptet etwas „nach dem Wortlaut“ über den Gast in einer Wohnung. Der Satz beweist nur Arithmetik: der dritte Tag
nach den zwei Monaten liegt nach dem dritten Tag ab Unterkunftnahme. Im selben Befund steht dann, das Gesetz sage nicht, ob § 5
Abs 2 sinngemäß gilt, wenn sich ein unentgeltlicher Aufenthalt in einer Wohnung nachträglich über zwei Monate verlängert. Das ist
der Fall, den die Überschrift anspricht (der Gast in der Wohnung, der länger als zwei Monate bleibt, ist bis dahin nach § 2 Abs 3 Z 1
ausgenommen; ab wann seine Pflicht läuft, ist gerade offen und unter „Nicht modelliert“ aufgeführt). Für einen nicht Ausgenommenen
(kein anderswo Gemeldeter) gilt § 3 Abs 1 ab dem Einzug unstreitig, dort ist der Satz nur das Nachrechnen von „zwei Monate sind mehr
als drei Tage“. Überschrift und Inhalt widersprechen sich also in der Stärke.
Vorschlag: Überschrift auf die bewiesene Aussage zurücknehmen („Die Nachfrist des § 5 Abs 2 reicht über die Frist des § 3 Abs 1
hinaus“), die Lesart (§ 3 Abs 1 läuft ab Unterkunftnahme) in die Überschrift oder den ersten Satz setzen und den Satz im Docstring
als reine Rechnung ausweisen. Ebenso im Docstring von `frage_langzeit_hotel`: „In einer Wohnung gäbe es diese Nachfrist nach dem
Wortlaut nicht“ gilt nur für Menschen, die dort von Anfang an meldepflichtig sind.

**3.2 `frage_langzeit_hotel` (`Fragen/Meldepflicht.lean`, Zeilen 64 bis 74): Antwort „Ja“ lässt § 5 Abs 1 weg.**
§ 5 Abs 2 beginnt mit „Ungeachtet des Abs. 1“: Die Meldepflicht nach §§ 3 f tritt zur Anmeldung als Gast hinzu und ersetzt sie
nicht. Die Frage („Reicht es, wenn ich mich am 4. Mai 2027 mit Meldezettel bei der Meldebehörde anmelde?“) lädt zu dem Schluss
ein, die Anmeldung im Hotel binnen 24 Stunden erübrige sich. Die Antwort sagt dazu nichts, und das Modell hat keinen Satz, der Abs 1
und Abs 2 zusammenführt. Vorschlag: In der Antwort ausdrücklich sagen, dass die Anmeldung als Gast nach § 5 Abs 1 binnen 24 Stunden
davon unberührt bleibt, und die Frage auf „Muss ich mich zusätzlich bei der Meldebehörde anmelden, und bis wann?“ umstellen.

**3.3 `Meldepflicht.ausgenommen .pflegling` ohne Dauer (`Personengruppe.pflegling`, `meldepflicht`; Zeilen 558 bis 560 und 703).**
Der Kopf gibt VwGH 2002/05/0929 richtig wieder: § 2 Abs 3 Z 2 sei „auf Aufenthalte in Krankenanstalten zugeschnitten ..., die bloß
vorübergehend (und typischerweise nicht langfristig) sind“, und sagt offen, das Modell prüfe die Dauer nicht. Trotzdem liefert
`meldepflicht` für einen Pflegling mit drei Jahren Aufenthalt (anderswo gemeldet, Gruppe `pflegling`) `ausgenommen .pflegling`, also
ein glattes „nicht zu melden“ (ausgewertet: Raum, 1. 1. 2027 bis 1. 1. 2030, Ergebnis `ausgenommen pflegling`). Das ist ein „nicht
modelliert“, das wie „erlaubt“ aussieht. Die Entscheidung betrifft zwar das Reklamationsverfahren (§ 17 Abs 4), aber ihr Rechtssatz
begründet die Reichweite von Z 2 selbst. Vorschlag: einen Parameter oder einen eigenen Ausgang für „Dauer nicht vorübergehend“
(etwa `offen` oder ein eigener Konstruktor), mindestens aber den Hinweis im Docstring von `meldepflicht` und `Ausnahme.pflegling`,
nicht nur im Dateikopf.

**3.4 Neue Ergebnistypen mit Offen-Ausgang ohne `Verfeinerbar` und `Monoton`-Satz** (`Meldepflicht` Zeile 589, `GastAnmeldung`
Zeile 933; AGENTS.md Abschnitt 3.2, „Schnittstelle für Offen-Ausgänge“).
Beide Typen sind neu und haben einen Konstruktor `offen` (`Meldepflicht.offen` bei `unentgeltlich`; `GastAnmeldung.offen` bei
`unverzueglich`). Die Regel verlangt für neue Fach-Ergebnistypen eine Instanz `Verfeinerbar` und einen Satz `… : Monoton …`; hier fehlen
beide, und das Modul importiert `Grundlagen.WertungSchnittstelle` nicht. Dass die Funktionen monoton sind, ist an den Definitionen
leicht zu sehen (und für `meldepflicht` in der Wertung `unentgeltlich`, für `gastAnmeldung` in `unverzueglich` zutreffend), aber nicht
bewiesen. `mitUnterbrechung` mit `.offen` (Zeile 874) ist die Stelle, an der Monotonie und Exaktheit am meisten Aussage hätten.

### Klasse 4: Kleinere Unschärfen

**4.1 Reine Entfaltungen als Befund verkauft: `reiseleiter_meldet_sich`, `nach_24_stunden_verspaetet`, `fahrzeug_wie_istWohnung`.**
`reiseleiter_meldet_sich` ist `simp [reisegruppeAusgenommen]` (die Definition beginnt mit `!istReiseleiter`), `nach_24_stunden_verspaetet`
entfaltet die erste Zeile von `gastAnmeldung`. Das ist legitim, soll aber im Docstring als „entfaltet die Definition“ ausgewiesen sein
(Skill, Prüfachse 1 Punkt 6). `hauptwohnsitz_eq` tut das schon, diese nicht.

**4.2 Lesart „innerhalb davon nur rechtzeitig, wenn unverzüglich“ nicht als Lesart gekennzeichnet** (`gastAnmeldung`, Befund „Hotel:
unverzüglich, 24 Stunden sind die äußerste Grenze“; `frage_hotel_24_stunden`).
„unverzüglich, jedenfalls aber innerhalb von 24 Stunden“ ist als Höchstfrist von 24 Stunden plausibel gelesen, trägt aber keine
Rechtsprechung (im Kopf vermerkt: keine zu § 5 gefunden). Die Auslegung „24 Stunden als äußerste Grenze, `nein` zur
Unverzüglichkeit innerhalb davon ist verspätet“ sollte als Lesart ausgewiesen sein. Die Antwort der Frage („nach mehr als 24 Stunden
ist es immer zu spät, auch mit gutem Grund“) mischt außerdem die Rechtzeitigkeit der Anmeldung mit der Strafbarkeit (Verschulden,
§ 22, nicht modelliert); gemeint ist nur, dass die Frist des § 5 Abs 1 verfehlt ist.

**4.3 Zählung der Tage in der Antwort nicht ausgewiesen** (`frage_kurzbesuch`, `frage_gast_zwei_monate`, `frage_hin_und_her`).
Die Antworten nennen „Freitag bis Montag“ als „nicht länger als drei Tage“. Nach Kalendertagen sind Freitag, Samstag, Sonntag und
Montag vier Tage; das Modell zählt Tage nach dem Beginn (Lesart 3 in den Annahmen), und der Dateikopf der Fragen sagt das auch.
In der Antwortzeile selbst fehlt der Hinweis; für Leser, die nur eine Frage lesen, ist „Nein“ zu glatt. Vorschlag: in `frage_kurzbesuch`
ein Halbsatz („nach der Zählung des Modells, die das Gesetz nicht vorgibt“). Gleiches für „1. Mai ist noch nicht länger als zwei
Monate“ (dort steht „Lesart“ schon).

**4.4 `Meldepflicht.offen` im Docstring zu eng beschrieben** (Zeilen 597 bis 599).
Es heißt, das Ergebnis hänge an einer offenen Wertung (unentgeltlich, aufgegeben). `mitUnterbrechung` liefert `offen` aber auch
dann, wenn zwei Abschnitte verschiedene Angaben haben und keiner für sich zu melden ist (`.nein`, `gleicheAngaben = false`;
ausgewertet: zwei Kurzaufenthalte mit verschiedener Wertung „unentgeltlich“ ergeben `offen`). Das ist keine offene Wertung, sondern
eine Grenze des Modells (`mitUnterbrechung` sagt es im Docstring, `Meldepflicht.offen` nicht). Vorschlag: den Konstruktor-Docstring
um diesen Fall ergänzen. Der Ausgang ist ehrlich, nur falsch begründet.

**4.5 Zusätze zum Rechtssatz und zu § 1 Abs 3** (Kopf, `## Befunde`).
(a) Der Kopf paraphrasiert VwGH 98/02/0449 mit „Wer die Unterkunft immer wieder kurz verlässt“ und der Befund mit „kurz wegfährt“.
Der Rechtssatz sagt nur, dass das Verlassen des Hauses „jeweils vor Erreichen der Zweimonatsfrist“ für sich allein keine Aufgabe sei;
die Dauer der Abwesenheit steht dort nicht, „kurz“ ist Zusatz des Modells (die Wertung `aufgegeben` fängt das ab, die Paraphrase
nicht). Das Modul kennzeichnet die Rechnung als einen einzigen Aufenthalt zu Recht als Lesart; das Wort „kurz“ gehört ebenfalls dazu.
(b) `## Befunde` „Zelt und Fahrzeug erst ab dem vierten Tag (`wohnwagen_vier_tage`)“ ist (vorbestehend) allgemein formuliert; nach § 1
Abs 3 Satz 2 gelten beaufsichtigte Camping- und Wohnwagenplätze sowie Schutzhütten als Beherbergungsbetriebe, dort ist ein Wohnwagen
schon am ersten Tag nach § 5 zu melden. Das Modell kann das über `Unterkunft.beherbergungsbetrieb` ausdrücken, im Kopf ist aber nur
Satz 1 von Abs 3 zitiert, und der Befund sollte „auf einem unbeaufsichtigten Platz“ ergänzen. (Außerdem nennt der Befund zu
`laenger_bleibt_pflicht` den Satz `frueher_bleibt_pflicht` nicht, obwohl er ebenfalls bewiesen ist.)

**4.6 Wertungen, die als `Bool`, `Nat` und Kennzeichen geführt werden** (`Wohnsitz.mittelpunkt : Bool`, `Wohnsitz.naheverhaeltnis : Nat`,
`Aufnahme.gruppe : Personengruppe`; Annahmen 2 und 6).
Ob „der Mittelpunkt der Lebensbeziehungen“ vorliegt (§ 1 Abs 7: „erweisliche oder aus den Umständen hervorgehende Absicht“), ob eine
Person „diesen vergleichbare Persönlichkeit“ ist (§ 2 Abs 2 Z 2) und ob ein „überwiegendes Naheverhältnis“ besteht, sind
unbestimmte Rechtsbegriffe. Das Modell führt sie als Parameter (offen angenommen), aber nicht als `Wertung`; die neuen Sätze
`keiner_iff`, `eindeutig_ueberwiegt`, `ohne_mittelpunkt_egal` stehen deshalb ohne `offen`-Ausgang da, und „keiner“ heißt dann nur
„Parameter sagt nein“, nicht „noch nicht entschieden“. Die Felder sind vorbestehend und in den Annahmen als Parameter ausgewiesen;
die Regel „bei Berührung nachziehen“ (AGENTS.md 3.2) greift, weil der PR genau diese Felder mit drei neuen Sätzen ausbaut. Mindestens
im Docstring von `keiner_iff` sollte stehen, dass `mittelpunkt = false` eine entschiedene Verneinung ist.

## Nicht beanstandet (bewusst)

* Die Lesart der Fristzählung (Ablauf des Tages mit gleicher Zahl, Klemmregel am Monatsende, 14 Tage für zwei Wochen) ist an jeder
  Stelle als Lesart gekennzeichnet, außer wo oben genannt.
* Dass sich die Personengruppen des § 2 im Modell ausschließen (Annahme 6), ist offen ausgewiesen.
* Der Satz `wohnung_ohne_nachfrist` ist als Rechnung ausgewiesen; beanstandet ist nur die Überschrift des Befunds (3.1).

## Erledigung

| Fund | Erledigung |
|---|---|
| 3.1 | Befund-Überschrift im Kopf auf die bewiesene Rechnung zurückgenommen („Die Nachfrist des § 5 Abs 2 reicht über die Frist des § 3 Abs 1 hinaus“), Lesart und ihre Reichweite (nur wer in der Wohnung von Anfang an meldepflichtig ist) im ersten Satz; Docstring von `wohnung_ohne_nachfrist` als Rechnung; Antwort von `frage_langzeit_hotel` und Befund in `site/befunde.md` ebenso. |
| 3.2 | `frage_langzeit_hotel` umgestellt („Muss ich mich zusätzlich … anmelden, und bis wann?“); die Antwort zitiert „ungeachtet des Abs. 1“ und sagt, dass die Anmeldung als Gast binnen 24 Stunden unberührt bleibt. |
| 3.3 | Nicht durch einen neuen Ausgang gelöst: Der Wortlaut des § 2 Abs 3 Z 2 kennt keine Höchstdauer, und VwGH 2002/05/0929 betrifft das Reklamationsverfahren. Der Docstring von `Ausnahme.pflegling` sagt jetzt beim Ausgang selbst, dass das Modell die Dauer nicht prüft und der Ausgang für lange Aufenthalte nicht gesichert ist (wie bisher im Kopf). Ein eigener Ausgang wäre eine Änderung der Definition; als offene Frage im PR-Text genannt. |
| 3.4 | Instanzen `Verfeinerbar` für `Meldepflicht` und `GastAnmeldung` (flach) und die Sätze `meldepflicht_monoton_exakt`, `gastAnmeldung_monoton_exakt`, `mitUnterbrechung_monoton` (nur Monotonie: der Offen-Ausgang von `mitUnterbrechung` ist nicht immer exakt, im Docstring begründet) mit Hilfssätzen `meldepflicht_wertung`, `meldepflicht_nie_offen`; Befund im Kopf. |
| 4.1 | `reiseleiter_meldet_sich` und `nach_24_stunden_verspaetet` als „ausgewiesen“ markiert. `fahrzeug_wie_istWohnung` nicht: Er verbindet zwei Definitionen (Brücke) und ist im Kopf so beschrieben. |
| 4.2 | Lesart im Befund „Hotel“ gekennzeichnet (keine Rechtsprechung zu § 5 gefunden); Antwort von `frage_hotel_24_stunden` spricht von verfehlter Frist, die Strafbarkeit (Verschulden, § 22) ist als nicht modelliert genannt. |
| 4.3 | `frage_kurzbesuch` nennt die Zählung des Modells in der Antwort (Lesart). |
| 4.4 | Docstring von `Meldepflicht.offen` um den Fall verschiedener Angaben in `mitUnterbrechung` ergänzt (Grenze des Modells, keine offene Wertung). |
| 4.5 | (a) „kurz“ gestrichen; der Kopf sagt jetzt, dass der Rechtssatz die Dauer der Abwesenheit nicht nennt. (b) Befund zu `wohnwagen_vier_tage` um § 1 Abs 3 Satz 2 (beaufsichtigte Camping- und Wohnwagenplätze gelten als Beherbergungsbetrieb) ergänzt. |
| 4.6 | Feld vorbestehend und von mehreren Modulen außerhalb dieses Beitrags verwendet; nicht umgestellt. Der Docstring von `keiner_iff` sagt jetzt, dass `mittelpunkt = false` eine entschiedene Verneinung ist und das Modell hier keinen Offen-Ausgang hat. |

Keine Rechtsauskunft. Siehe README.
