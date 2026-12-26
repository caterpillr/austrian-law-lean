# Review: Bgld. Camping- und Mobilheimplatzgesetz, Vertiefung (Verfahren, Anzeige, Betrieb, Mobilheimplatz, Strafen, Fragen)

Geprüft gegen die Gesamttexte (Fassung bis 31. 12. 2026 und ab 1. 1. 2027), Gesetzesnummer `10000156`. Klassen: 1 falsches Ergebnis, 2 irreführend, 3 unvollständig oder überzogen, 4 kleinere Unschärfe. Nicht gebaut. Keine Rechtsauskunft.

## Klasse 1

1. **`Fragen/CampingplatzBgld.lean`, `frage_bgld_zeltlager`.** Antwort „Nein“ für „zehn Kinder, drei Tage“. Bei Teilnehmern unter 18 muss nach § 18 Abs 5 eine Begleitperson (bis 2026 Aufsichtsperson) anwesend sein, dazu der verantwortliche Lagerleiter (Abs 3). Damit sind es mindestens elf Personen, und § 18 Abs 3 verlangt die Anmeldung. Der Schlusssatz („auch die Betreuer mitzählen“) widerspricht dem „Nein“; der Satz rechnet nur mit 10. Behebung: Antwort „Ja, in der Regel“ (10 Kinder und mindestens eine Begleitperson = 11; ob Betreuer als ‚Personen‘ zählen, als Lesart nennen), Satz mit 11.
2. **`BgldCampG/Strafen.lean`, `benuetzerErfasst`, `benuetzer_2027`, Befund „Benützer anderer Plätze ab 2027“.** `some true` für Camping- und Mikrocampingplatz. § 29 Abs 2 Z 1 n. F. streicht zwar „eines Mobilheimplatzes“, nennt aber nur § 18 Abs 3 (Zeltlager, nach § 18 Abs 1 kein Campingplatz), § 23 Abs 2, § 24 Abs 1 bis 6, § 25 Abs 2 und § 26 Abs 2 und 4 (Mobilheimplatz). Für Benützer eines Camping- oder Mikrocampingplatzes greift damit keine dieser Vorschriften ohne Weiteres (§ 1 Abs 2 erlaubt Mobilheime auf Campingplätzen „in Verbindung mit §§ 23 bis 26“: dort offen). Behebung: außerhalb des Mobilheimplatzes `none` oder eigener Ausgang, Befund auf den Wortlaut beschränken (‚der Zusatz entfällt‘).
3. **`BgldCampG/Mobilheimplatz.lean`, `feuerstaetteUnzulaessig`.** Liefert zum Stichtag immer `some true` für feste Brennstoffe. § 31 Abs 3 letzter Satz nimmt vor dem 17. 7. 2018 aufgestellte Mobilheime von § 24 aus, „sofern nicht Brandschutzgründe dagegensprechen“. Die Funktion hat keinen Aufstellungstag, obwohl der Kopf das für die Gestaltung zusagt. Behebung: `aufgestellt` als Eingabe, für Altbestand `none`/offen.

## Klasse 2

4. **`Fragen/CampingplatzBgld.lean`, `frage_bgld_mikro_sechs`; `BgldCampG/Anzeige.lean`, `istMikrocampingplatz`.** „Offen“ verschweigt § 1 Abs 1: Eine Fläche ab „sechs Standplätze“ (oder ab zehn Personen) für mehr als eine Woche ist ein Campingplatz und bewilligungspflichtig (§ 5). Das spricht bei sechs Stellplätzen gegen den Mikrocampingplatz; die Fragende könnte sonst mit einer Anzeige rechnen. Umgekehrt erfüllt auch 5 Plätze/10 Personen (`.ja`) wörtlich § 1 Abs 1 („wenigstens zehn Personen“). Behebung: Überschneidung mit § 1 Abs 1 in Antwort, Docstring und Befund nennen (bei sechs Plätzen: jedenfalls Campingplatz nach Abs 1).
5. **`Fragen/CampingplatzBgld.lean`, `frage_bgld_nachbar`.** Die Frage sagt „Sie wohnen“, die Antwort „Bei einer Entscheidung 2026 wären Sie Nachbar gewesen“. Nachbarn sind nach § 7 Abs 4 nur die Eigentümer der Grundstücke; Mieterinnen sind es nie. `istNachbar` hat diese Voraussetzung nicht. Behebung: Frage auf „Ihnen gehört ein Grundstück 50 m neben …“ ändern.
6. **`BgldCampG/Anzeige.lean`, Befund `untersagung_nachbarschaft`.** „Beim Wohnmobilstellplatz zählt jeder Wohnmobilstellplatz oder Mikrocampingplatz im Umkreis von 500 m“. § 3 Abs 3 Z 4 zählt nur Plätze, die der Inhaber, dessen Angehörige oder eine Person mit maßgebendem Einfluss betreibt (so auch `Anzeigefall`). Behebung: „jeder … den Inhaber, Angehörige oder Einflussperson betreiben“; Titel „Ein zweiter eigener Platz“. Die Lesart „vom“ = „durch“ ist vertretbar, § 4 Abs 3 Z 4 ist richtig gerechnet.
7. **`BgldCampG/Anzeige.lean`, `wechselndeAufstellungZulaessig` (`anteil_grenze`).** `ortDurchInhaber = false` ergibt `some false` („nicht zulässig“). § 1 Abs 2 erlaubt nur die Aufstellung durch den Inhaber bis 35 %; er verbietet den Gästen nicht ihr eigenes Zelt. Behebung: dort `none`, oder den Parameter streichen und den Gegenstand benennen.
8. **`BgldCampG/Verfahren.lean`, Abschnitt Rechtsprechung.** VwGH 92/06/0188 wird als Entscheidung zum „Adressat eines Auftrags“ angeführt. Der Volltext: Zurückweisung der Beschwerde einer Gemeinde als verspätet (§ 26 Abs 1, § 34 VwGG), keine Sachaussage. `Bewilligung.lean` nennt sie ‚nicht gelesen‘. Behebung: als Zurückweisung wegen Verspätung bezeichnen (auch im Prüfblatt, Abschnitt 3).

## Klasse 3

9. **`BgldCampG/Anzeige.lean`, `betriebsaufnahmeErlaubt`; bestehende Plätze.** § 31 Abs 4 erstreckt nur § 3 Abs 1 und § 4 Abs 1 auf Bestand, nicht die Wartefrist des Abs 2. Die Funktion hat keine Eingabe für Bestand und antwortet `.nein`; ob ein laufender Platz bis zum Fristablauf ruhen muss (und unter § 29 Abs 1 Z 1a fällt), ist offen. Behebung: als offene Lesart nennen, Bestand `.offen`.
10. **`BgldCampG/Anzeige.lean`, `betriebsaufnahmeErlaubt`, Anzeige vor 2027.** Mit `anzeige` im Dezember 2026 läuft die Frist, als ob § 3 schon gälte (`.ja` im Jänner 2027); nur `heute` wird geprüft. Behebung: `anzeige` vor dem 1. 1. 2027 `.offen`.
11. **`BgldCampG/Betrieb.lean`, `anmeldungRechtzeitig`.** Rückwärtsfrist ohne offene Lesart: Fällt der siebte Tag davor auf Samstag, Sonntag oder Feiertag, ergibt eine Anmeldung am nächsten Werktag `false` (AGENTS.md: weder still verschieben noch still nicht verschieben). Behebung: `Wertung` mit `.offen` dazwischen.
12. **`BgldCampG/Verfahren.lean`, `nachtraeglicheAuflage`.** Die Voraussetzung „trotz Einhaltung der … Auflagen“ fehlt: Werden die Auflagen nicht eingehalten, trägt § 10 nichts, die Funktion kann `.ja` liefern. Behebung: Eingabe `auflagenEingehalten`.
13. **`Fragen/CampingplatzBgld.lean`, `frage_bgld_hecke`.** § 24 Abs 7 lässt den Betreiber die Zulässigkeit von Einfriedungen in Richtlinien regeln (bei Verträgen Kündigungsgrund); die Antwort nennt das nicht. Behebung: ein Satz dazu.
14. **`BgldCampG/Strafen.lean`, Befund „unvollständige Strafliste“, `wohnmobil_pflicht_nicht_genannt`.** Am Wortlaut bestätigt: Z 2 nennt nur Camping- und Mobilheimplätze, Z 2a nennt § 12 nicht. Z 2 und 2a kennen aber den „Verantwortlichen“, der grammatisch auch ohne Platzart gelesen werden kann; das steht nur als Annahme (1), nicht im Befund. Behebung: Gegenlesart im Befund nennen.

## Klasse 4

15. `BgldCampG/Anzeige.lean`, `## Nicht modelliert`: Verständigungsfristen seien „als Zahl gerechnet“ und die §§ 11 bis 17 „als Liste“; beides gibt es nicht. Behebung: Satz streichen bzw. als nicht modelliert führen.
16. `BgldCampG/Anzeige.lean`, `## Stichtage`: „Vorher antworten die Funktionen mit `none`“; `istMikrocampingplatz`, `betriebsaufnahmeErlaubt`, `zuUntersagen` antworten `.offen`. Docstring von `anzeigepflicht` nennt den nicht vorhandenen Parameter `bestandAm2026Ende`. Befund `bestand_anzeigepflicht`: Bei „gelten als bewilligt“ fehlt „rechtmäßig bestehen und betrieben“; dass „dieses Gesetzes“ in § 31 Abs 4 Satz 2 die Novelle meint (anders gelesen als in Abs 1), ist als Lesart zu nennen.
17. `BgldCampG/Anzeige.lean`, `Anzeigefall.anlageVoraussetzungen` und `Verfahren.nachtraeglicheAuflage.interessenNichtGeschuetzt`: Wertungen (§ 2 Abs 4) als `Bool`. Behebung: `Wertung`.
18. `BgldCampG/Strafen.lean`: `neueTatHoechststrafe` liest `NeueTat` nicht (Scheinparameter); `ziffer … .mikrocamping .erreichbarkeit13` sagt „nicht genannt“, obwohl § 13 für Mikrocampingplätze gar nicht gilt (§ 4 Abs 5); `abstellenStrafbar = false` betrifft nur Z 3, nicht Z 2 (Docstring ergänzen).
19. `BgldCampG/Betrieb.lean`, `mangelBildetKeineUebertretung`: `false` heißt nur, dass die Ausnahme nicht greift (Docstring ergänzen).
20. `BgldCampG/Verfahren.lean`: Der Docstring zu § 12 steht an `Behoerde` statt an `wechselAnzeigeBei`; Docstring von `nachbar_2027_enger` („war bis 2026 sicher keiner“) ist unverständlich (gemeint: Wer ab 2027 Nachbar ist, war es auch davor); § 10 ist eine Pflicht („hat … vorzuschreiben“), nicht „darf“.
21. Prüfblatt, als wirkungslos oder ohne Ergebnis geführte Paragraphen nachgeprüft (§§ 19, 30, 33): § 33 ohne Wirkung bestätigt. § 19 Abs 2 hat eine Rechtsfolge (keine Bau- und Naturschutzbewilligung) und fehlt in `Mobilheimplatz.lean` unter `## Nicht modelliert`. § 30 nimmt ab 2027 §§ 4, 15, 16, 17 in den eigenen Wirkungsbereich auf; das betrifft den Rechtsweg bei Untersagungen durch die Gemeinde, „keine Folge für Betroffene“ ist zu knapp.

## Geprüft ohne Befund

- Verweisfehler in § 16 Abs 2 und § 18 Abs 2 n. F. („§ 2 Abs. 2“) und fehlendes Prädikat in § 16 Abs 1: bestätigt. Eine Seite unter `site/fehler/` (AGENTS.md 8a) fehlt noch.
- Anwendung nach dem Tag der Entscheidung bei anhängigen Verfahren: als Lesart ausgewiesen, vertretbar.
- Zuverlässigkeit (`massnahme`): alle Kombinationen mit § 11 Abs 1 und 2 vereinbar.
- Wartefristen 4. 1. und 6. 2. 2027, Nachbarkreis, Widmung, Ordnung am 31. 12. 2026/1. 1. 2027: richtig.
- Rechtsprechung: VwGH-Abfrage zur Norm (0 Treffer) und Volltextsuche ‚Mobilheimplatz‘ wiederholt. 92/06/0180 führt als Norm auch § 16 Abs 3 (alte Zählung, Mängelbehebung).

## Erledigung

| Fund | Was geschah |
|---|---|
| 1 | `frage_bgld_zeltlager`: Antwort „Ja, in der Regel“ mit Begleitperson und elf Personen; Annahme genannt. |
| 2 | `benuetzerErfasst`: ab 2027 außerhalb des Mobilheimplatzes `none`; Befund eingeschränkt. |
| 3 | `feuerstaetteUnzulaessig` nimmt den Tag der Aufstellung; ältere Mobilheime `none`. |
| 4 | Verhältnis zu § 1 Abs 1 in Antwort, Docstring von `istMikrocampingplatz` und Befund genannt. |
| 5 | `frage_bgld_nachbar` spricht vom Eigentum an einem Grundstück. |
| 6 | Befund zu `untersagung_nachbarschaft` auf Inhaber, Angehörige, Einflussperson eingeschränkt. |
| 7 | `wechselndeAufstellungZulaessig`: ohne Aufstellung durch den Inhaber `none`. |
| 8 | Rechtsprechungsabschnitt von `BgldCampG/Verfahren.lean` berichtigt. |
| 9, 10 | `betriebsaufnahmeErlaubt`: Eingabe `bestandBeimInkrafttreten`; Bestand und Anzeige vor 2027 `offen`. |
| 11 | `anmeldungRechtzeitig` ist eine `Wertung`, freier letzter Tag offen. |
| 12 | `nachtraeglicheAuflage`: Eingabe zur Einhaltung der bisherigen Auflagen. |
| 13 | `frage_bgld_hecke` nennt die Gestaltungsrichtlinien. |
| 14 | Befund nennt die Gegenlesart (‚Verantwortlicher‘, § 3 Abs 5). |
| 15, 16 | Abschnitte „Nicht modelliert“, Stichtage, Docstring und Befund in `BgldCampG/Anzeige.lean` berichtigt. |
| 17 | `anlageVoraussetzungen`, `interessenNichtGeschuetzt` sind `Wertung`. |
| 18, 19 | Ungenutzter Parameter entfernt; `pflichtGiltNicht` für § 13 beim Mikrocampingplatz; Docstrings zur Reichweite von `false`. |
| 20 | Docstrings in `BgldCampG/Verfahren.lean` berichtigt. |
| 21 | § 19 Abs 2 und § 30 unter „Nicht modelliert“ genannt. |
| Verweise in § 16 Abs 2 und § 18 Abs 2 | Bleiben im Dateikopf; eine Fehlerseite braucht ein Issue beim Projekt und ist nicht angelegt. |
