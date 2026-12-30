# Review vor dem PR: Salzburger Wettunternehmergesetz, Vertiefung (30. Dezember 2026)

Gegenprüfung durch einen frischen Agenten (erst Gesetzestext, Fragen und Signaturen, dann Rümpfe) an
`AustrianLawLean/SlbgWettUG/{Zuverlaessigkeit,Bewilligung,Wettkunden,Wettunternehmer}.lean`,
`AustrianLawLean/Fragen/WettenSalzburgKunden.lean` und `site/beitraege/befunde/APneu.md`, gegen den Gesamttext, die
gespeicherten früheren Fassungen und die gespeicherten VwGH-Entscheidungen. Ohne RIS-Zugriff, ohne Web, ohne Bau.

Die fünf Fragen sind richtig. Die nachgerechneten Grenztage stimmen (§ 21 Abs 8: 10. Mai 2026 ist ein Sonntag; § 12 Abs 2:
11. Juli 2026 ein Samstag; § 12 Abs 1: 3. Oktober 2026 ein Samstag; § 40 Abs 2: 1. Juli 2023 ein Samstag). Die Aussagen zu
VwGH Ra 2024/02/0240 (Rz 13, 14) und Ra 2024/02/0017 decken sich mit den Texten. Kein Fund der Klasse 1.

## Funde

### Klasse 2

1. `Wettkunden.lean`, Doc-Kommentar von `loeschbar`: „die Löschung ordnet § 24m Abs 3 an“. § 24m Abs 3 betrifft
   „Personenbezogene Daten gemäß Abs 1“, also die zur Verhinderung von Geldwäsche und Terrorismusfinanzierung verarbeiteten,
   und rechnet „nach Wegfall der Grundlage für ihre Verarbeitung“. Eine Löschpflicht für die Wettbuchdaten nach § 16 Abs 4
   steht dort nicht. Vorschlag: „ob und wann gelöscht werden muss, sagt § 16 Abs 4 nicht (für die Daten zur
   Geldwäschebekämpfung siehe § 24m Abs 3, nicht modelliert)“.

### Klasse 3

2. `Wettkunden.lean`, `slbg_live_ausnahmen`: Der Doc-Kommentar sagt „nur in den drei ausgenommenen Arten zulässig“, der Satz
   prüft zwei Ausnahmen und `sonstige`; `endergebnis` fehlt. Vorschlag: viertes Konjunkt
   `… live := some .endergebnis … = .nein`.
3. `Wettkunden.lean`, `## Befunde`: „Eine Selbstsperre kann jederzeit schriftlich aufgehoben werden“. Bewiesen ist das nur an
   einem Stichtag (`slbg_selbstsperre_ohne_mindestdauer`); vor dem 1. Mai 2023 gibt das Modell `offen`. § 21 Abs 2 nennt keine
   Mindestdauer. Vorschlag: „Für die Selbstsperre nennt das Gesetz keine Mindestdauer“. Ebenso der Doc-Kommentar von
   `slbg_aufbewahrung_grenze` („solange sie läuft, immer“): belegt ist ein Beispiel. Vorschlag: „im Beispiel“.

### Klasse 4

4. `Wettkunden.lean`, `Wette`: Die Felder `anstoessig` (§ 15 Z 2 bis 4), `amateureOderJugend` (Z 7 und 8) und
   `vorbeiOderVirtuell` (Z 10 und 11) sind Sammelwertungen; AGENTS.md verlangt eine Wertung je Merkmal. Die Ergebnisse sind
   wegen der Oder-Verknüpfung nicht falsch. Vorschlag: aufteilen.
5. `Wettkunden.lean`, `Wette.fussballLiga`: „`none` bei anderen Ereignissen“. Auch Fußballspiele ohne nationale Liga
   (Pokal-, Länder-, internationale Bewerbe) haben keine Ligastufe; was § 15 Z 6 („Fußballspiele aus unteren als der jeweils
   dritthöchsten nationalen Liga“) dafür bedeutet, etwa bei einem Pokalspiel von Viertligisten, ist nirgends gesagt.
   Vorschlag: unter `## Nicht modelliert` nennen und den Feldkommentar anpassen.
6. `Wettunternehmer.lean`, Kopf und Doc-Kommentar von `fassung21Beginn`: Die frühere Fassung des § 21 sei „nicht
   Wortlaut-geprüft“. `Wettkunden.lean` sagt, Abs 4 und 8 lauteten in LSB40019380 gleich (stimmt mit dem gespeicherten Text).
   Vorschlag: angleichen („gleich, aber nicht modelliert“).
7. `Bewilligung.lean`, `## Nicht modelliert`: § 38 „betrifft nur Bewilligungen aus der Zeit vor dem 1. Juni 2017“. § 38 regelt
   auch Wettterminals (Abs 1), Wettvermittler ohne Bewilligung (Abs 4), Anträge vor dem Inkrafttreten (Abs 5) und anhängige
   Verfahren (Abs 6). Vorschlag: „Übergangsrecht zum Inkrafttreten 2017“.
8. `Bewilligung.lean`, Kopf: „Spring 2020“ ist englisch („Frühjahr 2020“). Die Lesart zu § 32b Z 1 (schon am vierzehnten Tag
   `ja`, bei Z 2 erst am fünfzehnten) fehlt unter `## Lesarten`.
9. `site/beitraege/befunde/APneu.md`: „Wetten auf Fußball sind in Salzburg bis zur dritten Liga erlaubt“ sagt mehr als § 15 Z 6;
   auch dort gelten die übrigen Verbote (Einsatz, Jugend, Live-Wetten). Vorschlag: „Die Ligagrenze lässt Spiele bis zur dritten
   Liga zu, verboten sind sie trotzdem, wenn dort überwiegend Amateure spielen“.

## Stichproben „nicht modelliert / ohne Wirkung“

Nachgelesen: § 2 (Abs 3 nimmt Glücksspiele aus dem Wettbegriff; `verboteneWette` sagt bei `nein` nur etwas über § 15, das
passt), § 23 (Abs 2: vier Wochen zur Kenntnisnahme ohne genannte Folge des Schweigens, richtig beschrieben) und § 38 (siehe
Fund 7). Die Einstufungen tragen.

## Erledigung

| Nr. | Erledigung |
|---|---|
| 1 | Docstring `loeschbar`: § 24m Abs 3 nur für die Geldwäschedaten genannt. |
| 2 | `slbg_live_ausnahmen` um das Endergebnis ergänzt, Docstring angepasst. |
| 3 | Befund zur Selbstsperre und Docstring `slbg_aufbewahrung_grenze` auf das Belegte zurückgenommen. |
| 4 | Nicht geändert: Die Sammelwertungen fassen Ziffern mit gleicher Rechtsfolge zusammen; die Feldkommentare nennen die Ziffern. Kein Ergebnis ist betroffen. |
| 5 | Spiele ohne Ligastufe unter „Nicht modelliert“, Feldkommentar angepasst. |
| 6 | Wortlaut zur früheren Fassung des § 21 in `Wettunternehmer.lean` angeglichen. |
| 7 | § 38 vollständig beschrieben. |
| 8 | „Frühjahr 2020“; Lesart zu § 32b Z 1 ergänzt. |
| 9 | Befund neu gefasst. |
