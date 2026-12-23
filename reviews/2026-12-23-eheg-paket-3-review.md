# Review EheG Paket 3 (`git diff d44bec44 7136d409`): §§ 111 bis 131 und die Übergangsartikel

Gelesen und nachgerechnet; nichts gebaut, keine Mutation, kein Gate. Pfade relativ zum Repo.

## Befunde

### Klasse 1: falsches Recht

1. **Ausländerfall der Dispensehe** (`p122/abs1`), `AustrianLawLean/EheG/Uebergang1938Dispensehe.lean:152`: `dispensehe121` gibt bei `auslaenderHindernis` ‚nicht saniert‘, `geschiedenSeit122` kennt die Eingabe nicht und erklärt ohne Antrag die frühere Ehe dennoch für geschieden. Beides zugleich passt nicht zusammen; richtig: dieselbe Eingabe, dann `none` oder ‚offen‘ (OGH 3 Ob 67/57, RS0056140, spricht nur über § 121), und `ehegDispenseWidersprichtSichNicht` auch für `nichtSaniert`.
2. **Abgeschlossene Verfahren nach §§ 47, 48** (`art7@NOR12160385/z3`), `AustrianLawLean/EheG/UebergangNovellen.lean:104`: Bei Rechtskraft vor dem 1. 1. 2000 kommt `some false`, also ‚die früheren Bestimmungen gelten nicht‘. Für dieses Verfahren galten gerade sie. Z 3 sagt über abgeschlossene Verfahren nichts: richtig `none`. Satz `ehegScheidungsklagenAltesRecht` und die Mutationsgrenze mitziehen.
3. **§ 61 Abs 3 bei Urteil auf altem § 55** (`p61/abs3`, `art23p3/abs4`), `AustrianLawLean/EheG/Verschuldensausspruch.lean:145`: Ohne Antrag kommt `.nein`. Das Antragserfordernis stammt aus der Fassung, die nach Abs 4 nicht anzuwenden ist; das bisherige Recht ist laut Modul nicht gelesen. Richtig: bei `urteilAlt55 && scheidungNach55` immer `.offen`.
4. **Frage ‚vor August 2025 geheiratet‘**, `AustrianLawLean/Fragen/Eherecht.lean:98`: ‚für die Aufhebung wegen eines Mangels beim Heiraten zählt bei Ihrer Ehe weiter die alte Fassung‘ ist zu weit. § 131 Abs 2 Z 2 nennt nur „§§ 1 und 6, 10, 22, 35, 40 und 42“; die Aufhebungsgründe der §§ 36 bis 39 und § 33 gehören nicht dazu, und der nächste Satz der Antwort sagt selbst das Gegenteil zu § 33. Richtig: nur Ehefähigkeit, Verwandtschaft, Adoption, § 35, Frist (§ 40) und Folgen (§ 42) nennen. Den Satz ‚Scheidung, Unterhalt und Aufteilung hat die Novelle nicht geändert‘ an den Anfang stellen.

### Klasse 2: fehlende Stelle, unehrlicher Ergebnistyp, falsche Einordnung

5. **OGH 4 Ob 509/82 (16. 3. 1982, SZ 55/34) falsch eingeordnet**, `AustrianLawLean/EheG/UebergangNovellen.lean:40`: Die Entscheidung nennt Art XXIII § 3 Abs 5 nicht nur im Vorbringen. Der OGH entscheidet darüber: »mündliche Verhandlung, auf die das Urteil ergeht« ist im Eheverfahren wegen des fehlenden Neuerungsverbots die Berufungsverhandlung, nicht die letzte Verhandlung erster Instanz. Richtig: bei `neuesRecht` (`UnterhaltGrundsatz.lean:85`) und `paragraf55Neu` (Abs 3, gleiche Worte: als Übertragung kennzeichnen) sagen, welcher Verhandlungsschluss gemeint ist; Gegensatz zu Art VII Z 4 (1999, ‚erster Instanz‘) nennen. Auch OGH 8 Ob 572/83 (19. 1. 1984) wendet Abs 5 an und fehlt.
6. **Art XXIII § 3 Abs 4 und 5 nur teilweise gerechnet** (`art23p3/abs5`, `abs6`): `neuesRecht` trägt die Schlüssel, gilt aber nur für § 66. Abs 5 nennt auch § 67 und die Aufteilung. Keine Funktion der Aufteilung (§§ 81 ff) fragt danach; das Modul `UebergangNovellen` schreibt dennoch, 6 Ob 533/85 bestätige `neuesRecht` ‚für die Aufteilung‘, und der Paketbericht nennt bei Paket 2 nur § 67. Was beim Fix zu ändern ist, steht unter Zusatzfrage 6.
7. **§ 127 Satz 1 ohne seine Voraussetzung** (`p127/t1/satz1`), `Uebergang1938Dispensehe.lean:168`: „wegen dieses Hindernisses für nichtig erklärt“ ist keine Eingabe von `unterhaltDispens`. Die Funktion vereint außerdem § 122 Abs 2 (frühere, als geschieden geltende Ehe) und § 127 (spätere, nichtig erklärte Ehe), also zwei Paare. Richtig: Eingabe ‚welche Ehe‘ samt Nichtigerklärung, sonst ‚nichtGeregelt‘.
8. **§ 122 Abs 2 Satz 1 und 2** (`p122/abs2/satz1`, `satz2`), `Uebergang1938Dispensehe.lean:149`: ‚Verweis‘ trägt nicht. Beide Sätze haben Bedingung und Rechtsfolge: § 115 Abs 3 bis 5 (Unterhalt, Erbrecht, Versorgung) gilt für die frühere Ehe, auch wenn sie nicht von Tisch und Bett geschieden war. Das Erbrecht wird für diesen Fall nirgends gerechnet, der Hinweis nennt nur `unterhalt115` ‚und dessen Sätze‘. Richtig: kleine Funktion, die auf `erbrecht115`, `spaeterErbt115`, `unterhalt115` und `verzichtWirksam` führt.
9. **§ 115 Abs 1 Satz 1** (`p115/abs1/satz1`), `Uebergang1938Trennung.lean:198`: „Jeder Ehegatte … kann den Antrag stellen“ trägt den Schlüssel, `antrag115` hat aber keine Person als Eingabe. Richtig: `antragsberechtigt115` wie bei § 121.
10. **`betrag111` bricht beim Zusammenführen mit dem Fix von Paket 2**, `Uebergang1938Trennung.lean:124`: Dort hat `unterhaltOhneVereinbarung` jetzt vorne `schluss` und gibt vor dem 1. 1. 2000 `none` (außer null). Ein Tag einzusetzen reicht nicht, § 111 betrifft Fälle ab 1938. Richtig: die Billigkeitsformel mit `befreit` selbst rechnen oder in eine gemeinsame Hilfsfunktion auslagern; § 69a Abs 2 ist nicht die Stelle.

### Klasse 3: schwacher Satz oder Test

11. `frage_alte_ehe_neue_regeln` (`Fragen/Eherecht.lean:104`) zeigt nur Fassungsweiche und Cousinenfall; die Aussagen zu §§ 28, 33, 40, 42 sind unbewiesen (mit Befund 4 beheben).
12. `verjaehrt_1486a_vor_2000` (`ABGB/VerjaehrungKurzeFristen.lean:224`) prüft die neue Grenze nur mit Klage am 30. 6. und 3. 7. 1978; der 1. 7. 1978 fehlt.

### Klasse 4: Prosa und Dokumentation

13. **`CORRECTIONS.md` fehlt ganz.** `verjaehrt1486a` und `ausspruch61Abs3` sind auf `main` veröffentlicht und antworten jetzt anders (`offen` → `ja`/`nein`, bzw. neue Weiche mit neuer Signatur). Der Paketbericht führt beide unter ‚Geänderte Ergebnisse‘, die Liste hat keine Zeile dazu; die bestehende Zeile zu § 1486a sagt noch ‚vor dem 1. 7. 1978: offen‘.
14. **Vollständigkeitsangabe im Paketbericht:** 193/193 und 302/302 zählen nur Bestimmungen mit Schlüssel. §§ 1, 22, 43, 44, 49, 55, 55a, 57, 81, 82, 83, 91 und 95 haben im Modell keinen `@key` und keinen `@nicht-modelliert`; sie sind über `stand/` und Module erfasst, aber nicht stellenweise geprüft. Richtig: so sagen.
15. **§ 125 Abs 2** (`Uebergang1938Dispensehe.lean:210`): ‚nicht fortgeschrieben, die Höhe heute ohne Grundlage‘ ist ohne Beleg. Richtig: ‚ob die Strafdrohung noch gilt, ist nicht geprüft‘.
16. **Art XVIII § 2:** der Stichtag 1. 1. 1978 steht nicht im zitierten Text und hat keine Quelle (Inkrafttretensbestimmung des BGBl 403/1977 nennen).
17. Modultabelle §§ 111 bis 117 (`Uebergang1938Trennung.lean:71`): ‚nach Trennung von Tisch und Bett‘; § 115 spricht von der Scheidung von Tisch und Bett.

## Zusatzfragen

1. **§§ 111 bis 117:** Stichtage richtig: 1. 8. 1938; Urteil vom 31. 7. hindert nicht, vom 1. 8. ‚nichts gesagt‘; § 113 rückt auf 1. 2. 1939 und 1. 8. 1939 (beides Werktage). Schuldlagen, Vorrang der Vereinbarung, einverständlich/nicht einverständlich, § 117 richtig. Fehlt eine Voraussetzung: `antrag115` ohne Beweis `.nein` (RS0057800), Ausländer `.nein` (RS0046647), ‚nicht wieder vereinigt‘ nicht festgestellt `.offen` (vertretbare Lesart; eine feststehende Wiedervereinigung gibt ebenfalls `.offen`). Wer antragsberechtigt ist: Befund 9.
2. **§§ 118 bis 120, 128 bis 131:** Grenztage 30. 4./1. 5. 1934, 31. 7./1. 8. 1938 richtig; Heilung und Aufhebung richtig verknüpft; `offen` für katholische Ehen vor Mai 1934 ist ehrlich. § 119 ohne § 31, § 120 richtig. § 131 Abs 2 Z 1 mit ‚§ 40 Abs 1‘ ist samt RIS-Anmerkung richtig wiedergegeben und als Wortlautfrage bzw. Kandidat geführt, nicht als Tatsache.
3. **§§ 121 bis 127:** Frist (31. 12. 1938, ein Samstag, damals Werktag), Stichtag 1. 4. 1938 bzw. früherer Todestag, Antragsteller richtig; Strafdrohung nur erwähnt (Befund 15). Mängel: 1, 7, 8.
4. **Übergang der Novellen:** 1976/1977 ✓; 1978 (Geburt) ✓, Quelle fehlt (16); Abs 3 ✓ (30. 6./1. 7. 1978, Befund 5 zum Verhandlungsschluss); § 65 ✓ (6./7. 11. 1994); Art VII Z 3 (2), Z 4 und 5 ✓ (31. 12. 1999/1. 1. 2000), Z 6 ✓; Art 32 § 9 ✓; Art 18 §§ 3, 4 ✓; Art 79 ✓; 2018 ✓; 2025 ✓. Die beiden ‚Art. 7‘ sind über die Dokumentnummer im Schlüssel sauber getrennt. Kein zweiter abweichender Stichtag: `Nichtigkeitsklage` benützt jetzt `Geltung`; `UebergangNovellen` schreibt 2000 und 1978 als eigene Literale mit denselben Tagen wie `Geltung.unterhalt1999` und `neuesRecht` (besser verweisen). Art VII Z 5 hat in der Aufteilung keine Weiche (`unterhalt1999` wird dort nicht aufgerufen); beim Fix mit Befund 6 ansehen.
5. **Art XXIII § 3:** Abs 1 Satz 1 in `verjaehrt1486a` (Rückwirkung, Beginn am Monatsende); Satz 2 Vermerk; Abs 3 ✓; Abs 4: §§ 61 und 69 (Befunde 3 und Frage 6); Abs 5: nur § 66 (6); Abs 6: ‚altes Recht, nicht gelesen‘.
   * `verjaehrt1486a`: Der Text trägt die Antwort. § 1486a gibt drei Jahre, Abs 1 setzt den Beginn auf das Monatsende, OGH 7 Ob 815/79 (RS0009618): »Die angeordnete Rückwirkung … sollte dadurch begrenzt werden, daß auch die Verjährungsregelung des § 1486 a ABGB anzuwenden ist, um so einen gleitenden Übergang zur neuen Rechtslage herbeizuführen.« Eine längere alte Frist gibt es nicht, weil der Anspruch vorher nicht bestand. Gelesen ist nur der Rechtssatz; der Entscheidungstext ist unter der Dokumentnummer im RIS nicht vorhanden. Einziger Aufrufer außerhalb des Moduls: `EPG.Pflichten.verjaehrt` (ab 2010), unverändert.
   * `ausspruch61Abs3`: Voraussetzung `urteilAlt55` richtig, Folge siehe Befund 3. Kein Aufrufer außerhalb.
6. **Behauptung zu Paket 2: nur teilweise richtig.**
   * `gelten6667` braucht nichts: § 55 steht nicht in der Liste der zulässigen Gründe, ein Urteil auf altem § 55 ergibt schon `false`.
   * `unterhaltOhneSchuld` (§ 69 Abs 3): `urteilAlt55` ergänzen, dann `none`.
   * `unterhalt94MitBeitraegen`: bei `urteilAlt55` nicht `some 0`, sondern `none` (bisheriges Recht ungelesen); `gilt94` gibt `false`, was nur ‚die neue Fassung gilt nicht‘ heißen darf; `beiBemessung69` dann `.offen`.
   * § 67 (`betrag67`): Weiche Abs 5 wie bei § 66 (`neuesRecht rechtskraft schluss`, sonst `none`).
   * Aufteilung (§§ 81 bis 98, soweit 1978 eingeführt): dieselbe Weiche; das übersieht der Paketbericht.
   * Der Fix-Stand von Paket 2 enthält nichts davon. Er berührt Paket 3 sonst bei `betrag111` (10); `UnterhaltGrundsatz` und `Fragen/Eherecht` lassen sich textlich zusammenführen, `site/module.md` neu erzeugen.
7. **Neue Frage:** kurz und mit Weg für Laien; ein Fehler (4), ‚alten Aufhebungsgrund des § 35‘ ist Fachsprache. Übergang 2025: Z 2 knüpft an den Tag der Eheschließung, `ehefassung` richtig (31. 7./1. 8. 2025).
8. **`@nicht-modelliert`:** §§ 112, 116, 124, 126, 128, 130 und die Artikel (Sprachregel, Verwaltung, Verordnungen, Strafrecht, Ungarn) tragen. § 122 Abs 2 Satz 1, 2 tragen nicht (8). § 122 Abs 2 Satz 4 und § 127 Satz 3 (Maßstab des Verschuldens, Verfahren) sind vertretbar. § 125 Abs 2: Begründung schwach (15). §§ 115, 121 Zuständigkeit/Verfahrensart, § 123 Vollzug tragen. @key ohne volle Rechnung: §§ 115 Abs 1 Satz 1 (9), `art23p3/abs5`, `abs6` (6). Vollständigkeit: 14.
9. **Ergebnistypen:** siehe 1, 2, 3. `spaeterErbt115`, `erbrecht115`, `folge118`, `stehtTischUndBettGleich` behandeln Schweigen richtig als `offen`/`none`. Keine toten Parameter gefunden. Freie Tage: nur § 1486a rückt (richtig), die Übergangsfristen 1938 fallen auf Werktage. Tage vor 2000 ohne Problem.

## Rechtsprechung: Einordnung gegen den Text

| Entscheidung (Rechtssatz) | Ergebnis |
|---|---|
| OGH 5 Ob 126/63 (RS0057782), 5 Ob 152/62 (RS0057787) | passt |
| OGH 6 Ob 304/70 (RS0057794, RS0042987) | passt (früherer § 112) |
| OGH 1 Ob 692/52 (RS0057800), 3 Ob 714/38 (RS0057820), 2 Ob 718/38 (RS0046647) | passt |
| OGH 1 Ob 889/47 (RS0030824), 1 Ob 48/56 (RS0030830), 6 Ob 81/59 (RS0030834) | passt |
| OGH 4 Ob 19/52 (RS0057842), 2 Ob 749/52 (RS0023823), 5 Ob 183/62 (RS0015361) | passt (nicht gerechnet) |
| übrige unter ‚§§ 114, 115‘ gesammelte Rechtssätze | passt (nicht gerechnet) |
| OGH 3 Ob 67/57 (RS0056140) | passt zu § 121; Folge bei § 122 nicht gezogen (1) |
| OGH 3 Ob 57/52 (RS0057831), RG IV 228/40 (RS0105166), OGH 7 Ob 309/65 (RS0053371) | passt |
| OGH 7 Ob 815/79 (RS0009618) | passt |
| OGH 6 Ob 533/85 | passt; ‚bestätigt für die Aufteilung‘ ohne Rechnung (6) |
| OGH 9 Ob 43/02t, 9 Ob 207/00g | passt |
| OGH 4 Ob 509/82 | passt nicht (5) |
| 2 Ob 185/04a | nicht geprüft |

Im Volltext gelesen (teils die einschlägigen Stellen): 4 Ob 509/82, 6 Ob 533/85, 8 Ob 572/83, 9 Ob 43/02t, 9 Ob 207/00g. Die übrigen als Rechtssatz (bei den alten Entscheidungen nur dieser geholt).

## Wortvergleich je Funktion

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `unterhalt111`, `altesUrteilHindert`, `zustaendigVerschulden` | § 111 | stimmt |
| `betrag111` | § 111 Abs 1 Satz 4, 5 | Wortlaut stimmt; Zusammenführen (10) |
| `ende113` | § 113 | stimmt |
| `stehtTischUndBettGleich`, `klageNach115` | §§ 114, 115 Abs 1 | stimmt |
| `antrag115` | § 115 Abs 1, 2 | Antragsberechtigung fehlt (9) |
| `unterhalt115`, `erbrecht115`, `spaeterErbt115`, `verzichtWirksam`, `anhaengig117` | §§ 115 Abs 3 bis 5, 117 | stimmt |
| `massgeblich118`, `folge118`, `endeAufhebung118`, `alteEntscheidung119`, `anhaengig120`, `kirchlichErklaerbar`, `inKraft129` | §§ 118 bis 120, 129 | stimmt |
| `antragZeitig`, `stichtag121`, `dispensehe121`, `antragsberechtigt121`, `antragsberechtigt125`, `anhaengig121` | §§ 121, 125 | stimmt |
| `geschiedenSeit122` | § 122 Abs 1 | Abweichung (1) |
| `unterhaltDispens` | §§ 122 Abs 2, 127 | Abweichung (7) |
| `fuerZeit127`, `eintrag123`, `pflicht125` | §§ 127, 123, 125 | stimmt |
| `inKraft412`, `frauErwirbtMannesnamen1976`, `paragraf65Weiter`, `anwendbar382e`, `unehelichNachBisherigemRecht`, `paragraf55Neu` | Artikel | stimmt (5, 16) |
| `scheidung47Und48Alt` | Art VII Z 3 (1999) | Abweichung (2) |
| `inKraft2018`, `ehefaehigkeit2018`, `inKraft2025`, `ehefassung`, `verfahren2018`, `unterhalt1999` | § 131, Art VII | stimmt |
| `verjaehrt1486a` | § 1486a mit Art XXIII § 3 Abs 1 | stimmt |
| `ausspruch61Abs3` | § 61 Abs 3, Abs 4 | Abweichung (3) |
| `klageberechtigt` | Art 79 Abs 1, § 131 | Ergebnis unverändert |

## Geänderte veröffentlichte Ergebnisse

`verjaehrt1486a` und `ausspruch61Abs3`: Zeilen in `CORRECTIONS.md` fehlen (13). Nach Befund 3 die Zeile zu § 61 gleich mit dem Endstand schreiben.

## Werkzeuge

* `stellen --streng` (`EheG/`): 193/193 Absätze, 302/302 Sätze, 0 Fehler, 0 Warnungen (Reichweite: 14).
* `hinweise --nur-fehler` (Repo): 0 Fehler, 0 Hinweise.
* `zitate_gate`: unter dem Bestand, keine Zeile zu den geänderten Modulen.
* `kernlogik`: 0 harte Verstöße, 2 allgemeine Warnungen.
* `doppelte-saetze`, `spannung-namen` (neue Module und `Geltung`): keine Ausgabe.
* `mutiere`: nicht gelaufen; Angaben des Paketberichts nicht geprüft.

RIS-Schreibfehler (nur genannt): ‚im Sinne diese Gesetzes‘, ‚Versorgunsgenuß‘ (§ 115), ‚§ 40 Abs 1‘ (§ 131 Abs 2 Z 1).

## Satz für Satz

§ 111 10 · § 113 ok · § 114 ok · § 115 9 · § 117 ok · §§ 118 bis 120 ok · § 121 ok (1) · § 122 1, 7, 8 · § 123 ok · § 125 15 · § 127 7 · § 129 ok · § 131 4 · §§ 112, 116, 124, 126, 128, 130 nur Zuordnung · Art 2 nur Zuordnung · Art 5 § 1 ok · Art 7 (1995) ok · Art 7 (1999) 2 · Art 18 §§ 1, 3, 4 ok · Art 18 § 2 16 · Art 23 § 3 3, 5, 6 · Art 31, 32 § 9, 79 ok.

## Eigene Mutanten

Keine (Vorgabe).

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

Kompilieren, Gate, Mutation. Entscheidungstext zu 2 Ob 185/04a. Verkündungstag 1938, frühere Fassungen der §§ 111 bis 131 und das Recht vor 1938. Ob § 33 und § 28 neu auf anhängige Verfahren zu alten Ehen Besonderheiten haben.

## Summe und Urteil

Klasse 1: 4 · Klasse 2: 6 · Klasse 3: 2 · Klasse 4: 5.

1. K1: Ausländer-Dispensehe zugleich ‚nicht saniert‘ und frühere Ehe geschieden.
2. K1: Art VII Z 3 sagt bei abgeschlossenen Verfahren ‚altes Recht gilt nicht‘.
3. K1: § 61 Abs 3 alt55 ohne Antrag `.nein`.
4. K1: Frage 2025 zu weit bei der Aufhebung.
5. K2: 4 Ob 509/82 falsch eingeordnet, Berufungsverhandlung fehlt.
6. K2: Abs 4/5 bei § 67, § 69 und Aufteilung nicht gerechnet.
7. K2: § 127 ohne Nichtigerklärung.
8. K2: § 122 Abs 2 Satz 1, 2 nicht gerechnet.
9. K2: § 115 Antragsberechtigung.
10. K2: `betrag111` bricht mit dem Fix von Paket 2.
11. K3: Frage-Satz deckt die Antwort nicht.
12. K3: Grenztag 1. 7. 1978 fehlt.
13. K4: `CORRECTIONS.md` fehlt.
14. K4: Vollständigkeitsangabe zu weit.
15. K4: Begründung § 125 Abs 2.
16. K4: Stichtag 1978 ohne Quelle.
17. K4: Modultabelle ‚Trennung‘.

**Urteil: nach kleinem Fix.** Alle Punkte sind lokal; Signaturen ändern sich bei `geschiedenSeit122` und `unterhaltDispens`, die nur im eigenen Modul benutzt werden. Befund 6 betrifft Paket 2 und soll in dessen zusammengeführtem Stand miterledigt werden.

## Erledigung

Alle 17 Befunde am Text nachgeprüft; alle tragen und sind behoben. 4 Ob 509/82 und 8 Ob 572/83 im Volltext gelesen.

1. `geschiedenSeit122` hat die Eingabe `auslaenderHindernis` wie `dispensehe121` und antwortet dann `offen` (die Übertragung
   von OGH 3 Ob 67/57 auf § 122 ist nicht entschieden). Der Widerspruchssatz deckt auch ‚nicht saniert‘.
2. `scheidung47Und48Alt` gibt für vor 2000 rechtskräftige Verfahren `none`.
3. `ausspruch61Abs3` gibt bei Urteil auf altem § 55 und Scheidung nach § 55 immer `offen`.
4. Die Frage zur Ehe vor August 2025 ist neu und kürzer gefasst; der Satz deckt ihre Aussagen.
5. 4 Ob 509/82 richtig eingeordnet: Berufungsverhandlung (Abs 5; bei Abs 3 als Übertragung). 8 Ob 572/83 ergänzt.
6. `neuesRecht` steht jetzt in `Geltung` und wird bei § 66, § 67 (`betrag67`) und in der Aufteilung (`aufteilbarNach81`)
   verwendet; §§ 68a, 69 kennen `urteilAlt55`. Zusätzlich geprüft: Art VII Z 5 (1999) braucht in der Aufteilung eine Weiche,
   weil § 82 Abs 2 vorher die Ehewohnung stets einbezog; sie steht in `aufteilbarNach81` (`aufteilbarAlt82`).
7. `unterhaltDispens` hat die Eingabe `Dispensfall` (frühere Ehe oder spätere samt Nichtigerklärung).
8. `folgen122` rechnet § 122 Abs 2 Satz 1 und 2 über die Funktionen des § 115.
9. `antragsberechtigt115` ergänzt.
10. `betrag111` rechnet über `billigBefreit`, ohne § 69a.
11. Mit 4 behoben.
12. Grenztag 1. 7. 1978 ergänzt.
13. Zeilen in `CORRECTIONS.md`, auch für die durch 6 geänderten Ergebnisse.
14. Im Paketbericht gesagt, welche Paragraphen keinen Stellenschlüssel haben; keine Schlüssel nachgetragen (ein Schlüssel in
    der Aufteilung würde alle dort genannten Paragraphen als zugeordnet beanspruchen).
15. Begründung zu § 125 Abs 2 ersetzt.
16. Art XVIII § 1 Abs 1 BGBl 403/1977 (Inkrafttreten 1. 1. 1978) genannt, im BGBl gelesen.
17. ‚Scheidung von Tisch und Bett‘.

**Mutation** (`-j 1`, geänderte und neue Definitionen): 197 gültige Mutanten, nach drei ergänzten Sätzen
(`ehegNovelle2025Liste`, `ehegBilligBefreit`, ein Fall in `ehegAufteilungUebergang`) 191 getötet, 6 überlebt. Alle sechs sind
gleichwertig: vertauschte Argumente einer vertauschbaren Verknüpfung (`billigBefreit`, `betrag67Formel`, `unterhaltOhneSchuld`,
`unterhaltOhneVereinbarung`, `betrag111`, `spaeterErbt115` in `folgen122`).

**Offen:** Das Recht vor dem 1. Juli 1978 und das bisherige Recht bei Urteilen auf altem § 55 sind nicht gelesen. Die
genannten Paragraphen ohne Stellenschlüssel sind nicht stellenweise geprüft. Gate und Vollbau nicht gelaufen.
