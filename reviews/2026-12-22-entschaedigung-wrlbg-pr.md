# Gegenprüfung: KGEG, PolBEG, VOEG und Wiener Leichen- und Bestattungsgesetz (2026-12-22)

Zwei getrennte Durchgänge durch unabhängige KI-Agenten (Claude): Rechtstext gegen Modell nach
`.agents/skills/semantische-pruefung/SKILL.md`, und nur die Lean-Aussagen. Dazu eine Nachrechnung der elf Fragen allein aus dem
Gesetzestext: neun gleich; abweichend bei zwei Monaten Gefangenschaft (Nachrechnung: Nein) und bei der Klage nach § 9 PolBEG
(Nachrechnung: Nein, Modell: offen).

## Funde und Erledigung

| Klasse | Fund | Erledigung |
| --- | --- | --- |
| 1 | `VOEG.Anspruch.fallNachAbs1W`: unbekannte Versicherungspflicht ergab im Regelfall „nein“ (auch `befunde`: Umfang der VOEG-Prüfung falsch benannt) | `pflichtW` eingeführt, Regelfall bleibt `offen`; Beispiel; Befund neu gefasst |
| 3 | KGEG: unter drei Monaten als „nicht geregelt“, obwohl § 4 Abs 1 die Leistung an „sofern … mindestens drei Monate“ knüpft; offener Ausschluss ging vor | Ausgang `keineLeistung`, vor dem offenen Ausschluss geprüft; Frage jetzt „Nein“; `ausschluss_offen_offen` mit Voraussetzung `3 ≤ m` |
| 3 | `kostentraeger` ohne Hinweis, dass er den Tod voraussetzt | im Doc-Kommentar genannt, Fall zu Lebzeiten als nicht modelliert |
| 3 | Sätze, die nur eine Definition entfalten, ohne Kennzeichnung und in der Modultabelle | gekennzeichnet („ausgewiesen“), aus den Tabellenzeilen genommen |
| 3 | `verwendungZulaessig`, `urneAbgabeErlaubt`: `true` heißt nur, § 30 steht nicht entgegen | umbenannt in `…StehtNichtEntgegen` |
| 3 | Konstruktor `lebendgeboren` sagt mehr, als er meint | umbenannt in `keineTotOderFehlgeburt` |
| 3 | Überschrift „Ein Hindernis schlägt jede offene Wertung“ weiter als bewiesen; Aussage zu aufgelassenen Anlagen stützt sich auf Beispiele | eingeschränkt bzw. als Beispiele benannt |
| 4 | Frage zur Bestattungsfrist ohne Annahme „kein Seuchenfall“; Hausverwaltung als Eigentümer; Satznummer § 15 Abs 1; „in jedem Fall“ zum Selbstbehalt; Beispiel unter allgemeinem Satznamen; Befundzeile zu KGEG/PolBEG | alle geändert |

## Nicht geändert

* § 9 Abs 1 PolBEG: Ob die beiden Klagewege abschließend sind, bleibt Eingabe (`klage_lesarten`); die Antwort nennt beide Ergebnisse.

Die Korrekturen selbst wurden nicht noch einmal gegengeprüft.

## Nachtrag: Rechtsprechung zu den Entschädigungsgesetzen (22. 12. 2026)

Eine weitere frische Gegenprüfung (Claude) verglich die neuen Angaben in den Modulköpfen, den Docstrings und der Frage zu
§ 9 PolBEG mit den gespeicherten RIS-Seiten. Kein Fund der Klasse 1.

| # | Klasse | Fund | Erledigung |
|---|---|---|---|
| 1 | 2/3 | `PolBEG/Verfahren.lean`: OLG Wien 14 R 110/25m fehlte, obwohl es die Frage zu § 9 Abs 1 tragend entscheidet | als Hauptbeleg aufgenommen (Kopf, `klage_vor_ablauf_olg`, Frage; Antwort jetzt ‚Nein‘ mit genannter Annahme) |
| 2 | 3 | `VOEG/Anspruch.lean`: ‚kein Verschulden‘ zu allgemein | auf § 4 Abs 1 Z 2 eingeschränkt |
| 3 | 3 | alle sieben VOEG-Rechtssätze liegen vor der geltenden Fassung | so formuliert |
| 4 | 3 | `KGEG/Anspruch.lean`: RS0117915 nennt keinen Zeitpunkt | ‚aufrechte Staatsbürgerschaft, nicht bloß eine frühere‘ |
| 5 | 3/4 | `klage_vor_ablauf_olg` entfaltet nur die Definition | als ausgewiesen gekennzeichnet, aus der Modultabelle entfernt |

## Nachtrag: Schlussdurchsicht (22. 12. 2026)

Alle Satzaussagen gegen ihre Docstrings, die Entscheidungsfunktionen gegen den Gesetzestext, die Rechtsprechungsangaben gegen die
gespeicherten RIS-Seiten und die Übergangsbestimmungen jedes Gesetzes gelesen (Claude). Kein falsches Ergebnis im Modell gefunden.

* **Übergangsrecht:** KGEG §§ 21, 21a, 23 (genannt, abgelaufen); PolBEG § 17 Abs 1 (genannt); VOEG § 19 Abs 1 und 2 (Unfälle vor dem
  1. 7. 2007) und Wr. LBG § 40 Abs 2 bis 4 (alte Bewilligungen) fehlten in den Modulköpfen und stehen jetzt unter „Nicht modelliert“.
* **Fristende:** § 19 Abs 6 Wr. LBG verschiebt nach dem Text; bei §§ 18 und 25a Wr. LBG ist die Verschiebung offen; bei der Höchstdauer
  des § 10 Abs 1 Wr. LBG war die fehlende Verschiebung nicht genannt, jetzt als Lesart. § 9 Abs 1 Z 2 PolBEG ist eine Wartefrist.
* **PolBEG § 9 Abs 1:** Das OLG Wien (14 R 110/25m) prüfte den Fristablauf am Schluss der Verhandlung, das Modell am Klagetag. Im Kopf und in der
  Frage genannt; ob eine verfrühte Klage später zulässig wird, ist nicht modelliert.
* **PolBEG § 1:** OLG Wien 14 R 12/25z zum gewaltsamen Öffnen von Türen war gelesen, aber nicht genannt; ergänzt.
* **Fragen:** Staatsbürgerschaft in der Gegenwart (RS0117915), Gutachten vor der Zuerkennung (§ 8 Abs 2 PolBEG: ‚zuerkannt werden soll‘).
* **Befund** zum PolBEG neu gefasst: Der frühere nannte mit dem Selbstbehalt eine bloße Rechnung.
