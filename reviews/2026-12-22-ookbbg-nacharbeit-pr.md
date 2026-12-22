# Review: Oö. KBBG, Nacharbeit (Durchsicht vor dem PR)

Durchgeführt von einem Claude-Subagenten nach `.agents/skills/semantische-pruefung/SKILL.md`: `OoeKBBG/Kindergartenpflicht.lean`,
`OoeKBBG/Gruppen.lean`, `OoeKBBG/Betrieb.lean`, `Fragen/OoeKinderbetreuung.lean`, `Faelle/OoeKindergartenplatz.lean` gegen den Text der
§§ 1, 2, 3, 3a bis 3c, 7 bis 9, 11, 12, 27 Oö. KBBG und der Übergangsartikel (Fassung vom 22. Dezember 2026, keine RIS-Abfrage). Funde,
die in `reviews/2026-12-22-ookbbg-nacharbeit.md` und `reviews/2026-12-13-ookbbg-kinderbetreuung.md` als erledigt stehen, werden nur
wiederholt, wo die Erledigung nicht trägt. Quelldateien wurden nicht geändert, es wurde nichts gebaut.

## Ergebnis

Keine verdrehte Ungleichung und keine falsche Rundung. Die Zahlen der Tabelle, die Stufen 23/22/21, die Teilungsgrenzen, die Fristtage
(15. Juli 2028 ein Samstag, Montag `offen`), die 13-Uhr-Grenze und die offene Lesart zum 1. September stimmen. Die langen Zitate der
Dateiköpfe entsprechen dem Wortlaut. Zwei Stellen gehen weiter als das Gesetz (Nr. 1 und 2).

## Klasse 1 (verdrehte Ungleichung, Rundung)

Keine Funde.

## Klasse 2 (Widerspruch zum Gesetz)

**Nr. 1: Die Gruppenzahlen werden still als „gleichzeitig betreut“ gelesen.** `Gruppen.lean`: `belegung` (Docstring „mit `n` gleichzeitig
betreuten Kindern“), `Belegung.regulaer`. § 7 Abs 1 nennt „Die zulässige Zahl der Kinder pro Gruppe“, Abs 4 die Kinder, „welche die
Kinderbildungs- und -betreuungseinrichtung besuchen“. „Gleichzeitig“ steht nur in Abs 5, der für fünf Fälle das Teilen von Plätzen
erlaubt; zählten ohnehin nur die gleichzeitig Anwesenden, bräuchte es ihn nicht. Gegenbeispiel: Eine Kindergartengruppe (kein Fall des
Abs 5) mit 30 Kindern, von denen nie mehr als 21 zugleich da sind, ist nach dieser Eingabe `regulaer`. Keine Annahme im Kopf nennt die
Lesart. Vorschlag: `n` als Zahl der Kinder der Gruppe beschreiben; „gleichzeitig“ nur bei `teilungErlaubt`; Docstring von `belegung` und
die Klammer im Befund „Aufteilen führt zu kleinen Gruppen“ anpassen.

**Nr. 2: „nie mehr als zehn gleichzeitig“.** `site/befunde.md`, Eintrag Oberösterreich (belegt mit `krabbelstube_teilung_grenzen`):
„Durch Teilen von Plätzen dürfen mehr Kinder angemeldet sein, aber nie mehr als zehn gleichzeitig betreut werden.“ Mit Zustimmung der
Bildungsdirektion sind nach § 7 Abs 6 bis zu zwei Kinder mehr zulässig, nach Abs 7 auch darüber; das zeigen `krabbelstube_grenzen` und die
Frage `frage_krabbelstube_elf_gleichzeitig` selbst. Der Satz betrifft nur Abs 5. Vorschlag: „beim Teilen erlaubt Abs 5 höchstens zehn
gleichzeitig; darüber braucht es die Zustimmung der Bildungsdirektion“.

## Klasse 3 (überzogene Behauptung, übersehene Ausnahme)

**Nr. 3: Der Vorbehalt „grundsätzlich“ fehlt im Fall.** `Faelle/OoeKindergartenplatz.lean`, „Die Frist läuft“ und Docstring
`abmeldung_frist` („ist der 16. Juli 2026 zu spät“). Nach `reviews/2026-12-13-ookbbg-kinderbetreuung.md`, Nr. 6, wurde er ergänzt; im
jetzigen Text steht er nicht. § 3b Abs 1: „grundsätzlich bis 15. Juli“. Vorschlag: in beiden Texten „nach der Grundregel nicht mehr
fristgerecht; ob eine spätere Abmeldung zulässig ist, sagt das Gesetz nicht“.

**Nr. 4: Zweite Fachkraft ohne den Vorbehalt der Kernzeit.** `Betrieb.lean`: `alterserweitertBrauchtZweiteFachkraft`, Docstring. § 11
Abs 4 Satz 2: In Randzeiten muss „keine pädagogische Fachkraft anwesend sein“. Die Funktion liefert für zwei Kinder außerhalb des
Kindergartenalters auch dann „nötig“. Zitat und Befund zur Kernzeit helfen dem Leser der Funktion nicht. Vorschlag: im Docstring „in der
Kernzeit“ (auch bei `krabbelstubeBrauchtAssistenz`, dort bezogen auf den Mindesteinsatz nach Abs 3), oder ein Parameter `kernzeit`.

**Nr. 5: `stichtagOffen`, obwohl beide Lesarten „nicht pflichtig“ sagen.** `Kindergartenpflicht.lean`: `lage`. Für
`⟨⟨2021, 9, 1⟩, true, true⟩` (vorzeitiger Schulbesuch) im Jahr 2026 liefert die Ablaufregel `.vorzeitigSchule`, die Gegenlesart
`.nochNichtImPflichtalter`; im Jahr 2027 `.pflichtBeendet` und `.vorzeitigSchule`. Die Gründe weichen ab, die Antwort „keine Pflicht“
steht fest. Nach AGENTS.md darf ein Typ, der den Grund trägt, offen sein, braucht dann aber eine `…W`-Sicht. Vorschlag: `pflichtigW`
(`ja`, `nein`, `offen`) mit diesem Fall als Beispiel.

**Nr. 6: Beitrag für Lena setzt weiter eine Lesart voraus.** `Faelle/OoeKindergartenplatz.lean`: `beitrag_lena`, „Kein Beitrag in der
Pflicht“. Die Erledigung zu Nr. 2 der Nacharbeit verweist auf die Eingabe `verpflichtend`; der Text sagt aber nicht, dass gerade offen
ist, ob Lenas Besuch 2026 verpflichtend ist (`lena_pflicht`). Vorschlag: ein Satz im Fall: „Ob Lenas Besuch 2026 verpflichtend ist, ist
offen; bis 13:00 Uhr zahlen die Eltern in beiden Lesarten nichts (§ 3 Abs 3a).“ Die Uhrzeit 14:00 auch in den Sachverhalt.

**Nr. 7: `regulaer` heißt nur, dass die Gesamtzahl passt.** `Gruppen.lean`: Docstring `Belegung.regulaer` („ohne Zustimmung zulässig“).
`belegung .alterserweitertU3 … 11` ist `regulaer`, auch wenn sechs der elf Kinder unter drei sind (Z 4: höchstens fünf) oder keine zehn im
Kindergartenalter (§ 7 Abs 3). Die Zusammensetzung steht unter „Nicht modelliert“. Vorschlag: „nach der Gesamtzahl ohne Zustimmung;
Zusammensetzung nicht geprüft“. Ebenso prüft `teilungErlaubt .heilpaedagogischerHort` nur die zwölf aus Abs 5 Z 5, nicht die Höchstzahl 8
der Z 11.

## Klasse 4 (kleinere Unschärfen)

8. `Betrieb.lean`: Befund „Beitragsfreiheit endet um 13:00 Uhr“ und `pflicht_nie_beitrag`. Bei freien und betrieblichen Einrichtungen
   liefert `beitragsart` auch für Pflichtzeit ab 13:00 Uhr den Nachmittagstarif (`.frei .kindergarten true 840 true`). Das folgt aus
   § 3 Abs 3a, 7 und 8, wird aber nirgends gesagt; „nie Beitrag“ gilt nur für `.sonstig`. Vorschlag: im Befund nennen, ein Beispiel dazu,
   den Satz etwa `pflicht_ohne_elternbeitrag_sonstig` nennen.
9. `Gruppen.lean`: Die Erledigung im Bericht vom 13. Dezember (Nr. 1) nennt eine angepasste Annahme 3 und eine Begründung für Z 5 aus
   § 7 Abs 5 Z 3. Beides steht nicht im Kopf. Der Code (Z 12 nach `kinderUnterDrei`) passt zum Wortlaut; es fehlt nur der Beleg
   (§ 2 Abs 1 Z 6a: „auch an Kinder mit Beeinträchtigung unter drei Jahren“).
10. `Betrieb.lean`: `assistenz_bei_mindestgroesse` und `randzeit_notwendig` entfalten die Definitionen, stehen als Befunde und sind im
    Docstring nicht als ausgewiesen gekennzeichnet (anders, als die Erledigung zu Nr. 13 der Nacharbeit sagt). Vorschlag: „Ausgewiesen
    (entfaltet die Definition)“ ergänzen.
11. Zitate: § 8 Abs 2 Satz 2 und § 7 Abs 5 sind modelliert, aber nicht im Kopf zitiert. „…“ steht außerdem für Wörter, die kein
    Gesetzeswortlaut sind („Höchstzahl plus eins“, „unzulässig“, „offen“, „kein Grund nach Z 1“, „Nicht modelliert“, „Urlaub“); nach
    dem Hausstil ‚…‘.
12. `Gruppen.lean`, `Fragen`: `frage_kindergartengruppe_22` und `teilungErlaubt` antworten für Stichtage ab 1. September 2028 nach der
    heutigen Fassung; die dann geltende (`LOO40026859`) ist nach dem Kopf nur für die Höchstzahl 21 berücksichtigt. Vorschlag: diesen
    Vorbehalt in die Antwort.
13. `Betrieb.lean`: `randzeitNichtAusgeschlossen` liest § 9 Abs 4 Z 4 („vor Beginn und/oder nach Ende“) als je 60 Minuten. Die Lesart im
    Docstring nennen.

## Frühere Punkte, nachgeprüft

* Teilen von Plätzen bei elf Krabbelstubenkindern (§ 7 Abs 5): `11 - hoechst` ergibt den einen geteilten Platz; in Ordnung.
* 1. September als offene Lesart mit Unterschiedssatz (`beginn_lesarten_verschieden_gdw`): in Ordnung.
* Fristverschiebung (15. Juli 2028): in Ordnung.
* § 2 Abs 1 Z 6a: wird in den geprüften Dateien nicht mehr zitiert (Nr. 9).
* Randzeiten als `Bool`: Der Name `…NichtAusgeschlossen` und der Docstring sagen, was nicht geprüft wird; in Ordnung.
* § 11 Abs 4: zitiert, im Docstring der Funktion fehlt er (Nr. 4).
* Umkehrschlüsse aus „insbesondere“ (Urlaub sechs Wochen) und zum Beitrag um 13:00 Uhr: in den Modulen und Fragen in Ordnung; „nie“
  in `site/befunde.md` (Nr. 2).
* Zeitablauf des Falls (Juli 2026 Abmeldung, Dezember 2026 Krabbelstube, Alter von Jonas): stimmig.

## Zusammenfassung

Klasse 1: keine. Klasse 2: Nr. 1 und 2. Klasse 3: Nr. 3 bis 7. Klasse 4: Nr. 8 bis 13.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | `belegung` zählt die Kinder der Gruppe ohne geteilte Plätze (Docstring, Annahme 3); Befund angepasst. |
| 2 | `site/befunde.md`: die Grenze zehn gilt beim Teilen; darüber nur mit Zustimmung. |
| 3 | Fall und Docstring `abmeldung_frist` nennen „grundsätzlich“. |
| 4 | „In der Kernzeit“ in beiden Personalfunktionen. |
| 5 | Neue Antwortsicht `pflichtigW` mit Beispiel zum vorzeitigen Schulbesuch. |
| 6 | Fall sagt, dass die Verpflichtung 2026 offen ist; 14:00 Uhr im Sachverhalt. |
| 7 | Docstrings `Belegung.regulaer` und `teilungErlaubt` eingeschränkt. |
| 8 | Befund nennt freie und betriebliche Einrichtungen, Gegenbeispiel; Satz heißt `pflicht_sonstig_ohne_elternbeitrag`. |
| 9 | Annahme 5 zu Z 12; § 7 Abs 5 Z 1 zitiert. |
| 10 | Entfaltungssätze als ausgewiesen gekennzeichnet, aus den Zeilen der Modultabelle genommen. |
| 11 | § 8 Abs 2 Satz 2 und § 7 Abs 5 Z 1 im Kopf zitiert. Weitere Anführungszeichen unverändert. |
| 12 | Die Fassung `LOO40026859` wurde in der RIS-Seite vom 22. Dezember 2026 gelesen: Gegenüber heute entfallen nach dem Vergleich nur die Übergangsanmerkungen; der Kopf sagt das. |
| 13 | Lesart im Docstring von `randzeitNichtAusgeschlossen` genannt. |

Zusätzlich aus der getrennten Durchsicht der Sätze: `kuerzereOeffnungGenuegt` heißt `kuerzereOeffnungUeberUntergrenze` (der Bedarfsnachweis
wird nicht geprüft); Gegenbeispiel zur Überschneidung mit der Schulpflicht; Beispiele zu den allgemeinen Sätzen und zu den Teilungsfällen
Z 2, 4 und 5; `lena_pflicht` zeigt auch 2027. Unmögliche Eingaben sind in den Docstrings genannt, nicht abgefangen.

**Schlussprüfung (Claude, 22. Dezember 2026):** Alle Definitionen und Satzaussagen gegen den Text der §§ 2, 3 bis 3c, 7 bis 9, 11 und 27 und
der vier Übergangsartikel gelesen; keine falsche Zahl. Ergänzt: für den 1. September beide Rechtssätze des VwGH zur Vollendung eines
Lebensjahres (95/08/0240 und 84/03/0354, beide zu anderen Gesetzen); dass nur die Anmerkung des RIS die Übergangszahlen den Z 2 und Z 5
zuordnet; `vorSchuleintritt` meint den Schulbesuch, nicht die Schulpflicht; die Frage zum 16. Juli fragt nach der regulären Frist.
