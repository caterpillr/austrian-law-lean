# Review: Oö. KBBG, Nacharbeit (zweite Durchsicht)

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`: `OoeKBBG/Kindergartenpflicht.lean`, `OoeKBBG/Gruppen.lean`,
`OoeKBBG/Betrieb.lean`, `Fragen/OoeKinderbetreuung.lean`, `Faelle/OoeKindergartenplatz.lean` gegen den Text der §§ 3, 3a bis 3c, 7 bis 9,
11 und 27 Oö. KBBG und die Übergangsbestimmungen (nur Zwischenspeicher, keine RIS-Abfrage). Die Funde des Berichts
`reviews/2026-12-13-ookbbg-kinderbetreuung.md` werden nicht wiederholt. Quelldateien wurden nicht geändert, es wurde nichts gebaut.

## Ergebnis

Keine verdrehte Ungleichung und keine falsche Rundung. Die Höchst- und Mindestzahlen, die Stufen 23/22/21, die Plätze des § 7 Abs 5,
die Fristtage und die 13-Uhr-Grenze entsprechen dem Text. Es bleiben zwei Widersprüche zum Gesetz bzw. zum eigenen Modell (Nr. 1 und 2).

## Klasse 1 (verdrehte Ungleichung, Rundung)

Keine Funde.

## Klasse 2 (Widerspruch zum Gesetz)

**Nr. 1: § 8 Abs 2 Satz 2 fehlt bei den 47 Wochen.** `Betrieb.lean`: `wochenGeoeffnetGenuegt`, `ferien_hoechstens_fuenf`, Befund „Ferien
höchstens fünf Wochen“; `Fragen`: `frage_46_wochen`. Satz 2 lautet: „Zur Erreichung dieser Wochenanzahl ist es während der Schulferien
gemäß Oö. Schulzeitgesetz 1976 zulässig, einrichtungs- bzw. gemeindeübergreifende Angebote zur Verfügung zu stellen.“ Die 47 Wochen
können also auch durch ein übergreifendes Angebot erreicht werden. Gegenbeispiel: Ein Kindergarten hat selbst 46 Wochen offen, in einer
weiteren Ferienwoche gibt es ein gemeindeübergreifendes Angebot. Das Gesetz lässt das zu, das Modell sagt „genügt nicht“. Ebenso falsch
ist „Wer mehr als fünf Wochen schließt, hat keine 47 Wochen geöffnet“ als Aussage über die Ferien einer Einrichtung. Die Frage antwortet
„Nein“ und nennt im nächsten Satz die Angebote, die das Nein aufheben können. Der Dateikopf zitiert nur Satz 1, „Nicht modelliert“ schweigt.
Vorschlag: zweite Eingabe (Wochen mit übergreifendem Angebot während der Schulferien), Satz 2 zitieren, Befund und Antwort anpassen.

**Nr. 2: Der Fall entscheidet bei der Abmeldung, was er beim Pflichtbeginn offen lässt.** `Faelle/OoeKindergartenplatz.lean`:
`abmeldung_frist`, „Die Frist läuft“, Sachverhalt. Lena ist am 1. September 2021 geboren; `lena_pflicht` ergibt für 2026
`stichtagOffen`. Nach § 3b Abs 1 läuft die Frist im Kalenderjahr, „in dem die Kindergartenpflicht eintritt“. `abmeldung_frist` setzt
dafür ohne Vorbehalt 2026 (Ablaufregel). Nach der Gegenlesart tritt die Pflicht 2027 ein: `abmeldungFristgerecht ⟨2026, 7, 16⟩ 2027`
ergibt `ja`, nicht `nein`. Vorschlag: beide Jahre im Satz zeigen und „für Lena offen“ schreiben, oder für die Frist ein Kind mit
eindeutigem Pflichtjahr verwenden. `beitrag_lena` (`verpflichtend = true`) setzt dieselbe Lesart voraus; auch das nennen. Am Ergebnis bis
13:00 Uhr ändert sie nichts (§ 3 Abs 3a).

## Klasse 3 (überzogene Behauptung, übersehene Ausnahme)

**Nr. 3: Die elf angemeldeten Kinder kommen in keinem Satz vor.** `Fragen`: `frage_krabbelstube_elf_angemeldet`; Fall:
`jonas_krabbelstube`, „Ein geteilter Platz genügt“. Bewiesen ist nur `teilungErlaubt .krabbelstube … 1 10 .offen = .ja`, also ein
geteilter Platz bei zehn gleichzeitig Betreuten. Die Zahl der Angemeldeten ist keine Eingabe (Annahme 3 in `Gruppen.lean`). Die Antwort
„Elf Kinder brauchen nur einen geteilten Platz“ ist damit nicht gedeckt: Dass elf Kinder auf zehn Plätzen mit einem geteilten Platz
unterkommen, sagt kein Satz. Vorschlag: eine Funktion für die Zahl der Angemeldeten (höchstens Plätze plus geteilte Plätze, als Lesart
ausgewiesen) und Sätze für 11, 12 und 13 Kinder.

**Nr. 4: Beitragsfreiheit und Nachmittagstarif ohne Vorbehalte in der Antwort.** `Fragen`: `frage_beitrag_13_uhr`. Die Frage schließt den
Pflichtbesuch nicht aus, der Satz setzt aber `verpflichtend = false`. Liegt Pflichtzeit nach 13:00 Uhr (§ 3a Abs 3: „grundsätzlich an
Vormittagen“), darf nach § 27 Abs 1a Satz 2 kein Elternbeitrag eingehoben werden. Die Antwort nennt diese Ausnahme nur für den Beitrag bei
unregelmäßigem Besuch. „Davor ist der Besuch beitragsfrei“ lässt außerdem die Material- und Veranstaltungsbeiträge des § 27 Abs 1b weg
(nur im Kopf unter „Nicht modelliert“). Vorschlag: beide Vorbehalte in die Antwort.

## Klasse 4 (kleinere Unschärfen)

5. Fall, Docstring `abmeldung_offen`: „stehen keine Gründe nach Z 1 fest“ liest sich wie „noch nicht festgestellt“ (dann wäre das
   Ergebnis `offen`). Der Satz setzt: Es steht fest, dass keiner vorliegt.
6. Fall, „Elf angemeldete Krabbelstubenkinder“: „bräuchte es die Zustimmung …, denn eine Teilung in zwei Gruppen ergäbe 6 und 5“. Die
   Zustimmung braucht die Überschreitung schon nach Abs 6. Die Teilung ist die Alternative, und auch sie braucht eine Zustimmung (Abs 8).
7. `Gruppen.lean`, Docstring `gruppenzahl_reicht` und Annahme 4: „kleinste Gruppenzahl“. Bewiesen ist nur, dass sie reicht, nicht, dass
   eine Gruppe weniger nicht reicht. Vorschlag: `(gruppenzahl n h - 1) * h < n` für `0 < n`, `0 < h`.
8. `Gruppen.lean`, `teilungErlaubt`: liefert `.ja` auch unter der Mindestzahl (`.krabbelstube … 2 0 .offen`), wo § 7 Abs 8 die Zustimmung
   verlangt, und bei mehr geteilten Plätzen als Kindern. Im Docstring sagen, dass nur Abs 5 geprüft wird.
9. `Gruppen.lean`, `Form.hoechst`: Für Stichtage vor dem 1. September 2023 bzw. vor der geltenden Fassung liefert die Funktion die
   heutige Tabelle. Den zeitlichen Geltungsbereich im Kopf nennen.
10. `Betrieb.lean`, `beitragsart`: `verpflichtend = true` zusammen mit `.hort`, `.krabbelstube` oder `vorSchuleintritt = false` ist
    unmöglich und liefert trotzdem ein Ergebnis (AGENTS.md 3.2, unmögliche Eingaben).
11. `Kindergartenpflicht.lean`, Befund „Nahtlos an die Schule“: Der genannte Satz `kein_zugleich_pflichtig` zeigt nur, dass sich Pflicht
    und Schulpflicht nicht überschneiden. „Nahtlos“ folgt aus `pflicht_endet_mit_schulbeginn` und nur unter der Ablaufregel.
12. `Kindergartenpflicht.lean`, `mindestanwesenheit`: `false` für eine Woche mit schulfreiem Tag, obwohl § 3a Abs 2 diese Tage ausnimmt.
    Am Docstring nennen, dass nur eine Woche ohne schulfreie Tage beurteilt wird.
13. `Betrieb.lean`, Befunde: `assistenz_bei_mindestgroesse`, `randzeit_notwendig` und `beitragsart_beispiele` entfalten im Wesentlichen
    die Definitionen und stehen trotzdem als Befunde (AGENTS.md 3.2). Im Docstring als ausgewiesen kennzeichnen.

## Zusammenfassung

Klasse 1: keine. Klasse 2: Nr. 1 und 2. Klasse 3: Nr. 3 und 4. Klasse 4: Nr. 5 bis 13.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | `wochenGeoeffnetGenuegt` nimmt die Wochen übergreifender Angebote als Eingabe; `ferien_hoechstens_fuenf`, Befund und `frage_46_wochen` angepasst. |
| 2 | `abmeldung_frist` und Falltext zeigen beide Lesarten (2026 und 2027); `beitrag_lena` betrifft den Zeitraum, in dem die Pflicht besteht (Eingabe `verpflichtend`). |
| 3 | Frage und Fall rechnen die geteilten Plätze aus elf Angemeldeten und der Höchstzahl. |
| 4 | Frage schränkt auf den nicht verpflichtenden Besuch ein und nennt § 27 Abs 1b. |
| 5, 6 | Docstring und Falltext berichtigt. |
| 7 | `gruppenzahl_minimal` bewiesen. |
| 8, 9, 10, 12 | Im Docstring ausgewiesen (`teilungErlaubt`, `Form.hoechst`, `beitragsart`, `mindestanwesenheit`). |
| 11 | Befundtitel auf die bewiesene Aussage (keine Überschneidung) beschränkt. |
| 13 | Keine Änderung: die Sätze sind Beispiele oder als ausgewiesen gekennzeichnet. |
